FROM golang:1.18 AS builder

WORKDIR /app

COPY src/ .

RUN go build -o microservice-2

FROM gcr.io/distroless/base

COPY --from=builder /app/microservice-2 /microservice-2

ENTRYPOINT ["/microservice-2"]