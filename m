Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE604606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+WJD3zY
Received: from list by lists.xenproject.org with outflank-mailman.1511424.1703862 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYvtE-00067a-EV; Thu, 03 Dec 2026 01:45:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511424.1703862; Thu, 03 Dec 2026 01:45:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYvtE-00067T-AP; Thu, 03 Dec 2026 01:45:40 +0000
Received: by outflank-mailman (input) for mailman id 1511424;
 Thu, 03 Dec 2026 01:45:38 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYvtC-00065O-LU
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 01:45:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYvtB-00ELX3-Pj
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 02:45:37 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10c9a0-2eae-0a2a0a5409dd-0a2a4507945c-18
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 02:45:37 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10c9c0-b4ea-0a2a45070019-aceafc1f91a2-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 02:45:37 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 010DA44FBE;
 Thu,  3 Dec 2026 01:45:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9569E1F000C1;
 Thu,  3 Dec 2026 01:45:34 +0000 (UTC)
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
	s=k20260515; t=1796262335;
	bh=/rDQFDg0wnQxIkI2XbOTWBGurdki5HQsOq9nYEOedWs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=k+WJD3zYHpaDpXhen5in35KCTDQM1TxhLXLXOjwDl/SPb+wwgAdyBoi/1UGjG5h/B
	 V0ABnJ3wXy8E98jgfRQRvcx2mI5LtNA0jhviwWfv8QHqWGFfhDe5o8rr/q3Afk6UsD
	 wHbOCWFtERMdr+m0i/gT6LABVFfTVof9AqffMAyUPszi3LUK8itjyc1zTlBJNCv7fA
	 4nZunR40dHmJUDBJ8oeWKx/NlSkjxsnLMlmK8RGJheIWFTGGFDxa1UMgyTfkK7IMxz
	 pvllWuhyitp98f2Dgdm8YjKROF7d4iKw7LuzbglFmDNn61pr+L4zqVVS8Mf9lZ0rUs
	 4+W7kLEKWrKQw==
Date: Wed, 2 Dec 2026 17:45:33 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Denis Mukhin <dmukhin@ford.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, jbeulich@suse.com, julien@xen.org, 
    michal.orzel@amd.com, roger@xenproject.org, sstabellini@kernel.org, 
    dmukhin@xen.org
Subject: Re: [PATCH v1 01/13] gitignore: exclude QEMU testing artifacts
In-Reply-To: <20261105013701.719658-2-dmukhin@ford.com>
Message-ID: <46010b18-d42e-f70b-5f8f-1a2eb8d3900d@kernel.org>
References: <20261105013701.719658-1-dmukhin@ford.com> <20261105013701.719658-2-dmukhin@ford.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1796262337-36AD8AE4-A8820F74/0/0
X-purgate-type: clean
X-purgate-size: 1029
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
> Signed-off-by: Denis Mukhin <dmukhin@ford.com>
> ---
>  .gitignore                    | 5 +++++
>  automation/scripts/.gitignore | 1 +
>  2 files changed, 6 insertions(+)
> 
> diff --git a/.gitignore b/.gitignore
> index 0aa9b801de63..46d14a86da84 100644
> --- a/.gitignore
> +++ b/.gitignore
> @@ -37,6 +37,11 @@ cscope.po.out
>  .vimrc
>  .vscode
>  
> +# Local QEMU testing
> +binaries
> +smoke.serial
> +xen-config

I think they should be /binaries etc to match top level only. Other than
that:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

I can fix on commit



>  dist
>  
>  autom4te.cache/
> diff --git a/automation/scripts/.gitignore b/automation/scripts/.gitignore
> index a01b533c60a8..f5f0c15d2606 100644
> --- a/automation/scripts/.gitignore
> +++ b/automation/scripts/.gitignore
> @@ -3,4 +3,5 @@
>  /smoke.serial
>  /xtf-*/
>  
> +*.log
>  *.rom
> -- 
> 2.55.0
> 

