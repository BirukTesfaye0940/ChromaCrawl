#!/bin/bash
# Script to install onnxruntime on Mac

echo "Detecting Mac architecture..."
ARCH=$(uname -m)

if [ "$ARCH" = "arm64" ]; then
    echo "Detected Apple Silicon (M1/M2/M3). Installing onnxruntime-silicon..."
    pip install onnxruntime-silicon>=1.17.0
else
    echo "Detected Intel Mac. Installing onnxruntime..."
    pip install onnxruntime>=1.17.0
fi

if [ $? -eq 0 ]; then
    echo "✓ onnxruntime installed successfully!"
else
    echo "✗ Installation failed. Trying alternative method..."
    echo "Attempting to install from conda-forge (if conda is available)..."
    if command -v conda &> /dev/null; then
        conda install -y onnxruntime -c conda-forge
    else
        echo "Conda not found. Please install onnxruntime manually:"
        echo "  pip install onnxruntime>=1.17.0"
        echo "Or install conda and run: conda install onnxruntime -c conda-forge"
    fi
fi

