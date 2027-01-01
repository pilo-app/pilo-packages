#!/bin/sh
# Copies the file with the AWS command line, run in a container so that the Host needs Docker only.
set -eu
: "${PILO_INPUT_FILE:?the file is required}" "${PILO_INPUT_BUCKET:?the bucket is required}" "${PILO_INPUT_KEY:?the object name is required}"
: "${access_key:?the access key is required}" "${secret_key:?the secret key is required}"
export AWS_ACCESS_KEY_ID="$access_key" AWS_SECRET_ACCESS_KEY="$secret_key" AWS_DEFAULT_REGION="${PILO_INPUT_REGION:-us-east-1}"
endpoint=""
if [ -n "${PILO_INPUT_ENDPOINT:-}" ]; then endpoint="--endpoint-url=$PILO_INPUT_ENDPOINT"; fi
uri="s3://$PILO_INPUT_BUCKET/$PILO_INPUT_KEY"
# The keys go in by name, so they are in no process list; the file goes in on stdin, so no folder is shared.
docker run --rm -i -e AWS_ACCESS_KEY_ID -e AWS_SECRET_ACCESS_KEY -e AWS_DEFAULT_REGION \
  amazon/aws-cli:2.44.11@sha256:6162148aefc9176c2c8612bd0f6380fbf2ca50b8fe8d0c787a3ff63be155e83a \
  $endpoint s3 cp - "$uri" < "$PILO_INPUT_FILE"
echo "uri=$uri" >> "$PILO_OUTPUT"
