FROM ghcr.io/home-assistant/base:latest

WORKDIR /app

RUN apk add --no-cache python3 py3-pip py3-pyserial \
    && python3 -m pip install --no-cache-dir --break-system-packages "paho-mqtt>=2.0.0"

COPY inverter_bridge.py /app/inverter_bridge.py
COPY run.sh /app/run.sh
RUN chmod a+x /app/run.sh

CMD ["/app/run.sh"]
