#!/bin/bash
# Setup script for Smallest AI Transcription Environment

echo "========================================"
echo "Smallest AI Environment Setup"
echo "========================================"
echo ""

# Check for FFmpeg first
if ! command -v ffmpeg &> /dev/null; then
    echo "⚠️  FFmpeg not found! This is required for audio processing."
    echo "Please install it using Homebrew:"
    echo "  brew install ffmpeg"
    echo ""
    # We don't exit here to allow setting up the python env first, but warn.
fi

# Check for Conda
if ! command -v conda &> /dev/null; then
    echo "Using python venv since Conda is not found..."
    if [ ! -d "venv" ]; then
        python3 -m venv venv
    fi
    source venv/bin/activate
    pip install --upgrade pip
    pip install -r requirements.txt
    echo "Setup complete! Run 'source venv/bin/activate' to use."
else
    echo "Setting up Conda environment 'smallest'..."
    conda env list | grep smallest > /dev/null
    if [ $? -eq 0 ]; then
        echo "Environment 'smallest' already exists."
    else
        conda create -n smallest python=3.10 -y
    fi
    
    # Install ffmpeg via conda to ensure torchcodec has access to ARM64 libraries
    echo "Installing ffmpeg in 'smallest' environment..."
    conda install -n smallest ffmpeg -c conda-forge -y
    
    # We can't activate the environment inside the script easily for the user's shell,
    # but we can assume the user will 'conda activate smallest' afterwards.
    # For now, let's install dependencies:
    
    # Try to use the created env's python/pip directly
    CONDA_BASE=$(conda info --base)
    ENV_PATH="$CONDA_BASE/envs/smallest"
    
    # Check if env exists in standard location
    if [ -d "$ENV_PATH" ]; then
        echo "Installing dependencies in $ENV_PATH..."
        $ENV_PATH/bin/pip install -r requirements.txt
        echo "========================================"
        echo "Setup complete!"
        echo "To activate, run: conda activate smallest"
    else
        echo "Created environment 'smallest', but could not find its path automatically."
        echo "Please activate it manually and install requirements:"
        echo "conda activate smallest"
        echo "pip install -r requirements.txt"
    fi
fi
