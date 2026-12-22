Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D912606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KH5ucAIM
Received: from list by lists.xenproject.org with outflank-mailman.1545695.1720722 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9la-00032X-IB; Tue, 22 Dec 2026 23:59:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545695.1720722; Tue, 22 Dec 2026 23:59:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9la-00032Q-Es; Tue, 22 Dec 2026 23:59:38 +0000
Received: by outflank-mailman (input) for mailman id 1545695;
 Tue, 22 Dec 2026 23:59:36 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg9lY-00031z-Nf
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:59:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9lY-000Pdk-3Q
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:59:36 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0ea5-2eae-0a2a0a5409dd-0a2a45058516-24
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:59:36 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0ee6-4cb1-0a2a45050019-ac6904fec89e-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:59:35 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 83E06609F0;
 Tue, 22 Dec 2026 23:59:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27A331F000D9;
 Tue, 22 Dec 2026 23:59:33 +0000 (UTC)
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
	s=k20260515; t=1797983974;
	bh=QuPbIClh0bUgf3QW1YnPkXLsfRw4Ns4eZb6GnvF1Su8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=KH5ucAIM0Lk5cC4HMOZVI306p9RQ5EnQ167i4czYzCLiZHW3pP+Jq+I2zJqCoJtI7
	 jIsvlSz/BIYSkK/sscej+Q9j58UZZ60ofKSFVQT6S2SawsVHenSvDYCSB7sl7mC1uh
	 pjIMQdVcj4SORBmTXlTJUKYwJvhiszXh1rPeyY6X7AWmkdlMd4O4S4AAFmwysWusOO
	 Ph6CW85078RpFTa3rKWVTNpnkp4oCpve44z1P6vr0+DYxkkI7WbpQ8PoNGF5hAJ+iC
	 KXMjsjmwo8BCVYtX57D+vz9MpeieijHAlbe8nFoKU8jG7iJhnL+5uHWHicDdlDHhMo
	 dWagljcNNz2Rg==
Date: Tue, 22 Dec 2026 15:59:32 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v4 09/30] xen/arm: acpi: Allow __acpi_map_table() to
 overwrite existing mappings
In-Reply-To: <20261221112107.338468-10-taka@valinux.co.jp>
Message-ID: <1c15dbc9-72fa-3ebe-38e2-9d28a609cbd4@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-10-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1797983976-73CB82A1-BA17C40F/0/0
X-purgate-type: clean
X-purgate-size: 2527
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> During early boot, Xen maps ACPI tables into the fixmap area using
> __acpi_map_table() and __acpi_unmap_table(). Only a single table
> can be mapped in the fixmap area at a time.
> 
> When CONFIG_ACPI_NUMA is enabled, __acpi_map_table() may be called
> multiple times consecutively without unmapping the previous table.
> On x86, subsequent calls overwrite the existing mapping, whereas
> on Arm, any call after the first fails.
> 
> Update the Arm implementation of __acpi_map_table() and
> __acpi_unmap_table() to match the x86 behavior so that existing
> mappings can be overwritten.
> 
> Fixes: "4d625ff3c3a939dc270b03654337568c30c5ab6e" (xen/arm: acpi: The fixmap area should always be cleared during failure/unmap)
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
> Changes in v4:
> - Support passing NUMA information to Xen when booting via ACPI as well.
> 
>  xen/arch/arm/acpi/lib.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
> 
> diff --git a/xen/arch/arm/acpi/lib.c b/xen/arch/arm/acpi/lib.c
> index 026bce9b73..cb114870ae 100644
> --- a/xen/arch/arm/acpi/lib.c
> +++ b/xen/arch/arm/acpi/lib.c
> @@ -24,10 +24,11 @@
>  #include <xen/acpi.h>
>  #include <xen/init.h>
>  #include <xen/mm.h>
> +#include <xen/pfn.h>
>  
>  #include <asm/fixmap.h>
>  
> -static bool fixmap_inuse;
> +static unsigned long fixmap_inuse;
>  
>  char *__acpi_map_table(paddr_t phys, unsigned long size)
>  {
> @@ -48,13 +49,15 @@ char *__acpi_map_table(paddr_t phys, unsigned long size)
>  
>      /* With the fixmap, we can only map one region at the time */
>      if ( fixmap_inuse )
> -        return NULL;
> -
> -    fixmap_inuse = true;
> +    {
> +        /* Unmap the previsous mapping */
> +        __acpi_unmap_table((void *)FIXMAP_ADDR(FIX_ACPI_BEGIN), fixmap_inuse);
> +    }
>  
>      size += offset;
>      mfn = maddr_to_mfn(phys);
>      idx = FIX_ACPI_BEGIN;
> +    fixmap_inuse = size;
>  
>      do {
>          set_fixmap(idx, mfn, PAGE_HYPERVISOR);
> @@ -87,7 +90,7 @@ bool __acpi_unmap_table(const void *ptr, unsigned long size)
>      ASSERT(size <= (FIXMAP_ADDR(FIX_ACPI_END) + PAGE_SIZE - vaddr));
>      ASSERT(fixmap_inuse);
>  
> -    fixmap_inuse = false;
> +    fixmap_inuse = 0;
>  
>      size += vaddr - FIXMAP_ADDR(FIX_ACPI_BEGIN);
>      idx = FIX_ACPI_BEGIN;
> -- 
> 2.43.0
> 

