ARG GCLOUD_PROJECT="operations-214718"
ARG NODE_VERSION="22"

FROM us-docker.pkg.dev/${GCLOUD_PROJECT}/chainguardremote/pryon/node:${NODE_VERSION} AS node

# Construct the filesystem
WORKDIR /app
COPY . .

# Install from package.json
USER root
RUN npm install
RUN npm run build

# Run node server
USER node
ENTRYPOINT [ "node", "./bin/run.js" ]
CMD [ "help" ]
