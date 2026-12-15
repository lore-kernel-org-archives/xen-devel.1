Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B252606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8XK2sCf
Received: from list by lists.xenproject.org with outflank-mailman.1531215.1713798 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHjc-0000cT-Ay; Tue, 15 Dec 2026 01:53:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531215.1713798; Tue, 15 Dec 2026 01:53:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHjc-0000cL-74; Tue, 15 Dec 2026 01:53:44 +0000
Received: by outflank-mailman (input) for mailman id 1531215;
 Tue, 15 Dec 2026 01:53:43 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdHjb-0000cB-OZ
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:53:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdHja-00DJaF-US
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:53:42 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209d5d-e002-0a2a0a5209dd-0a2a450b8d90-22
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:53:42 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209da5-b7e8-0a2a450b0019-ac6904fec31e-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:53:42 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1B672600ED;
 Tue, 15 Dec 2026 01:53:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086111F00936;
 Tue, 15 Dec 2026 01:53:39 +0000 (UTC)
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
	s=k20260515; t=1797299620;
	bh=JBsngKWYzKYLWScT7UxPvYttXjw4NdlBJJYm8pdyQTg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=k8XK2sCfF036GknzGIApRtpG4XiMkpCzwtSVzg8Ry5sVSNMfQesYhYWmkGvnaUlxp
	 7jOInUWOfFfP2v1EC5a8XSeVb+B1Y7Rewy3ZYoJYCeMqky+EDZ6zHEiaRJ6IR2Lj+Q
	 QLngVwWsx4GBkPqTx7NGKvwi84gaSRT0oy0+MPPbLg1wFgR8Fv3yRaRUf1sGDHf7k9
	 EKAy7ZipUjpO/pIGL48BXEYGr7JGTxXBY9zYRnWi+1dOnvFvW9hrLJscR4bX3H1d7q
	 ZUcfEZvwqcIqRMPP+dyjWqlGPW0vgfw6Lw1aPzWq04LRru++FT6Ks/IIJIgRULxkAU
	 stkB3bYneiFjQ==
Date: Mon, 14 Dec 2026 17:53:39 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>
Subject: Re: [PATCH 10/21] device-tree/bootinfo: address Misra C:2012 rule
 13.1
In-Reply-To: <75e39d46a8e519d42b8930d028ed0d5e9f9c68c6.1797276215.git.dmytro_prokopchuk1@epam.com>
Message-ID: <a9569ac1-dd36-d7bc-a5a1-c50a69ec5993@kernel.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com> <75e39d46a8e519d42b8930d028ed0d5e9f9c68c6.1797276215.git.dmytro_prokopchuk1@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1797299622-A98C19EA-2C3F0040/0/0
X-purgate-type: clean
X-purgate-size: 1685
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Dmytro Prokopchuk1 wrote:
> The initializer list of mem_banks in check_reserved_regions_overlap()
> calls bootinfo_get_reserved_mem(), bootinfo_get_acpi(), and
> bootinfo_get_shmem(), which is covered by Misra C:2012 rule 13.1
> ("Initializer lists shall not contain persistent side effects"). Use
> intermediate variables to overcome this.
> 
> No functional changes.
> 
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>

Same again


> ---
>  xen/common/device-tree/bootinfo.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/xen/common/device-tree/bootinfo.c b/xen/common/device-tree/bootinfo.c
> index 6772bf2df0..c1fa69b146 100644
> --- a/xen/common/device-tree/bootinfo.c
> +++ b/xen/common/device-tree/bootinfo.c
> @@ -189,13 +189,20 @@ bool __init check_reserved_regions_overlap(paddr_t region_start,
>                                             paddr_t region_size,
>                                             bool allow_memreserve_overlap)
>  {
> +    const struct membanks *reserved_mem = bootinfo_get_reserved_mem();
> +#ifdef CONFIG_ACPI
> +    const struct membanks *acpi_mem = bootinfo_get_acpi();
> +#endif
> +#ifdef CONFIG_STATIC_SHM
> +    const struct membanks *shmem = bootinfo_get_shmem();
> +#endif
>      const struct membanks *mem_banks[] = {
> -        bootinfo_get_reserved_mem(),
> +        reserved_mem,
>  #ifdef CONFIG_ACPI
> -        bootinfo_get_acpi(),
> +        acpi_mem,
>  #endif
>  #ifdef CONFIG_STATIC_SHM
> -        bootinfo_get_shmem(),
> +        shmem,
>  #endif
>      };
>      unsigned int i;
> -- 
> 2.43.0
> 

