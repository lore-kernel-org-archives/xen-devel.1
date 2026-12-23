Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAC5606A338
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcQoUhPG
Received: from list by lists.xenproject.org with outflank-mailman.1545743.1720792 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAEi-0003b9-Rt; Wed, 23 Dec 2026 00:29:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545743.1720792; Wed, 23 Dec 2026 00:29:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAEi-0003b2-OQ; Wed, 23 Dec 2026 00:29:44 +0000
Received: by outflank-mailman (input) for mailman id 1545743;
 Wed, 23 Dec 2026 00:29:43 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgAEh-0003au-ED
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:29:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgAEg-008scO-EV
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:29:42 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b15ae-bab6-0a2a0a5309dd-0a2a4502a00c-30
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:29:42 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b15f5-4900-0a2a45020019-ac6904feca5a-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:29:42 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 578F260576;
 Wed, 23 Dec 2026 00:29:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00D8A1F000D9;
 Wed, 23 Dec 2026 00:29:38 +0000 (UTC)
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
	s=k20260515; t=1797985780;
	bh=tjWfl369ajd26lLoZoKIsVcNnGWj9GYTjaH2QbkFIo4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=RcQoUhPGbCKpwuJ/wlJdtLhilqfl+stOvstC7TyOXxeZjGL22LNgHLPP/KnQ9EQT/
	 d3UM+KzyOJ+iKz0O7UWiS+Lxg1oVha+avkLLvBYXetBCNUoOmkWXiq3r6C9THwMNOp
	 U4AWKd96bXtd2XBHbkAL+ra1pMj/Z5XWDhYp7+fyKB3eiLc+5UveC1TTz50xnszqrn
	 JLUYGa3HCDOXH/xCDdUu3wHYvdV6CIRpZ0dX9BvEScULa4ELoFaVF9Ua+uR7SzDRrV
	 atM4ctP3fBf5B73q3dfTrSrTnxVTNE7Y1wTPsKoMMppPGy/NvR+s+4seFDhH6aB9of
	 35cYf2zp/LVFQ==
Date: Tue, 22 Dec 2026 16:29:38 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v4 17/30] xen/arm: Reflect physical NUMA node IDs in Dom0
 memory DT nodes
In-Reply-To: <20261221112107.338468-18-taka@valinux.co.jp>
Message-ID: <434729df-9b80-cc14-8e42-032c6c2974c0@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-18-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797985782-F972E6C6-EDF8CF94/0/0
X-purgate-type: clean
X-purgate-size: 8356
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 20 Dec 2026, Hirokazu Takahashi wrote:
> Extract the physical NUMA node ID for each memory bank allocated for Dom0
> and apply it to the corresponding memory node in the Dom0 Device Tree.
> This implementation maps the physical NUMA node IDs directly as Dom0's
> virtual NUMA node IDs.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
>  xen/arch/arm/domain_build.c           | 10 ++-
>  xen/common/device-tree/domain-build.c | 93 ++++++++++++++-------------
>  2 files changed, 56 insertions(+), 47 deletions(-)
> 
> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> index 5ea77632c4..58bff77ccf 100644
> --- a/xen/arch/arm/domain_build.c
> +++ b/xen/arch/arm/domain_build.c
> @@ -11,6 +11,7 @@
>  #include <xen/llc-coloring.h>
>  #include <xen/mm.h>
>  #include <xen/nodemask.h>
> +#include <xen/numa.h>
>  #include <xen/param.h>
>  #include <xen/domain_page.h>
>  #include <xen/sched.h>
> @@ -228,10 +229,12 @@ static bool __init insert_11_bank(struct domain *d,
>      int res;
>      mfn_t smfn;
>      paddr_t start, size;
> +    nodeid_t node;
>  
>      smfn = page_to_mfn(pg);
>      start = mfn_to_maddr(smfn);
>      size = pfn_to_paddr(1UL << order);
> +    node = mfn_to_nid(smfn);
>  
>      D11PRINT("Allocated %#"PRIpaddr"-%#"PRIpaddr" (%ldMB/%ldMB, order %d)\n",
>               start, start + size,
> @@ -258,6 +261,7 @@ static bool __init insert_11_bank(struct domain *d,
>      {
>          mem->bank[0].start = start;
>          mem->bank[0].size = size;
> +        set_numa_nodeid(&mem->bank[0], node);
>          mem->nr_banks = 1;
>          return true;
>      }
> @@ -267,7 +271,7 @@ static bool __init insert_11_bank(struct domain *d,
>          struct membank *bank = &mem->bank[i];
>  
>          /* If possible merge new memory into the start of the bank */
> -        if ( bank->start == start+size )
> +        if ( bank->start == start+size && get_numa_nodeid(bank) == node )

A chunk that ends exactly at bank->start but is on another node is now
not merged, and not inserted either, since the test below is "start +
size < bank->start". E.g. bank[0] = 1G-2G (node 1), bank[1] = 3G-4G,
chunk 0.5G-1G (node 0) ends up between them, and the banks are no longer
sorted. Please use "<=" there.

The "too small below bank 0" check has the same "<".


>          {
>              bank->start = start;
>              bank->size += size;
> @@ -275,7 +279,7 @@ static bool __init insert_11_bank(struct domain *d,
>          }
>  
>          /* If possible merge new memory onto the end of the bank */
> -        if ( start == bank->start + bank->size )
> +        if ( start == bank->start + bank->size && get_numa_nodeid(bank) == node )
>          {
>              bank->size += size;
>              return true;
> @@ -294,6 +298,7 @@ static bool __init insert_11_bank(struct domain *d,
>              mem->nr_banks++;
>              bank->start = start;
>              bank->size = size;
> +            set_numa_nodeid(bank, node);
>              return true;
>          }
>      }
> @@ -304,6 +309,7 @@ static bool __init insert_11_bank(struct domain *d,
>  
>          bank->start = start;
>          bank->size = size;
> +        set_numa_nodeid(bank, node);
>          mem->nr_banks++;
>          return true;
>      }
> diff --git a/xen/common/device-tree/domain-build.c b/xen/common/device-tree/domain-build.c
> index e58c340746..2a3565ea43 100644
> --- a/xen/common/device-tree/domain-build.c
> +++ b/xen/common/device-tree/domain-build.c
> @@ -541,15 +541,54 @@ static bool __init skip_memory_bank(const struct membank *bank, bool check_ram)
>      return check_ram && !is_in_host_ram(bank);
>  }
>  
> +static int __init make_memory_sibling_node(const struct kernel_info *kinfo,
> +                                           int addrcells,
> +                                           int sizecells,
> +                                           const struct membank *bank)
> +{
> +    void *fdt = kinfo->fdt;
> +    int res;
> +    uint64_t start = bank->start;
> +    uint64_t size = bank->size;
> +    __be32 reg[DT_MEM_NODE_REG_RANGE_SIZE];
> +    __be32 *cells = reg;
> +    nodeid_t node = get_numa_nodeid(bank);
> +    char name[32];
> +
> +    dt_dprintk("  Bank: %#" PRIx64 "->%#" PRIx64 " Node:%u\n",
> +               start, start + size, node);
> +
> +    snprintf(name, sizeof(name), "memory@%" PRIx64, start);
> +    res = fdt_begin_node(fdt, name);
> +    if ( res )
> +        return res;
> +
> +    dt_child_set_range(&cells, addrcells, sizecells, start, size);
> +    res = fdt_property_string(fdt, "device_type", "memory");
> +    if ( res )
> +        return res;
> +
> +    res = fdt_property(fdt, "reg", reg,
> +                       (addrcells + sizecells) * sizeof(*reg));
> +    if ( res )
> +        return res;
> +
> +#ifdef CONFIG_NUMA
> +    res = fdt_property_u32(fdt, "numa-node-id", node);
> +    if ( res )
> +        return res;
> +#endif /* CONFIG_NUMA */
> +
> +    res = fdt_end_node(fdt);
> +
> +    return res;
> +}
> +
>  int __init make_memory_node(const struct kernel_info *kinfo, int addrcells,
>                              int sizecells, const struct membanks *mem)
>  {
> -    void *fdt = kinfo->fdt;
>      unsigned int i;
> -    int res, reg_size = addrcells + sizecells;
> -    int nr_cells = 0;
> -    __be32 reg[DT_MEM_NODE_REG_RANGE_SIZE];
> -    __be32 *cells;
> +    int res = 0;
>      bool check_ram;
>  
>      if ( mem->nr_banks == 0 )
> @@ -571,53 +610,17 @@ int __init make_memory_node(const struct kernel_info *kinfo, int addrcells,
>  
>      dt_dprintk("Create memory node\n");
>  
> -    res = domain_fdt_begin_node(fdt, "memory", mem->bank[i].start);
> -    if ( res )
> -        return res;
> -
> -    res = fdt_property_string(fdt, "device_type", "memory");
> -    if ( res )
> -        return res;
> -
> -    cells = &reg[0];
>      for ( ; i < mem->nr_banks; i++ )
>      {
> -        u64 start = mem->bank[i].start;
> -        u64 size = mem->bank[i].size;
> -
>          if ( skip_memory_bank(&mem->bank[i], check_ram) )
>              continue;
>  
> -        nr_cells += reg_size;
> -        BUG_ON(nr_cells > ARRAY_SIZE(reg));
> -        dt_child_set_range(&cells, addrcells, sizecells, start, size);
> -    }
> -
> -    /*
> -     * static shared memory banks need to be listed as /memory node, so when
> -     * this function is handling the normal memory, add the banks.
> -     */
> -    if ( mem == kernel_info_get_mem_const(kinfo) )
> -        shm_mem_node_fill_reg_range(kinfo, reg, &nr_cells, addrcells,
> -                                    sizecells);

Static shared memory banks are no longer in any memory node. Later
patches adds them back for the hwdom only. Dom0less domUs
(prepare_dtb_domU()) do not get them back.



> -    for ( cells = reg, i = 0; cells < reg + nr_cells; i++, cells += reg_size )
> -    {
> -        uint64_t start = dt_read_number(cells, addrcells);
> -        uint64_t size = dt_read_number(cells + addrcells, sizecells);
> -
> -        dt_dprintk("  Bank %u: %#"PRIx64"->%#"PRIx64"\n",
> -                   i, start, start + size);
> +        res = make_memory_sibling_node(kinfo, addrcells, sizecells,
> +                                       &mem->bank[i]);

Each bank is now a separate memory@ node of up to ~96 bytes (name,
device_type, reg, numa-node-id), but HWDOM_FDT_EXTRA_SIZE still reserves
16 bytes per bank, and DOMU_DTB_SIZE is unchanged.  With many reserved
or static-mem banks the FDT might run out of space again (see
ad6f396a3f03). Please increase the size of both accounting for  full
memory@ node per bank.

Reserved-memory banks all get numa-node-id 0, even when they lie in
another node's RAM. Please use the node of the host RAM bank containing
them if possible.


> +        if ( res )
> +            return res;
>      }
>  
> -    dt_dprintk("(reg size %d, nr cells %d)\n", reg_size, nr_cells);
> -
> -    res = fdt_property(fdt, "reg", reg, nr_cells * sizeof(*reg));
> -    if ( res )
> -        return res;
> -
> -    res = fdt_end_node(fdt);
> -
>      return res;
>  }
>  
> -- 
> 2.43.0
> 

