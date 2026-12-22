Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21997606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcNnkioy
Received: from list by lists.xenproject.org with outflank-mailman.1545661.1720676 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9dK-0000Je-Uq; Tue, 22 Dec 2026 23:51:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545661.1720676; Tue, 22 Dec 2026 23:51:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9dK-0000JX-Rh; Tue, 22 Dec 2026 23:51:06 +0000
Received: by outflank-mailman (input) for mailman id 1545661;
 Tue, 22 Dec 2026 23:51:05 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg9dJ-0000JR-Bh
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:51:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9dI-006md3-HE
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:51:04 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0c71-8faa-0a2a0a5109dd-0a2a4508d664-44
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:51:04 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0ce6-f659-0a2a45080019-aceafc1fa5e6-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:51:04 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3518843C1A;
 Tue, 22 Dec 2026 23:51:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AF5C1F000D9;
 Tue, 22 Dec 2026 23:51:00 +0000 (UTC)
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
	s=k20260515; t=1797983462;
	bh=ti4k+5n1IHRXgWOHG6Qj/rOFENrhP7dpo0ATQLcwm6o=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=QcNnkioyscOAGcy2TOo8wsCb3q8P6qBwM1p+3DFtDrS7ORN60/GsLfNx9QLm13uGB
	 +shl+N+i4qR9W7w+Cv24b4vBjbg/QbEPMj+4lxd5E9+VswyZPz29RvRKTgd1MMJMtA
	 OGtNL3r/9IgNaTi7CjZdjkfwtTsxzwvSST6CZ1WIUDJGAPVSnlYO6q3A4do8xe6G2l
	 bngY7syj27DA3/h88IoDkyMPZBJS2xG8yp3XixbI8QOwtBoLI6aX9hfBiEkn1alx1x
	 ezkbbcb0C+OsY9VCK8Cjlya8OOEiiphb4UJ2Ul+BipgNcEKGo6RWorGSuYlG9nP4vx
	 5jjko2G8Js4OQ==
Date: Tue, 22 Dec 2026 15:50:58 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Jan Beulich <jan@xenproject.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
Subject: Re: [PATCH v4 03/30] xen/arm: Map populated CPUs to their respective
 NUMA nodes
In-Reply-To: <20261221112107.338468-4-taka@valinux.co.jp>
Message-ID: <1748e65c-04d8-e2f7-84b1-05c7bea6f8f8@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-4-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1797983464-CCF4F87B-1397972A/0/0
X-purgate-type: clean
X-purgate-size: 4437
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Map the populated CPUs to their respective NUMA nodes. The NUMA
> node ID for each CPU is retrieved from the Device Tree.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>

Probably this should be the patch with:

  select HAS_GENERIC_NUMA if ARM_64


> ---
> Changes in v4:
> - Allow the boot CPU to belong to a NUMA node other than node 0.
> - Validate `numa-node-id` values for memory and CPU nodes.
> 
>  xen/arch/arm/smpboot.c | 40 ++++++++++++++++++++++++++++++++++++++++
>  xen/include/xen/numa.h |  3 +++
>  2 files changed, 43 insertions(+)
> 
> diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
> index 9db1021ea6..1ae1dde3b8 100644
> --- a/xen/arch/arm/smpboot.c
> +++ b/xen/arch/arm/smpboot.c
> @@ -151,6 +151,8 @@ void __init smp_prepare_boot_cpu(void)
>      cpumask_set_cpu(0, &cpu_online_map);
>      cpumask_set_cpu(0, &cpu_possible_map);
>      cpu_logical_map(0) = READ_SYSREG(MPIDR_EL1) & MPIDR_HWID_MASK;
> +    numa_set_node(0, 0);
> +    numa_add_cpu(0);
>  }
>  
>  /* Parse the device tree and build the logical map array containing
> @@ -170,6 +172,9 @@ static void __init dt_smp_init_cpus(void)
>      };
>      bool bootcpu_valid = false;
>      int rc;
> +#ifdef CONFIG_DEVICE_TREE_NUMA
> +    static nodeid_t __initdata cpu_to_numa[NR_CPUS];
> +#endif /* CONFIG_DEVICE_TREE_NUMA */
>  
>      mpidr = system_cpuinfo.mpidr.bits & MPIDR_HWID_MASK;
>  
> @@ -289,8 +294,39 @@ static void __init dt_smp_init_cpus(void)
>           * even if arch_cpu_init() fails (e.g. due to a missing enable-method).
>           */
>          if ( (rc >= 0) || (i == 0) )
> +        {
>              /* Pass the info to dt_init_cpu_topology() */
>              map_cpu_to_dt_node(i, cpu);
> +
> +#ifdef CONFIG_DEVICE_TREE_NUMA
> +            {
> +                unsigned int nid;
> +
> +                if ( numa_disabled() ||
> +                     !dt_property_read_u32(cpu, "numa-node-id", &nid) )
> +                    nid = 0; /* default node */
> +
> +                if ( nid >= MAX_NUMNODES )
> +                {
> +                    printk(XENLOG_WARNING
> +                           "Numa node id %u exceeds maximum value\n", nid);
> +                    nid = 0;
> +                }
> +
> +                if ( (i == 0) && (nid != 0) )

A CPU can still name a node that is not online (e.g. a node ID no
memory node uses). Please fall back before using it:

    if ( !node_online(nid) )
    {
        printk(XENLOG_WARNING
               "%s: NUMA node %u is not online, using node %u\n",
               dt_node_full_name(cpu), nid,
               first_node(node_online_map));
        nid = first_node(node_online_map);
      


> +                {
> +                    printk(XENLOG_WARNING
> +                           "The boot cpu belongs to Numa node %u\n", nid);
> +
> +                    clear_node_cpumask(0);
> +                    numa_set_node(0, nid);
> +                    numa_add_cpu(0);
> +                }
> +
> +                cpu_to_numa[i] = nid;
> +            }
> +#endif /* CONFIG_DEVICE_TREE_NUMA */
> +        }
>      }
>  
>      if ( !bootcpu_valid )
> @@ -305,6 +341,10 @@ static void __init dt_smp_init_cpus(void)
>      {
>          cpumask_set_cpu(i, &cpu_possible_map);
>          cpu_logical_map(i) = tmp_map[i];
> +#ifdef CONFIG_DEVICE_TREE_NUMA
> +        numa_set_node(i, cpu_to_numa[i]);
> +        numa_add_cpu(i);
> +#endif /* CONFIG_DEVICE_TREE_NUMA */

Without DEVICE_TREE_NUMA (e.g. an ACPI NUMA boot) the secondary CPUs
are never added to node_to_cpumask[]. I think we also need:

    #ifdef CONFIG_DEVICE_TREE_NUMA
            numa_set_node(i, cpu_to_numa[i]);
    #else   
            numa_set_node(i, 0);
    #endif  
            numa_add_cpu(i);


>      }
>  }
>  
> diff --git a/xen/include/xen/numa.h b/xen/include/xen/numa.h
> index f58f9f9326..0c24b65bb9 100644
> --- a/xen/include/xen/numa.h
> +++ b/xen/include/xen/numa.h
> @@ -158,6 +158,9 @@ static inline nodeid_t mfn_to_nid(mfn_t mfn)
>      return 0;
>  }
>  
> +#define numa_set_node(cpu, node)
> +#define numa_add_cpu(cpu)
> +
>  static inline void numa_initmem_init(unsigned long start_pfn,
>                                       unsigned long end_pfn) {}
>  
> -- 
> 2.43.0
> 

