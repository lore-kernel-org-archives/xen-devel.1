Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418F9606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+QjJeRx
Received: from list by lists.xenproject.org with outflank-mailman.1533427.1715323 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdcHO-0000yi-I0; Tue, 15 Dec 2026 23:49:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533427.1715323; Tue, 15 Dec 2026 23:49:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdcHO-0000yb-Eh; Tue, 15 Dec 2026 23:49:58 +0000
Received: by outflank-mailman (input) for mailman id 1533427;
 Tue, 15 Dec 2026 23:49:57 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdcHN-0000yV-IT
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 23:49:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdcHM-00CNBG-Vg
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 00:49:56 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21d1b5-e002-0a2a0a5209dd-0a2a45088a18-18
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:49:56 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21d223-f659-0a2a45080019-aceafc1fb600-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:49:56 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F3C8D414A9;
 Tue, 15 Dec 2026 23:49:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B06A1F00936;
 Tue, 15 Dec 2026 23:49:53 +0000 (UTC)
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
	s=k20260515; t=1797378594;
	bh=v4lzuKgRPW1vTDhgnea+dsv9vSUGfdjzTunvsyRcq/E=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=U+QjJeRxQ7OCGJ0LaGuliQ68HVpWvntpQvTzDD5fTCzd6XwnOEM6KDwidIJNtyrEp
	 toq70iuVrZN2+AdtYHa3zESqMwU+t5BIb0lR99Qc9rOAtZ2aNQuBdxmhMOlFilVt6N
	 DQtIRdEeOH9XBA0F/CDyguhPJggN+WLvedtpWAp4QDeUcaNn1OLj7x9q7iUuKtGzQJ
	 6w1UAOHZkM3BKLl+oZyYnWqYYlPC4xRJCzMkARTUCGgxqd4auSDLP6JkAtv4/k8mg6
	 9A403M2LFNubrRarKznwECtkx6bqzcrUcank7/x7NVlky3AeiTohMrCa9lM0mUPRbz
	 LCl8sjs50uZXw==
Date: Tue, 15 Dec 2026 15:49:52 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Kuan-Wei Chiu <visitorckw@gmail.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, michal.orzel@amd.com, jan@xenproject.org, 
    julien@xen.org, roger.pau@amd.com, sstabellini@kernel.org, 
    jserv@ccns.ncku.edu.tw, marscheng@google.com, eleanor15x@gmail.com
Subject: Re: [PATCH 2/4] lib/list-sort: optimize number of calls to comparison
 function
In-Reply-To: <20261214165937.1940511-3-visitorckw@gmail.com>
Message-ID: <e52c6698-5935-b6f3-6238-e580da9b22cf@kernel.org>
References: <20261214165937.1940511-1-visitorckw@gmail.com> <20261214165937.1940511-3-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1797378596-D554C87B-784AE778/0/0
X-purgate-type: clean
X-purgate-size: 5624
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Kuan-Wei Chiu wrote:
> From: George Spelvin <lkml@sdf.org>
> 
> CONFIG_RETPOLINE has severely degraded indirect function call
> performance, so it's worth putting some effort into reducing the number
> of times cmp() is called.
> 
> This patch avoids badly unbalanced merges on unlucky input sizes.  It
> slightly increases the code size, but saves an average of 0.2*n calls to
> cmp().
> 
> x86-64 code size 739 -> 803 bytes (+64)
> 
> Unfortunately, there's not a lot of low-hanging fruit in a merge sort;
> it already performs only n*log2(n) - K*n + O(1) compares.  The leading
> coefficient is already at the theoretical limit (log2(n!) corresponds to
> K=1.4427), so we're fighting over the linear term, and the best
> mergesort can do is K=1.2645, achieved when n is a power of 2.
> 
> The differences between mergesort variants appear when n is *not* a
> power of 2; K is a function of the fractional part of log2(n).  Top-down
> mergesort does best of all, achieving a minimum K=1.2408, and an average
> (over all sizes) K=1.248.  However, that requires knowing the number of
> entries to be sorted ahead of time, and making a full pass over the
> input to count it conflicts with a second performance goal, which is
> cache blocking.
> 
> Obviously, we have to read the entire list into L1 cache at some point,
> and performance is best if it fits.  But if it doesn't fit, each full
> pass over the input causes a cache miss per element, which is
> undesirable.
> 
> While textbooks explain bottom-up mergesort as a succession of merging
> passes, practical implementations do merging in depth-first order: as
> soon as two lists of the same size are available, they are merged.  This
> allows as many merge passes as possible to fit into L1; only the final
> few merges force cache misses.
> 
> This cache-friendly depth-first merge order depends on us merging the
> beginning of the input as much as possible before we've even seen the
> end of the input (and thus know its size).
> 
> The simple eager merge pattern causes bad performance when n is just
> over a power of 2.  If n=1028, the final merge is between 1024- and
> 4-element lists, which is wasteful of comparisons.  (This is actually
> worse on average than n=1025, because a 1204:1 merge will, on average,
> end after 512 compares, while 1024:4 will walk 4/5 of the list.)
> 
> Because of this, bottom-up mergesort achieves K < 0.5 for such sizes,
> and has an average (over all sizes) K of around 1.  (My experiments show
> K=1.01, while theory predicts K=0.965.)
> 
> There are "worst-case optimal" variants of bottom-up mergesort which
> avoid this bad performance, but the algorithms given in the literature,
> such as queue-mergesort and boustrodephonic mergesort, depend on the
> breadth-first multi-pass structure that we are trying to avoid.
> 
> This implementation is as eager as possible while ensuring that all
> merge passes are at worst 1:2 unbalanced.  This achieves the same
> average K=1.207 as queue-mergesort, which is 0.2*n better then
> bottom-up, and only 0.04*n behind top-down mergesort.
> 
> Specifically, defers merging two lists of size 2^k until it is known
> that there are 2^k additional inputs following.  This ensures that the
> final uneven merges triggered by reaching the end of the input will be
> at worst 2:1.  This will avoid cache misses as long as 3*2^k elements
> fit into the cache.
> 
> (I confess to being more than a little bit proud of how clean this code
> turned out.  It took a lot of thinking, but the resultant inner loop is
> very simple and efficient.)
> 
> Refs:
>   Bottom-up Mergesort: A Detailed Analysis
>   Wolfgang Panny, Helmut Prodinger
>   Algorithmica 14(4):340--354, October 1995
>   https://doi.org/10.1007/BF01294131
>   https://citeseerx.ist.psu.edu/viewdoc/summary?doi=10.1.1.6.5260
> 
>   The cost distribution of queue-mergesort, optimal mergesorts, and
>   power-of-two rules
>   Wei-Mei Chen, Hsien-Kuei Hwang, Gen-Huey Chen
>   Journal of Algorithms 30(2); Pages 423--448, February 1999
>   https://doi.org/10.1006/jagm.1998.0986
>   https://citeseerx.ist.psu.edu/viewdoc/summary?doi=10.1.1.4.5380
> 
>   Queue-Mergesort
>   Mordecai J. Golin, Robert Sedgewick
>   Information Processing Letters, 48(5):253--259, 10 December 1993
>   https://doi.org/10.1016/0020-0190(93)90088-q
>   https://sci-hub.tw/10.1016/0020-0190(93)90088-Q
> 
> Feedback from Rasmus Villemoes <linux@rasmusvillemoes.dk>.
> 
> Link: http://lkml.kernel.org/r/fd560853cc4dca0d0f02184ffa888b4c1be89abc.1552704200.git.lkml@sdf.org
> Signed-off-by: George Spelvin <lkml@sdf.org>
> Acked-by: Andrey Abramov <st5pub@yandex.ru>
> Acked-by: Rasmus Villemoes <linux@rasmusvillemoes.dk>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> Cc: Daniel Wagner <daniel.wagner@siemens.com>
> Cc: Dave Chinner <dchinner@redhat.com>
> Cc: Don Mullis <don.mullis@gmail.com>
> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git b5c56e0cdd62
> Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>

This one like patch 1 also carries e89b6358052d ("lib/list_sort.c: fix
typo in function description") and 4ae5b8f2140d ("lib: list_sort.c: add
a blank line to avoid kernel-doc warnings"). Please mention them.

With that:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

