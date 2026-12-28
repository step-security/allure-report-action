FROM public.ecr.aws/amazoncorretto/amazoncorretto:8@sha256:8634d52afc2911298d757645c92775fc17b49c362c2d6d44d324e020b2a6b212

<<<<<<< 6d3d2dc6e7a739cf295dbc2206bc1fbdc997108d
ARG RELEASE=2.38.1
=======
ARG RELEASE=2.44.0
>>>>>>> d4daf319e488945d5a512f8d0c5d601ebd7c55c7
ARG ALLURE_REPO=https://repo.maven.apache.org/maven2/io/qameta/allure/allure-commandline

RUN echo $RELEASE && \
    yum -y update && \
<<<<<<< 6d3d2dc6e7a739cf295dbc2206bc1fbdc997108d
    yum -y install tar wget gzip jq && \
=======
    yum -y install tar wget gzip findutils && \
>>>>>>> d4daf319e488945d5a512f8d0c5d601ebd7c55c7
    rm -rf /var/cache/yum/*

RUN wget --no-verbose -O /tmp/allure-$RELEASE.tgz $ALLURE_REPO/$RELEASE/allure-commandline-$RELEASE.tgz && \
    tar -zxvf /tmp/allure-$RELEASE.tgz && \
    rm -rf /tmp/* && \
    chmod -R +x /allure-$RELEASE/bin

ENV ROOT=/app \
    PATH=$PATH:/allure-$RELEASE/bin

RUN mkdir -p $ROOT

WORKDIR $ROOT
COPY ./entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
