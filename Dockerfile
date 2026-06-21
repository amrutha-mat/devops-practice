FROM tomcat:9.0

# Remove default Tomcat apps (optional cleanup)
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Copy our custom webpage into Tomcat's ROOT folder
COPY webapp /usr/local/tomcat/webapps/ROOT

# Expose Tomcat's default port
EXPOSE 8080

# Start Tomcat when container runs
CMD ["catalina.sh", "run"]
