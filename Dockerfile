FROM continuumio/miniconda3:latest

LABEL maintainer="Mehreen Fatima"
LABEL description="Reproducible environment for the End-to-End Genomic Variant Calling Workflow"

# Install bioinformatics tools via Bioconda
RUN conda config --add channels defaults && \
    conda config --add channels bioconda && \
    conda config --add channels conda-forge && \
    conda install -y \
        bwa \
        samtools \
        bcftools \
        sra-tools \
        fastqc \
    && conda clean -afy

WORKDIR /workflow

# Copy the pipeline into the image
COPY scripts/ ./scripts/
COPY data/ ./data/

RUN chmod +x scripts/*.sh

CMD ["/bin/bash"]
