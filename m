Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E52606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nczL8Ugm
Received: from list by lists.xenproject.org with outflank-mailman.1545756.1720810 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgALw-0005bP-Me; Wed, 23 Dec 2026 00:37:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545756.1720810; Wed, 23 Dec 2026 00:37:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgALw-0005bD-Jo; Wed, 23 Dec 2026 00:37:12 +0000
Received: by outflank-mailman (input) for mailman id 1545756;
 Wed, 23 Dec 2026 00:37:11 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgALv-0005b7-7B
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:37:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgALu-008tlb-KX
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:37:10 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b17b6-8faa-0a2a0a5109dd-0a2a4501ad16-0
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:37:10 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b17b5-5bcc-0a2a45010019-ac6904fede90-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:37:10 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DB9DD60616;
 Wed, 23 Dec 2026 00:37:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FE561F000D9;
 Wed, 23 Dec 2026 00:37:06 +0000 (UTC)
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
	s=k20260515; t=1797986228;
	bh=WH2dZa4CmFYUY3rf47SNkwebFd1ct0QgoHzGWxHsFEA=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=nczL8UgmDlAzkDI9Z180HROI8sL09vy9hd3lW5Xtcx4MJOSd4ax757Qj7j/XHGuQL
	 UUomZ/JZNtpLOzxaE/UdknGrEie3mevL1QVdTsCWLbEwd2+g9FlOLYp58fpl9wvqUZ
	 1DnqpWDjuoO5m7/amVFKdRKg/dKY5l/Uf0y3PMnO7amfGUyvYpCodgtDSNEwX7EiEp
	 CtYvll3Rzr8RQUz3a7VJoXw2TKbu7qfYrTIfnm1oUXwduL+85UismoyshPjsFexoNM
	 OSVjQ9HE0tTFpCXM+r3E3Xj/i1LEUmIYYwAzE6GmqJTaTdrQufOJc9ytc85YqK/jFG
	 eT/EPsvuSfSug==
Date: Tue, 22 Dec 2026 16:37:05 -0800 (PST)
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
    Teddy Astie <teddy.astie@vates.tech>, Dario Faggioli <dfaggioli@suse.com>, 
    Juergen Gross <jgross@suse.com>, George Dunlap <gwd@xenproject.org>
Subject: Re: [PATCH v4 19/30] xen/sched: enable dom0_nodes=relaxed option
 for ARM
In-Reply-To: <20261221112107.338468-20-taka@valinux.co.jp>
Message-ID: <a1d78873-78df-c75c-7d44-1fb742af06cf@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-20-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797986230-BEAD05FD-A5D9DAFC/0/0
X-purgate-type: clean
X-purgate-size: 4533
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> On ARM Xen, similar to x86, specifying the dom0_nodes=relaxed option
> allows you to control scheduler behavior. When the relaxed option is
> enabled, if the physical CPUs of a specific NUMA node are under high
> load, vCPUs assigned to that node can migrate to other NUMA nodes
> with lighter load.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v4:
> - With `dom0_nodes=relaxed`, allow migrating vCPUs from heavily loaded
>   nodes to less loaded nodes, matching x86 Xen.
> 
>  xen/arch/arm/domain_build.c | 9 ++++++++-
>  xen/arch/x86/dom0_build.c   | 2 --
>  xen/common/domain.c         | 3 +++
>  xen/common/sched/core.c     | 4 +---
>  4 files changed, 12 insertions(+), 6 deletions(-)
> 
> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> index 6a10a9f87d..ccc0792126 100644
> --- a/xen/arch/arm/domain_build.c
> +++ b/xen/arch/arm/domain_build.c
> @@ -71,7 +71,6 @@ static int __init parse_dom0_mem(const char *s)
>  custom_param("dom0_mem", parse_dom0_mem);
>  
>  static nodemask_t __initdata dom0_nodes;
> -bool __initdata dom0_affinity_relaxed;
>  
>  #ifdef CONFIG_NUMA
>  
> @@ -2138,6 +2137,7 @@ void __init create_dom0(void)
>      };
>      unsigned int flags = CDF_privileged | CDF_hardware;
>      domid_t domid;
> +    nodeid_t node;
>      int rc;
>  
>      /* The vGIC for DOM0 is exactly emulating the hardware GIC */
> @@ -2205,6 +2205,13 @@ void __init create_dom0(void)
>      dom0->node_affinity = dom0_nodes;
>      dom0->auto_node_affinity = false;
>  
> +    for_each_node_mask(node, dom0_nodes)
> +        cpumask_or(&dom0_cpus, &dom0_cpus, &node_to_cpumask(node));
> +
> +    cpumask_and(&dom0_cpus, &dom0_cpus, &cpu_online_map);
> +    if ( cpumask_empty(&dom0_cpus) )
> +        cpumask_copy(&dom0_cpus, &cpu_online_map);

Please use cpupool_valid_cpus(cpupool0) here, as x86 does.



>      if ( vcpu_create(dom0, 0) == NULL )
>          panic("Error creating %pdv0\n", dom0);
>  
> diff --git a/xen/arch/x86/dom0_build.c b/xen/arch/x86/dom0_build.c
> index 80308ca9af..cb87b4cd3e 100644
> --- a/xen/arch/x86/dom0_build.c
> +++ b/xen/arch/x86/dom0_build.c
> @@ -169,7 +169,6 @@ custom_param("dom0_max_vcpus", parse_dom0_max_vcpus);
>  static __initdata unsigned int dom0_nr_pxms;
>  static __initdata unsigned int dom0_pxms[MAX_NUMNODES] =
>      { [0 ... MAX_NUMNODES - 1] = ~0 };
> -bool __initdata dom0_affinity_relaxed;
>  
>  static int __init cf_check parse_dom0_nodes(const char *s)
>  {
> @@ -207,7 +206,6 @@ static int __init cf_check parse_dom0_nodes(const char *s)
>  }
>  custom_param("dom0_nodes", parse_dom0_nodes);
>  
> -cpumask_t __initdata dom0_cpus;
>  static nodemask_t __initdata dom0_nodes;
>  
>  unsigned int __init dom0_max_vcpus(void)
> diff --git a/xen/common/domain.c b/xen/common/domain.c
> index 5e08889ecc..f6f8c5cf3f 100644
> --- a/xen/common/domain.c
> +++ b/xen/common/domain.c
> @@ -66,6 +66,9 @@ DEFINE_RCU_READ_LOCK(domlist_read_lock);
>  static struct domain *domain_hash[DOMAIN_HASH_SIZE];
>  struct domain *domain_list;
>  
> +cpumask_t __initdata dom0_cpus;
> +bool __initdata dom0_affinity_relaxed;
> +
>  /*
>   * Insert a domain into the domlist/hash.  This allows the domain to be looked
>   * up by domid, and therefore to be the subject of hypercalls/etc.
> diff --git a/xen/common/sched/core.c b/xen/common/sched/core.c
> index 64a27f27d9..4596c20166 100644
> --- a/xen/common/sched/core.c
> +++ b/xen/common/sched/core.c
> @@ -615,12 +615,11 @@ int sched_init_vcpu(struct vcpu *v)
>           */
>          sched_set_affinity(unit, cpumask_of(processor), &cpumask_all);
>      }
> -#ifdef CONFIG_X86
>      else if ( d->domain_id == 0 )
>      {
>          /*
>           * In absence of dom0_vcpus_pin instead, the hard and soft affinity of
> -         * dom0 is controlled by the (x86 only) dom0_nodes parameter. At this
> +         * dom0 is controlled by the dom0_nodes parameter. At this
>           * point it has been parsed and decoded into the dom0_cpus mask.
>           *
>           * Note that we always honor what user explicitly requested, for both
> @@ -632,7 +631,6 @@ int sched_init_vcpu(struct vcpu *v)
>          else
>              sched_set_affinity(unit, &cpumask_all, &dom0_cpus);
>      }
> -#endif
>      else
>          sched_set_affinity(unit, &cpumask_all, &cpumask_all);
>  
> -- 
> 2.43.0
> 

