# Edge 40 proprietary camera blobs

This directory contains the stock Motorola Edge 40 (`lyriq`, XT2303-2 RETBR Android 15) camera APKs, framework jars, and Image Tuning JNI library used by this integration. The binaries are stored with Git LFS in this private development repository.

These files remain proprietary Motorola software. Private hosting limits repository access to authorized collaborators; it does not grant rights to redistribute the binaries. Do not make this repository public, mirror these files, or redistribute them.

The source-to-destination paths are listed in `../proprietary-files.txt`. `SHA256SUMS` records the verified reference hashes. To refresh the blobs from a compatible source device, run `../extract-files.sh`; then review the changes and hashes before committing.
