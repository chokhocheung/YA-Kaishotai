#!/bin/bash

_7Z_URL=https://www.7-zip.org/download.html
FONTSUBSET_URL="https://github.com/821869798/fontsubset"
FONTMERGE_URL="https://github.com/nowar-fonts/Warcraft-Font-Merger"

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

  _7Z_ARCH='https://github\.com/.+/7zr.exe'
  _7Z_EXE=7zr.exe
  
  FONTSUBSET_ARCH=fontsubset-console-windows-x64.zip
  FONTSUBSET_EXE=fontsubset-console.exe
  
  FONTMERGE_ARCH_DOWNLOAD='WarFontMerger-XS-${FONTMERGE_TAG}-windows-x64.7z'
  FONTMERGE_ARCH=WarFontMerger-XS-windows-x64.7z
  FONTMERGE_EXE=merge-otd.exe
else
  TOOLS_DIR=Tools-Lnx64

  _7Z_ARCH='https://github\.com/.+linux-x64.tar.xz'
  _7Z_EXE=7zs
  FONTSUBSET_ARCH=fontsubset-console-linux-x64.tar.gz
  FONTSUBSET_EXE=fontsubset-console.exe
  
  FONTMERGE_ARCH_DOWNLOAD='WarFontMerger-XS-${FONTMERGE_TAG}-linux-amd64.tar.xz'
  FONTMERGE_ARCH='WarFontMerger-XS-linux-amd64.tar.xz'
  FONTMERGE_EXE=merge-otd
fi

ROOT=$(dirname $0)

cd ${ROOT}
mkdir -p ${TOOLS_DIR}

########
# 7zip #
########

if [ ! -f "${TOOLS_DIR}/7z/${_7Z_EXE}" ]; then
  if [ -n "${WSL}" ]; then
    mkdir -p ${TOOLS_DIR}/7z

    _7Z_URL=$(curl -L "${_7Z_URL}" 2> /dev/null |
              grep -Po "${_7Z_ARCH}" | head -n1)
  
	_7Z_TAR=${TOOLS_DIR}/$(basename "${_7Z_URL}")
  
    echo "[INFO] Downloading 7zip."
    curl -L -o "${TOOLS_DIR}/7z/${_7Z_EXE}" "${_7Z_URL}"    
  elif [ ! -f "${_7Z_TAR}" ]; then
    _7Z_TAR=$(ls -1 ${TOOLS_DIR}/7z*-linux-x64.tar.xz | head -n1)
  
    _7Z_URL=$(curl -L "${_7Z_URL}" 2> /dev/null |
              grep -Po "${_7Z_ARCH}" | head -n1)
  
	_7Z_TAR=${TOOLS_DIR}/$(basename "${_7Z_URL}")

    echo "[INFO] Downloading 7zip."
    curl -L -o "${TOOLS_DIR}" "${_7Z_URL}"
	
    if [ -z "${WSL}" ]; then
      echo "[INFO] Extracting 7Zip."
      mkdir -p ${TOOLS_DIR}/7z
      tar -xf ${_7Z_TAR} -C ${TOOLS_DIR}/7z
    fi
  fi
fi

##############
# fontsubset #
##############

if [ ! -f "${TOOLS_DIR}/fontsubset-console/${FONTSUBSET_EXE}" ]; then
  if [ ! -f "${TOOLS_DIR}/${FONTSUBSET_ARCH}" ]; then
    FONTSUBSET_TAG=$(curl -s -o /dev/null -w '%{redirect_url}\n' "${FONTSUBSET_URL}/releases/latest" | cut -d/ -f8)
  
    FONTSUBSET_URL="${FONTSUBSET_URL}/releases/download/${FONTSUBSET_TAG}/${FONTSUBSET_ARCH}"
	
	echo "[INFO] Downloading fontsubset."
    curl -L -o ${TOOLS_DIR}/${FONTSUBSET_ARCH} "${FONTSUBSET_URL}"
  fi
  
  echo "[INFO] Extracting fontsubset."
  if [ -n "${WSL}" ]; then
    mkdir -p ${TOOLS_DIR}/fontsubset-console
    /mnt/c/Windows/System32/tar.exe -xf "$(wslpath ${TOOLS_DIR}/${FONTSUBSET_ARCH})" -C "$(wslpath ${TOOLS_DIR}/fontsubset-console)"
  else
    tar -xf ${TOOLS_DIR}/${FONTSUBSET_ARCH} -C ${TOOLS_DIR}
  fi
fi

if [ ! -f "${TOOLS_DIR}/fontmerge/${FONTMERGE_EXE}" ]; then
  if [ ! -f "${TOOLS_DIR}/${FONTMERGE_ARCH}" ]; then
    FONTMERGE_TAG=$(curl -s -o /dev/null -w '%{redirect_url}\n' ${FONTMERGE_URL}/releases/latest | cut -d/ -f8 | tr -d 'v')
  
    FONTMERGE_URL="https://github.com/nowar-fonts/Warcraft-Font-Merger/releases/download/v${FONTMERGE_TAG}/${FONTMERGE_ARCH_DOWNLOAD}"
	FONTMERGE_URL=$(eval echo "${FONTMERGE_URL}")
	
	echo "[INFO] Downloading fontmerge."
    curl -L -o ${TOOLS_DIR}/${FONTMERGE_ARCH} ${FONTMERGE_URL}
	exit
  fi
  
  echo "[INFO] Extracting fontmerge."
  
  rm -rf ${TOOLS_DIR}/字体合并补全工具*
  
  if [ -n "${WSL}" ]; then
    ${TOOLS_DIR}/7z/${_7Z_EXE} x $(wslpath ${TOOLS_DIR}/${FONTMERGE_ARCH}) -o$(wslpath ${TOOLS_DIR})
  else  
    tar -xf ${TOOLS_DIR}/WarFontMerger-XS-linux-amd-64.tar.gz -C ${TOOLS_DIR}
  fi

  rm -rf ${TOOLS_DIR}/fontmerge
  
  mv $(ls -1d ${TOOLS_DIR}/字体合并补全工具* | head -n1) ${TOOLS_DIR}/fontmerge
fi
