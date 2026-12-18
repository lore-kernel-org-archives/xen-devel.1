Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E370606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVX14Kx4
Received: from list by lists.xenproject.org with outflank-mailman.1541114.1718430 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehSz-0002iv-33; Fri, 18 Dec 2026 23:34:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541114.1718430; Fri, 18 Dec 2026 23:34:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehSy-0002ic-Vy; Fri, 18 Dec 2026 23:34:24 +0000
Received: by outflank-mailman (input) for mailman id 1541114;
 Fri, 18 Dec 2026 23:34:23 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xehSx-0002fN-Qb
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:34:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xehSx-005rAx-7W
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:34:23 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c2ed-bab6-0a2a0a5309dd-0a2a4508d320-20
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:34:23 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c2fd-f659-0a2a45080019-ac6904fe8528-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:34:22 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6281161D63;
 Fri, 18 Dec 2026 23:34:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB12C1F000D9;
 Fri, 18 Dec 2026 23:34:19 +0000 (UTC)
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
	s=k20260515; t=1797636861;
	bh=ytWN0lPcjqH/UYsVYb/Bdb2Wvf0MOioMm1o2OdN7KKs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=KVX14Kx4lS/hjwAtOiwEnlkO0teLENIDvtllPSmtsY3HieK0vcYobTiUSh6h0LXzF
	 SuFrAvMV+kDe7Qh68NC5lKeO/2tkdIh0ieZZ+Bp3WdPbmQgM36zhYxsOwBCxvyv9D+
	 bg7mqbKcgdRNkxQjWwiCjQusx55QSulaOuif9NOoLyMGmpIqBvZHAcVEf+N14NtH3S
	 7b9qNVlip24oK23Jak07+7QZyPbuzKbpZlwEUQh2dsh4kyoZKzkAJuxBiAfyVjM2IC
	 3z1JBcbfzx65cEhUTWGWh2wKieJz3mh95Rjg+nSVBAWRlH7HxHPs3Wuwz8hbn6UKey
	 T9FHcqFHM8UbA==
Date: Fri, 18 Dec 2026 15:34:18 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Roger Pau Monne <roger.pau@amd.com>
cc: xen-devel@lists.xenproject.org, alejandro.garciavallejo@amd.com, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v3 1/3] xen/rcu: introduce the concept of RCU epoch
In-Reply-To: <f7a050b98cc52699b77d3c4a89fd7f8ecc85c4a6.1797620983.git.roger.pau@amd.com>
Message-ID: <bbd87bec-3bf2-b80d-2275-d2054d9ba862@kernel.org>
References: <cover.1797620983.git.roger.pau@amd.com> <f7a050b98cc52699b77d3c4a89fd7f8ecc85c4a6.1797620983.git.roger.pau@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1002285570-1797636861=:4015846"
X-purgate-ID: tlsNG-c1860d/1797636863-CCD7087B-F58A3707/0/0
X-purgate-type: clean
X-purgate-size: 5102
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1002285570-1797636861=:4015846
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Fri, 18 Dec 2026, Roger Pau Monne wrote:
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
> Access rcu_lock_cnt, rcu_lock_epoch and rcu_epoch through ACCESS_ONCE()
> to stop the compiler shattering the loads and stores.  The reordering
> prevention aspect of ACCESS_ONCE() is not what we rely on here (the memory
> barriers cover that); what matters is that these variables now have remote
> consumers, so each access must be a single, non-torn memory operation.
> 
> Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
> ---
> Can possibly be folded into the next patch, as it's lacking context on its
> own to understand the need to introduce the logic.
> ---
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
>  xen/include/xen/rcupdate.h | 16 ++++++++++++----
>  2 files changed, 18 insertions(+), 4 deletions(-)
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
> index c57f628107cf..7cb950eb27ae 100644
> --- a/xen/include/xen/rcupdate.h
> +++ b/xen/include/xen/rcupdate.h
> @@ -34,24 +34,31 @@
>  #include <xen/compiler.h>
>  #include <xen/spinlock.h>
>  #include <xen/cpumask.h>
> +#include <xen/lib.h>
>  #include <xen/percpu.h>
>  #include <xen/preempt.h>
>  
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

Nit: read the CPU number after preempt_disable()


> -    this_cpu(rcu_lock_cnt)++;
> -    barrier();
> +    if ( !ACCESS_ONCE(per_cpu(rcu_lock_cnt, cpu))++ )
> +        ACCESS_ONCE(per_cpu(rcu_lock_epoch, cpu)) = ACCESS_ONCE(rcu_epoch);
> +    smp_mb();

An interrupt between the increment and the epoch store that takes
rcu_read_lock() sees a non-zero count and runs with the previous
section's epoch.  An older epoch is only more conservative, unless
rcu_epoch has wrapped in the meantime, and then the (int) compare in
patch 2 lets the callback run early. Storing the epoch before raising
the count should resolve the issue:

    if ( !ACCESS_ONCE(per_cpu(rcu_lock_cnt, cpu)) )
        ACCESS_ONCE(per_cpu(rcu_lock_epoch, cpu)) = ACCESS_ONCE(rcu_epoch);
    barrier();
    ACCESS_ONCE(per_cpu(rcu_lock_cnt, cpu))++; 
    smp_mb();

With this:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


>  }
>  
>  static inline void rcu_quiesce_enable(void)
>  {
> -    barrier();
> -    this_cpu(rcu_lock_cnt)--;
> +    smp_mb();
> +    ACCESS_ONCE(this_cpu(rcu_lock_cnt))--;
>      preempt_enable();
>  }
>  
> @@ -68,6 +75,7 @@ static inline bool rcu_quiesce_allowed(void)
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
--8323329-1002285570-1797636861=:4015846--

