FROM ghcr.io/prefix-dev/pixi:0.83.0

WORKDIR /app

COPY pixi.toml pixi.lock ./

RUN pixi install --locked

COPY . .

CMD ["pixi", "run", "reproduce"]
