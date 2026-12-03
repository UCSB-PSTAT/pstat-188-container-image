FROM registry.cloud.college.ucsb.edu/ucsb/rstudio-base:latest

LABEL maintainer="LSIT Systems <lsitops@ucsb.edu>"

USER root

RUN apt update && \
    apt install -y texlive-full lmodern libbz2-dev libgdal-dev nano && \
    apt clean

RUN mamba install -y --freeze-installed -c conda-forge \
    libgdal \
    r-dt \
    r-fivethirtyeight \
    r-kableextra \
    r-ggally \
    r-learnr \
    r-mosaic \
    r-mosaiccore \
    r-mosaicdata \
    r-network \
    r-palmerpenguins \
    r-skimr \
    r-sf \
    r-terra \
        && mamba clean -afy 

RUN R -e 'pak::pkg_install("OpenIntroStat/cherryblossom")'
RUN R -e "install.packages(c('Lock5Data','openintro','tutorial.helpers','leaflet'), repos = 'https://cloud.r-project.org/', Ncpus = parallel::detectCores())"
RUN R -e 'pak::pkg_install("hadley/emo")'

USER $NB_USER



