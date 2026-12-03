Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD07606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPPfmVre
Received: from list by lists.xenproject.org with outflank-mailman.1511264.1703718 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYuRR-00081h-PP; Thu, 03 Dec 2026 00:12:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511264.1703718; Thu, 03 Dec 2026 00:12:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYuRR-00081a-Jx; Thu, 03 Dec 2026 00:12:53 +0000
Received: by outflank-mailman (input) for mailman id 1511264;
 Thu, 03 Dec 2026 00:12:52 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYuRQ-00081U-A7
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 00:12:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYuRP-0001Ek-MX
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 01:12:51 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10b3e6-8faa-0a2a0a5109dd-0a2a4505c840-16
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:12:51 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10b402-4cb1-0a2a45050019-ac6904feb6ce-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:12:51 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0BD9360D3E;
 Thu,  3 Dec 2026 00:12:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D3F71F00893;
 Thu,  3 Dec 2026 00:12:48 +0000 (UTC)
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
	s=k20260515; t=1796256769;
	bh=pCobdJqRVlbLBGbWDp9J/Y+p1bijMpfJpkdEw3cDmeM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=NPPfmVreJZAidEjEnSabgCabS5fAppqipn1CU+VIvm9FV+uTtoJ9kRAUZMhWNorZI
	 1R6fWLVbvxWXv/pgMRKN9DisTNNjK8DJDlBot1Dms5pgeR/ryJPnq5kDzQbbPECt0d
	 KhGa3ECR1ejovpm7NtnSpLjgw2Rq5nPHgktnREwAyKAeOWPprMBCE6VVJb2zT7Zu6B
	 SMY2UGVbwUM0nig74KdZ8K8m6WZuK230gsookW8bZBVXgFEaCQWK+9bKFE7o+fYMbr
	 5zTcjhosCx+wHzcY4DcSKqDX66QPdE1gQvKzh5sWVKs+wWq0bT1tLrqmEyHwK6u4wc
	 8LPyOCfFim3qQ==
Date: Wed, 2 Dec 2026 16:12:47 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Denis Mukhin <dmukhin@ford.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, jbeulich@suse.com, julien@xen.org, 
    michal.orzel@amd.com, roger@xenproject.org, sstabellini@kernel.org, 
    dmukhin@xen.org
Subject: Re: [XTF PATCH v1 1/6] .gitignore: exclude tags
In-Reply-To: <20261111195109.1070169-2-dmukhin@ford.com>
Message-ID: <007631c9-f902-6f05-9f2f-38b9d9f03017@kernel.org>
References: <20261111195109.1070169-1-dmukhin@ford.com> <20261111195109.1070169-2-dmukhin@ford.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1796256771-728B62A1-CCFA78E2/0/0
X-purgate-type: clean
X-purgate-size: 499
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 11 Nov 2026, dmukhin@ford.com wrote:
> From: Denis Mukhin <dmukhin@ford.com>
> 
> Signed-off-by: Denis Mukhin <dmukhin@ford.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  .gitignore | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/.gitignore b/.gitignore
> index dcacdf3b2d6c..b16635db3409 100644
> --- a/.gitignore
> +++ b/.gitignore
> @@ -15,4 +15,5 @@
>  /GRTAGS
>  /GTAGS
>  Makefile.local
> +tags
>  .vimrc
> -- 
> 2.56.0
> 

