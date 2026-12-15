Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE488606A322
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuirOwVQ
Received: from list by lists.xenproject.org with outflank-mailman.1531204.1713780 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHiR-0007xG-O2; Tue, 15 Dec 2026 01:52:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531204.1713780; Tue, 15 Dec 2026 01:52:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHiR-0007x9-Ks; Tue, 15 Dec 2026 01:52:31 +0000
Received: by outflank-mailman (input) for mailman id 1531204;
 Tue, 15 Dec 2026 01:52:30 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdHiQ-0007wt-MH
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:52:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdHiP-00FHYK-Nq
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:52:29 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209d5d-e002-0a2a0a5209dd-0a2a450b8d90-0
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:52:29 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209d5c-b7e8-0a2a450b0019-aceafc1f85ba-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:52:29 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8E44E416F5;
 Tue, 15 Dec 2026 01:52:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A8BB1F00936;
 Tue, 15 Dec 2026 01:52:26 +0000 (UTC)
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
	s=k20260515; t=1797299547;
	bh=SS/aDTF0ISJifT0qfVJNoBR2dzp8wv5bTPGNQC5xOVg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=AuirOwVQ4cVaDicah25C6VIcX4NjRrx46vc5PcMo5sGLGWwyuBk1LtfBhPIgohFwn
	 5bdgO/Sc6+eYge22/ZcHseJ3ciX56LFV0cqI2SoKDBoU7fEW/mx5wJb7L8fIex9SPn
	 OUeVnRA2dm9eFCOg1/CLTqbs0q5SFDNgYLej9uKDNenUtoYOgjadMayUSm7MxrJhlN
	 98bEXyifoRYgaG9ipC7+N2DNNUOafxRfS6BbY7hUc36S2JdFDSSd/MDHH+vYnrV/xe
	 2M7b+jyXpKYmw9D9/sm+qn+/RGvGZxY5hcCQgvFW7PaLTJJIMuQHAL3gDbl8iJONUS
	 x1bVjuGtrwbgg==
Date: Mon, 14 Dec 2026 17:52:25 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 08/21] arm/domain_build: address Misra C:2012 rule 13.1
In-Reply-To: <4264178d85af58a1cba99a381170bd0ff3636227.1797276215.git.dmytro_prokopchuk1@epam.com>
Message-ID: <cc4f6573-0167-58ef-0d2c-dc50dc4f4718@kernel.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com> <4264178d85af58a1cba99a381170bd0ff3636227.1797276215.git.dmytro_prokopchuk1@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1797299549-AAEDE9EA-6C0C26C3/0/0
X-purgate-type: clean
X-purgate-size: 1882
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Dmytro Prokopchuk1 wrote:
> The initializer list of mem_banks in find_host_extended_regions() calls
> kernel_info_get_mem_const(), bootinfo_get_reserved_mem(), and
> bootinfo_get_shmem(), which is covered by Misra C:2012 rule 13.1
> ("Initializer lists shall not contain persistent side effects"). Use
> intermediate variables to overcome this.
> 
> No functional changes.
> 
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>

I would push back on this because while the new version of ECLAIR might
report these are issues, actually these functions do not have persistent
side effects as far as I can tell. Why are they violations?

I acked the previous patch because it was a legibility improvements but
this one is not.


> ---
>  xen/arch/arm/domain_build.c | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> index 0c46a1b4d8..bf1135f845 100644
> --- a/xen/arch/arm/domain_build.c
> +++ b/xen/arch/arm/domain_build.c
> @@ -1028,12 +1028,17 @@ static int __init find_host_extended_regions(const struct kernel_info *kinfo,
>       * 4) Remove static shared memory (when the feature is enabled)
>       * 5) Remove xen,reg
>       */
> +    const struct membanks *dom_mem = kernel_info_get_mem_const(kinfo);
> +    const struct membanks *reserved_mem = bootinfo_get_reserved_mem();
> +#ifdef CONFIG_STATIC_SHM
> +    const struct membanks *shmem = bootinfo_get_shmem();
> +#endif
>      const struct membanks *mem_banks[] = {
> -        kernel_info_get_mem_const(kinfo),
> -        bootinfo_get_reserved_mem(),
> +        dom_mem,
> +        reserved_mem,
>          gnttab,
>  #ifdef CONFIG_STATIC_SHM
> -        bootinfo_get_shmem(),
> +        shmem,
>  #endif
>          xen_reg,
>      };
> -- 


