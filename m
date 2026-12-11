Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45749606A682
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGjWqZZE
Received: from list by lists.xenproject.org with outflank-mailman.1525080.1711144 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8Yi-00038t-VP; Fri, 11 Dec 2026 21:53:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525080.1711144; Fri, 11 Dec 2026 21:53:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8Yi-00038l-On; Fri, 11 Dec 2026 21:53:44 +0000
Received: by outflank-mailman (input) for mailman id 1525080;
 Fri, 11 Dec 2026 21:53:43 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xc8Yh-00037a-Dd
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 21:53:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc8Yg-00DFTZ-Fw
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 22:53:42 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c70e4-bab6-0a2a0a5309dd-0a2a4508a154-10
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 22:53:42 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c70e5-f659-0a2a45080019-ac6904fea8f4-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 22:53:42 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E26D460D46;
 Fri, 11 Dec 2026 21:53:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 363FC1F0156B;
 Fri, 11 Dec 2026 21:53:38 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026020;
	bh=TgfQrmSHC5mgHhIjdiHsjlODz4aubxrpe12kA7fG1rU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=KGjWqZZEeKMkxpUepPhYTORGskwHQlNG6OuxaVkFOq/FcobNDmT5RFl7FiGlEk8px
	 X06q+GvdjM5FHnsDClb/ThCS3NEGXoLS8c/jMUYBucAnjvK1t24qaU5C/fvqCkff/i
	 Mbqx4HagXy/AiT+ou7zXwjAN7+rwz+LdFD5Jp3IrgPC2nilB3WlcQBRjYtF9fopiv7
	 4G2vFgRpCfQZgT93AnMbdpBRvd3wLLOJ6Y5InUdxo9W8V9vl2tQJNpId//d3aKAyEs
	 2dPUCjiFeVEROC+AHnZMl3a1XKtRPFpiLsAoUnsWOARlPqJqhMNYGSVKnSAOUpSc2I
	 DZt7l8SmPButQ==
Date: Fri, 11 Dec 2026 13:53:37 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
cc: xen-devel@lists.xenproject.org, Doug Goldstein <cardoe@cardoe.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Alistair Francis <alistair.francis@wdc.com>, 
    Connor Davis <connojdavis@gmail.com>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Alejandro Vallejo <alejandro.garciavallejo@amd.com>, 
    Zhang Zheng <zhangzheng@iscas.ac.cn>, Denis Mukhin <dmukhin@ford.com>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Hiago De Franco <hfranco@baylibre.com>
Subject: Re: [PATCH v4 2/7] CI: add a Debian 13 riscv64 QTB container
In-Reply-To: <1796982377.8631fc262581453bbf619ec5b2062170.1a2647f0a39000607d@vates.tech>
Message-ID: <41be6b7f-85ef-2ffe-4729-6e505a5349ba@kernel.org>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech> <1796982377.8631fc262581453bbf619ec5b2062170.1a2647f0a39000607d@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1797026022-DFCD387B-9703B7BA/10/63158204843
X-purgate-type: spam
X-purgate-size: 4686
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Baptiste Le Duc wrote:
> The riscv64 QTB tests use QTB (QEMU Test Bench) Python package. QTB is part
> of AMD's work on the 'safety' branch [1] of their QEMU fork and is not
> upstream in QEMU yet. The tests also need pytest and qemu-system-riscv64.
> 
> Add debian:13-riscv64-qtb, a Debian Trixie container with those packages
> and the QTB package installed from the python/ directory of AMD's QEMU
> fork, at the commit pinned by QEMU_REPO/QEMU_COMMIT. Make it available to
> containerize script as trixie-riscv64-qtb.
> 
> QTB depends on pexpect, ptyprocess, pygdbmi and qemu.qmp. Rather than
> fetching them from PyPI, install them from the wheels vendored in the
> python/wheels/ directory of the same fork commit, with pip --no-index.
> 
> [1] https://gitlab.com/xen-project/people/amd/qemu/-/tree/safety?ref_type=heads
> 
> Suggested-by: Stefano Stabellini <sstabellini@kernel.org>
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Tested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Reviewed-by: Denis Mukhin <dmukhin@ford.com>
> Reviewed-by: Hiago De Franco <hfranco@baylibre.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
> The CI jobs running the tests in this container come in a later patch.
> The resulting Docker image needs to be built and pushed to the GitLab
> registry.
> ---
> Changes in v4:
> - Drop python3-minimal, as python3-pip already includes it.
> - Reformat the comment as requested in review.
> - Add Reviewed-by from Oleksii, Denis and Hiago, and Tested-by from
>   Oleksii.
> - Drop the Assisted-by: tag, which has been removed from the contribution
>   rules.
> ---
> Changes in v3:
> - Move the container from test-artifacts to xen.git (automation/build/),
>   renamed debian:13-riscv64-qtb.
> - Install the QTB dependencies from the wheels vendored in the fork, with
>   pip --no-index.
> - Add pytest, drop jinja2, yaml and device-tree-compiler.
> - Comment that the pinned commit is the tip of the safety branch.
> - Reword the commit title and message.
> ---
>  automation/build/debian/13-riscv64-qtb.dockerfile | 47 +++++++++++++++++++++++
>  automation/scripts/containerize                   |  1 +
>  2 files changed, 48 insertions(+)
> 
> diff --git a/automation/build/debian/13-riscv64-qtb.dockerfile b/automation/build/debian/13-riscv64-qtb.dockerfile
> new file mode 100644
> index 0000000000..e3b6b1986c
> --- /dev/null
> +++ b/automation/build/debian/13-riscv64-qtb.dockerfile
> @@ -0,0 +1,47 @@
> +# syntax=docker/dockerfile:1
> +FROM --platform=linux/amd64 debian:trixie-slim
> +LABEL maintainer.name="The Xen Project"
> +LABEL maintainer.email="xen-devel@lists.xenproject.org"
> +
> +ENV DEBIAN_FRONTEND=noninteractive
> +
> +ARG QEMU_REPO=https://gitlab.com/xen-project/people/amd/qemu.git
> +# Tip of the safety branch
> +ARG QEMU_COMMIT=24cd7e5c0d7e4db8e651f091d0b9da2e7c58dbab
> +
> +RUN <<EOF
> +#!/bin/bash
> +    set -eu
> +
> +    useradd --create-home user
> +
> +    apt-get update
> +
> +    DEPS=(
> +        # Base environment
> +        ca-certificates
> +        git
> +        python3-pip
> +        python3-pytest
> +        python3-setuptools
> +
> +        # QEMU for the tests
> +        qemu-system-riscv64
> +    )
> +
> +    apt-get -y --no-install-recommends install "${DEPS[@]}"
> +
> +    # QTB framework
> +    git init /tmp/qemu
> +    git -C /tmp/qemu fetch --depth 1 "$QEMU_REPO" "$QEMU_COMMIT"
> +    git -C /tmp/qemu checkout FETCH_HEAD
> +
> +    pip install --break-system-packages --no-index --no-build-isolation \
> +                --find-links /tmp/qemu/python/wheels "/tmp/qemu/python[qtb]"
> +
> +    rm -rf /tmp/qemu
> +    rm -rf /var/lib/apt/lists/*
> +EOF
> +
> +USER user
> +WORKDIR /build
> diff --git a/automation/scripts/containerize b/automation/scripts/containerize
> index 8a175fcd0b..67c9e241c4 100755
> --- a/automation/scripts/containerize
> +++ b/automation/scripts/containerize
> @@ -33,6 +33,7 @@ case "_${CONTAINER}" in
>      _trixie-ppc64le) CONTAINER="${BASE}/debian:13-ppc64le" ;;
>      _bookworm-riscv64) CONTAINER="${BASE}/debian:12-riscv64" ;;
>      _trixie-riscv64) CONTAINER="${BASE}/debian:13-riscv64" ;;
> +    _trixie-riscv64-qtb) CONTAINER="${BASE}/debian:13-riscv64-qtb" ;;
>      _bookworm-x86_64-gcc-ibt) CONTAINER="${BASE}/debian:12-x86_64-gcc-ibt" ;;
>      _bookworm|_bookworm-x86_64) CONTAINER="${BASE}/debian:12-x86_64" ;;
>      _trixie-x86_64|_) CONTAINER="${BASE}/debian:13-x86_64" ;;
> 
> -- 
> 2.56.1
> 

