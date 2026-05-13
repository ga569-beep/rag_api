FROM python:3.12-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV VIRTUAL_ENV=/opt/venv
ENV PATH="/opt/venv/bin:/opt/homebrew/opt/postgresql@16/bin:/Users/gustavoarreaza/.sdkman/candidates/java/current/bin:/Users/gustavoarreaza/.sdkman/candidates/gradle/current/bin:/Users/gustavoarreaza/.local/bin:/opt/homebrew/bin:/opt/homebrew/sbin:/usr/local/bin:/System/Cryptexes/App/usr/bin:/usr/bin:/bin:/usr/sbin:/sbin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/local/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/appleinternal/bin:/opt/pmk/env/global/bin:/Applications/VMware Fusion.app/Contents/Public:/Users/gustavoarreaza/.local/bin:/Users/gustavoarreaza/Library/Android/sdk/emulator:/Users/gustavoarreaza/Library/Android/sdk/platform-tools:/Users/gustavoarreaza/go/bin:/opt/metasploit-framework/bin"

RUN apt-get update && apt-get install -y --no-install-recommends     git build-essential gcc g++ curl &&     rm -rf /var/lib/apt/lists/*

WORKDIR /repo

RUN git clone https://github.com/ga569-beep/rag_api.git /repo && \
    cd /repo && \
    git checkout 6233a4d991c051033ada4ce35b43023591c5e08b && \
    rm -rf .git

RUN python -m venv "/opt/venv" &&     pip install --upgrade --no-cache-dir pip setuptools wheel &&     pip install --no-cache-dir -r requirements.txt
