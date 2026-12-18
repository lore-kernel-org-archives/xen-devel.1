Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421C7606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TftFsr+t
Received: from list by lists.xenproject.org with outflank-mailman.1541132.1718441 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehWe-0004DW-JX; Fri, 18 Dec 2026 23:38:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541132.1718441; Fri, 18 Dec 2026 23:38:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehWe-0004DP-G5; Fri, 18 Dec 2026 23:38:12 +0000
Received: by outflank-mailman (input) for mailman id 1541132;
 Fri, 18 Dec 2026 23:38:10 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xehWc-0004DJ-LB
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:38:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xehWc-001lRr-2O
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:38:10 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c3a9-8faa-0a2a0a5109dd-0a2a4503da7a-22
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:38:10 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c3e0-fae8-0a2a45030019-aceafc1fe2d0-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:38:09 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B40D401C8;
 Fri, 18 Dec 2026 23:38:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 492EB1F000DA;
 Fri, 18 Dec 2026 23:38:06 +0000 (UTC)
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
	s=k20260515; t=1797637087;
	bh=JX+6foTfdIcQ/QmNbhWrY28qJ41ooIvVvTDHuRP+B08=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=TftFsr+tgLEA3syVOZOyFilXDRRb3UETs/cWxiSZkBXge7fLbaUMNsYvc3RiyicsI
	 96kEB0ZF2xNTbtlN0/eINfvgJWmdB6k/ycxubWALaMCRCoW79a/QTDlRGx/3mlOvoh
	 YxtjcJYGD02bd1GAANg+Mv71f3ttjdsWW6tfOO82ojFbRgvJIau/oTlJUIPucI1/wC
	 e+A5UldPosHKbyNXutuFjrzvGdKskmVvqNfCKe8CDzkVT7L5LUpVX2dTYuefs3UdsX
	 fsxczs58eIdugyHSJi5J+f34bLGczMoPeHIpjBDG+eenefTsMEYxjkizqkr5QbNBk0
	 VSNQin5PNwK9Q==
Date: Fri, 18 Dec 2026 15:38:05 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Roger Pau Monne <roger.pau@amd.com>
cc: xen-devel@lists.xenproject.org, alejandro.garciavallejo@amd.com, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v3 2/3] xen/rcu: simplify RCU implementation
In-Reply-To: <eb546bd34cbcb4aec2c0a333ae181ff330e2f58f.1797620983.git.roger.pau@amd.com>
Message-ID: <80148889-fddc-a87e-a363-571f50921108@kernel.org>
References: <cover.1797620983.git.roger.pau@amd.com> <eb546bd34cbcb4aec2c0a333ae181ff330e2f58f.1797620983.git.roger.pau@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-2101944945-1797637087=:4015846"
X-purgate-ID: tlsNG-33051d/1797637090-75EFF4E9-814F76C6/0/0
X-purgate-type: clean
X-purgate-size: 4136
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-2101944945-1797637087=:4015846
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Fri, 18 Dec 2026, Roger Pau Monne wrote:
> The current implementation has two shortcomings for certain Xen usages:
> 
>  * When using the null scheduler it's possible for a CPU to never enter Xen
>    context.  A CPU not entering Xen context can block other CPUs from
>    executing RCU callbacks, as there will be no quiescent state observed if
>    the CPU doesn't enter Xen context.
> 
>  * If a certain amount of callbacks are pending, RCU will try to force a
>    quiescent state, by sending an IPI to remote CPUs.  This causes unwanted
>    interference.
> 
> Keep track of the RCU epoch when a callback was added, and only execute it
> once all CPUs are either outside of RCU critical regions, or any CPUs
> inside of RCU critical regions have entered such past the epoch when the
> callback was queued.  Knowing whether a CPU is inside a RCU critical region
> is done based on the CPU rcu_lock_cnt value.
> 
> This removes the grace/quiescent period state tracking entirely: the
> control block, the per-CPU quiescent bookkeeping, the batch lists and the
> forced-quiescent-state IPI all go away.  As a result no RCU-driven IPIs are
> sent to remote CPUs, and callback progress no longer depends on every CPU
> passing through Xen context.
> 
> Signed-off-by: Roger Pau Monné <roger.pau@amd.com>

[...]

> @@ -492,52 +309,48 @@ static void cf_check rcu_process_callbacks(void)
>      }
>  }
>  
> -static int __rcu_pending(struct rcu_ctrlblk *rcp, struct rcu_data *rdp)
> +bool rcu_pending(unsigned int cpu)
>  {
> -    /* This cpu has pending rcu entries and the grace period
> -     * for them has completed.
> -     */
> -    if (rdp->curlist && !rcu_batch_before(rcp->completed, rdp->batch))
> -        return 1;
> +    struct rcu_data *rdp = &per_cpu(rcu_data, cpu);
> +    const struct rcu_head *rcu =
> +        list_first_entry_or_null(&rdp->pending, struct rcu_head, list);
> +    unsigned int rcpu;
>  
> -    /* This cpu has no pending entries, but there are new entries */
> -    if (!rdp->curlist && rdp->nxtlist)
> -        return 1;
> +    /* Modifying rcu_blocking per-CPU mask is only safe if done locally. */
> +    ASSERT(smp_processor_id() == cpu);
>  
> -    /* This cpu has finished callbacks to invoke */
> -    if (rdp->donelist)
> -        return 1;
> +    if ( !rcu )
> +        return false;

This might deadlock rcu_barrier() with core scheduling. A CPU waiting in
sched_wait_rendezvous_in() only leaves it when rcu_pending() is true.
The old code returned true while a barrier was in progress; this returns
false when the CPU has nothing queued, so it never runs
rcu_barrier_action() and rcu_barrier() never returns. This should
resolve the issue:
        
    if ( atomic_read(&cpu_count) && !rdp->barrier_active )
        return true;


> -    /* The rcu core waits for a quiescent state from the cpu */
> -    if (rdp->quiescbatch != rcp->cur || rdp->qs_pending)
> -        return 1;
> +    for_each_cpu ( rcpu, &rdp->rcu_blocking )
> +        if ( (int)(ACCESS_ONCE(per_cpu(rcu_lock_epoch, rcpu)) -
> +                   rcu->epoch) > 0 ||
> +             !ACCESS_ONCE(per_cpu(rcu_lock_cnt, rcpu)) )

A CPU stays in other CPUs' rcu_blocking after it goes offline, and its
per-CPU area is freed via call_rcu(), which can now run almost at once.
This then might end up reading freed memory. We should check
!cpu_online(rcpu) first.


> +            /* CPU no longer blocks callback execution. */
> +            __cpumask_clear_cpu(rcpu, &rdp->rcu_blocking);
>  
> -    /* nothing to do */
> -    return 0;
> -}
> -
> -bool rcu_pending(unsigned int cpu)
> -{
> -    return !!__rcu_pending(&rcu_ctrlblk, &per_cpu(rcu_data, cpu));
> +    return cpumask_empty(&rdp->rcu_blocking);
>  }
--8323329-2101944945-1797637087=:4015846--

