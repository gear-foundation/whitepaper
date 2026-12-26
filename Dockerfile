FROM node:24-alpine@sha256:deb5d6677935319519001805859a80efb24b45a7e9e291f574809f3b938eba6f AS builder
WORKDIR /whitepaper
COPY . /whitepaper
RUN npm install --force
RUN npm run build

FROM public.ecr.aws/nginx/nginx-unprivileged:1.31.11-alpine-slim@sha256:41186d0f4620ce732fbd36d2119ddc33df5b8e608cebbda849bf46ffbbfa2eaa
RUN echo 'absolute_redirect off;' > /etc/nginx/conf.d/absolute-redirect.conf
COPY --from=builder /whitepaper/build /usr/share/nginx/html
EXPOSE 8080
