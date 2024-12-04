#!/bin/bash

# Exit if any of the intermediate steps fail
set -e

check_return() {
    retval=$?
    if [ $retval -ne 0 ]; then
        echo "Error: $retval"
        exit $retval
    fi
}

# Configure gcloud
bitbucket_secrets() {
    mkdir -p "/var/secrets/gcloud"
    mkdir -p "/var/secrets/paragon/"
    mkdir -p "/var/secrets/paragon/development"
    mkdir -p "/var/secrets/paragon/production"
    mkdir -p "/var/secrets/paragon/mainline"
    mkdir -p "/var/secrets/paragon/sandbox"

    # gcloud credentials
    echo "${GCLOUD_API_KEYFILE}" |
        base64 --decode > "/var/secrets/gcloud/credentials.json"

    # paragon credentials
    echo "${PARAGON_DEVELOPMENT_SIGNING_KEY}" |
        base64 --decode > "/var/secrets/paragon/development/signing-key"
    echo "${PARAGON_MAINLINE_SIGNING_KEY}" |
        base64 --decode > "/var/secrets/paragon/mainline/signing-key"
    echo "${PARAGON_PRODUCTION_SIGNING_KEY}" |
        base64 --decode > "/var/secrets/paragon/production/signing-key"
    echo "${PARAGON_SANDBOX_SIGNING_KEY}" |
        base64 --decode > "/var/secrets/paragon/sandbox/signing-key"

    export GOOGLE_APPLICATION_CREDENTIALS="/var/secrets/gcloud/credentials.json"
    export PARAGON_SIGNING_KEY_PATH="/var/secrets/paragon/${PARAGON_PROJECT}/signing-key"

    # list secrets
    ls -R /var/secrets
}

# gcloud Variables / Login
export CLOUDSDK_CORE_DISABLE_PROMPTS=1
export GOOGLE_CLOUD_PROJECT="${GCLOUD_PROJECT:-operations-214718}"
export GOOGLE_DOCKER_REGISTRY="us-docker.pkg.dev"

gcloud config set project "${GOOGLE_CLOUD_PROJECT}"
gcloud auth activate-service-account --key-file="${GOOGLE_APPLICATION_CREDENTIALS}"
gcloud auth configure-docker "${GOOGLE_DOCKER_REGISTRY}"
gcloud auth print-access-token

# Docker Variables
export DOCKER_BUILDKIT=0
export DOCKER_REGISTRY_HOST="${GOOGLE_DOCKER_REGISTRY}"
export DOCKER_REGISTRY_PORT=5443

export check_return

if [ $CI ]; then
    export PATH="/usr/bin:$PATH"
    export DOCKER_REGISTRY="${DOCKER_REGISTRY_HOST}"
    export DOCKER_REPOSITORY="${DOCKER_REGISTRY}/${GOOGLE_CLOUD_PROJECT}/pryon/${BITBUCKET_REPO_SLUG}"
    export DOCKER_IMAGE="${DOCKER_REPOSITORY}:pipeline-${BITBUCKET_BUILD_NUMBER}"

    bitbucket_secrets
fi