#!/bin/sh
set -e
. ./service.properties
# Unseal 키 로드 (UNSEAL_KEY_1 ~ 3)
if [ ! -f "$HOME/.vault/unseal-keys.properties" ]; then
    echo "[ERROR] 필수 파일이 없습니다: $HOME/.vault/unseal-keys.properties"
    echo "자동 Unseal을 위해 키 파일을 먼저 생성해 주세요."
    exit 1
fi
. $HOME/.vault/unseal-keys.properties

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
