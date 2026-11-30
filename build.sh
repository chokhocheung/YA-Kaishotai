#!/bin/bash

ROOT=$(dirname $0)
SRC_FONT_DIR=${ROOT}/Source-Fonts

YA_NAME=YAKaishotai-Regular

FONT_BR=BRWakaisho-Regular.ttf
FONT_JS=JyunsaiKaai-Regular.ttf
FONT_WK=LXGWWenKai-Regular.ttf
FONT_KR=LXGWWenKaiKR-Regular.ttf
FONT_TC=LXGWWenKaiTC-Regular.ttf
FONT_MS=MoonStarsKai-Regular.ttf
FONT_YS=YshiPenShutiTC-Regular.ttf

FONT_YA_HEADER=YAKaishotai-Regular-Header.ttf

WSL="$(uname -a | grep -o WSL)"

if [ -n "${WSL}" ]; then
  _EXE=.exe
  TOOLS_DIR=Tools-Win64
else
  TOOLS_DIR=Tools-Lnx64
fi

ROOT_fontsubset=${TOOLS_DIR}/fontsubset-console
ROOT_fontmerge=${TOOLS_DIR}/fontmerge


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

cd ${ROOT}

###################
## if false; then #
###################

rm -rf work
mkdir -p work

ls -1 Lists/*-*-*.txt | cut -d/ -f2- | grep -P '^\d' | 
while read CHAR_LIST; do
  SRC_FONT=$(echo "${CHAR_LIST}" | cut -d- -f2)
  INPUT_FONT=$(eval echo "\${FONT_${SRC_FONT}}")
  OUTPUT_NAME=$(echo "${CHAR_LIST}" | cut -d. -f1)
  
  rm -rf work/${OUTPUT_NAME}
  mkdir -p work/${OUTPUT_NAME}
  cp -p Lists/${CHAR_LIST} work/${OUTPUT_NAME}
  
  # ----- Subset -----
  ${ROOT_fontsubset}/fontsubset-console${_EXE} \
    --charsfile $(wslpath "work/${OUTPUT_NAME}") \
	$(wslpath "Source-Fonts/${INPUT_FONT}") \
	$(wslpath "work/${OUTPUT_NAME}.ttf") < /dev/null
	
  ${ROOT_fontmerge}/otfccdump${_EXE} \
    -o $(wslpath "work/${OUTPUT_NAME}.otd") \
    $(wslpath "work/${OUTPUT_NAME}.ttf") < /dev/null
done

${ROOT_fontmerge}/otfccdump${_EXE} \
  -o $(wslpath "work/B1_${FONT_YS}.otd") \
  $(wslpath "Source-Fonts/${FONT_YS}")

${ROOT_fontmerge}/otfccdump${_EXE} \
  -o $(wslpath "work/B2_${FONT_TC}.otd") \
  $(wslpath "Source-Fonts/${FONT_TC}")
  
${ROOT_fontmerge}/otfccdump${_EXE} \
  -o $(wslpath "work/B3_${FONT_WK}.otd") \
  $(wslpath "Source-Fonts/${FONT_WK}")

ls -1 work/*.otd

######
# fi #
######

${ROOT_fontmerge}/otfccdump${_EXE} \
  -o $(wslpath "work/${YA_NAME}.otd") \
  $(wslpath "Header/${FONT_YA_HEADER}")

${ROOT_fontmerge}/merge-otd${_EXE} \
  -n "壹楷書體;Regular;Normal;Upright" \
  $(wslpath "work/${YA_NAME}.otd") \
  $(ls -1 work/*.otd | while read OTD; do wslpath ${OTD}; done)
  
${ROOT_fontmerge}/otfccbuild${_EXE} -q -O1 \
  --merge-features --merge-lookups \
  -o $(wslpath "${YA_NAME}.ttf") \
  $(wslpath "work/${YA_NAME}.otd")