FROM node:24-alpine@sha256:c20202e30389495313c0525dea9595a486ff2b09dda6bdf40bf95706e2498a54 AS builder
WORKDIR /whitepaper
COPY . /whitepaper
RUN npm install --force
RUN npm run build

FROM public.ecr.aws/nginx/nginx-unprivileged:1.31.11-alpine-slim@sha256:bbe2a77dfa00129a3a321f4589d1c2c21d5ffb4be1d7912cca6a596e9357c957
RUN echo 'absolute_redirect off;' > /etc/nginx/conf.d/absolute-redirect.conf
COPY --from=builder /whitepaper/build /usr/share/nginx/html
EXPOSE 8080
