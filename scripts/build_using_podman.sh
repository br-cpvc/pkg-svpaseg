#!/usr/bin/env bash
set -ex
script_dir=$(dirname "$0")
cd ${script_dir}/..

container_img_name=build-env_`basename $(git remote show -n origin | grep Fetch | cut -d: -f2-) .git`
echo "building container image: ${container_img_name}"
podman build -t ${container_img_name} scripts/docker_build_environment
podman run --rm -h ${HOSTNAME}-podman -v $(pwd):/builddir ${container_img_name} /builddir/scripts/builddeb.sh $@
