ARG SELV_V3_UI_VERSION
FROM openlmismz/selv-v3-ui:${SELV_V3_UI_VERSION}

COPY default.conf /etc/nginx/conf.d/default.conf
COPY start.html sw-prefix.js /usr/share/nginx/new-ui-default/

ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["./run.sh"]
