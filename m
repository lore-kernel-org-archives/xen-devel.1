Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28965606A324
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:43:18 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1534530.1715853 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdqDd-00034x-UC; Wed, 16 Dec 2026 14:43:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534530.1715853; Wed, 16 Dec 2026 14:43:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdqDd-00034q-R5; Wed, 16 Dec 2026 14:43:01 +0000
Received: by outflank-mailman (input) for mailman id 1534530;
 Wed, 16 Dec 2026 14:43:01 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <nicola.vetrini@bugseng.com>) id 1xdqDd-00034k-3C
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 14:43:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdqDc-007huF-GP
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 15:43:00 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <nicola.vetrini@bugseng.com>)
 id 6b22a366-bab6-0a2a0a5309dd-0a2a4504db20-48
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:43:00 +0100
Received: from [162.55.131.47] (helo=support.bugseng.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <nicola.vetrini@bugseng.com>)
 id 6b22a374-b57f-0a2a45040019-a237832fbda0-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:43:00 +0100
Received: from support.bugseng.com (support.bugseng.com [162.55.131.47])
 (Authenticated sender: nicola)
 by support.bugseng.com (Postfix) with ESMTPA id 1C9CC4EE0316;
 Wed, 16 Dec 2026 15:43:00 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
Authentication-Results: bugseng.com; arc=none smtp.remote-ip=162.55.131.47
ARC-Seal: i=1; d=bugseng.com; s=openarc; a=rsa-sha256; cv=none; t=1797432180;
	b=5BoxCEXzv/gkOUtgMwuBi5SFfddeF4uRM5ZTJ5YSsr3LZZIGrSsfnOaA1IUyRCL+zPjM
	 V5ho5Sg7qpvcq1fbE2kUwTRfLmmOGbKQGzFOuenAomzbRNXxa1zIbErIisnIaCkLooU+V
	 eRrOFrvEoXZDHUNVi7vESYFlaeEbR4IbsgY95Npq1x9H/GAgT7dFNOI/+qTONKDvKjUNm
	 ruBmoGbejvFohpdMqFktsurVMuwH/rexe6FfH5W8KcTulAnzub/kosvve9hsJkABvmVU1
	 9WBwV3XFvkUb+ATWeYMaLonNaFhYmRjcXX8ueMcO4zXST903RdwPpUkZeniEYMS4JSsim
	 a3NmzlodAR79GJbBDf7OTGtNyKhXc7XiFS+Xi9M/r6NUW6fA4Nn9tmwtPVa18AA5PhSw1
	 l/D3sjloZJPqOaDvZWEZeh8MOgCxUN5dlHp7silBuGF/3fYGGTUXbiVd0QleSUC5nLP/N
	 WouSzXU0fjkF5//pCPvCz90xl708xEwzr6A1EeIieldZkq1p2JQp57oIbQ9csGxcI8k+M
	 kekyTHzDYS4QUoyqAioBQUjoLsuY6PkIn6FpYK7MF0c8iZEAQl6jSq7kmOREWlOaJsYsH
	 h5Xxx1LC4ap1c4bN72RxA4GOZwykuqEYgAmxUF7yI8/ckn5Jgs9+xwD4c+V2Mhg=
ARC-Message-Signature: i=1; d=bugseng.com; s=openarc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432180;
	h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Organization:Content-Type:
	 Content-Transfer-Encoding;
	bh=Lp4Q4XvliF6LPmMDJVyiTRSEEDwOtoits+bcV/9S0+Q=;
	b=r3SKdmp6J17UCnO9jOGtKoTUfMsHlyzGy8YfgaaxAE8R8dPCvZp3/cjb01biXC4NDVzM
	 auluG9/vxKeRtK16NYZwVDg8UAyaNHgOlwjNQgzkZiUGwR6kzh2YPv2WxvpYFqJXHsCHi
	 qPA3IVQF+xeoFu8guSDW1RGb0U+8D1t2Fctkzs+VeETcH7iFfk83tlLd/UnI+KB/Om7ch
	 OpnO2d40cGBfXb8i7rsNmeG+uVu1tRfSSapnJQiI8dnlw0LIplMJIIvvJUmdZvD1HJH9l
	 Mi2vJo27A0ab6J5KRVpmeW61cVO0dBnxreR9rztzlcRsS8POYQDA1Ne1JYAIVjfOO3vT/
	 hJPNES7XbjoZSAbi+9LNuXEAtzdDug2Foy14tOf5y5GmL+Fsa2csGwR2L2nR28ZRyzA5u
	 WvP4PTtTRmSbOAw2gBK2i4qaSgXzFYma/1KHlOv8BKgaZ+NWcolVlyDNDNusjWygIYwTU
	 8MtCqGF87c0OJTKJ09ZE2oT7FbypihmI1c7oZ0LNzSi5ZYLMUOyZmjiBc+XhxHOKJiJzc
	 dazKiuEsMf7AyWIE0NlqDIYizjfYDWOX9YFCNM6TmMYtXOBH08OvoX/8GO/fssOwtpcuX
	 SFVsDnfyoGPDw45hW4OHwep/UNj20+p4EMSKMDNk4ANULuXYzKxoxDFUb/H9VnY=
ARC-Authentication-Results: i=1; bugseng.com; arc=none smtp.remote-ip=162.55.131.47
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:43:00 +0100
From: Nicola Vetrini <nicola.vetrini@bugseng.com>
To: Anthony PERARD <anthony.perard@vates.tech>
Cc: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>,
 xen-devel@lists.xenproject.org, Doug Goldstein <cardoe@cardoe.com>, Stefano
 Stabellini <sstabellini@kernel.org>, Baptiste Le Duc
 <baptiste.le-duc@vates.tech>
Subject: Re: [PATCH 01/21] automation: use the ECLAIR version 3.15.0
In-Reply-To: <1797430980.8631fc262581453bbf619ec5b2062170.1a27f3c2df200072f0@vates.tech>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
 <8e777e0a47de1b98e7e6ac3f9373174d2bab81c2.1797276215.git.dmytro_prokopchuk1@epam.com>
 <41e3d88b3b6d4e1e0c698c4b670242bc@bugseng.com>
 <1797430980.8631fc262581453bbf619ec5b2062170.1a27f3c2df200072f0@vates.tech>
Message-ID: <ee6d81940a5536c88d671b84ab523b8f@bugseng.com>
X-Sender: nicola.vetrini@bugseng.com
Organization: BUGSENG s.r.l.
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ebf023/1797432180-C2AC8B50-11B64791/0/0
X-purgate-type: clean
X-purgate-size: 7443
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 15:22, Anthony PERARD wrote:
> Hi Nicola,
> 
> On Tue, Dec 15, 2026 at 08:44:20AM +0100, Nicola Vetrini wrote:
>> 
>> aside from what Stefano said, I have some notes about this patch:
>> 
>> - Is this image the one already present on the runner(s)? That image 
>> was
>> created some months ago, and while I believe its content is correct, I 
>> did
>> not run extensive testing on it. It also contains some unnecessary 
>> stuff
>> related to code coverage which is not strictly needed, if I remember
>> correctly.
> 
> I've created the image about 2 month ago, in october. So it probably
> don't contain what you think it have :-). And yes, I've copied the 
> image
> to both runner.
> 
> The runner themself still have eclair 3.14 (for the report server),
> which might need to be updated one day, especially to be able to move 
> to
> 16.0.
> 

Yes, I think the way to ensure compatibility is to run the 16.0.0 report 
server to serve results (e.g. the 3.14.0 report server cannot serve 
results obtained with 16.0 as can be seen below)

>> - I would propose to upstream the definition of the Dockerfile to 
>> generate
>> the image, so that downstreams may benefit from it and it is better
>> documented.
> 
> Sounds good to me. And it's somewhere easy to track.
> 
>> - Would you be open to update to the latest ECLAIR release 16.0.0 
>> instead?
>> That could have, aside from more bugs fixed, some nice features that 
>> Xen
>> developers may benefit from having.
> 
> The image already exist: `eclair:16.0`, but the last phase of the job
> fails when it talks to the report server on the host.

Yes, we changed quite a bit our DB format in 16.0.0, so these results 
can only be served by the 16.0.0 eclair_report

> 
> That's probably the error:
>     Command failed: /opt/bugseng/eclair/bin/eclair_report 
> -db='/space/bugseng-1/XEN.ecdf/xen-project/people/anthonyper/xen/ECLAIR_normal/wip/ARM64/17812150859/PROJECT.ecd' 
> -sel_unfixed=unfixed -print='',reports_count()
>     FATAL: exception caught: database error (26)
>     file is not a database
> 
>     
> https://gitlab.com/xen-project/people/anthonyper/xen/-/pipelines/3037369397
> 
> I haven't had time to try to update eclair on the runner and find out 
> if
> we can use multiple version of eclair in containers.
> 
> 
> As for the Dockerfile, this is likely the one I've used, there's still
> plenty of deps that could be removed since we only build the hypervisor
> I think. The Arm specific stuff could be removed, or at least the
> "arm.sources" and --add-architecture, as I don't think they are
> necessary but I kept them for now. Otherwise, I did quite a bit of
> cleanup from the Dockerfile I've been given.
> 

I agree, a few things can be removed (e.g. texlive-* is probably not 
needed). It will need some experimentation.

>     # syntax=docker/dockerfile:1
>     FROM ubuntu:24.04
> 
>     # TODO: Adapt the following lines to match your installer
>     ARG EclairVersion=16.0.0
>     ARG EclairVariant=MCP-l64P
>     # TODO: Adapt the following line with your timezone
>     # It should match with the timezone of the license server
>     # if detachable licenses are used
>     ARG TimeZone=Etc/UTC
>     # TODO: Adapt the following line providing the host IP adress or if 
> the license
>     # keys are installed in the container host.docker.internal ARG
>     #DockerHost=host.docker.internal
>     ARG DockerHost=172.17.0.1
> 
>     ARG SetupDir=/tmp/eclair-${EclairVersion}-${EclairVariant}
>     ARG SetupFile=ECLAIR_${EclairVersion}-${EclairVariant}_Setup.run
> 
>     ENV LANG=C.UTF-8
>     ENV DEBIAN_FRONTEND=noninteractive
>     ENV ECLAIR_TOP_DIR=/opt/bugseng/eclair-${EclairVersion}
> 
>     RUN <<EOF
>     #!/bin/bash
>         set -e
> 
>         apt-get update
> 
>         DEPS_misc=(
>             apt-utils
>             curl
>             tzdata
>             xz-utils
>         )
> 
>         apt-get -y install "${DEPS_misc[@]}"
> 
>         ln -fs /usr/share/zoneinfo/${TimeZone} /etc/localtime
>         dpkg-reconfigure tzdata
> 
>         # XEN dependencies
>         DEPS=(
>             # Xen
>             bison
>             build-essential
>             checkpolicy
>             #clang
>             flex
>             python3-minimal
>             # Do we need specific version?
>             # Yes, via CC_ALIASES set in the xen repo
>             gcc-12
>             g++-12
> 
>             # Tools (general)
>             git-core
>             # libxenguest dombuilder
>             zlib1g-dev
>             # libacpi
>             acpica-tools
>             # libxl
>             libjson-c-dev
>             uuid-dev
>             # RomBIOS
>             bcc
>             bin86
>             # xentop
>             libncurses-dev
>             # Python bindings
>             python3-dev
>             python3-setuptools
> 
>             # Stubdom download/extract
>             bzip2
> 
>             # Qemu build
>             ninja-build
>             libpixman-1-dev
>             libglib2.0-dev
> 
>             # doc
>             pandoc
>             texinfo
>             texlive-fonts-extra
>             texlive-fonts-recommended
>             texlive-latex-base
>             texlive-latex-recommended
>             tgif
>             transfig
>             markdown
>         )
> 
>         apt-get -y install "${DEPS[@]}"
> 
>         rm -rf /var/lib/apt/lists/*
>     EOF
> 
>     RUN sed -i -e '/^Components/a Architectures: amd64 i386' 
> /etc/apt/sources.list.d/ubuntu.sources
>     ADD arm.sources /etc/apt/sources.list.d
> 
>     RUN <<EOF
>     #!/bin/bash
>         set -e
> 
>         dpkg --add-architecture arm64
>         dpkg --add-architecture armhf
> 
>         apt-get update
> 
>         DEPS=(
>             binutils-aarch64-linux-gnu
>             g++-12-aarch64-linux-gnu
>         )
>         apt-get -y install "${DEPS[@]}"
> 
>         apt-get -y autoremove
>         rm -rf /var/lib/apt/lists/*
>     EOF
> 
>     COPY ${SetupFile} /tmp
> 
>     RUN <<EOF
>     #!/bin/bash
>         set -e
> 
>         cd /tmp
>         chmod +x ${SetupFile}
>         ./${SetupFile} --keep --noexec --accept
> 
>         # Installing of ECLAIR
>         cd ${SetupDir}
>         mkdir -m 755 -p "${ECLAIR_TOP_DIR}"
>         mv * "${ECLAIR_TOP_DIR}"
>         cd "${ECLAIR_TOP_DIR}/.."
>         ln -sf "$(basename "${ECLAIR_TOP_DIR}")" eclair
>         "${ECLAIR_TOP_DIR}/bin/postinstall.sh"
> 
>         # Cleaning of temporary files
>         rm -rf ${SetupDir}
>         rm -rf /tmp/${SetupFile}
>     EOF
> 
>     # Updating PATH
>     ENV PATH=${PATH}:${ECLAIR_TOP_DIR}/bin
> 
>     # Configuring licence fetching settings
>     RUN mkdir -p $HOME/.hasplm && \
>         echo "serveraddr=${DockerHost}" > $HOME/.hasplm/hasp_113938.ini
> 
>     RUN cp -a $HOME/.hasplm /
> 
>     # Updating PATH
>     ENV PATH=${PATH}:${ECLAIR_TOP_DIR}/bin
> 
> 
> Cheers,
> 
> 
> --
> Anthony Perard | Vates XCP-ng Developer
> 
> XCP-ng & Xen Orchestra - Vates solutions
> 
> web: https://vates.tech

-- 
Nicola Vetrini, B.Sc.
Software Engineer
BUGSENG (https://bugseng.com)
LinkedIn: https://www.linkedin.com/in/nicola-vetrini-a42471253

