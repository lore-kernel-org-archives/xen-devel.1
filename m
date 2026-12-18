Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1911F606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROqVKD4x
Received: from list by lists.xenproject.org with outflank-mailman.1541038.1718374 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xega0-0005gr-T3; Fri, 18 Dec 2026 22:37:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541038.1718374; Fri, 18 Dec 2026 22:37:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xega0-0005gk-Pr; Fri, 18 Dec 2026 22:37:36 +0000
Received: by outflank-mailman (input) for mailman id 1541038;
 Fri, 18 Dec 2026 22:37:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xegZz-0005ge-PB
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 22:37:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xegZz-005kf4-6B
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:37:35 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25b54c-e002-0a2a0a5209dd-0a2a4501b7ca-46
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 23:37:34 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25b5ad-5bcc-0a2a45010019-aceafc1f8b64-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 23:37:34 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A3312411E2;
 Fri, 18 Dec 2026 22:37:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0861F000D9;
 Fri, 18 Dec 2026 22:37:31 +0000 (UTC)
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
	s=k20260515; t=1797633452;
	bh=+g+4T1oiItGLfNCYGu4kDpYltj9Bk9drOCD98LwWt/U=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ROqVKD4xdWz4W/bJpwhmYdYyjHlr7NZ4BbA1GAo++rk3QSiu8s4jay5OGO/WFjoZ7
	 8Fgh6G3cwaF7kf8TLs9iqFZJmzFBaVpZvj2QGj7DoEfQy8asY9bHYDYM9yN9UEjgnU
	 s8qE7TzYnO3XydeJTLz6WEPagQj6fHBx++AoMJBAkbHcMe+bW0en5lptV3URj4Y+rI
	 Ygl4EBbBcVn1WkMJ+bWK8yU8VP9QB1UMpcxspV9ZEr9swx7fyjx2efxxqlqxhxVWWZ
	 8ZlOE7XSW0HwY7yiXB2ewcORygQiTwz32EujwvBefePXfh1O/ofzE7oGn/7BnVm2An
	 UYoDkYDlk5avw==
Date: Fri, 18 Dec 2026 14:37:30 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Roger Pau Monne <roger.pau@amd.com>
cc: xen-devel@lists.xenproject.org, Anthony PERARD <anthony.perard@vates.tech>
Subject: Re: [PATCH v4 1/2] tests/pdx: check the ranges of examples that are
 not compressed
In-Reply-To: <f8bd27ea09473aa4e4bb8c354f899c8b49472c6d.1797604516.git.roger.pau@amd.com>
Message-ID: <730f2b81-051d-1f62-e303-402dc11f6014@kernel.org>
References: <cover.1797604516.git.roger.pau@amd.com> <f8bd27ea09473aa4e4bb8c354f899c8b49472c6d.1797604516.git.roger.pau@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797633454-BDEEA5FD-F5738770/0/0
X-purgate-type: clean
X-purgate-size: 1051
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, Roger Pau Monne wrote:
> The checks on the ranges of an example are only done when the example is
> expected to be compressed.  They hold without compression as well: every
> page is compressible then, and a PFN and its PDX are the same.
> 
> Do the checks for every example.
> 
> Signed-off-by: Roger Pau Monne <roger.pau@amd.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
> New in v4.
> 
>  tools/tests/pdx/test-pdx.c | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/tools/tests/pdx/test-pdx.c b/tools/tests/pdx/test-pdx.c
> index 6728ffc7a5e8..fcfd2a74c601 100644
> --- a/tools/tests/pdx/test-pdx.c
> +++ b/tools/tests/pdx/test-pdx.c
> @@ -252,9 +252,6 @@ int main(int argc, char **argv)
>              continue;
>          }
>  
> -        if ( !tests[i].compress )
> -            continue;
> -
>          for ( j = 0; j < ARRAY_SIZE(tests[i].ranges); j++ )
>          {
>              unsigned long start = tests[i].ranges[j].start;
> -- 
> 2.47.3
> 
> 

