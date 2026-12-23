# Cała Kreda w jednym obrazie: strona z client/, program z server/ i nic więcej, nawet powłoki.
FROM node:24-alpine AS strona
WORKDIR /kod
COPY client/package.json client/package-lock.json ./
RUN npm ci
COPY client ./
RUN npm run build

FROM golang:1.27-alpine AS program
# SQLite jest napisany w C.
RUN apk add --no-cache gcc musl-dev
WORKDIR /kod
COPY server/go.mod server/go.sum ./
RUN go mod download
COPY server ./
RUN sh buduj.sh /kreda

# Wariant nonroot działa jako użytkownik bez uprawnień administratora.
FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=program /kreda /kreda
COPY --from=strona /kod/dist /strona
ENV KREDA_STRONA=/strona
ENTRYPOINT ["/kreda"]
