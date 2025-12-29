# Input: CC RUN SUFFIX
PROJ=example
DIST=./dist/
ARTIFACT=${DIST}${CC}-${PROJ}${SUFFIX}

${ARTIFACT}: main.c
	@mkdir -p ${DIST}
	${CC} -o ${ARTIFACT} main.c

run: ${ARTIFACT}
	${RUN} ${ARTIFACT}

.PHONY: run
