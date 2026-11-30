#!/bin/bash

if [ $# -eq 0 -o $# -gt 1 ] || [ $# -eq 1 -a "$1" != '--download' -a "$1" != '--check-only' ] ; then
  echo "[USAGE] $0 [--download|--check-only]"
  echo
  exit 1
fi

SRC_FONT_LIST="
Steve-Yuu/YshiPen-Shuti/YshiPenShutiTC-Regular.ttf
lxgw/LxgwWenkai/LXGWWenKai-Regular.ttf
lxgw/LxgwWenkaiTC/LXGWWenKaiTC-Regular.ttf
lxgw/LxgwWenkaiKR/LXGWWenKaiKR-Regular.ttf
BridgeRiver/BRWakaishotai/BRWakaisho-Regular.ttf
GuiWonder/MoonStarsKai/MoonStarsKaiTTF.7z/MoonStarsKai-Regular.ttf
ItMarki/jyunsaikaai/JyunsaiKaai-Regular.ttf
"

WSL="$(uname -a | grep -o WSL)"

function wslpath {
  local FILE=$1
  
  if [ -z "${WSL}" ]; then
    echo "${FILE}"
	return
  fi
   
  FILE=$(readlink -m "$FILE")
  
  if [ "${FILE#/mnt}" = "$FILE" ] ; then
      echo File must be stored on Windows file system: $FILE cannot be converted
      exit 2
  fi
  
  FILE=$(echo $FILE | sed 's|^/mnt/\([a-z]\)|\U\1:|')
  
  echo ${FILE//\//\\}
}

if [ -n "${WSL}" ]; then
  TOOLS_DIR=Tools-Win64
  _7Z_EXE=7zr.exe
else
  TOOLS_DIR=Tools-Lnx64
  _7Z_EXE=7zs
fi


ROOT=$(dirname $0)

cd ${ROOT}

mkdir -p work
rm -f work/Source-Font-Versions.txt

echo ${SRC_FONT_LIST} | tr ' ' '\n' |
while read FONT; do
  FONT_PATH=$(echo "${FONT}" | cut -d/ -f1,2)
  FONT_URL="https://github.com/${FONT_PATH}/releases/latest"
  TAG=$(curl -s -o /dev/null -w '%{redirect_url}\n' ${FONT_URL} | cut -d/ -f5,8)
  
  echo ${TAG}
done >> work/Source-Font-Versions.txt

mkdir -p Source-Fonts
if [ ! -f "Source-Fonts/Source-Font-Versions.txt" ]; then
  touch Source-Fonts/Source-Font-Versions.txt
fi

diff Source-Fonts/Source-Font-Versions.txt work/Source-Font-Versions.txt |
  grep '>' | cut -d' ' -f2- > work/Download-Fonts.txt

if [ "$1" == '--check-only' ]; then 
  cat work/Download-Fonts.txt
elif [ "$1" == '--download' ]; then
  cat work/Download-Fonts.txt |
  while read FONT_VER; do
    FONT_NAME=$(echo "${FONT_VER}" | cut -d/ -f1)
	FONT_TAG=$(echo "${FONT_VER}" | cut -d/ -f2)

    FONT_INFO=$(echo "${SRC_FONT_LIST}" | tr ' ' '\n' | grep "/${FONT_NAME}/")

    FONT_PATH=$(echo "${FONT_INFO}" | cut -d/ -f1,2)
	FONT_FILE=$(echo "${FONT_INFO}" | cut -d/ -f3)
	EXTRACT_FILE=$(echo "${FONT_INFO}" | cut -d/ -f4)

	FONT_URL="https://github.com/${FONT_PATH}/releases/download/${FONT_TAG}/${FONT_FILE}"
	
	echo "[INFO] Downloading ${FONT_FILE}"
	curl -L -o "Source-Fonts/${FONT_FILE}" "${FONT_URL}"

    if [ -n "${EXTRACT_FILE}" ]; then
      echo "[INFO] Extracting ${EXTRACT_FILE} from ${FONT_FILE}"
      ${TOOLS_DIR}/7z/${_7Z_EXE} x $(wslpath Source-Fonts/${FONT_FILE}) ${EXTRACT_FILE} -o$(wslpath "Source-Fonts") -y
    fi

  done
  
  mv work/Source-Font-Versions.txt Source-Fonts/
fi