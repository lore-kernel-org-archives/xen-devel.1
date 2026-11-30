Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC96606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFoTYOpy
Received: from list by lists.xenproject.org with outflank-mailman.1508124.1701120 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY7hj-0007fR-0c; Mon, 30 Nov 2026 20:10:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508124.1701120; Mon, 30 Nov 2026 20:10:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY7hi-0007fK-T1; Mon, 30 Nov 2026 20:10:26 +0000
Received: by outflank-mailman (input) for mailman id 1508124;
 Mon, 30 Nov 2026 20:10:25 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xY7hh-0007eh-2N
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 20:10:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY7hg-006kMX-7q
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 21:10:24 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b0dd823-8faa-0a2a0a5109dd-0a2a4505d1f2-20
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 21:10:24 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b0dd82e-4cb1-0a2a45050019-ac6904fe9326-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 21:10:23 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B8E6C61438;
 Mon, 30 Nov 2026 20:10:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D385E1F000C1;
 Mon, 30 Nov 2026 20:10:19 +0000 (UTC)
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
	s=k20260515; t=1796069421;
	bh=TbAwcuYlFYTPc9Irr8VL5t37MX2FOHp9g729gfexG5g=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=DFoTYOpyDOD5PZqaic1nQX+0XHLH2V7fJh/T9O9iMVFZusG0D60uY0jCNbXeUu/w7
	 +HGxqbaegPi7mHi8UWIth8XUXM75Kt8aAoD3Jbwx1hVL9d790KqCkVlm0Ui7EbD0sF
	 VAnhtMP6NwnWG8vQBLIaKjap+OM30iEC/itr2GLgv3wi88IEAQF9jHpeHHG2R8Fi6k
	 g4O/TLPM//vWogd5Z7Jzvey5WOC/bops7xR8QTct5bTGGbuxpluLIwPcJY8I8EiI8R
	 hZwL2Kc58Xu/zkkPAQgIupWi0B7kH1OkNqSRWvMOihUoZXsvkVU9rPxhAWCo+oHZ5P
	 bT+ahXjnQ+1EA==
Date: Mon, 30 Nov 2026 12:10:19 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Andrew Cooper <andrew.cooper3@citrix.com>
cc: Xen-devel <xen-devel@lists.xenproject.org>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Michal Orzel <michal.orzel@amd.com>, Doug Goldstein <cardoe@cardoe.com>, 
    =?UTF-8?Q?Marek_Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>, 
    Jan Beulich <jbeulich@suse.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Teddy Astie <teddy.astie@vates.tech>, 
    "Daniel P . Smith" <dpsmith@apertussolutions.com>, 
    Frediano Ziglio <freddy77@gmail.com>
Subject: Re: [PATCH 1/4] CI: Update Fedora to 45
In-Reply-To: <20261126210337.746228-2-andrew.cooper3@citrix.com>
Message-ID: <ee130349-2d3b-5aa2-18d6-4c15b411e724@kernel.org>
References: <20261126210337.746228-1-andrew.cooper3@citrix.com> <20261126210337.746228-2-andrew.cooper3@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1173854768-1796069421=:2648157"
X-purgate-ID: tlsNG-c201ff/1796069423-738BE2A1-9B12C0F4/10/63158204843
X-purgate-type: spam
X-purgate-size: 3775
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1173854768-1796069421=:2648157
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Thu, 26 Nov 2026, Andrew Cooper wrote:
> Fedora 43 is about to hit EoL.
> 
> This also gets us a container with binutils >= 2.46, which is going to be
> needed for EFI/StrictNX testing.
> 
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>

> ---
> CC: Anthony PERARD <anthony.perard@vates.tech>
> CC: Stefano Stabellini <sstabellini@kernel.org>
> CC: Michal Orzel <michal.orzel@amd.com>
> CC: Doug Goldstein <cardoe@cardoe.com>
> CC: Marek Marczykowski-Górecki <marmarek@invisiblethingslab.com>
> CC: Jan Beulich <jbeulich@suse.com>
> CC: Roger Pau Monné <roger@xenproject.org>
> CC: Teddy Astie <teddy.astie@vates.tech>
> CC: Daniel P. Smith <dpsmith@apertussolutions.com>
> CC: Frediano Ziglio <freddy77@gmail.com>
> 
> I have already deployed this container, including the additional change from
> patch 4.
> ---
>  .../fedora/{43-x86_64.dockerfile => 45-x86_64.dockerfile} | 2 +-
>  automation/gitlab-ci/build.yaml                           | 8 ++++----
>  automation/scripts/containerize                           | 2 +-
>  3 files changed, 6 insertions(+), 6 deletions(-)
>  rename automation/build/fedora/{43-x86_64.dockerfile => 45-x86_64.dockerfile} (97%)
> 
> diff --git a/automation/build/fedora/43-x86_64.dockerfile b/automation/build/fedora/45-x86_64.dockerfile
> similarity index 97%
> rename from automation/build/fedora/43-x86_64.dockerfile
> rename to automation/build/fedora/45-x86_64.dockerfile
> index 0a2329e2dc37..5a1764c7ee55 100644
> --- a/automation/build/fedora/43-x86_64.dockerfile
> +++ b/automation/build/fedora/45-x86_64.dockerfile
> @@ -1,5 +1,5 @@
>  # syntax=docker/dockerfile:1
> -FROM --platform=linux/amd64 fedora:43
> +FROM --platform=linux/amd64 fedora:45
>  LABEL maintainer.name="The Xen Project"
>  LABEL maintainer.email="xen-devel@lists.xenproject.org"
>  
> diff --git a/automation/gitlab-ci/build.yaml b/automation/gitlab-ci/build.yaml
> index 94359febdae2..676009045448 100644
> --- a/automation/gitlab-ci/build.yaml
> +++ b/automation/gitlab-ci/build.yaml
> @@ -619,15 +619,15 @@ debian-13-x86_32-gcc-debug:
>    variables:
>      CONTAINER: debian:13-x86_32
>  
> -fedora-43-x86_64-gcc:
> +fedora-45-x86_64-gcc:
>    extends: .gcc-x86_64-build
>    variables:
> -    CONTAINER: fedora:43-x86_64
> +    CONTAINER: fedora:45-x86_64
>  
> -fedora-43-x86_64-gcc-debug:
> +fedora-45-x86_64-gcc-debug:
>    extends: .gcc-x86_64-build-debug
>    variables:
> -    CONTAINER: fedora:43-x86_64
> +    CONTAINER: fedora:45-x86_64
>  
>  ubuntu-18.04-x86_64-gcc:
>    extends: .gcc-x86_64-build
> diff --git a/automation/scripts/containerize b/automation/scripts/containerize
> index feadd9e82fc4..8a175fcd0b36 100755
> --- a/automation/scripts/containerize
> +++ b/automation/scripts/containerize
> @@ -27,7 +27,7 @@ case "_${CONTAINER}" in
>      _alpine) CONTAINER="${BASE}/alpine:3.24-x86_64" ;;
>      _alpine-arm64v8) CONTAINER="${BASE}/alpine:3.24-arm64v8" ;;
>      _archlinux|_arch) CONTAINER="${BASE}/archlinux:current-x86_64" ;;
> -    _fedora) CONTAINER="${BASE}/fedora:43-x86_64";;
> +    _fedora) CONTAINER="${BASE}/fedora:45-x86_64";;
>      _bullseye-ppc64le) CONTAINER="${BASE}/debian:11-ppc64le" ;;
>      _bookworm-ppc64le) CONTAINER="${BASE}/debian:12-ppc64le" ;;
>      _trixie-ppc64le) CONTAINER="${BASE}/debian:13-ppc64le" ;;
> -- 
> 2.39.5
> 
--8323329-1173854768-1796069421=:2648157--

