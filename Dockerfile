FROM ubuntu:latest

RUN apt-get update && \
  apt-get install -y git bc bison flex build-essential libssl-dev libncurses-dev \
  make gcc-aarch64-linux-gnu cpio curl unzip kmod && \
  apt-get clean && \
  apt-get autoclean

RUN curl -Lo /tmp/kernel-source.zip \
  https://github.com/realme-kernel-opensource/realme_C51_C53_Note50_C60_C51_N53-AndroidU-kernel-source/archive/refs/heads/master.zip && \
  unzip /tmp/kernel-source.zip -d /root/ && \
  mv /root/realme_C51_C53_Note50_C60_C51_N53-AndroidU-kernel-source-master/ /root/kernel-source/ && \
  rm -rf /tmp/kernel-source.zip
  

RUN git clone --depth 1 --single-branch --branch android-12.0.0_r0.16 \
  https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86 \
  /root/clang/

COPY rmx3834_defconfig /root/kernel-source/arch/arm64/configs/rmx3834_defconfig

ENV PATH="/root/clang/clang-r416183b/bin:$PATH" \
  LLVM="1" \
  CROSS_COMPILE="aarch64-linux-gnu-" \
  CLANG_TRIPLE="aarch64-linux-gnu-" \
  KERNEL_DIR="/root/kernel-source" \
  ARCH="arm64"

WORKDIR /root/
