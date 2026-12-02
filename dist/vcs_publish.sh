#!/bin/bash

HEPTAPOD=ssh://hg@heptapod.host/cgtk/easycolour

hg push $HEPTAPOD
# Only fail on error, not on "no changes to push"
if [ $? -gt 1 ]
then
	exit 255
fi
