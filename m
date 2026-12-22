Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAC0606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 02:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNfTg22W
Received: from list by lists.xenproject.org with outflank-mailman.1544738.1719921 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfq3o-0004lH-7V; Tue, 22 Dec 2026 02:57:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544738.1719921; Tue, 22 Dec 2026 02:57:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfq3o-0004lA-4s; Tue, 22 Dec 2026 02:57:08 +0000
Received: by outflank-mailman (input) for mailman id 1544738;
 Tue, 22 Dec 2026 02:57:06 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xfq3m-0004l4-JK
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 02:57:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfq3m-002FUQ-0C
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 03:57:06 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29e701-8faa-0a2a0a5109dd-0a2a450c9f8c-0
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 03:57:05 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29e700-f479-0a2a450c0019-aceafc1fd0e6-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 03:57:05 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7314B43E08;
 Tue, 22 Dec 2026 02:57:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05BEA1F000D9;
 Tue, 22 Dec 2026 02:57:01 +0000 (UTC)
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
	s=k20260515; t=1797908223;
	bh=WuvoZ62mk6udo7hYX8NJuV2gzAXRDVZ6EwRsXpM2PQg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=jNfTg22WoqWuSBoFWTl5IC9sd94N+/AVtg71sVa+XIYRisNOqBpIv10YQST+PwCaq
	 5QQ8/HtKkyWbNnim810FP1P9Kf5L8uQDVvjyO25ZC/knoLgzUrSn9RF9w+n1l/tzIl
	 FQo+qfVZDC56Es0weTdlDfDS2Gs86bVYbM709B8iHR8lPTeMq/IlLHnjPRBJKcL/Hi
	 L91F9VdaZByIluyXWO3/PlSBsa/ZbaSO9C75OniqfDRkclWpFgF+GPGspV3CVLobsn
	 hjTjyUe4dbdMRjcWLD16y9pzF022cBHYO8J15EwZSfIxHsA8mHwKjUY/VhvU0TMp7K
	 +PgY/KRPVG1AQ==
Date: Mon, 21 Dec 2026 18:57:01 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Roger Pau Monne <roger.pau@amd.com>
cc: xen-devel@lists.xenproject.org, alejandro.garciavallejo@amd.com, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v4 1/4] xen/rcu: introduce the concept of RCU epoch
In-Reply-To: <e0440e04bfd09b6935d1c1553c061a7d5be1c059.1797859711.git.roger.pau@amd.com>
Message-ID: <2ece1758-e6f1-7d12-2a4c-ee57e64181bb@kernel.org>
References: <cover.1797859711.git.roger.pau@amd.com> <e0440e04bfd09b6935d1c1553c061a7d5be1c059.1797859711.git.roger.pau@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-414899143-1797908223=:287239"
X-purgate-ID: tlsNG-d25034/1797908225-768DDA5B-E0532E82/0/0
X-purgate-type: clean
X-purgate-size: 5144
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-414899143-1797908223=:287239
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Mon, 21 Dec 2026, Roger Pau Monne wrote:
> An RCU epoch signals the lifetime of RCU references.  Each CPU records the
> epoch in force when it enters an RCU critical section.  When a callback is
> queued the current epoch is stored in the callback and the global epoch is
> then bumped, as a way to know when all CPUs have moved past a specific
> epoch.  At that point there can be no remaining references to objects
> fetched during the callback's epoch.
> 
> The compiler barrier is switched to a full memory barrier, as future uses
> of rcu_lock_cnt must ensure the count is increased before taking a
> reference to any RCU protected object.
> 
> rcu_lock_cnt, rcu_lock_epoch and rcu_epoch are going to have remote
> consumers, so each access must be a single, non-torn memory operation.
> No special accessors are used for that: all supported compilers guarantee
> that aligned accesses no wider than a machine word are not shattered.
> 
> The epoch must be stored ahead of increasing the count, so that an
> interrupt which takes the RCU lock never finds the count raised together
> with the epoch of an earlier critical section.  Use a compiler barrier to
> keep the two in that order.  The ordering as seen by other CPUs is covered
> by the memory barriers.
> 
> Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
> ---
> Can possibly be folded into the next patch, as it's lacking context on its
> own to understand the need to introduce the logic.
> ---
> Changes since v3:
>  - Store the epoch ahead of increasing rcu_lock_cnt, so an interrupt
>    taking the RCU lock never runs with a stale epoch.
>  - Drop the usage of ACCESS_ONCE().
> 
> Changes since v2:
>  - Rename the rcu_head field from added to epoch.
>  - Remove stray newline in rcu_quiesce_enable().
> 
> Changes since v1:
>  - Do the setting of head->added in the interrupt disabled section.
>  - Unconditionally do a memory barrier when enter/exit RCU critical
>    regions.  Attempting to do selectively is too complex.
> 
>  xen/common/rcupdate.c      |  6 ++++++
>  xen/include/xen/rcupdate.h | 17 +++++++++++++++--
>  2 files changed, 21 insertions(+), 2 deletions(-)
> 
> diff --git a/xen/common/rcupdate.c b/xen/common/rcupdate.c
> index c1b6b2ae768b..ebd6df756c87 100644
> --- a/xen/common/rcupdate.c
> +++ b/xen/common/rcupdate.c
> @@ -49,6 +49,11 @@
>  #include <asm/atomic.h>
>  
>  DEFINE_PER_CPU(unsigned int, rcu_lock_cnt);
> +/* Store epoch when CPU entered the RCU critical section. */
> +DEFINE_PER_CPU(unsigned int, rcu_lock_epoch);
> +
> +/* Current RCU epoch, bumped every time a new callback is queued. */
> +unsigned int rcu_epoch;
>  
>  /* Global control variables for rcupdate callback mechanism. */
>  static struct rcu_ctrlblk {
> @@ -283,6 +288,7 @@ void call_rcu(struct rcu_head *head,
>      head->func = func;
>      head->next = NULL;
>      local_irq_save(flags);
> +    head->epoch = arch_fetch_and_add(&rcu_epoch, 1);
>      rdp = &this_cpu(rcu_data);
>      *rdp->nxttail = head;
>      rdp->nxttail = &head->next;
> diff --git a/xen/include/xen/rcupdate.h b/xen/include/xen/rcupdate.h
> index c57f628107cf..44873c948e17 100644
> --- a/xen/include/xen/rcupdate.h
> +++ b/xen/include/xen/rcupdate.h
> @@ -40,17 +40,29 @@
>  #define __rcu
>  
>  DECLARE_PER_CPU(unsigned int, rcu_lock_cnt);
> +DECLARE_PER_CPU(unsigned int, rcu_lock_epoch);
> +
> +extern unsigned int rcu_epoch;
>  
>  static inline void rcu_quiesce_disable(void)
>  {
> +    unsigned int cpu = smp_processor_id();
> +
>      preempt_disable();
> -    this_cpu(rcu_lock_cnt)++;
> +    /*
> +     * Store the epoch ahead of increasing the count: an interrupt taking the
> +     * RCU lock must not find the count raised and a stale epoch.
> +     */
> +    if ( !per_cpu(rcu_lock_cnt, cpu) )
> +        per_cpu(rcu_lock_epoch, cpu) = rcu_epoch;
>      barrier();

barrier() only orders these stores for the local CPU. On Arm, a remote
CPU (the scan in patch 2) can see the new count with the old epoch.
Once rcu_epoch wraps, that old epoch can look newer than a callback's,
so the callback might run too early.

Please use smp_wmb() here. With that, please keep my Reviewed-by.


> +    per_cpu(rcu_lock_cnt, cpu)++;
> +    smp_mb();
>  }
>  
>  static inline void rcu_quiesce_enable(void)
>  {
> -    barrier();
> +    smp_mb();
>      this_cpu(rcu_lock_cnt)--;
>      preempt_enable();
>  }
> @@ -68,6 +80,7 @@ static inline bool rcu_quiesce_allowed(void)
>  struct rcu_head {
>      struct rcu_head *next;
>      void (*func)(struct rcu_head *head);
> +    unsigned int epoch;
>  };
>  
>  #define RCU_HEAD_INIT   { .next = NULL, .func = NULL }
> -- 
> 2.47.3
> 
--8323329-414899143-1797908223=:287239--

