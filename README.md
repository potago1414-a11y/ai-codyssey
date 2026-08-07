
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

## 11. Git 설정 및 로컬 버전 관리

### Git 사용자 정보와 기본 브랜치 설정

Git 커밋에 사용할 사용자 정보와 기본 브랜치를 설정했습니다.

```powershell
git config --global user.name "사용자 이름"
git config --global user.email "사용자 이메일"
git config --global init.defaultBranch main
```

설정 확인에는 다음 명령어를 사용했습니다.

```powershell
git config --global --list
```

개인정보 보호를 위해 실행 증거에서는 실제 이름과 이메일을 가렸습니다.

```text
user.name=[configured]
user.email=[masked]
init.defaultbranch=main
```

### 로컬 Git 저장소 생성

현재 프로젝트 폴더를 Git 저장소로 만들었습니다.

```powershell
git init
```

```text
Initialized empty Git repository
```

### 파일 스테이징

프로젝트 파일을 첫 번째 커밋에 포함하도록 스테이징했습니다.

```powershell
git add .
git status
```

`Dockerfile`, `README.md`, `images` 폴더 및 `site/index.html`이 `Changes to be committed`에 표시되는 것을 확인했습니다.

### 첫 번째 커밋 생성

```powershell
git commit -m "Complete developer workspace setup"
```

```text
[main (root-commit) 90b85b6] Complete developer workspace setup
14 files changed, 739 insertions(+)
```

### 커밋 및 작업 상태 확인

```powershell
git log --oneline -1
git status
```

```text
90b85b6 Complete developer workspace setup
On branch main
nothing to commit, working tree clean
```

현재 프로젝트 파일이 로컬 Git 저장소에 정상적으로 커밋됐음을 확인했습니다.

### Git과 GitHub의 차이

Git은 로컬 컴퓨터에서 파일의 변경 내용과 버전 이력을 관리하는 도구입니다.

GitHub는 Git 저장소를 인터넷의 원격 서버에 보관하고 다른 사람과 공유하거나 협업할 수 있게 해주는 플랫폼입니다.

```text
Git: 로컬 버전 관리
GitHub: 원격 저장소 및 협업 플랫폼
```

### 실행 증거

![Git 설정 및 로컬 커밋 결과](./images/12-git-local.png)

## 12. 트러블슈팅

### 문제 1: PNG 이미지를 VS Code에서 불러오지 못함

#### 문제 상황

`images/01-environment.png` 파일을 클릭했을 때 VS Code에서 다음 오류가 발생했습니다.

```text
이미지를 로드하는 동안 오류가 발생했습니다.
```

#### 원인 가설

파일 이름에는 `.png` 확장자가 붙어 있었지만 실제 스크린샷 데이터가 저장되지 않은 빈 파일일 가능성이 있다고 판단했습니다.

#### 확인

파일 속성을 확인한 결과 파일 크기가 `0바이트`였습니다.

```text
01-environment.png
Length: 0
```

VS Code에서 새 파일 기능으로 이름만 `01-environment.png`로 만들었기 때문에 실제 PNG 이미지 데이터가 들어 있지 않았습니다.

#### 해결

빈 PNG 파일을 삭제하고 Windows 캡처 도구로 터미널 화면을 다시 캡처했습니다.

캡처 도구에서 다음 폴더에 실제 이미지로 저장했습니다.

```text
developer-workspace/images/01-environment.png
```

다시 저장한 파일의 크기가 약 30KB로 증가했고, VS Code와 README 미리보기에서 이미지가 정상적으로 표시되는 것을 확인했습니다.

#### 배운 점

PNG 파일은 확장자만 `.png`로 작성한다고 이미지가 되는 것이 아닙니다. 캡처 도구나 이미지 편집 프로그램에서 실제 이미지 데이터가 포함된 파일로 저장해야 합니다.

---

### 문제 2: Nginx 로그에서 `favicon.ico` 404 오류 발생

#### 문제 상황

`developer-web` 컨테이너의 로그를 확인했을 때 다음 오류가 기록됐습니다.

```text
GET /favicon.ico HTTP/1.1" 404
open() "/usr/share/nginx/html/favicon.ico" failed
```

처음에는 웹페이지 실행 자체가 실패한 것으로 생각할 수 있었습니다.

#### 원인 가설

Chrome이 브라우저 탭에 표시할 아이콘인 `favicon.ico`를 자동으로 요청했지만, `site` 폴더에 해당 파일이 없어서 발생한 것으로 예상했습니다.

#### 확인

다음 명령어로 웹페이지의 실제 응답을 확인했습니다.

```powershell
curl.exe http://localhost:8080
```

정상적인 HTML 내용이 출력됐습니다.

또한 Docker 로그에서 메인 페이지 요청은 상태 코드 `200`으로 기록됐습니다.

```text
GET / HTTP/1.1" 200
GET /favicon.ico HTTP/1.1" 404
```

따라서 HTML 페이지 요청은 성공했고 브라우저 아이콘 요청만 실패한 것을 확인했습니다.

#### 해결 및 대안

파비콘은 이번 과제의 필수 기능이 아니므로 웹 서버 실행에는 영향을 주지 않습니다. 따라서 메인 페이지의 `200` 응답을 기준으로 웹 서버가 정상임을 확인했습니다.

아이콘이 필요한 프로젝트라면 `site` 폴더에 `favicon.ico` 파일을 추가하거나 HTML의 `<head>`에 파비콘 설정을 추가할 수 있습니다.

#### 배운 점

로그에 `error` 또는 `404`가 있다고 해서 전체 서비스가 실패한 것은 아닙니다. 요청 경로와 상태 코드를 함께 확인하여 핵심 기능의 성공 여부를 판단해야 합니다.

### 관련 증거

![Nginx 로그 및 리소스 확인](./images/09-docker-operations.png)

## 13. 컨테이너 중지 및 재실행

Ubuntu 실습 컨테이너를 중지하고 목록에서 상태를 확인한 뒤 다시 실행했습니다.

### 컨테이너 중지

```powershell
docker stop ubuntu-practice
```

```text
ubuntu-practice
```

### 중지 상태 확인

```powershell
docker ps -a --filter "name=ubuntu-practice"
```

```text
IMAGE          STATUS         NAMES
ubuntu:22.04   Exited (137)   ubuntu-practice
```

`docker ps -a`를 사용하여 중지된 컨테이너도 목록에서 확인했습니다.

종료 코드 `137`은 컨테이너의 메인 프로세스가 제한 시간 안에 종료되지 않아 Docker가 강제 종료 신호로 중지를 완료했다는 뜻입니다. 컨테이너 자체는 정상적으로 중지된 상태입니다.

### 컨테이너 재실행

```powershell
docker start ubuntu-practice
```

### 재실행 상태 확인

```powershell
docker ps --filter "name=ubuntu-practice"
```

```text
IMAGE          STATUS   NAMES
ubuntu:22.04   Up       ubuntu-practice
```

같은 컨테이너가 다시 `Up` 상태로 실행되는 것을 확인했습니다.

### 실행 증거

![Ubuntu 컨테이너 중지 및 재실행](./images/13-docker-stop-start.png)

## 14. 수행 항목 체크리스트

- [x] 실행 환경 및 버전 확인
- [x] 터미널 현재 경로 및 숨김 파일 확인
- [x] 파일과 디렉터리 생성·이동·복사·이름 변경·삭제
- [x] 파일 내용 확인 및 빈 파일 생성
- [x] 파일 1개와 디렉터리 1개의 권한 변경
- [x] `755`, `644` 및 `r/w/x` 권한 설명
- [x] Docker 설치 및 엔진 정상 동작 확인
- [x] `hello-world` 컨테이너 실행
- [x] Ubuntu 컨테이너 실행 및 내부 진입
- [x] `docker exec`와 `docker attach` 차이 확인
- [x] Docker 이미지 목록 확인
- [x] 실행 중인 컨테이너와 종료된 컨테이너 목록 확인
- [x] 컨테이너 중지 및 재실행
- [x] Docker 로그 확인
- [x] Docker 리소스 사용량 확인
- [x] Dockerfile 직접 작성
- [x] Nginx 기반 사용자 정의 이미지 빌드
- [x] 8080번 포트 매핑 및 웹 서버 접속
- [x] 브라우저 주소창과 웹 응답 캡처
- [x] 8081번 포트를 이용한 바인드 마운트 실행
- [x] 호스트 파일 변경 전후 비교
- [x] Docker 볼륨 생성 및 컨테이너 연결
- [x] 컨테이너 삭제 후 볼륨 데이터 영속성 확인
- [x] Git 사용자 정보 및 기본 브랜치 설정
- [x] 로컬 Git 저장소 생성 및 커밋
- [x] GitHub 원격 저장소 연결 및 업로드
- [ ] GitHub 저장소 연동 증거 추가

> GitHub 원격 저장소 연결과 프로젝트 파일 업로드를 완료했습니다.

## 15. 최종 검증표

| 검증 항목 | 검증 명령어 또는 방법 | 결과 | 증거 |
|---|---|---|---|
| 운영체제 및 버전 | `Get-CimInstance Win32_OperatingSystem` | 성공 | [실행 환경](./images/01-environment.png) |
| Docker 버전 | `docker --version` | 29.6.2 | [실행 환경](./images/01-environment.png) |
| Git 버전 | `git --version` | 2.55.0.windows.3 | [실행 환경](./images/01-environment.png) |
| 터미널 기본 조작 | `pwd`, `ls -la`, `touch`, `cat`, `cp`, `mv`, `rm` | 성공 | [터미널 기본 조작](./images/02-terminal-basic.png) |
| 파일 및 디렉터리 권한 | `chmod`, `ls -ld` | 성공 | [권한 변경 전후](./images/05-permission-before-after.png) |
| Hello World 실행 | `docker run --name hello-test hello-world` | 성공 | [Hello World](./images/04-hello-world.png) |
| 이미지 및 컨테이너 목록 | `docker images`, `docker ps`, `docker ps -a` | 성공 | [Docker 목록](./images/03-docker-list.png) |
| Docker 이미지 빌드 | `docker build -t developer-web:1.0 .` | 성공 | [이미지 빌드](./images/07-docker-build.png) |
| 포트 매핑 | `docker run -p 8080:80 ...` | 성공 | [컨테이너 실행](./images/08-docker-run.png) |
| 터미널 웹 응답 | `curl.exe http://localhost:8080` | 성공 | [컨테이너 실행](./images/08-docker-run.png) |
| 브라우저 접속 | `http://localhost:8080` | 성공 | [브라우저 접속](./images/06-web-browser.png) |
| 로그 확인 | `docker logs --tail 20 developer-web` | 성공 | [로그 및 리소스](./images/09-docker-operations.png) |
| 리소스 확인 | `docker stats --no-stream developer-web` | 성공 | [로그 및 리소스](./images/09-docker-operations.png) |
| 바인드 마운트 | `-v "${PWD}/site:/usr/share/nginx/html:ro"` | 성공 | [변경 전후](./images/10-bind-mount.png) |
| 볼륨 영속성 | `developer-data:/data` | 성공 | [볼륨 영속성](./images/11-volume-persistence.png) |
| 컨테이너 중지·재실행 | `docker stop`, `docker start` | 성공 | [중지 및 재실행](./images/13-docker-stop-start.png) |
| Git 설정 및 커밋 | `git config`, `git log`, `git status` | 성공 | [로컬 Git](./images/12-git-local.png) |
| | GitHub 원격 저장소 | `git remote -v`, `git push` | 성공 | [Push 결과](./images/14-github-push.png) / [저장소 화면](./images/15-github-repository.png) |

## 16. 프로젝트 구조

```text
developer-workspace/
├─ README.md
├─ Dockerfile
├─ site/
│  └─ index.html
└─ images/
   ├─ 01-environment.png
   ├─ 02-terminal-basic.png
   ├─ 03-docker-list.png
   ├─ 04-hello-world.png
   ├─ 05-permission-before-after.png
   ├─ 06-web-browser.png
   ├─ 07-docker-build.png
   ├─ 08-docker-run.png
   ├─ 09-docker-operations.png
   ├─ 10-bind-mount.png
   ├─ 11-volume-persistence.png
   ├─ 12-git-local.png
   ├─ 13-docker-stop-start.png
   ├─ 14-github-push.png
   └─ 15-github-repository.png
```

- `README.md`: 전체 실습 과정과 실행 결과를 기록한 기술 문서
- `Dockerfile`: Nginx 기반 사용자 정의 이미지 설정
- `site/index.html`: Nginx가 제공하는 웹페이지
- `images`: 명령어와 실행 결과 증거 이미지

## 17. 프로젝트 실행 방법

### 사전 준비

다음 프로그램이 설치되어 있어야 합니다.

- Git
- Docker Desktop
- 웹 브라우저
- PowerShell 또는 기타 터미널

Docker 명령어를 실행하기 전에 Docker Desktop이 실행 중이어야 합니다.

### 저장소 내려받기

GitHub 업로드가 완료된 후 다음 명령어로 저장소를 내려받을 수 있습니다.

```powershell
git clone https://github.com/potago1414-a11y/ai-codyssey.git
cd ai-codyssey
```

### Docker 이미지 빌드

```powershell
docker build -t developer-web:1.0 .
```

### 웹 서버 컨테이너 실행

```powershell
docker run -d --name developer-web -p 8080:80 developer-web:1.0
```

### 실행 상태 확인

```powershell
docker ps
```

결과에서 `developer-web`의 상태가 `Up`이고 포트가 `8080->80`으로 표시되는지 확인합니다.

### 웹 서버 응답 확인

```powershell
curl.exe http://localhost:8080
```

브라우저에서는 다음 주소로 접속합니다.

```text
http://localhost:8080
```

### 로그 및 리소스 확인

```powershell
docker logs developer-web
docker stats --no-stream developer-web
```

### 컨테이너 중지 및 재실행

```powershell
docker stop developer-web
docker start developer-web
```

### 실습 종료 후 컨테이너 삭제

```powershell
docker rm -f developer-web
```

같은 이름의 컨테이너가 이미 존재한다는 오류가 발생하면 기존 컨테이너를 삭제한 후 다시 실행합니다.

```powershell
docker rm -f developer-web
docker run -d --name developer-web -p 8080:80 developer-web:1.0
```

## 18. 보안 및 개인정보 보호

README, 터미널 로그 및 스크린샷에 다음 정보가 포함되지 않도록 확인했습니다.

- GitHub 비밀번호
- GitHub 액세스 토큰
- SSH 개인 키
- 인증 코드
- 실제 Git 사용자 이메일
- 불필요한 사용자 경로

Git 사용자 이름과 이메일은 실행 증거에서 다음처럼 가렸습니다.

```text
user.name=[configured]
user.email=[masked]
```

비밀번호나 토큰이 실수로 GitHub에 업로드된 경우 파일만 삭제하는 것으로 끝내지 않고 해당 비밀번호나 토큰을 즉시 폐기하고 새로 발급해야 합니다.

## 19. GitHub 원격 저장소 연동

### 저장소 주소

- [GitHub Repository](https://github.com/potago1414-a11y/ai-codyssey)

### 원격 저장소 연결

다음 명령어로 로컬 Git 저장소와 GitHub 저장소를 연결했습니다.

```powershell
git remote add origin https://github.com/potago1414-a11y/ai-codyssey.git
git remote -v
```

```text
origin  https://github.com/potago1414-a11y/ai-codyssey.git (fetch)
origin  https://github.com/potago1414-a11y/ai-codyssey.git (push)
```

### 기존 원격 이력 확인 및 백업

기존 GitHub 저장소에 커밋 이력이 남아 있어 원격 브랜치를 먼저 가져왔습니다.

```powershell
git fetch origin
```

기존 `main`과 `master` 이력을 로컬 백업 브랜치로 보관했습니다.

```powershell
git branch backup-old-main origin/main
git branch backup-old-master origin/master
```

백업 브랜치는 현재 컴퓨터에만 보관하고 GitHub에는 새로 업로드하지 않았습니다.

### 프로젝트 업로드

기존 원격 `main`을 현재 과제 파일로 안전하게 교체하기 위해 다음 명령어를 사용했습니다.

```powershell
git push -u origin main --force-with-lease
```

주요 실행 결과:

```text
To https://github.com/potago1414-a11y/ai-codyssey.git
+ 9504393...286392e main -> main (forced update)
branch 'main' set up to track 'origin/main'.
```

`--force-with-lease`는 마지막으로 확인한 원격 상태가 변경되지 않았을 때만 원격 브랜치를 교체하므로 일반 `--force`보다 안전합니다.

### GitHub 업로드 확인

GitHub 저장소에서 다음 파일과 폴더가 표시되는 것을 확인했습니다.

```text
images/
site/
Dockerfile
README.md
```

또한 기본 브랜치가 `main`이고 최신 커밋이 `286392e`인 것을 확인했습니다.

### GitHub 연동 증거

#### 터미널 Push 결과

![GitHub Push 성공 결과](./images/14-github-push.png)

#### GitHub 저장소 화면

![GitHub 저장소 및 README](./images/15-github-repository.png)