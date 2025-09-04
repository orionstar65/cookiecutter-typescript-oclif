
ARG GCLOUD_PROJECT="operations-214718"
ARG NODE_VERSION="22"

FROM us-docker.pkg.dev/${GCLOUD_PROJECT}/chainguarddirect/pryoninc.com/node:${NODE_VERSION} AS node

ARG NPM_TOKEN
ARG NPM_REGISTRY="us-central1-npm.pkg.dev/operations-214718/pryon-ui-library"
ARG NODE_ENV="mainline"
ARG PRYON_SECRETS="/var/secrets"

ENV NODE_ENV=$NODE_ENV
ENV PRYON_SECRETS=$PRYON_SECRETS

# Construct the filesystem
WORKDIR /app
COPY . .

# Install from package.json
USER root

RUN echo "//${NPM_REGISTRY}/:_authToken=${NPM_TOKEN}" >> .npmrc
RUN npm install
RUN npm run build
RUN rm -f .npmrc

# Run node server
USER node
ENTRYPOINT [ "node", "./bin/run.js" ]
CMD [ "help" ]
