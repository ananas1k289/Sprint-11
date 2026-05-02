# Stage 1: build
FROM golang:1.22 AS builder
 
WORKDIR /app
 
COPY go.mod go.sum ./
RUN go mod download
 
COPY . .
 
RUN CGO_ENABLED=0 GOOS=linux go build -o tracker .
 
# Stage 2: run
FROM debian:bookworm-slim
 
WORKDIR /app
 
COPY --from=builder /app/tracker .
COPY tracker.db .
 
CMD ["./tracker"]
 