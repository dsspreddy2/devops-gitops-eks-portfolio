# Build stage
FROM golang:1.22-alpine AS builder

WORKDIR /app
COPY app/go.mod ./go.mod
COPY app/main.go ./main.go

RUN go mod download
RUN CGO_ENABLED=0 GOOS=linux go build -o server main.go

# Runtime stage
FROM alpine:3.20

WORKDIR /app
COPY --from=builder /app/server .

EXPOSE 8080

CMD ["./server"]
