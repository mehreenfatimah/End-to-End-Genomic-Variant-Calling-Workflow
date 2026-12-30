FROM continuumio/miniconda3:latest

LABEL maintainer="Mehreen Fatima"
LABEL description="Reproducible environment for the End-to-End Genomic Variant Calling Workflow"

WORKDIR /workflow

# Recreate the exact Conda environment used in this repo
COPY environment.yml .
RUN conda env create -f environment.yml && conda clean -afy

# Copy the pipeline itself
COPY scripts/ ./scripts/
COPY config/ ./config/
COPY data/ ./data/

RUN chmod +x scripts/*.sh

# Activate the environment for every shell/run inside the container
SHELL ["conda", "run", "-n", "variant-calling-workflow", "/bin/bash", "-c"]

CMD ["/bin/bash"]
