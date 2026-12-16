Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D22B606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=PXbdEYwX
Received: from list by lists.xenproject.org with outflank-mailman.1534460.1715836 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpuK-0006qK-3k; Wed, 16 Dec 2026 14:23:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534460.1715836; Wed, 16 Dec 2026 14:23:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpuK-0006qD-0Q; Wed, 16 Dec 2026 14:23:04 +0000
Received: by outflank-mailman (input) for mailman id 1534460;
 Wed, 16 Dec 2026 14:23:02 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f3c2df200072f0@swg.vates.tech>)
 id 1xdpuH-0006q7-WF
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 14:23:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdpuH-004ouK-8v
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 15:23:01 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f3c2df200072f0@swg.vates.tech>)
 id 6b229ebd-e002-0a2a0a5209dd-0a2a450cceba-32
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:23:01 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f3c2df200072f0@swg.vates.tech>)
 id 6b229ec4-f479-0a2a450c0019-b9ff1c23a4e3-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:23:01 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27f3c2df200072f0.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 14:23:00 +0000
Received: from l14 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id 3E9FD9201DA;
 Wed, 16 Dec 2026 14:22:59 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=x7HwkeCYiGAiEGBo6DNOwb0zGjVQeL6W3QVI6txhbKk=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=PXbdEYwX/oFMXROrVwJI4TIbv7vuLCE15niXSVcrDwiNDBodXJxrHReYtr1+KL7Ml8FBAPd/D
 BN+PbINuAaceQOYdPWCBcJ9bix/0+Fcx4A+dcLi390ZJSx5LWpV0imRDd9VxhEd/CUJKbvFdi7K
 MtVW5oVSUeOtbFYumcR3Y9RufdVEIIT0rMiKONKEnHIZdS0gD/JodhobLzeTklU1CmcCufxYTJb
 Q4m3NAQr5DGssGF86AW9MLL8S8EMOvkrKsJjSDXWNqwFdzzEOZmzaxLnr+rHvJuY9JdswDZQ/zL
 VdssVfuzZwMhhEua85Bbni4nz5daRu1TVMFW/yBnoc5Q==
X-Zone-Loop: 6cc1f978aab8a6b9f129ada205ca31bad1df939c6089
x-campaign-type: default
x-transaction-id: fce264b6-633c-4f64-91af-7b3fe6cec217
x-swg-uid: 01-47340baa-0f52-4583-ae3f-b871ab13c525
X-Mailer: Sweego
Message-ID:
 <1797430980.8631fc262581453bbf619ec5b2062170.1a27f3c2df200072f0@vates.tech>
x-swg-bid: 1797430980.8631fc262581453bbf619ec5b2062170.1a27f3c2df200072f0
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 16 Dec 2026 15:22:59 +0100
From: Anthony PERARD <anthony.perard@vates.tech>
To: Nicola Vetrini <nicola.vetrini@bugseng.com>
Cc: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>,
	xen-devel@lists.xenproject.org, Doug Goldstein <cardoe@cardoe.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>
Subject: Re: [PATCH 01/21] automation: use the ECLAIR version 3.15.0
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
 <8e777e0a47de1b98e7e6ac3f9373174d2bab81c2.1797276215.git.dmytro_prokopchuk1@epam.com>
 <41e3d88b3b6d4e1e0c698c4b670242bc@bugseng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <41e3d88b3b6d4e1e0c698c4b670242bc@bugseng.com>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.9c.fa0c0b985a656e48.1a27f3c2b2c.c52ff8d7dc0b08ec=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797430979373
X-purgate-ID: tlsNG-d25034/1797430981-776D6A5B-CFD6E4CC/0/0
X-purgate-type: clean
X-purgate-size: 6731
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.9c.fa0c0b985a656e48.1a27f3c2b2c.c52ff8d7dc0b08ec=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Nicola,

On Tue, Dec 15, 2026 at 08:44:20AM +0100, Nicola Vetrini wrote:
>=20
> aside from what Stefano said, I have some notes about this patch:
>=20
> - Is this image the one already present on the runner(s)? That image was
> created some months ago, and while I believe its content is correct, I d=
id
> not run extensive testing on it=2E It also contains some unnecessary stu=
ff
> related to code coverage which is not strictly needed, if I remember
> correctly=2E

I've created the image about 2 month ago, in october=2E So it probably
don't contain what you think it have :-)=2E And yes, I've copied the image
to both runner=2E

The runner themself still have eclair 3=2E14 (for the report server),
which might need to be updated one day, especially to be able to move to
16=2E0=2E

> - I would propose to upstream the definition of the Dockerfile to genera=
te
> the image, so that downstreams may benefit from it and it is better
> documented=2E

Sounds good to me=2E And it's somewhere easy to track=2E

> - Would you be open to update to the latest ECLAIR release 16=2E0=2E0 in=
stead?
> That could have, aside from more bugs fixed, some nice features that Xen
> developers may benefit from having=2E

The image already exist: `eclair:16=2E0`, but the last phase of the job
fails when it talks to the report server on the host=2E

That's probably the error:
    Command failed: /opt/bugseng/eclair/bin/eclair_report -db=3D'/space/bu=
gseng-1/XEN=2Eecdf/xen-project/people/anthonyper/xen/ECLAIR_normal/wip/ARM6=
4/17812150859/PROJECT=2Eecd' -sel_unfixed=3Dunfixed -print=3D'',reports_cou=
nt()
    FATAL: exception caught: database error (26)
    file is not a database

    https://gitlab=2Ecom/xen-project/people/anthonyper/xen/-/pipelines/303=
7369397

I haven't had time to try to update eclair on the runner and find out if
we can use multiple version of eclair in containers=2E


As for the Dockerfile, this is likely the one I've used, there's still
plenty of deps that could be removed since we only build the hypervisor
I think=2E The Arm specific stuff could be removed, or at least the
"arm=2Esources" and --add-architecture, as I don't think they are
necessary but I kept them for now=2E Otherwise, I did quite a bit of
cleanup from the Dockerfile I've been given=2E

    # syntax=3Ddocker/dockerfile:1
    FROM ubuntu:24=2E04

    # TODO: Adapt the following lines to match your installer
    ARG EclairVersion=3D16=2E0=2E0
    ARG EclairVariant=3DMCP-l64P
    # TODO: Adapt the following line with your timezone
    # It should match with the timezone of the license server
    # if detachable licenses are used
    ARG TimeZone=3DEtc/UTC
    # TODO: Adapt the following line providing the host IP adress or if th=
e license
    # keys are installed in the container host=2Edocker=2Einternal ARG
    #DockerHost=3Dhost=2Edocker=2Einternal
    ARG DockerHost=3D172=2E17=2E0=2E1

    ARG SetupDir=3D/tmp/eclair-${EclairVersion}-${EclairVariant}
    ARG SetupFile=3DECLAIR_${EclairVersion}-${EclairVariant}_Setup=2Erun

    ENV LANG=3DC=2EUTF-8
    ENV DEBIAN_FRONTEND=3Dnoninteractive
    ENV ECLAIR_TOP_DIR=3D/opt/bugseng/eclair-${EclairVersion}

    RUN <<EOF
    #!/bin/bash
        set -e

        apt-get update

        DEPS_misc=3D(
            apt-utils
            curl
            tzdata
            xz-utils
        )

        apt-get -y install "${DEPS_misc[@]}"

        ln -fs /usr/share/zoneinfo/${TimeZone} /etc/localtime
        dpkg-reconfigure tzdata

        # XEN dependencies
        DEPS=3D(
            # Xen
            bison
            build-essential
            checkpolicy
            #clang
            flex
            python3-minimal
            # Do we need specific version?
            # Yes, via CC_ALIASES set in the xen repo
            gcc-12
            g++-12

            # Tools (general)
            git-core
            # libxenguest dombuilder
            zlib1g-dev
            # libacpi
            acpica-tools
            # libxl
            libjson-c-dev
            uuid-dev
            # RomBIOS
            bcc
            bin86
            # xentop
            libncurses-dev
            # Python bindings
            python3-dev
            python3-setuptools

            # Stubdom download/extract
            bzip2

            # Qemu build
            ninja-build
            libpixman-1-dev
            libglib2=2E0-dev

            # doc
            pandoc
            texinfo
            texlive-fonts-extra
            texlive-fonts-recommended
            texlive-latex-base
            texlive-latex-recommended
            tgif
            transfig
            markdown
        )

        apt-get -y install "${DEPS[@]}"

        rm -rf /var/lib/apt/lists/*
    EOF

    RUN sed -i -e '/^Components/a Architectures: amd64 i386' /etc/apt/sour=
ces=2Elist=2Ed/ubuntu=2Esources
    ADD arm=2Esources /etc/apt/sources=2Elist=2Ed

    RUN <<EOF
    #!/bin/bash
        set -e

        dpkg --add-architecture arm64
        dpkg --add-architecture armhf

        apt-get update

        DEPS=3D(
            binutils-aarch64-linux-gnu
            g++-12-aarch64-linux-gnu
        )
        apt-get -y install "${DEPS[@]}"

        apt-get -y autoremove
        rm -rf /var/lib/apt/lists/*
    EOF

    COPY ${SetupFile} /tmp

    RUN <<EOF
    #!/bin/bash
        set -e

        cd /tmp
        chmod +x ${SetupFile}
        =2E/${SetupFile} --keep --noexec --accept

        # Installing of ECLAIR
        cd ${SetupDir}
        mkdir -m 755 -p "${ECLAIR_TOP_DIR}"
        mv * "${ECLAIR_TOP_DIR}"
        cd "${ECLAIR_TOP_DIR}/=2E=2E"
        ln -sf "$(basename "${ECLAIR_TOP_DIR}")" eclair
        "${ECLAIR_TOP_DIR}/bin/postinstall=2Esh"

        # Cleaning of temporary files
        rm -rf ${SetupDir}
        rm -rf /tmp/${SetupFile}
    EOF

    # Updating PATH
    ENV PATH=3D${PATH}:${ECLAIR_TOP_DIR}/bin

    # Configuring licence fetching settings
    RUN mkdir -p $HOME/=2Ehasplm && \
        echo "serveraddr=3D${DockerHost}" > $HOME/=2Ehasplm/hasp_113938=2E=
ini

    RUN cp -a $HOME/=2Ehasplm /

    # Updating PATH
    ENV PATH=3D${PATH}:${ECLAIR_TOP_DIR}/bin


Cheers,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.9c.fa0c0b985a656e48.1a27f3c2b2c.c52ff8d7dc0b08ec=---

