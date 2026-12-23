Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20245606A684
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtNC3X2R
Received: from list by lists.xenproject.org with outflank-mailman.1545798.1720855 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAeY-0002ZX-4O; Wed, 23 Dec 2026 00:56:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545798.1720855; Wed, 23 Dec 2026 00:56:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAeY-0002ZQ-1G; Wed, 23 Dec 2026 00:56:26 +0000
Received: by outflank-mailman (input) for mailman id 1545798;
 Wed, 23 Dec 2026 00:56:24 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgAeW-0002ZK-BE
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:56:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgAeV-000WTx-Oa
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:56:23 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1c05-2eae-0a2a0a5409dd-0a2a4502a5c6-32
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:56:23 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1c36-4900-0a2a45020019-ac6904fee4b4-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:56:23 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1701E601BF;
 Wed, 23 Dec 2026 00:56:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F1331F000D9;
 Wed, 23 Dec 2026 00:56:20 +0000 (UTC)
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
	s=k20260515; t=1797987381;
	bh=ek7x2FoHJUNdt+vy7xPR44vyZmAFf5i/WTy6wdO9wRY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=YtNC3X2RTD8mwQeAUHhiMmuGyXnWf9WVArJDNYrmc5KPJdty/oIA+VRjSlrip1QF1
	 lVC5uQMRo7I8+e7bHZQ3dezZOpBQmtLJHuJ6p1nVY7IsGe2ScFHmNapOFDwHYMx2yH
	 4c52JXFPfVW6hVx+Wt6Ectq9dNBdOZaSQ8qH20r60RO3zvHgVKC0Kodh0LLcUeMCLh
	 54MDHFYCmHAAhkxOYDRe+THN/St8zM6woVq784cVaFkT8jKOyPhYOHPELO0P5IwZqa
	 qvUxKEzGZub02fDpqxJ92O96rrSQotf4jGiK20jRyipIOcLSD8g4VFOMXl4BAYK0Jl
	 j4tE5DNc8dl/A==
Date: Tue, 22 Dec 2026 16:56:19 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v4 24/30] xen/arm: acpi: Generate SRAT for Dom0
In-Reply-To: <20261221112107.338468-25-taka@valinux.co.jp>
Message-ID: <6915a7de-716d-af95-5d27-1a36d4b77085@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-25-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797987383-F13836C6-FD4CA1EF/0/0
X-purgate-type: clean
X-purgate-size: 9784
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Generate a modified SRAT for Dom0 when booting with ACPI so that
> Dom0 can recognize its NUMA topology.
> Preserve the host SRAT subtables except for GICC Affinity entries,
> which are replaced with entries for Dom0's vCPUs using each vCPU
> ID as the ACPI Processor UID and the PXM of its assigned NUMA node.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v4:
> - Support passing NUMA information to Xen when booting via ACPI as well.
> 
>  xen/arch/arm/acpi/domain_build.c        | 151 ++++++++++++++++++++++++
>  xen/arch/arm/domain_build.c             |   3 +-
>  xen/arch/arm/include/asm/acpi.h         |   3 +
>  xen/arch/arm/include/asm/domain_build.h |   3 +
>  4 files changed, 158 insertions(+), 2 deletions(-)
> 
> diff --git a/xen/arch/arm/acpi/domain_build.c b/xen/arch/arm/acpi/domain_build.c
> index 1bd4536aa5..cd2783825a 100644
> --- a/xen/arch/arm/acpi/domain_build.c
> +++ b/xen/arch/arm/acpi/domain_build.c
> @@ -19,6 +19,7 @@
>  #include <xen/iocap.h>
>  #include <xen/device_tree.h>
>  #include <xen/libfdt/libfdt.h>
> +#include <xen/numa.h>
>  #include <acpi/actables.h>
>  #include <asm/domain_build.h>
>  
> @@ -326,6 +327,21 @@ static int __init acpi_create_xsdt(struct domain *d, struct membank tbl_add[])
>                             ACPI_SIG_FADT, tbl_add[TBL_FADT].start);
>      acpi_xsdt_modify_entry(xsdt->table_offset_entry, entry_count,
>                             ACPI_SIG_MADT, tbl_add[TBL_MADT].start);
> +#ifdef CONFIG_ACPI_NUMA
> +    if ( tbl_add[TBL_SRAT].size )
> +        acpi_xsdt_modify_entry(xsdt->table_offset_entry, entry_count,
> +                               ACPI_SIG_SRAT, tbl_add[TBL_SRAT].start);
> +    else
> +#endif /* CONFIG_ACPI_NUMA */
> +    {
> +        if ( acpi_xsdt_remove_entry(xsdt->table_offset_entry, &entry_count,
> +                                    ACPI_SIG_SRAT) )
> +            table_size -= sizeof(uint64_t);
> +        if ( acpi_xsdt_remove_entry(xsdt->table_offset_entry, &entry_count,
> +                                    ACPI_SIG_SLIT) )
> +            table_size -= sizeof(uint64_t);
> +    }
> +
>      if ( acpi_xsdt_remove_entry(xsdt->table_offset_entry, &entry_count,
>                                  ACPI_SIG_PPTT) )
>          table_size -= sizeof(uint64_t);
> @@ -379,6 +395,136 @@ static int __init acpi_create_stao(struct domain *d, struct membank tbl_add[])
>      return 0;
>  }
>  
> +#ifdef CONFIG_ACPI_NUMA
> +static size_t __init estimate_srat_size(const struct domain *d)
> +{
> +    struct acpi_table_header *table = NULL;
> +    const uint8_t *ptr, *end;
> +    size_t size = sizeof(struct acpi_table_srat);
> +    acpi_status status;
> +
> +    if ( numa_disabled() )
> +        return 0;

When Xen rejects the host SRAT, it runs as a single fake node, but
numa_disabled() is still false (numa_fw_bad() only prints a message
on Arm). So Dom0 still gets a copy of the bad SRAT.

Fixing numa_fw_bad() as suggested on patch 1 solves it. Checking
num_online_nodes() < 2 here as well would also work.


> +    status = acpi_get_table(ACPI_SIG_SRAT, 0, &table);
> +    if ( ACPI_FAILURE(status) )
> +        return 0;
> +
> +    ptr = (const uint8_t *)table + sizeof(struct acpi_table_srat);
> +    end = (const uint8_t *)table + table->length;
> +
> +    while ( ptr + sizeof(struct acpi_subtable_header) <= end )
> +    {
> +        const struct acpi_subtable_header *sub =
> +            (const struct acpi_subtable_header *)ptr;
> +
> +        if ( sub->length < sizeof(*sub) || ptr + sub->length > end )
> +            break;
> +
> +        if ( sub->type != ACPI_SRAT_TYPE_GICC_AFFINITY )
> +            size += sub->length;
> +
> +        ptr += sub->length;
> +    }
> +
> +    size += d->max_vcpus * sizeof(struct acpi_srat_gicc_affinity);
> +
> +    return size;
> +}
> +
> +static int __init acpi_create_srat(struct domain *d, struct membank tbl_add[])
> +{
> +    struct acpi_table_header *table = NULL;
> +    struct acpi_table_srat *srat;
> +    const uint8_t *ptr, *end;
> +    u32 offset = acpi_get_table_offset(tbl_add, TBL_SRAT);
> +    u32 table_size;
> +    u8 *base_ptr, *dst, checksum;
> +    unsigned int i;
> +    acpi_status status;
> +
> +    if ( numa_disabled() )
> +        return 0;
> +
> +    status = acpi_get_table(ACPI_SIG_SRAT, 0, &table);
> +    if ( ACPI_FAILURE(status) )
> +        return 0;
> +
> +    base_ptr = d->arch.efi_acpi_table + offset;
> +    memcpy(base_ptr, table, sizeof(struct acpi_table_srat));
> +    dst = base_ptr + sizeof(struct acpi_table_srat);
> +
> +    /*
> +     * Copy all SRAT subtables (e.g. Memory Affinity, GIC ITS Affinity)
> +     * except host GICC Affinity entries, which will be replaced with
> +     * entries matching Dom0's vCPUs.
> +     */
> +    ptr = (const uint8_t *)table + sizeof(struct acpi_table_srat);
> +    end = (const uint8_t *)table + table->length;
> +
> +    while ( ptr + sizeof(struct acpi_subtable_header) <= end )
> +    {
> +        const struct acpi_subtable_header *sub =
> +            (const struct acpi_subtable_header *)ptr;
> +
> +        if ( sub->length < sizeof(*sub) || ptr + sub->length > end )
> +            break;
> +
> +        if ( sub->type != ACPI_SRAT_TYPE_GICC_AFFINITY )
> +        {
> +            memcpy(dst, sub, sub->length);
> +            dst += sub->length;
> +        }
> +
> +        ptr += sub->length;
> +    }
> +
> +    /*
> +     * Generate GICC Affinity structures for Dom0 vCPUs.
> +     * gicv2_make_hwdom_madt() and gicv3_make_hwdom_madt() set each vCPU's
> +     * MADT GICC UID to its vCPU ID (0 .. d->max_vcpus - 1), so use the
> +     * same ID for acpi_processor_uid here.
> +     */
> +    for ( i = 0; i < d->max_vcpus; i++ )
> +    {
> +        struct acpi_srat_gicc_affinity *gicc_aff =
> +            (struct acpi_srat_gicc_affinity *)dst;
> +        nodeid_t node = map_vcpu_to_node(d, i);
> +
> +        memset(gicc_aff, 0, sizeof(*gicc_aff));
> +        gicc_aff->header.type = ACPI_SRAT_TYPE_GICC_AFFINITY;
> +        gicc_aff->header.length = sizeof(*gicc_aff);
> +        gicc_aff->proximity_domain = numa_node_to_pxm(node);
> +        gicc_aff->acpi_processor_uid = i;
> +        gicc_aff->flags = ACPI_SRAT_GICC_ENABLED;
> +
> +        dst += sizeof(*gicc_aff);
> +    }
> +
> +    table_size = dst - base_ptr;
> +    srat = (struct acpi_table_srat *)base_ptr;
> +    srat->header.length = table_size;
> +    srat->header.checksum = 0;
> +    checksum = acpi_tb_checksum(ACPI_CAST_PTR(u8, srat), table_size);
> +    srat->header.checksum -= checksum;
> +
> +    tbl_add[TBL_SRAT].start = d->arch.efi_acpi_gpa + offset;
> +    tbl_add[TBL_SRAT].size = table_size;
> +
> +    return 0;
> +}
> +#else /* CONFIG_ACPI_NUMA */
> +static inline size_t estimate_srat_size(const struct domain *d)
> +{
> +    return 0;
> +}
> +
> +static inline int acpi_create_srat(struct domain *d, struct membank tbl_add[])
> +{
> +    return 0;
> +}
> +#endif /* CONFIG_ACPI_NUMA */
> +
>  static int __init acpi_create_madt(struct domain *d, struct membank tbl_add[])
>  {
>      struct acpi_table_header *table = NULL;
> @@ -485,6 +631,7 @@ static int __init estimate_acpi_efi_size(struct domain *d,
>  
>      acpi_len = ROUNDUP(sizeof(struct acpi_table_fadt), 8);
>      acpi_len += ROUNDUP(sizeof(struct acpi_table_stao), 8);
> +    acpi_len += ROUNDUP(estimate_srat_size(d), 8);
>  
>      madt_size = gic_get_hwdom_madt_size(d);
>      acpi_len += ROUNDUP(madt_size, 8);
> @@ -566,6 +713,10 @@ int __init prepare_acpi(struct domain *d, struct kernel_info *kinfo)
>      if ( rc != 0 )
>          return rc;
>  
> +    rc = acpi_create_srat(d, tbl_add);
> +    if ( rc != 0 )
> +        return rc;
> +
>      rc = acpi_create_xsdt(d, tbl_add);
>      if ( rc != 0 )
>          return rc;
> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> index 1e15d0afb0..9e6d82beed 100644
> --- a/xen/arch/arm/domain_build.c
> +++ b/xen/arch/arm/domain_build.c
> @@ -1399,8 +1399,7 @@ int __init make_psci_node(void *fdt)
>  /*
>   * Map vCPU IDs to NUMA node IDs
>   */
> -static nodeid_t __init map_vcpu_to_node(const struct domain *d,
> -                                         unsigned int vcpu_id)
> +nodeid_t __init map_vcpu_to_node(const struct domain *d, unsigned int vcpu_id)
>  {
>      unsigned int nr_nodes = nodes_weight(d->node_affinity);
>      unsigned int vcpus_per_node = (d->max_vcpus + nr_nodes - 1) / nr_nodes;
> diff --git a/xen/arch/arm/include/asm/acpi.h b/xen/arch/arm/include/asm/acpi.h
> index 13756dd341..a3df348d95 100644
> --- a/xen/arch/arm/include/asm/acpi.h
> +++ b/xen/arch/arm/include/asm/acpi.h
> @@ -33,6 +33,9 @@ typedef enum {
>      TBL_FADT,
>      TBL_MADT,
>      TBL_STAO,
> +#ifdef CONFIG_ACPI_NUMA
> +    TBL_SRAT,
> +#endif /* CONFIG_ACPI_NUMA */
>      TBL_XSDT,
>      TBL_RSDP,
>      TBL_EFIT,
> diff --git a/xen/arch/arm/include/asm/domain_build.h b/xen/arch/arm/include/asm/domain_build.h
> index 85cf46a958..55d178c0e1 100644
> --- a/xen/arch/arm/include/asm/domain_build.h
> +++ b/xen/arch/arm/include/asm/domain_build.h
> @@ -2,6 +2,7 @@
>  #define __ASM_DOMAIN_BUILD_H__
>  
>  #include <xen/fdt-kernel.h>
> +#include <xen/numa.h>
>  #include <xen/sched.h>
>  
>  typedef __be32 gic_interrupt_t[3];
> @@ -33,6 +34,8 @@ static inline bool has_v8r_vmsa_support(void)
>  }
>  #endif /* CONFIG_MPU */
>  
> +nodeid_t map_vcpu_to_node(const struct domain *d, unsigned int vcpu_id);
> +
>  #endif
>  
>  /*
> -- 
> 2.43.0
> 

