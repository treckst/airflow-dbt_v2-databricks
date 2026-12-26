FROM astrocrpublic.azurecr.io/runtime:3.4-2

RUN curl -fsSL https://public.cdn.getdbt.com/fs/install/install.sh | sh -s -- --update