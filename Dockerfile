FROM ghcr.io/home-assistant/base:latest

WORKDIR /app

RUN apk add --no-cache python3 py3-pip py3-paho-mqtt py3-pyserial

COPY inverter_bridge.py /app/inverter_bridge.py
COPY run.sh /app/run.sh
RUN chmod a+x /app/run.sh

CMD ["/app/run.sh"]
