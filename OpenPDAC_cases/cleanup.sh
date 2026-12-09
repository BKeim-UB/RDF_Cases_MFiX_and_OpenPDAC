#!/bin/bash

echo "========================================="
echo " Scanning for MFiX and OpenPDAC cases... "
echo "========================================="

# 1. Clean MFiX Cases
# Finds any directory containing a .mfx file
find . -type f -name "*.mfx" | while read -r mfx_file; do
    case_dir=$(dirname "$mfx_file")
    echo "[MFiX] Cleaning: $case_dir"
    
    cd "$case_dir" || continue
    
    # Remove MFiX output and log files
    rm -f *.RES *.OUT *.LOG *.TXT *.vtk *.vtu VTU_FRAME_INDEX.TXT
    rm -f *.SP* slurm* log* *.foamRun
    
    cd - > /dev/null
done

# 2. Clean OpenPDAC Cases
# Finds any directory containing system/controlDict
find . -type f -name "controlDict" -path "*/system/controlDict" | while read -r dict_file; do
    # Get the base case directory (two levels up from controlDict)
    case_dir=$(dirname $(dirname "$dict_file"))
    echo "[OpenPDAC] Cleaning: $case_dir"
    
    cd "$case_dir" || continue
    
    # Remove standard OpenFOAM generated directories and files
    rm -rf processor* postProcessing dynamicCode
    rm -f *.log log.* log2.* *.foam *.OpenFOAM Allrun2 Allclean Alltest *~
    
    # Loop through all items to find and delete time directories
    for d in *; do
        if [ -d "$d" ]; then
            # Regex to check if the folder name is a number (integers, decimals, scientific notation)
            if [[ "$d" =~ ^[+-]?[0-9]*\.?[0-9]+([eE][+-]?[0-9]+)?$ ]]; then
                # Protect the '0' folder and '0.orig' folder
                if [ "$d" != "0" ] && [ "$d" != "0.orig" ]; then
                    rm -rf "$d"
                fi
            fi
        fi
    done
    
    cd - > /dev/null
done

echo "========================================="
echo " Cleanup complete! "
echo "========================================="
