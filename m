Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AFB606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxHnM+PV
Received: from list by lists.xenproject.org with outflank-mailman.1517861.1706604 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xalQ7-0004ck-4J; Tue, 08 Dec 2026 02:59:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517861.1706604; Tue, 08 Dec 2026 02:59:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xalQ7-0004cd-17; Tue, 08 Dec 2026 02:59:11 +0000
Received: by outflank-mailman (input) for mailman id 1517861;
 Tue, 08 Dec 2026 02:59:10 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xalQ6-0004cP-8t
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 02:59:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xalQ5-009fLD-MA
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 03:59:09 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b17727d-2eae-0a2a0a5409dd-0a2a4505bbe0-0
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 03:59:09 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b17727c-4cb1-0a2a45050019-ac6904fec364-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 03:59:09 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 420C1620D0;
 Tue,  8 Dec 2026 02:59:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D542A1F00A04;
 Tue,  8 Dec 2026 02:59:06 +0000 (UTC)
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
	s=k20260515; t=1796698748;
	bh=qNAAMA+m+kBLODcotJIenRvsnp8vF+gzk8Y5WG/Q+10=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=CxHnM+PVFVyNP2mBuGTRH/66RvsgTkca3OzyofqeKik0ONxA/sXIOPl4QAxKWmZjY
	 Kg3ybsqei9HUp648SWMYINSQ8/8okB1w4d8I/p90f++Z67Ohy+GrfuHROPbLfLYvdo
	 +6NZ9hdJXm+r8KxsN2IFkGyn9UzPzPtVDBMIn/lxrqmHZ9xNNUcvGKKQZY76/HQvrm
	 A/uudWtahlIngbPG38EOAwWesQDbsqiFPR1MfORIqC78KAgL10yti0Z/lqLbykmEdL
	 Cbc4zgeEnGmUyVRGTGR1mM8rOWZHcuztdxWpcR53b9i83GYtMJxslBFv35y62w9HZe
	 xr8NZtGZMEkuA==
Date: Mon, 7 Dec 2026 18:59:05 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v3] xen/arm: acpi: Fix off-by-one in __acpi_unmap_table()
 ASSERT
In-Reply-To: <20261207140418.277124-1-taka@valinux.co.jp>
Message-ID: <1629a900-18b4-0ae7-09d1-e0ceeb29019a@kernel.org>
References: <20261207140418.277124-1-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1796698749-F5EA92A1-A44B0137/0/0
X-purgate-type: clean
X-purgate-size: 1135
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026, Hirokazu Takahashi wrote:
> An ASSERT is triggered when mapping and unmapping a table large enough
> to reach the very end of the ACPI fixmap area.
> 
> Fixes: 4d625ff3c3a9 ("xen/arm: acpi: The fixmap area should always be cleared during failure/unmap")
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>

committed with Michal's ack


> ---
> Changes in v3:
>  - Add Fixes line.
> 
>  xen/arch/arm/acpi/lib.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/xen/arch/arm/acpi/lib.c b/xen/arch/arm/acpi/lib.c
> index 736cf09eca..026bce9b73 100644
> --- a/xen/arch/arm/acpi/lib.c
> +++ b/xen/arch/arm/acpi/lib.c
> @@ -84,7 +84,7 @@ bool __acpi_unmap_table(const void *ptr, unsigned long size)
>      ASSERT((vaddr & PAGE_MASK) == FIXMAP_ADDR(FIX_ACPI_BEGIN));
>  
>      /* The region allocated fit in the ACPI fixmap region. */
> -    ASSERT(size < (FIXMAP_ADDR(FIX_ACPI_END) + PAGE_SIZE - vaddr));
> +    ASSERT(size <= (FIXMAP_ADDR(FIX_ACPI_END) + PAGE_SIZE - vaddr));
>      ASSERT(fixmap_inuse);
>  
>      fixmap_inuse = false;
> -- 
> 2.43.0
> 

