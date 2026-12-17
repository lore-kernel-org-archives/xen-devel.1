Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB83606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJXf7qHG
Received: from list by lists.xenproject.org with outflank-mailman.1537947.1717181 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGLq-0000Un-I9; Thu, 17 Dec 2026 18:37:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537947.1717181; Thu, 17 Dec 2026 18:37:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGLq-0000Ue-Dw; Thu, 17 Dec 2026 18:37:14 +0000
Received: by outflank-mailman (input) for mailman id 1537947;
 Thu, 17 Dec 2026 18:37:13 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xeGLo-0000TA-Rp
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 18:37:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeGLo-009WIt-8J
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:37:12 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b242bcd-e002-0a2a0a5209dd-0a2a450c8536-18
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 19:37:12 +0100
Received: from [74.125.82.47] (helo=mail-dl1-f47.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b242bd6-f479-0a2a450c0019-4a7d522fe405-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 19:37:12 +0100
Received: by mail-dl1-f47.google.com with SMTP id
 a92af1059eb24-1bd2ee5cfbdso934160c88.0
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 10:37:11 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841be541sm19241891c88.10.2026.12.17.10.37.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:37:09 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532630; x=1798137430; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Am4VSmZaxrl7cSY2B2bEQAaO/pCmAZCoCutrvhUGjA=;
        b=NJXf7qHGtLOlHzPAuujIcOz2HUotcag56aePzjFvT/fDqN9mpgzDN6WFGmUc10w6KZ
         4ZCdJsez50eU11PgC8PmLMPNlu2ijJvIK51qZ3VzQDP/T21icpkRC8q8VeNuBS/3YqGE
         6YDZk5vejLJI9yjqzPnjEOYalG09ZPNAbT9ERCuTmknTuDlN81JfMRpNuuUGPfAJsjKz
         KzLCYrAtzFEbZ1dI5jZWBHab1DHe6tjES2BetBa4Z5N1FkdbFFXUTtYng7EU+TuHEJ/X
         U5a5Ql2rbc9PSGrYoXOh4KikhpC7sRqKZlDrahXRuP98Wn7+lvDaq2fBZmYeOvPD0WX5
         2QMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532630; x=1798137430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Am4VSmZaxrl7cSY2B2bEQAaO/pCmAZCoCutrvhUGjA=;
        b=PtwxNs0V/bd1f6hDOmwfRK0geatuxjFwY6iZhXVkONdla5glt7YdBEa8QlkL5LDhnO
         OchrDqZ7UjHpiBsqYvvBFmTKveGV7wap+TOutMV2RdeeyHo7EXAB3f+dF5dfVkWpyzfT
         Lmcrz5pa+MpevX8+lDL6cQQaFcnZf2lok6BaeQdMnlSiWLzVdMEE/S/NUIR3hmQehx2d
         f57Bd6+2TFV4NpKBFqVjSwXbd83/FNNUnNFfXcSnZ4fvkQL0DWFMsu2yCJYUZJeL68FH
         Kt6nQu3mxLozd7qIVO21WHaejsbvDilPyuKyH3vGiATFDN5KeoZezjHHhRZEdv8Z/Utm
         yx1g==
X-Gm-Message-State: AB4q+uGNlYMZO2q6Uc3DXkEdwUN0uYfI9oy3jd73F+x/VdCSIZKGgCQV
	8ha9aRF+tMI9WPkmDdOtUwp5uUYLIt6qGFD78A49MxCTQNt+YX+YcGDhwKOubQ==
X-Gm-Gg: AZFdTZe+ICibFdCPgldhu2INqAbSNwQe74oX7smSwGy7PVT0L/4nWj9E8UluRgWUAAz
	Q/xfadbZ7NW+oU8/TwXDF+C0gUV/6O9Q/KaV/U5KJfBiCXQ4YUtCcbGlRbaYcscodl12k80Fyt+
	x6/kkSlsAxx8dfrfm0dYOITWkM4YCAP5jMYnfWhxF8PpWpwFNY3E9ZJgzraM2mjBWKqkytWex+z
	h/twI5z7KjVIvve+UMo4ySj0GDkwFOHKmD0kbeFb6/Fnv11um2Glg6wXFWA7RxATFBUzw2jFzRJ
	Qdbmzfp5qQWUZXiIwTrYTgplyQLXwqHPJowJ8Cj1QIRa+JmVzzmbbwgFFZbXJo7tJjB3eWAVNYF
	wCFJZ/h8SsgQ1N/xsln7FeGcYWRUdTR0rXl16UgTHqIzrLa+xv8iWu5QFe2VbTMoplWqQ3HFI7d
	gY3JI1UKtyfW7f2SMBZFqM/cteT0cXM8kS+PAo4X7+cVFGyFq0nGsuocPXI4IgIu6Uya9HdEdvD
	tg/2g3XXhcoArf7Oa0M2WIF04FYvgRPq23yCHHrhGaKkpe+Uf0delFciT+rOjBwst8jU+NlWkdr
	TScOOHo1yVhCKyvWRZR7bAD8E9lcY14bGTuYIMDTVy0Ok52ji+6cs+mDoAlEQIaDjs2OoRHq/dV
	P2tcU+woVWGtz7m+JTgBoFMCA3NmgA/N5+jz/BvA+8So3
X-Received: by 2002:a05:7022:b156:10b0:1b7:86d3:3c0e with SMTP id a92af1059eb24-1bc0b8652b4mr2624953c88.24.1797532629911;
        Thu, 17 Dec 2026 10:37:09 -0800 (PST)
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	michal.orzel@amd.com,
	jan@xenproject.org,
	julien@xen.org,
	roger.pau@amd.com,
	sstabellini@kernel.org,
	marscheng@google.com,
	jserv@ccns.ncku.edu.tw,
	eleanor15x@gmail.com,
	George Spelvin <lkml@sdf.org>,
	Andrey Abramov <st5pub@yandex.ru>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Kuan-Wei Chiu <visitorckw@gmail.com>
Subject: [PATCH v2 2/4] lib/list-sort: optimize number of calls to comparison function
Date: Thu, 17 Dec 2026 18:36:33 +0000
Message-ID: <20261217183635.3517748-3-visitorckw@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217183635.3517748-1-visitorckw@gmail.com>
References: <20261217183635.3517748-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1797532632-030D9A5B-B22B0F02/0/0
X-purgate-type: clean
X-purgate-size: 11852
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: George Spelvin <lkml@sdf.org>

CONFIG_RETPOLINE has severely degraded indirect function call
performance, so it's worth putting some effort into reducing the number
of times cmp() is called.

This patch avoids badly unbalanced merges on unlucky input sizes.  It
slightly increases the code size, but saves an average of 0.2*n calls to
cmp().

Unfortunately, there's not a lot of low-hanging fruit in a merge sort;
it already performs only n*log2(n) - K*n + O(1) compares.  The leading
coefficient is already at the theoretical limit (log2(n!) corresponds to
K=1.4427), so we're fighting over the linear term, and the best
mergesort can do is K=1.2645, achieved when n is a power of 2.

The differences between mergesort variants appear when n is *not* a
power of 2; K is a function of the fractional part of log2(n).  Top-down
mergesort does best of all, achieving a minimum K=1.2408, and an average
(over all sizes) K=1.248.  However, that requires knowing the number of
entries to be sorted ahead of time, and making a full pass over the
input to count it conflicts with a second performance goal, which is
cache blocking.

Obviously, we have to read the entire list into L1 cache at some point,
and performance is best if it fits.  But if it doesn't fit, each full
pass over the input causes a cache miss per element, which is
undesirable.

While textbooks explain bottom-up mergesort as a succession of merging
passes, practical implementations do merging in depth-first order: as
soon as two lists of the same size are available, they are merged.  This
allows as many merge passes as possible to fit into L1; only the final
few merges force cache misses.

This cache-friendly depth-first merge order depends on us merging the
beginning of the input as much as possible before we've even seen the
end of the input (and thus know its size).

The simple eager merge pattern causes bad performance when n is just
over a power of 2.  If n=1028, the final merge is between 1024- and
4-element lists, which is wasteful of comparisons.  (This is actually
worse on average than n=1025, because a 1204:1 merge will, on average,
end after 512 compares, while 1024:4 will walk 4/5 of the list.)

Because of this, bottom-up mergesort achieves K < 0.5 for such sizes,
and has an average (over all sizes) K of around 1.  (My experiments show
K=1.01, while theory predicts K=0.965.)

There are "worst-case optimal" variants of bottom-up mergesort which
avoid this bad performance, but the algorithms given in the literature,
such as queue-mergesort and boustrodephonic mergesort, depend on the
breadth-first multi-pass structure that we are trying to avoid.

This implementation is as eager as possible while ensuring that all
merge passes are at worst 1:2 unbalanced.  This achieves the same
average K=1.207 as queue-mergesort, which is 0.2*n better then
bottom-up, and only 0.04*n behind top-down mergesort.

Specifically, defers merging two lists of size 2^k until it is known
that there are 2^k additional inputs following.  This ensures that the
final uneven merges triggered by reaching the end of the input will be
at worst 2:1.  This will avoid cache misses as long as 3*2^k elements
fit into the cache.

(I confess to being more than a little bit proud of how clean this code
turned out.  It took a lot of thinking, but the resultant inner loop is
very simple and efficient.)

Refs:
  Bottom-up Mergesort: A Detailed Analysis
  Wolfgang Panny, Helmut Prodinger
  Algorithmica 14(4):340--354, October 1995
  https://doi.org/10.1007/BF01294131
  https://citeseerx.ist.psu.edu/viewdoc/summary?doi=10.1.1.6.5260

  The cost distribution of queue-mergesort, optimal mergesorts, and
  power-of-two rules
  Wei-Mei Chen, Hsien-Kuei Hwang, Gen-Huey Chen
  Journal of Algorithms 30(2); Pages 423--448, February 1999
  https://doi.org/10.1006/jagm.1998.0986
  https://citeseerx.ist.psu.edu/viewdoc/summary?doi=10.1.1.4.5380

  Queue-Mergesort
  Mordecai J. Golin, Robert Sedgewick
  Information Processing Letters, 48(5):253--259, 10 December 1993
  https://doi.org/10.1016/0020-0190(93)90088-q
  https://sci-hub.tw/10.1016/0020-0190(93)90088-Q

Feedback from Rasmus Villemoes <linux@rasmusvillemoes.dk>.

Signed-off-by: George Spelvin <lkml@sdf.org>
Acked-by: Andrey Abramov <st5pub@yandex.ru>
Acked-by: Rasmus Villemoes <linux@rasmusvillemoes.dk>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>

Port to Xen:
Also include the comment fixes from Linux commits e89b6358052d
("lib/list_sort.c: fix typo in function description") and 4ae5b8f2140d
("lib: list_sort.c: add a blank line to avoid kernel-doc warnings").

Origin: https://git.kernel.org/torvalds/c/b5c56e0cdd62979dd538e5363b06be5bdf735a09
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
---
 xen/lib/list-sort.c | 115 +++++++++++++++++++++++++++++++++++---------
 1 file changed, 93 insertions(+), 22 deletions(-)

diff --git a/xen/lib/list-sort.c b/xen/lib/list-sort.c
index 2abbbe0fc4..a63da7cffd 100644
--- a/xen/lib/list-sort.c
+++ b/xen/lib/list-sort.c
@@ -116,11 +116,6 @@ static void merge_final(void *priv, list_cmp_func_t cmp, struct list_head *head,
  * @head: the list to sort
  * @cmp: the elements comparison function
  *
- * This function implements a bottom-up merge sort, which has O(nlog(n))
- * complexity.  We use depth-first order to take advantage of caching.
- * (E.g. when we get to the fourth element, we immediately merge the
- * first two 2-element lists.)
- *
  * The comparison function @cmp must return > 0 if @a should sort after
  * @b ("@a > @b" if you want an ascending sort), and <= 0 if @a should
  * sort before @b *or* their original order should be preserved.  It is
@@ -141,6 +136,62 @@ static void merge_final(void *priv, list_cmp_func_t cmp, struct list_head *head,
  *	if (a->middle != b->middle)
  *		return a->middle > b->middle;
  *	return a->low > b->low;
+ *
+ *
+ * This mergesort is as eager as possible while always performing at least
+ * 2:1 balanced merges.  Given two pending sublists of size 2^k, they are
+ * merged to a size-2^(k+1) list as soon as we have 2^k following elements.
+ *
+ * Thus, it will avoid cache thrashing as long as 3*2^k elements can
+ * fit into the cache.  Not quite as good as a fully-eager bottom-up
+ * mergesort, but it does use 0.2*n fewer comparisons, so is faster in
+ * the common case that everything fits into L1.
+ *
+ *
+ * The merging is controlled by "count", the number of elements in the
+ * pending lists.  This is beautifully simple code, but rather subtle.
+ *
+ * Each time we increment "count", we set one bit (bit k) and clear
+ * bits k-1 .. 0.  Each time this happens (except the very first time
+ * for each bit, when count increments to 2^k), we merge two lists of
+ * size 2^k into one list of size 2^(k+1).
+ *
+ * This merge happens exactly when the count reaches an odd multiple of
+ * 2^k, which is when we have 2^k elements pending in smaller lists,
+ * so it's safe to merge away two lists of size 2^k.
+ *
+ * After this happens twice, we have created two lists of size 2^(k+1),
+ * which will be merged into a list of size 2^(k+2) before we create
+ * a third list of size 2^(k+1), so there are never more than two pending.
+ *
+ * The number of pending lists of size 2^k is determined by the
+ * state of bit k of "count" plus two extra pieces of information:
+ *
+ * - The state of bit k-1 (when k == 0, consider bit -1 always set), and
+ * - Whether the higher-order bits are zero or non-zero (i.e.
+ *   is count >= 2^(k+1)).
+ *
+ * There are six states we distinguish.  "x" represents some arbitrary
+ * bits, and "y" represents some arbitrary non-zero bits:
+ * 0:  00x: 0 pending of size 2^k;           x pending of sizes < 2^k
+ * 1:  01x: 0 pending of size 2^k; 2^(k-1) + x pending of sizes < 2^k
+ * 2: x10x: 0 pending of size 2^k; 2^k     + x pending of sizes < 2^k
+ * 3: x11x: 1 pending of size 2^k; 2^(k-1) + x pending of sizes < 2^k
+ * 4: y00x: 1 pending of size 2^k; 2^k     + x pending of sizes < 2^k
+ * 5: y01x: 2 pending of size 2^k; 2^(k-1) + x pending of sizes < 2^k
+ * (merge and loop back to state 2)
+ *
+ * We gain lists of size 2^k in the 2->3 and 4->5 transitions (because
+ * bit k-1 is set while the more significant bits are non-zero) and
+ * merge them away in the 5->2 transition.  Note in particular that just
+ * before the 5->2 transition, all lower-order bits are 11 (state 3),
+ * so there is one list of each smaller size.
+ *
+ * When we reach the end of the input, we merge all the pending
+ * lists, from smallest to largest.  If you work through cases 2 to
+ * 5 above, you can see that the number of elements we merge with a list
+ * of size 2^k varies from 2^(k-1) (cases 3 and 5 when x == 0) to
+ * 2^(k+1) - 1 (second merge of case 5 when x == 2^(k-1) - 1).
  */
 __nonnull(2, 3)
 void list_sort(void *priv, struct list_head *head, list_cmp_func_t cmp)
@@ -160,33 +211,53 @@ void list_sort(void *priv, struct list_head *head, list_cmp_func_t cmp)
 	 *   pointers are not maintained.
 	 * - pending is a prev-linked "list of lists" of sorted
 	 *   sublists awaiting further merging.
-	 * - Each of the sorted sublists is power-of-two in size,
-	 *   corresponding to bits set in "count".
+	 * - Each of the sorted sublists is power-of-two in size.
 	 * - Sublists are sorted by size and age, smallest & newest at front.
+	 * - There are zero to two sublists of each size.
+	 * - A pair of pending sublists are merged as soon as the number
+	 *   of following pending elements equals their size (i.e.
+	 *   each time count reaches an odd multiple of that size).
+	 *   That ensures each later final merge will be at worst 2:1.
+	 * - Each round consists of:
+	 *   - Merging the two sublists selected by the highest bit
+	 *     which flips when count is incremented, and
+	 *   - Adding an element from the input as a size-1 sublist.
 	 */
 	do {
 		size_t bits;
-		struct list_head *cur = list;
+		struct list_head **tail = &pending;
 
-		/* Extract the head of "list" as a single-element list "cur" */
-		list = list->next;
-		cur->next = NULL;
+		/* Find the least-significant clear bit in count */
+		for (bits = count; bits & 1; bits >>= 1)
+			tail = &(*tail)->prev;
+		/* Do the indicated merge */
+		if (likely(bits)) {
+			struct list_head *a = *tail, *b = a->prev;
 
-		/* Do merges corresponding to set lsbits in count */
-		for (bits = count; bits & 1; bits >>= 1) {
-			cur = merge(priv, cmp, pending, cur);
-			pending = pending->prev;  /* Untouched by merge() */
+			a = merge(priv, cmp, b, a);
+			/* Install the merged result in place of the inputs */
+			a->prev = b->prev;
+			*tail = a;
 		}
-		/* And place the result at the head of "pending" */
-		cur->prev = pending;
-		pending = cur;
+
+		/* Move one element from input list to pending */
+		list->prev = pending;
+		pending = list;
+		list = list->next;
+		pending->next = NULL;
 		count++;
-	} while (list->next);
+	} while (list);
+
+	/* End of input; merge together all the pending lists. */
+	list = pending;
+	pending = pending->prev;
+	for (;;) {
+		struct list_head *next = pending->prev;
 
-	/* Now merge together last element with all pending lists */
-	while (pending->prev) {
+		if (!next)
+			break;
 		list = merge(priv, cmp, pending, list);
-		pending = pending->prev;
+		pending = next;
 	}
 	/* The final merge, rebuilding prev links */
 	merge_final(priv, cmp, head, pending, list);

