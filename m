Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196A5606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBm7J/xX
Received: from list by lists.xenproject.org with outflank-mailman.1545626.1720642 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9H4-0003X6-LX; Tue, 22 Dec 2026 23:28:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545626.1720642; Tue, 22 Dec 2026 23:28:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9H4-0003Wz-Hb; Tue, 22 Dec 2026 23:28:06 +0000
Received: by outflank-mailman (input) for mailman id 1545626;
 Tue, 22 Dec 2026 23:28:05 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg9H3-0003Wt-DS
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:28:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9H2-008krM-MY
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:28:04 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0701-e002-0a2a0a5209dd-0a2a4505cc76-48
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:28:00 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b077e-4cb1-0a2a45050019-aceafc1fc236-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:27:59 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 984C943C9B;
 Tue, 22 Dec 2026 23:27:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBCF41F000D9;
 Tue, 22 Dec 2026 23:27:55 +0000 (UTC)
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
	s=k20260515; t=1797982077;
	bh=HOy7532D9BAwr6ERbrITSw60HEY+cEH3qQGIQYbi6T8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=LBm7J/xX4xXVutm/H+4QOyc7FJyEJ4laACio+thkdRe0t01m2wJa6ye0U5pKWbFSd
	 y4M/o9n+TNULhIC4KrL57Q0RhlHh4GCrJoZVnnA0R2KslgXaq3/ufUAmyPbVIHGnO7
	 Qx1tSEuYfUWMf1NBbkm8n3nM5CFu0xrzXfn0cJb77A+fuALoDaPz8HBQutZc09kAk6
	 rf4Bb6/pKuTp0tbOo7SW7VJ+l2PVTddoa2WwokatTOo/OIwhG5gNxSp0C/YjAZKdk8
	 zEOCeVyeE6ZxkN0VQj6mPaz7GX04ECvoWOwjWXkYdMWp8CA6gWzqj4x2MIdMvncI/E
	 JG2HJGNIGMJUA==
Date: Tue, 22 Dec 2026 15:27:54 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Jan Beulich <jan@xenproject.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH v4 01/30] xen/arm: Introduce minimal NUMA helper
 functions
In-Reply-To: <20261221112107.338468-2-taka@valinux.co.jp>
Message-ID: <d5ff4136-b949-1b97-3e92-ee2c780d9235@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-2-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1797982080-724B42A1-E8860D13/0/0
X-purgate-type: clean
X-purgate-size: 3457
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Provide a minimal set of NUMA helper functions for Xen on ARM.
> Actual NUMA information will be populated from either the Device
> Tree or ACPI tables in subsequent patches.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v4:
> - Move prototypes of functions required when NUMA is enabled from the
>   x86-specific header to the common `xen/include/xen/numa.h` header.
> 
>  xen/arch/arm/Makefile           |  1 +
>  xen/arch/arm/include/asm/numa.h |  8 ++++++
>  xen/arch/arm/numa.c             | 45 +++++++++++++++++++++++++++++++++
>  xen/arch/x86/include/asm/numa.h |  3 ---
>  xen/include/xen/dt-numa.h       | 17 +++++++++++++
>  xen/include/xen/numa.h          |  8 ++++++
>  6 files changed, 79 insertions(+), 3 deletions(-)
>  create mode 100644 xen/arch/arm/include/asm/numa.h
>  create mode 100644 xen/arch/arm/numa.c
>  create mode 100644 xen/include/xen/dt-numa.h
> 
> diff --git a/xen/arch/arm/Makefile b/xen/arch/arm/Makefile
> index 2e4fcd4350..8b718e623d 100644
> --- a/xen/arch/arm/Makefile
> +++ b/xen/arch/arm/Makefile
> @@ -43,6 +43,7 @@ obj-$(CONFIG_LLC_COLORING) += llc-coloring.o
>  obj-$(CONFIG_VM_EVENT) += mem_access.o
>  obj-y += mm.o
>  obj-$(CONFIG_VM_EVENT) += monitor.o
> +obj-$(CONFIG_NUMA) += numa.o
>  obj-y += p2m.o
>  obj-y += platform.o
>  obj-y += platform_hypercall.o
> diff --git a/xen/arch/arm/include/asm/numa.h b/xen/arch/arm/include/asm/numa.h
> new file mode 100644
> index 0000000000..c74c2a9c0c
> --- /dev/null
> +++ b/xen/arch/arm/include/asm/numa.h
> @@ -0,0 +1,8 @@
> +#ifndef _ASM_ARM_NUMA_H
> +#define _ASM_ARM_NUMA_H 1
> +
> +#include <xen/types.h>
> +
> +typedef uint8_t nodeid_t;
> +
> +#endif /* _ASM_ARM_NUMA_H */
> diff --git a/xen/arch/arm/numa.c b/xen/arch/arm/numa.c
> new file mode 100644
> index 0000000000..d3a332fb5d
> --- /dev/null
> +++ b/xen/arch/arm/numa.c
> @@ -0,0 +1,45 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Helper functions for ARM NUMA.
> + */
> +
> +#include <xen/bootinfo.h>
> +#include <xen/dt-numa.h>
> +#include <xen/init.h>
> +#include <xen/numa.h>
> +
> +#if CONFIG_ACPI_NUMA
> +#error "ACPI NUMA isn't supported yet."
> +#endif /* CONFIG_ACPI_NUMA */
> +
> +bool arch_numa_disabled(void)
> +{
> +    return false;
> +}
> +
> +unsigned int numa_node_to_arch_nid(nodeid_t n)
> +{
> +    return numa_node_to_dt_nid(n);
> +}
> +
> +uint8_t __node_distance(nodeid_t a, nodeid_t b)
> +{
> +    return 10;  /* temporary */
> +}
> +
> +int __init arch_numa_setup(const char *opt)
> +{
> +    /* parse "numa=" option */
> +    return 0;
> +}
> +
> +bool __init arch_numa_unavailable(void)
> +{
> +    return false;
> +}
> +
> +void __init numa_fw_bad(void)
> +{
> +    printk(KERN_ERR "%s NUMA info is broken\n", numa_fw_nid_name);
> +}

numa_fw_bad() only prints a message: NUMA stays enabled, and the rest
of the series keeps using the firmware data it has just reported as
as bad. On x86 it disables NUMA, please do the same here, e.g.:

static bool __ro_after_init numa_fw_broken;

bool arch_numa_disabled(void)
{
    return numa_fw_broken;
}
    
bool __init arch_numa_unavailable(void)
{
    return numa_fw_broken;
}
    
void __init numa_fw_bad(void)
{
    printk(KERN_ERR "%s NUMA info is broken\n", numa_fw_nid_name);
    numa_fw_broken = true;
}


