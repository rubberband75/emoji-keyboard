#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIRECTORY="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
UUID="emoji-keyboard@rubberband75"
SOURCE_DIRECTORY="${SCRIPT_DIRECTORY}/files/${UUID}"
DESTINATION_DIRECTORY="${HOME}/.local/share/cinnamon/applets/${UUID}"

if [[ ! -f "${SOURCE_DIRECTORY}/applet.js" ]]; then
    echo "Could not find the applet source at ${SOURCE_DIRECTORY}" >&2
    exit 1
fi

if [[ "${DESTINATION_DIRECTORY}" != "${HOME}/.local/share/cinnamon/applets/${UUID}" ]]; then
    echo "Refusing to replace an unexpected destination: ${DESTINATION_DIRECTORY}" >&2
    exit 1
fi

rm -rf -- "${DESTINATION_DIRECTORY}"
install -d "${DESTINATION_DIRECTORY}"
cp -a "${SOURCE_DIRECTORY}/." "${DESTINATION_DIRECTORY}/"

echo "Installed ${UUID} in ${DESTINATION_DIRECTORY}"
echo "Open System Settings → Applets and add Emoji Keyboard to a panel."
