
# 개발자용 작업실 구축

## 1. 프로젝트 개요

이 프로젝트는 터미널, Docker, Git, GitHub를 이용하여 개발 환경을 구축하고 실행 결과를 기록한 프로젝트입니다.

이번 실습을 통해 터미널 사용법, 파일 권한, Docker 이미지와 컨테이너, 포트 매핑, 바인드 마운트, Docker 볼륨, Git과 GitHub의 사용 방법을 익히는 것을 목표로 합니다.

## 2. 실행 환경

| 구분 | 실행 환경 |
|---|---|
| OS | Microsoft Windows 11 Pro 64비트 |
| OS 버전 | 10.0.26200 |
| 터미널 | Windows PowerShell 5.1 |
| Docker 실행 환경 | Docker Desktop / WSL2 |
| Docker 버전 | 29.6.2 |
| Git 버전 | 2.55.0.windows.3 |

### 실행 환경 확인 명령어

```powershell
docker --version
git --version
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, OSArchitecture
$PSVersionTable.PSVersion
```

### 확인 결과

```text
Docker version 29.6.2, build dfc4efb
git version 2.55.0.windows.3

Caption                  Version    OSArchitecture
Microsoft Windows 11 Pro 10.0.26200 64비트

PowerShell
Major: 5
Minor: 1
Build: 26100
Revision: 8875
```

`docker info` 명령어를 실행한 결과 Docker Desktop 서버가 정상적으로 작동하고 있음을 확인했습니다.

```text
Containers: 0
Images: 1
Server Version: 29.6.2
Operating System: Docker Desktop
OSType: linux
Architecture: x86_64
```
### 실행 환경 확인 증거

![실행 환경 확인 결과](./images/01-environment.png)

## 3. Hello World 컨테이너 실행

Docker가 이미지를 내려받고 컨테이너를 정상적으로 생성·실행할 수 있는지 확인하기 위해 `hello-world` 이미지를 실행했습니다.

### 실행 명령어

```powershell
docker run --name hello-test hello-world
```

### 실행 결과

```text
Hello from Docker!
This message shows that your installation appears to be working correctly.
```

`Hello from Docker!`가 출력되었으므로 다음 과정을 정상적으로 수행했음을 확인했습니다.

1. Docker 클라이언트가 Docker 엔진에 명령을 전달했습니다.
2. Docker가 `hello-world` 이미지를 가져왔습니다.
3. 해당 이미지로 `hello-test` 컨테이너를 만들었습니다.
4. 컨테이너가 정상적으로 실행되어 결과를 출력했습니다.

`hello-world` 컨테이너는 메시지를 출력한 뒤 자동으로 종료되므로 실행 상태가 `Exited`로 표시되는 것이 정상입니다.

### 실행 증거

![Hello World 컨테이너 실행 결과](./images/04-hello-world.png)

## 4. Docker 이미지 및 컨테이너 목록 확인

### Docker 이미지 목록

다음 명령어로 로컬에 저장된 Docker 이미지 목록을 확인했습니다.

```powershell
docker images
```

실행 결과 `hello-world:latest` 이미지가 목록에 표시되었습니다.

```text
IMAGE                ID             DISK USAGE   CONTENT SIZE
hello-world:latest   c3cbe1cc1aa5   25.9kB       9.49kB
```

### 실행 중인 컨테이너 확인

```powershell
docker ps
```

실행 중인 컨테이너가 없어서 제목 행만 출력되었습니다. `hello-world` 컨테이너는 메시지를 출력한 후 자동으로 종료되기 때문에 실행 목록에 나타나지 않습니다.

### 종료된 컨테이너를 포함한 전체 목록 확인

```powershell
docker ps -a
```

```text
IMAGE         STATUS       NAMES
hello-world   Exited (0)   hello-test
```

`hello-test` 컨테이너가 `Exited (0)` 상태로 표시되었습니다. `Exited (0)`은 컨테이너의 작업이 오류 없이 정상적으로 끝났다는 뜻입니다.

### 실행 증거

![Docker 이미지 및 컨테이너 목록](./images/03-docker-list.png)

## 5. Ubuntu 컨테이너 및 터미널 기본 조작

### Ubuntu 컨테이너 실행

Ubuntu 22.04 이미지를 이용하여 `ubuntu-practice` 컨테이너를 백그라운드에서 실행했습니다.

```powershell
docker run -dit --name ubuntu-practice ubuntu:22.04
```

실행 중인 컨테이너를 확인했습니다.

```powershell
docker ps
```

```text
IMAGE          COMMAND       STATUS   NAMES
ubuntu:22.04   "/bin/bash"   Up       ubuntu-practice
```

`STATUS`가 `Up`으로 표시되므로 Ubuntu 컨테이너가 정상적으로 실행 중임을 확인했습니다.

### Ubuntu 컨테이너 내부 진입

다음 명령어로 실행 중인 컨테이너 내부에 새로운 bash 셸을 실행했습니다.

```powershell
docker exec -it ubuntu-practice bash
```

```text
root@c3087e244cee:/#
```

### 현재 경로와 파일 목록 확인

```bash
pwd
ls -la
```

`pwd` 실행 결과 현재 경로가 Linux 파일 시스템의 최상위 경로인 `/`임을 확인했습니다.

`ls -la`를 통해 숨김 파일인 `.dockerenv`와 Linux의 기본 디렉터리를 확인했습니다.

### 파일 및 디렉터리 기본 조작

실습용 디렉터리를 생성하고 해당 위치로 이동했습니다.

```bash
mkdir -p /workspace/practice
cd /workspace/practice
```

빈 파일과 내용이 있는 파일을 생성했습니다.

```bash
touch empty.txt
echo "Hello developer workspace" > original.txt
cat original.txt
```

```text
Hello developer workspace
```

파일을 복사한 후 이름을 변경했습니다.

```bash
cp original.txt copied.txt
mv copied.txt renamed.txt
ls -la
```

```text
empty.txt
original.txt
renamed.txt
```

빈 파일을 삭제한 후 목록에서 사라진 것을 확인했습니다.

```bash
rm empty.txt
ls -la
```

```text
original.txt
renamed.txt
```

### 사용한 명령어 정리

| 명령어 | 설명 |
|---|---|
| `pwd` | 현재 작업 경로 확인 |
| `ls -la` | 숨김 항목과 권한을 포함한 목록 확인 |
| `mkdir` | 디렉터리 생성 |
| `cd` | 작업 디렉터리 이동 |
| `touch` | 빈 파일 생성 |
| `echo` | 문자열 출력 또는 파일 내용 작성 |
| `cat` | 파일 내용 확인 |
| `cp` | 파일 복사 |
| `mv` | 파일 이동 또는 이름 변경 |
| `rm` | 파일 삭제 |

### 절대 경로와 상대 경로

절대 경로는 파일 시스템의 최상위 위치인 `/`부터 전체 경로를 작성합니다.

```text
/workspace/practice/original.txt
```

상대 경로는 현재 작업 위치를 기준으로 작성합니다.

```text
./original.txt
```

절대 경로는 현재 위치와 관계없이 같은 대상을 가리키지만, 상대 경로는 현재 위치에 따라 대상이 달라질 수 있습니다.

### `docker exec`와 `docker attach`의 차이

`docker exec`는 실행 중인 컨테이너 안에서 새로운 명령이나 셸을 실행합니다. 이번 실습에서 `exit`를 입력하자 추가로 실행했던 bash 셸만 종료되고 `ubuntu-practice` 컨테이너는 계속 실행되었습니다.

반면 `docker attach`는 컨테이너의 기존 메인 프로세스에 직접 연결합니다. 연결된 상태에서 프로세스를 종료하면 컨테이너까지 종료될 수 있으므로 주의해야 합니다.

```powershell
docker ps
```

```text
IMAGE          STATUS   NAMES
ubuntu:22.04   Up       ubuntu-practice
```

`exit` 후에도 상태가 `Up`으로 나타나므로 `docker exec`로 실행했던 셸만 종료되었음을 확인했습니다.

### 실행 증거

![터미널 기본 조작 결과](./images/02-terminal-basic.png)

## 6. 파일 및 디렉터리 권한 실습

Linux의 파일 및 디렉터리 권한을 확인하고 `chmod` 명령어를 이용하여 권한을 변경했습니다.

### 권한 확인

```bash
ls -ld . original.txt
```

변경 전 권한:

```text
drwxr-xr-x 2 root root 4096 . 
-rw-r--r-- 1 root root   26 original.txt
```

- 현재 디렉터리 `.`의 권한: `755`
- `original.txt`의 권한: `644`

### 권한 구성

Linux 권한은 다음 세 가지로 구성됩니다.

| 권한 | 숫자 | 의미 |
|---|---:|---|
| `r` | 4 | 파일 읽기 또는 디렉터리 목록 확인 |
| `w` | 2 | 파일 수정 또는 디렉터리 내부 변경 |
| `x` | 1 | 파일 실행 또는 디렉터리 접근 |

권한 표시는 소유자, 그룹, 기타 사용자의 순서로 해석합니다.

```text
소유자 / 그룹 / 기타 사용자
```

### `755` 권한

```text
rwxr-xr-x
```

- 소유자: `7 = 4 + 2 + 1`, 읽기·쓰기·실행 가능
- 그룹: `5 = 4 + 1`, 읽기·실행 가능
- 기타 사용자: `5 = 4 + 1`, 읽기·실행 가능

디렉터리에 자주 사용하는 권한입니다.

### `644` 권한

```text
rw-r--r--
```

- 소유자: `6 = 4 + 2`, 읽기·쓰기 가능
- 그룹: `4`, 읽기 가능
- 기타 사용자: `4`, 읽기 가능

일반적인 텍스트 파일에 자주 사용하는 권한입니다.

### 파일과 디렉터리 권한 변경

먼저 파일 권한을 `600`으로 변경했습니다.

```bash
chmod 600 original.txt
```

현재 디렉터리 권한을 `700`으로 변경했습니다.

```bash
chmod 700 .
```

변경 결과를 확인했습니다.

```bash
ls -ld . original.txt
```

```text
drwx------ 2 root root 4096 .
-rw------- 1 root root   26 original.txt
```

- 디렉터리: `755`에서 `700`으로 변경
- 파일: `644`에서 `600`으로 변경
- 그룹과 기타 사용자의 권한이 제거됨

### 권한 복구

실습이 끝난 후 디렉터리와 파일의 권한을 일반적인 값으로 복구했습니다.

```bash
chmod 755 .
chmod 644 original.txt
ls -ld . original.txt
```

```text
drwxr-xr-x 2 root root 4096 .
-rw-r--r-- 1 root root   26 original.txt
```

디렉터리가 `755`, 파일이 `644`로 정상적으로 복구된 것을 확인했습니다.

> Windows PowerShell은 Linux의 `r/w/x` 권한 체계와 다르므로 이 권한 실습은 Ubuntu 컨테이너 내부에서 진행했습니다.

### 권한 변경 증거

![파일 및 디렉터리 권한 변경 전후](./images/05-permission-before-after.png)

## 7. Dockerfile 기반 웹 서버 제작

기존 Nginx 이미지를 기반으로 정적 HTML 파일을 제공하는 사용자 정의 Docker 이미지를 제작했습니다.

### 베이스 이미지 선택

베이스 이미지로 `nginx:alpine`을 선택했습니다.

- Nginx가 미리 설치되어 있어 정적 웹 서버를 쉽게 실행할 수 있습니다.
- Alpine Linux 기반이므로 일반적인 Linux 이미지보다 비교적 크기가 작습니다.
- 기본적으로 컨테이너의 80번 포트에서 웹 서비스를 제공합니다.

### Dockerfile

```dockerfile
FROM nginx:alpine

LABEL org.opencontainers.image.title="developer-workspace-web"
LABEL org.opencontainers.image.description="Docker practice web server"

ENV APP_ENV=development

COPY site/ /usr/share/nginx/html/

EXPOSE 80
```

### Dockerfile 명령어 설명

| 명령어 | 목적 |
|---|---|
| `FROM nginx:alpine` | Nginx가 설치된 Alpine 기반 이미지를 사용 |
| `LABEL` | 이미지의 이름과 설명 정보를 추가 |
| `ENV APP_ENV=development` | 실행 환경이 개발 환경임을 나타내는 환경 변수 설정 |
| `COPY site/ ...` | 로컬 `site` 폴더의 웹 파일을 Nginx 웹 경로로 복사 |
| `EXPOSE 80` | 컨테이너가 웹 서비스에 80번 포트를 사용함을 표시 |

### 이미지 빌드

다음 명령어로 `developer-web:1.0` 이미지를 빌드했습니다.

```powershell
docker build -t developer-web:1.0 .
```

주요 실행 결과:

```text
[+] Building 2.4s (8/8) FINISHED
CACHED [2/2] COPY site/ /usr/share/nginx/html/
naming to docker.io/library/developer-web:1.0
```

생성된 이미지를 확인했습니다.

```powershell
docker images developer-web
```

```text
IMAGE               DISK USAGE   CONTENT SIZE
developer-web:1.0   92.7MB       26.1MB
```

### 컨테이너 실행 및 포트 매핑

다음 명령어로 웹 서버 컨테이너를 실행했습니다.

```powershell
docker run -d --name developer-web -p 8080:80 developer-web:1.0
```

포트 연결 상태를 확인했습니다.

```powershell
docker ps --filter "name=developer-web"
```

```text
STATUS   PORTS                                     NAMES
Up       0.0.0.0:8080->80/tcp, [::]:8080->80/tcp   developer-web
```

### 포트 매핑이 필요한 이유

Docker 컨테이너 내부의 네트워크는 호스트 PC의 네트워크와 분리되어 있습니다. 따라서 컨테이너의 80번 포트를 호스트 PC의 8080번 포트와 연결해야 브라우저에서 접속할 수 있습니다.

```text
호스트 PC의 8080번 포트 → 컨테이너의 80번 포트
```

`-p 8080:80`에서 앞의 `8080`은 호스트 포트이고, 뒤의 `80`은 컨테이너 포트입니다.

### 터미널을 이용한 접속 확인

```powershell
curl.exe http://localhost:8080
```

```html
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>개발자 작업실</title>
</head>
<body>
  <h1>개발자 작업실 구축 성공!</h1>
  <p>Docker로 실행한 웹 서버입니다.</p>
</body>
</html>
```

작성한 `site/index.html`의 내용이 출력되므로 Nginx 웹 서버가 정상적으로 작동하고 있음을 확인했습니다.

### 브라우저 접속

브라우저에서 다음 주소로 접속했습니다.

```text
http://localhost:8080
```

주소창과 웹페이지 내용이 함께 표시되어 포트 매핑과 웹 서버 실행이 정상임을 확인했습니다.

### 실행 증거

#### Docker 이미지 빌드

![Docker 이미지 빌드 결과](./images/07-docker-build.png)

#### 컨테이너 실행 및 포트 매핑

![컨테이너 실행 및 포트 매핑 결과](./images/08-docker-run.png)

#### 브라우저 접속

![웹 서버 브라우저 접속 결과](./images/06-web-browser.png)

## 8. Docker 로그 및 리소스 확인

### 컨테이너 로그 확인

다음 명령어로 `developer-web` 컨테이너의 최근 로그를 확인했습니다.

```powershell
docker logs --tail 20 developer-web
```

주요 로그:

```text
"GET / HTTP/1.1" 200 238
"GET /favicon.ico HTTP/1.1" 404 555
```

`GET / HTTP/1.1` 요청의 상태 코드가 `200`이므로 웹페이지 요청이 정상적으로 처리되었음을 확인했습니다.

`favicon.ico` 요청은 상태 코드 `404`가 발생했습니다. 이는 Chrome이 브라우저 탭 아이콘을 자동으로 요청했지만 `site` 폴더에 해당 아이콘 파일이 없어서 발생한 것입니다. 실제 HTML 페이지 요청은 `200`으로 성공했으므로 웹 서버 실행에는 문제가 없습니다.

### 컨테이너 리소스 사용량 확인

다음 명령어로 현재 CPU, 메모리, 네트워크 및 프로세스 사용량을 확인했습니다.

```powershell
docker stats --no-stream developer-web
```

실행 결과:

```text
NAME            CPU %   MEM USAGE / LIMIT    MEM %   PIDS
developer-web   0.00%   15.9MiB / 7.601GiB   0.20%   17
```

`--no-stream` 옵션을 사용하여 계속 갱신하지 않고 현재 사용량을 한 번만 출력했습니다.

### 실행 증거

![Docker 로그 및 리소스 사용량](./images/09-docker-operations.png)

## 9. 바인드 마운트 변경 반영 확인

바인드 마운트를 사용하여 호스트 PC의 `site` 폴더를 Nginx 컨테이너의 웹 디렉터리에 직접 연결했습니다.

### 바인드 마운트 컨테이너 실행

기존 웹 서버가 호스트의 8080번 포트를 사용 중이므로 바인드 마운트 컨테이너에는 8081번 포트를 사용했습니다.

```powershell
docker run -d --name developer-web-bind -p 8081:80 -v "${PWD}/site:/usr/share/nginx/html:ro" nginx:alpine
```

각 설정의 의미는 다음과 같습니다.

| 설정 | 의미 |
|---|---|
| `-p 8081:80` | 호스트의 8081번 포트를 컨테이너의 80번 포트와 연결 |
| `-v` | 바인드 마운트 설정 |
| `${PWD}/site` | 호스트 PC의 `site` 폴더 |
| `/usr/share/nginx/html` | 컨테이너의 Nginx 웹 디렉터리 |
| `:ro` | 컨테이너에서 연결된 파일을 읽기 전용으로 사용 |

### 변경 전 확인

```powershell
curl.exe http://localhost:8081
```

```html
<h1>개발자 작업실 구축 성공!</h1>
<p>Docker로 실행한 웹 서버입니다.</p>
```

### 호스트 파일 수정

호스트 PC의 `site/index.html`을 다음 내용으로 변경했습니다.

```html
<h1>바인드 마운트 변경 성공!</h1>
<p>호스트 파일의 변경 내용이 즉시 반영되었습니다.</p>
```

Docker 이미지를 다시 빌드하거나 컨테이너를 재시작하지 않았습니다.

### 변경 후 확인

```powershell
curl.exe http://localhost:8081
```

```html
<h1>바인드 마운트 변경 성공!</h1>
<p>호스트 파일의 변경 내용이 즉시 반영되었습니다.</p>
```

호스트의 `site/index.html`을 저장한 직후 컨테이너의 웹페이지에 변경 내용이 반영되었습니다.

이를 통해 바인드 마운트는 호스트의 파일과 컨테이너 내부 경로를 직접 연결하며, 개발 중인 소스 파일의 변경 사항을 즉시 확인할 때 유용하다는 것을 확인했습니다.

### 실행 증거

![바인드 마운트 변경 전후](./images/10-bind-mount.png)

## 10. Docker 볼륨 데이터 영속성 확인

Docker 볼륨을 생성하고 서로 다른 컨테이너에 연결하여 컨테이너 삭제 후에도 데이터가 유지되는지 확인했습니다.

### 볼륨 생성

```powershell
docker volume create developer-data
docker volume ls
```

```text
DRIVER    VOLUME NAME
local     developer-data
```

`developer-data`라는 이름의 Docker 볼륨이 정상적으로 생성됐습니다.

### 첫 번째 컨테이너에 볼륨 연결

```powershell
docker run -d --name volume-test-1 -v developer-data:/data ubuntu:22.04 sleep infinity
```

`developer-data` 볼륨을 첫 번째 컨테이너의 `/data` 경로에 연결했습니다.

### 볼륨에 파일 저장

```powershell
docker exec volume-test-1 sh -c "echo persistent-data > /data/hello.txt"
docker exec volume-test-1 cat /data/hello.txt
```

```text
persistent-data
```

첫 번째 컨테이너에서 `/data/hello.txt` 파일을 만들고 내용을 확인했습니다.

### 첫 번째 컨테이너 삭제

```powershell
docker rm -f volume-test-1
```

```text
volume-test-1
```

첫 번째 컨테이너를 삭제했습니다. 이 명령은 컨테이너만 삭제하며 별도로 생성한 `developer-data` 볼륨은 삭제하지 않습니다.

### 두 번째 컨테이너에 같은 볼륨 연결

```powershell
docker run -d --name volume-test-2 -v developer-data:/data ubuntu:22.04 sleep infinity
```

새로운 `volume-test-2` 컨테이너에 기존의 `developer-data` 볼륨을 연결했습니다.

### 데이터 영속성 확인

```powershell
docker exec volume-test-2 cat /data/hello.txt
```

```text
persistent-data
```

첫 번째 컨테이너가 삭제됐음에도 두 번째 컨테이너에서 같은 파일 내용을 확인했습니다.

이를 통해 데이터가 컨테이너 내부가 아니라 `developer-data` 볼륨에 저장되어 컨테이너의 생명주기와 관계없이 유지된다는 것을 확인했습니다.

### 바인드 마운트와 Docker 볼륨 비교

| 구분 | 바인드 마운트 | Docker 볼륨 |
|---|---|---|
| 저장 위치 | 사용자가 지정한 호스트 경로 | Docker가 관리하는 저장 영역 |
| 관리 주체 | 사용자 | Docker |
| 주요 목적 | 소스 코드의 실시간 변경 반영 | 데이터 영속성 |
| 대표 사례 | 개발 중인 HTML 및 소스 코드 | 데이터베이스와 애플리케이션 데이터 |
| 컨테이너 삭제 시 | 호스트 파일 유지 | 볼륨 데이터 유지 |

### 실행 증거

![Docker 볼륨 데이터 영속성 확인](./images/11-volume-persistence.png)