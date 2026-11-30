FROM nginx:1.29-alpine

# Replace the default Nginx site configuration.
RUN rm -f /etc/nginx/conf.d/default.conf

COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY index.html travis_county.js travis_data.csv /usr/share/nginx/html/
COPY docker/config.js.template /opt/app-templates/config.js.template
COPY docker/entrypoint.sh /usr/local/bin/county-map-entrypoint

RUN chmod +x /usr/local/bin/county-map-entrypoint

EXPOSE 80

ENTRYPOINT ["/usr/local/bin/county-map-entrypoint"]
