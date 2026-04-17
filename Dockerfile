FROM tiangolo/nginx-rtmp

RUN mkdir -p /tmp/hls /var/recordings /var/www &&     chmod -R 777 /tmp/hls /var/recordings /var/www

COPY nginx.conf /etc/nginx/nginx.conf
COPY default.conf /etc/nginx/conf.d/default.conf
COPY start.sh /start.sh
RUN chmod +x /start.sh

ENV RTMP_PORT=1935
ENV HTTP_PORT=8080
ENV STREAM_APP=live
ENV STREAM_KEY=mystream

CMD ["/start.sh"]
