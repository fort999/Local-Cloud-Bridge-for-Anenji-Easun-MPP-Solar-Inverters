FROM ghcr.io/home-assistant/base:latest

WORKDIR /app

ENV HTTP_PROXY="http://192.168.1.4:7890" \
    HTTPS_PROXY="http://192.168.1.4:7890" \
    http_proxy="http://192.168.1.4:7890" \
    https_proxy="http://192.168.1.4:7890"

RUN apk add --no-cache python3 py3-pip py3-pyserial \
    && python3 -m pip install --no-cache-dir --break-system-packages "paho-mqtt>=2.0.0"

ENV HTTP_PROXY="" \
    HTTPS_PROXY="" \
    http_proxy="" \
    https_proxy=""

COPY inverter_bridge.py /app/inverter_bridge.py
COPY smartess_house.jpg /app/smartess_house.jpg
COPY run.sh /app/run.sh
RUN chmod a+x /app/run.sh

CMD ["/app/run.sh"]
