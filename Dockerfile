FROM golang:1.21-alpine AS builder
WORKDIR /app
COPY go.mod .
RUN go mod download github.com/lib/pq
COPY main.go .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o app .

FROM alpine:3.19
WORKDIR /app
COPY --from=builder /app/app .
EXPOSE 8080
CMD ["./app"]
