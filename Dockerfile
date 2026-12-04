FROM alpine:3.20
RUN apk add --no-cache curl unzip ca-certificates \
 && curl -sSL -o /tmp/x.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
 && unzip -q /tmp/x.zip xray -d /usr/local/bin \
 && chmod +x /usr/local/bin/xray && rm /tmp/x.zip
COPY config.json /etc/xray.json
CMD ["xray", "run", "-c", "/etc/xray.json"]
