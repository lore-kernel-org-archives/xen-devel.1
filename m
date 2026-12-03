Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AD9606A32C
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6snobd+
Received: from list by lists.xenproject.org with outflank-mailman.1511440.1703880 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYw8b-0002Lu-Sx; Thu, 03 Dec 2026 02:01:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511440.1703880; Thu, 03 Dec 2026 02:01:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYw8b-0002Ln-Oy; Thu, 03 Dec 2026 02:01:33 +0000
Received: by outflank-mailman (input) for mailman id 1511440;
 Thu, 03 Dec 2026 02:01:32 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYw8a-0002Lh-Mi
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 02:01:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYw8a-00C4pR-3G
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 03:01:32 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10cd59-2eae-0a2a0a5409dd-0a2a450ad412-48
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 03:01:32 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10cd7a-f2d2-0a2a450a0019-aceafc1fa474-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 03:01:31 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D56C5452EB;
 Thu,  3 Dec 2026 02:01:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 606CC1F00893;
 Thu,  3 Dec 2026 02:01:28 +0000 (UTC)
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
	s=k20260515; t=1796263289;
	bh=6bLne9oFb2R516gqsPoV0l5TH+8fvjQJj/oR5jUmmPE=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=h6snobd+IMxBs6BFRZ7OuQ2euuWNBiNh0ZnUMr83AgO0BzHHSFsKMUXhbxbUVoQOT
	 0FD+uCxb3ablmIjCIfn5yW1afT9PibVZvSDVHgkjGbfYQB2MtlCsGx0PQC3n2g7U1e
	 NDt+DBfjmQE6SjH4njfNbSLYab9qaS+7ZVak94++QIb9Rg4S1KUQG5sPlgtxrvs5ij
	 MbFVmUmcmK4dXp0MaSQbPaioCQFxDYKbk+2EuH+rhE3lxMLuhZIg2ZNAFpGtdppiNn
	 4aYNKvrC3UJssQgrrhGszg5hK1i8g8j3meaNx5rlkIMnhx1YgLOuN8WdDusFoWo/Tf
	 kQw1oxmtpH0bw==
Date: Wed, 2 Dec 2026 18:01:27 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Denis Mukhin <dmukhin@ford.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, jbeulich@suse.com, julien@xen.org, 
    michal.orzel@amd.com, roger@xenproject.org, sstabellini@kernel.org, 
    dmukhin@xen.org
Subject: Re: [PATCH v1 06/13] CI: enable binutils for alpine and debian
 containers
In-Reply-To: <20261105013701.719658-7-dmukhin@ford.com>
Message-ID: <e9005a8a-a580-d8c9-13ed-2df590d9bcb6@kernel.org>
References: <20261105013701.719658-1-dmukhin@ford.com> <20261105013701.719658-7-dmukhin@ford.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-4011c0/1796263292-520C1CFC-3F722C0C/0/0
X-purgate-type: clean
X-purgate-size: 2622
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 4 Nov 2026, dmukhin@ford.com wrote:
> From: Denis Mukhin <dmukhin@ford.com>
> 
> Enable binutils for the docker images used for test runners
> (e.g. 'readelf' may be useful for inspecting build artifacts).
> 
> Signed-off-by: Denis Mukhin <dmukhin@ford.com>

Are you sure this is needed? binutils should be already present, pulled
in by gcc on Alpine and by build-essential on Debian.

> ---
>  automation/build/alpine/3.24-arm64v8.dockerfile | 3 +++
>  automation/build/alpine/3.24-x86_64.dockerfile  | 3 +++
>  automation/build/debian/12-arm64v8.dockerfile   | 3 +++
>  automation/build/debian/13-x86_64.dockerfile    | 3 +++
>  4 files changed, 12 insertions(+)
> 
> diff --git a/automation/build/alpine/3.24-arm64v8.dockerfile b/automation/build/alpine/3.24-arm64v8.dockerfile
> index 5b28d874efae..7952005141fc 100644
> --- a/automation/build/alpine/3.24-arm64v8.dockerfile
> +++ b/automation/build/alpine/3.24-arm64v8.dockerfile
> @@ -44,6 +44,9 @@ RUN <<EOF
>          # Ocaml bindings/oxenstored
>          ocaml
>          ocaml-findlib
> +
> +        # XTF
> +        binutils
>      )
>  
>      apk add --no-cache "${DEPS[@]}"
> diff --git a/automation/build/alpine/3.24-x86_64.dockerfile b/automation/build/alpine/3.24-x86_64.dockerfile
> index f93158e0186d..e7bb73b05044 100644
> --- a/automation/build/alpine/3.24-x86_64.dockerfile
> +++ b/automation/build/alpine/3.24-x86_64.dockerfile
> @@ -56,6 +56,9 @@ RUN <<EOF
>  
>          # livepatch-tools deps
>          elfutils-dev
> +
> +        # XTF
> +        binutils
>      )
>  
>      apk add --no-cache "${DEPS[@]}"
> diff --git a/automation/build/debian/12-arm64v8.dockerfile b/automation/build/debian/12-arm64v8.dockerfile
> index 5cc4de822cc6..6003a8eef0c6 100644
> --- a/automation/build/debian/12-arm64v8.dockerfile
> +++ b/automation/build/debian/12-arm64v8.dockerfile
> @@ -58,6 +58,9 @@ RUN <<EOF
>          ovmf
>          u-boot-qemu
>          u-boot-tools
> +
> +        # XTF
> +        binutils
>      )
>  
>      apt-get -y --no-install-recommends install "${DEPS[@]}"
> diff --git a/automation/build/debian/13-x86_64.dockerfile b/automation/build/debian/13-x86_64.dockerfile
> index 784299d52dc3..f11085685a37 100644
> --- a/automation/build/debian/13-x86_64.dockerfile
> +++ b/automation/build/debian/13-x86_64.dockerfile
> @@ -62,6 +62,9 @@ RUN <<EOF
>  
>          # for build-each-commit-gcc
>          ccache
> +
> +        # XTF
> +        binutils
>      )
>  
>      apt-get -y --no-install-recommends install "${DEPS[@]}"
> -- 
> 2.55.0
> 

