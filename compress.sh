#!/bin/bash

# This script takes a file and a compression type as input.
# The compression type must be GZIP, XZ, BZIP2, ZIP, or TAR.
# It computes an MD5 hash of the file, then compresses the file using the requested
# compression type.

FILE=$1
COMPRESSION=$2
ARCHIVE=$FILE.tar
ZIP=$FILE.zip
HASH=$FILE.md5

if [[ -z "$FILE" || -z "$COMPRESSION" ]]; then
    echo "ERROR: usage: $0 FILE GZIP|XZ|BZIP2|ZIP|TAR"
    exit 1
fi

if [[ ! -f $FILE ]]; then
    echo "ERROR: file does not exist: $FILE"
    exit 1
fi

if ! md5sum -- "$FILE" > "$HASH"; then
    echo "ERROR: could not write MD5 hash: $HASH"
    exit 1
fi

if [[ "$COMPRESSION" == GZIP ]]; then
    gzip -- "$FILE"

elif [[ "$COMPRESSION" == XZ ]]; then
    xz -- "$FILE"

elif [[ "$COMPRESSION" == BZIP2 ]]; then
    bzip2 -- "$FILE"

elif [[ "$COMPRESSION" == ZIP ]]; then
    zip -q "$ZIP" -- "$FILE"

elif [[ "$COMPRESSION" == TAR ]]; then
    tar -czf "$ARCHIVE" -- "$FILE"

else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi