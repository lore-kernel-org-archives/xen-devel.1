Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F7B606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XH2JptvV
Received: from list by lists.xenproject.org with outflank-mailman.1541139.1718448 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeha1-0005iF-WD; Fri, 18 Dec 2026 23:41:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541139.1718448; Fri, 18 Dec 2026 23:41:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeha1-0005i8-TW; Fri, 18 Dec 2026 23:41:41 +0000
Received: by outflank-mailman (input) for mailman id 1541139;
 Fri, 18 Dec 2026 23:41:40 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xeha0-0005i2-9M
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:41:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xehZz-00AAOb-MW
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:41:39 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c457-2eae-0a2a0a5409dd-0a2a4508db6a-24
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:41:39 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c4b1-f659-0a2a45080019-aceafc1f93d6-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:41:39 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 79FC34522C;
 Fri, 18 Dec 2026 23:41:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 305F11F000D9;
 Fri, 18 Dec 2026 23:41:36 +0000 (UTC)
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
	s=k20260515; t=1797637297;
	bh=8tuFnnYxwYchrU7ZhKccg8swOVHZxYDy1A695TaloK0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=XH2JptvV6EGmsq29GIuBeIpqXOlsejZTfi0zs9UNTxpHWKeEWkKtVxLRDcCFJIpB1
	 irFltmso8OL1hlmXaJDpNr7UsQGtW7B9ITsAPyKGr6S/qBokaZFzXLX8PaJ5mBuB0n
	 P6TUolZMhrasvpk8rDLsz3nfyU4VgUYR979SNzK+JuhB6nTW9NnZlK6TnxJ1SjhLba
	 HpEqV7Cr14UZuul+/Uulr97dupPQ9VkmoSCQBwahN90jZ68I5ifzvMnaUKAyo0Z48H
	 HD++JefTYeZDKZGMPyInSPmt66ZNhu71X+BKrXhUAMEXKoxIbHf8VayBJTXmLcNwes
	 tgbAN8Jd8zSyg==
Date: Fri, 18 Dec 2026 15:41:35 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Roger Pau Monne <roger.pau@amd.com>
cc: xen-devel@lists.xenproject.org, alejandro.garciavallejo@amd.com, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v3 3/3] xen/rcu: remove rcu_quiesce_{disable,enable}()
In-Reply-To: <aef7619f171cd6f8bc65c33378dfc28b6e8b7a6c.1797620984.git.roger.pau@amd.com>
Message-ID: <0de12c9c-0f1d-9e44-501f-59d8a856b451@kernel.org>
References: <cover.1797620983.git.roger.pau@amd.com> <aef7619f171cd6f8bc65c33378dfc28b6e8b7a6c.1797620984.git.roger.pau@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1732357495-1797637297=:4015846"
X-purgate-ID: tlsNG-c1860d/1797637299-D437587B-E9F3FAB5/0/0
X-purgate-type: clean
X-purgate-size: 4027
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1732357495-1797637297=:4015846
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Fri, 18 Dec 2026, Roger Pau Monne wrote:
> Fold the code into its callers, having them as separate function just makes
> the code harder to read.  Rename rcu_quiesce_allowed() as the RCU
> implementation no longer has the concept of quiesce periods.

If patch 1 changes as suggested there (epoch stored before the count is
raised), we need to carry that into rcu_read_lock() here.


> No functional change intended.
> 
> Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
> ---
> Changes since v1:
>  - New in this version.
> 
>  xen/common/softirq.c       |  4 ++--
>  xen/include/xen/rcupdate.h | 32 +++++++++++---------------------
>  2 files changed, 13 insertions(+), 23 deletions(-)
> 
> diff --git a/xen/common/softirq.c b/xen/common/softirq.c
> index dc3aabce3330..39e1a9844afa 100644
> --- a/xen/common/softirq.c
> +++ b/xen/common/softirq.c
> @@ -31,7 +31,7 @@ static void __do_softirq(unsigned long ignore_mask)
>      unsigned long pending;
>      bool rcu_allowed = !(ignore_mask & (1UL << RCU_SOFTIRQ));
>  
> -    ASSERT(!rcu_allowed || rcu_quiesce_allowed());
> +    ASSERT(!rcu_allowed || rcu_processing_allowed());
>  
>      for ( ; ; )
>      {
> @@ -61,7 +61,7 @@ void process_pending_softirqs(void)
>                                  (1UL << SCHED_SLAVE_SOFTIRQ);
>  
>      /* Block RCU processing in case of rcu_read_lock() held. */
> -    if ( !rcu_quiesce_allowed() )
> +    if ( !rcu_processing_allowed() )
>          ignore_mask |= 1UL << RCU_SOFTIRQ;
>  
>      ASSERT(!in_irq() && local_irq_is_enabled());
> diff --git a/xen/include/xen/rcupdate.h b/xen/include/xen/rcupdate.h
> index db031927dae4..f058483cdce5 100644
> --- a/xen/include/xen/rcupdate.h
> +++ b/xen/include/xen/rcupdate.h
> @@ -46,24 +46,7 @@ DECLARE_PER_CPU(unsigned int, rcu_lock_epoch);
>  
>  extern unsigned int rcu_epoch;
>  
> -static inline void rcu_quiesce_disable(void)
> -{
> -    unsigned int cpu = smp_processor_id();
> -
> -    preempt_disable();
> -    if ( !ACCESS_ONCE(per_cpu(rcu_lock_cnt, cpu))++ )
> -        ACCESS_ONCE(per_cpu(rcu_lock_epoch, cpu)) = ACCESS_ONCE(rcu_epoch);
> -    smp_mb();
> -}
> -
> -static inline void rcu_quiesce_enable(void)
> -{
> -    smp_mb();
> -    ACCESS_ONCE(this_cpu(rcu_lock_cnt))--;
> -    preempt_enable();
> -}
> -
> -static inline bool rcu_quiesce_allowed(void)
> +static inline bool rcu_processing_allowed(void)
>  {
>      return !this_cpu(rcu_lock_cnt);
>  }
> @@ -129,7 +112,12 @@ typedef struct _rcu_read_lock rcu_read_lock_t;
>   */
>  static inline void rcu_read_lock(rcu_read_lock_t *lock)
>  {
> -    rcu_quiesce_disable();
> +    unsigned int cpu = smp_processor_id();
> +
> +    preempt_disable();
> +    if ( !ACCESS_ONCE(per_cpu(rcu_lock_cnt, cpu))++ )
> +        ACCESS_ONCE(per_cpu(rcu_lock_epoch, cpu)) = ACCESS_ONCE(rcu_epoch);
> +    smp_mb();

This would become:

  unsigned int cpu;

  preempt_disable();
  cpu = smp_processor_id();

  if ( !ACCESS_ONCE(per_cpu(rcu_lock_cnt, cpu)) )
      ACCESS_ONCE(per_cpu(rcu_lock_epoch, cpu)) = ACCESS_ONCE(rcu_epoch);
  barrier();
  ACCESS_ONCE(per_cpu(rcu_lock_cnt, cpu))++;
  smp_mb()


Aside from that:

Reviewed-by: Stefano Stabellini <stefano.stabellini@amd.com>


>  }
>  
>  /**
> @@ -139,8 +127,10 @@ static inline void rcu_read_lock(rcu_read_lock_t *lock)
>   */
>  static inline void rcu_read_unlock(rcu_read_lock_t *lock)
>  {
> -    ASSERT(!rcu_quiesce_allowed());
> -    rcu_quiesce_enable();
> +    ASSERT(!rcu_processing_allowed());
> +    smp_mb();
> +    ACCESS_ONCE(this_cpu(rcu_lock_cnt))--;
> +    preempt_enable();
>  }
>  
>  /*
> -- 
> 2.47.3
> 
--8323329-1732357495-1797637297=:4015846--

