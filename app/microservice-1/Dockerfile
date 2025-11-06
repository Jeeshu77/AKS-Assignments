FROM golang:1.18 AS builder

WORKDIR /app

COPY src/ .

RUN go build -o microservice-1

FROM alpine:latest

WORKDIR /root/

COPY --from=builder /app/microservice-1 .

CMD ["./microservice-1"]