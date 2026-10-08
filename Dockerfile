FROM golang:1.27

WORKDIR /app

# Cache module dependencies
COPY go.mod go.sum* ./
RUN go mod download

# Copy source code
COPY . .

EXPOSE 8080

CMD ["go", "run", "main.go"]