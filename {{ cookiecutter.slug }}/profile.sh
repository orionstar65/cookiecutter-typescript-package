#!/bin/bash

# Exit if any of the intermediate steps fail
set -e

export PACKAGE_NAME=$(npm run get:name --silent) || ""
export PACKAGE_VERSION=$(npm run get:version --silent) || ""
export PACKAGE_HOME_PAGE=$(npm run get:home --silent) || ""

echo "---"
echo "name: $PACKAGE_NAME"
echo "version: $PACKAGE_VERSION"
echo "homepage: $PACKAGE_HOME_PAGE"
echo "---"

function skip_ci() {
    if [[ $(git log -1 --pretty=%B) =~ (\[skip ci\]) ]]; then
        echo "Skipping CI"
        exit 1
    fi
}

bitbucket_secrets() {
    export SECRETS_PATH="/var/secrets"
    export GOOGLE_APPLICATION_CREDENTIALS="${SECRETS_PATH}/gcloud/credentials.json"

    # gcloud credentials
    mkdir -p $(dirname "${GOOGLE_APPLICATION_CREDENTIALS}")
    echo "${SA_PRYON_HELM2_GCLOUD_API_KEYFILE}" |
        base64 --decode > "${GOOGLE_APPLICATION_CREDENTIALS}"

    # list secrets
    ls -R /var/secrets
}

# gcloud Variables / Login
export CLOUDSDK_ARTIFACTS_REPOSITORY="pryon-ui-library"
export CLOUDSDK_ARTIFACTS_LOCATION="us-central1"
export CLOUDSDK_CORE_DISABLE_PROMPTS=1
export CLOUDSDK_CORE_PROJECT="operations-214718"
export GOOGLE_NPM_REGISTRY="${CLOUDSDK_ARTIFACTS_LOCATION}-npm.pkg.dev"
export NPM_REGISTRY="https://${GOOGLE_NPM_REGISTRY}/${CLOUDSDK_CORE_PROJECT}/${CLOUDSDK_ARTIFACTS_REPOSITORY}/"

# Read more about the variables that are accessible in Bitbucket Pipelines
# during $CI.
#
#   https://support.atlassian.com/bitbucket-cloud/docs/variables-and-secrets/
#
if [ $CI ]; then
    export PATH="/usr/bin:$PATH"
    skip_ci

    bitbucket_secrets
    gcloud auth activate-service-account --key-file="${GOOGLE_APPLICATION_CREDENTIALS}"
    export NPM_TOKEN=$(gcloud auth print-access-token)
fi


