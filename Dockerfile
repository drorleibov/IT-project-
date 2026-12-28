FROM ubuntu:noble

RUN apt-get update && apt-get install -y bash coreutils findutils curl jq ca-certificates && apt-get clean

WORKDIR /app

COPY bin/ /app/bin/
COPY raw/ /app/raw/
COPY normalise.sh analyse.sh /app/

RUN chmod +x /app/bin/*.sh /app/normalise.sh /app/analyse.sh

CMD ["bash", "-c", "./bin/collect.sh && ./normalise.sh && ./analyse.sh && cat data/findings.csv"]
