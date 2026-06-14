# 개발환경 Vault Server를 Docker에서 사용할 때, 자동 Unseal 해보기! (2)

> [lantoolblog/vault-server-docker: 개발환경 Vault Server를 Docker에서 사용할 때, 자동 Unseal 해보기!](https://github.com/lantoolblog/vault-server-docker)
>
> 위의 리포에서 해본 내용이... 
>
> 왠지 모르게... 
> entrypoint wrapper를 사용해가면서까지?
> 내부에 언실키를 전달할 필요가 과연 있나? 🤔
>
> 의문이 듬...
> 호스트에서 명령을 실행시켜주는 것이 왠지 모르게 더 나을 것 같음..😅



먼저 한 것 보다 복잡하지 않게 잘 된 것 같다. 😂

이거 진행하면서... 

[vault-server-docker-simple/docker-compose.yml at master · lantoolblog/vault-server-docker-simple](https://github.com/lantoolblog/vault-server-docker-simple/blob/master/docker-compose.yml) 에서

```yml
command: server
```

맨 마지막에 위 파라미터 추가하지 않아서... 무한 재시작 되서...이게 도대체 무슨 상황인지 난감했었음... 😂😂😂 





