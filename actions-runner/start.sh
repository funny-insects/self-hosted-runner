#!/bin/bash
GITHUB_URL=${GITHUB_URL}
RUNNER_TOKEN=${RUNNER_TOKEN}

/home/GHA/actions-runner/config.sh --url ${GITHUB_URL} --token ${RUNNER_TOKEN}
/home/GHA/actions-runner/run.sh
