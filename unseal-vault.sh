#!/bin/sh
set -e
. ./service.properties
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
