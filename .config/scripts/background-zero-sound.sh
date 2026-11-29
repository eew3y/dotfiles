#!/bin/bash
pgrep -x ffplay > /dev/null || ffplay -f lavfi -i "anullsrc=r=44100:cl=stereo" -nodisp
