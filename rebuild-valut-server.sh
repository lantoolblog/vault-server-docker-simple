#!/bin/sh
set -e
SERVICE_NAME=vault-server
CONTAINER_NAME=vault-server

# 💡 필수 키 파일이 없으면 도커 컴포즈를 실행하지 않고 안전하게 차단
if [ ! -f "./unseal-keys.properties" ]; then
    echo "[ERROR] 필수 파일이 없습니다: ./unseal-keys.properties"
    echo "자동 Unseal을 위해 키 파일을 먼저 생성해 주세요."
    exit 1
fi

echo "[INFO][1/4] 기존 Vault 컨테이너 및 네트워크 정지 중..."
docker compose down || true

echo "[INFO][2/4] 새롭게 이미지 빌드 및 백그라운드 가동 중..."
docker compose up -d --build

echo "[INFO][3/4] 이름 없는 찌꺼기(Dangling) 이미지 청소 중..."
docker image prune -f

echo ""
echo "[INFO][4/4] Vault 서비스(${SERVICE_NAME})가 정상 기동(healthy)될 때까지 대기 중..."
if ! docker compose up -d --wait --wait-timeout 240 "${SERVICE_NAME}"; then
    echo "[ERROR] ${SERVICE_NAME} 컨테이너가 제한 시간 내에 정상 기동되지 않았습니다." >&2
    exit 1
fi

# Unseal 키 로드 (UNSEAL_KEY_1 ~ 3)
. ./unseal-keys.properties

echo "[INFO] Vault Unseal 진행 중..."
if docker exec -i "${CONTAINER_NAME}" sh -c "
  vault operator unseal '${UNSEAL_KEY_1}' && \
  vault operator unseal '${UNSEAL_KEY_2}' && \
  vault operator unseal '${UNSEAL_KEY_3}'
"; then
    echo "[INFO] Vault Unseal이 성공적으로 완료되었습니다!"
else
    echo "[ERROR] Vault Unseal이 실패하였습니다." >&2
    exit 1
fi

echo "✅ 배포 및 자동 Unseal 환경 구축 완료!"
