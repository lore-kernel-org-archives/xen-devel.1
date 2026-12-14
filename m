Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E09606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6te6UEM
Received: from list by lists.xenproject.org with outflank-mailman.1530444.1713091 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9ov-00047L-JG; Mon, 14 Dec 2026 17:26:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530444.1713091; Mon, 14 Dec 2026 17:26:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9ov-00047C-GJ; Mon, 14 Dec 2026 17:26:41 +0000
Received: by outflank-mailman (input) for mailman id 1530444;
 Mon, 14 Dec 2026 17:26:40 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xd9ou-00046Y-Hj
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:26:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9ot-007kbF-R2
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:26:39 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026cc-bab6-0a2a0a5309dd-0a2a450bc028-6
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:26:39 +0100
Received: from [209.85.215.179] (helo=mail-pg1-f179.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026ce-b7e8-0a2a450b0019-d155d7b3d465-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:26:39 +0100
Received: by mail-pg1-f179.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso2352306a12.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:26:39 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5af653sm871682a91.17.2026.12.14.09.26.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:26:37 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797269198; x=1797873998; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B/y8nSo0ZPsV+EM6wqmhzVxkZBsg5eIY47OZoBFq3B0=;
        b=r6te6UEM9r6bUGEh47rrTS/HRpQsqzy/L5vskb/ls3oTNz1sqaVVUnP1KuwGyV8jCK
         rpei/ugn9t/o4ziMhpdaGYh/dHTxOHmIEGiFMDxmpHTGssLf/DIsg8rEa8lEdNFmpc1v
         SQBKTSWq+soPcuc2gJohQ/saVQ7tUIIYNf8B5M2IH2UDZPJUwU4yghSN35okKMSFqMFi
         3fY9MZGQE9mMArN1atcfD4NN/I5gY1yvfHmzSVFpswoaeaNi9ST58aHULHPnwSHQ74qn
         CBBKBmrS/jc97QE1LM4yR0oAVQTrrWG2c1O0417gKf+IrHtARxof7kdzo32NHBQ5WMzY
         n/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269198; x=1797873998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B/y8nSo0ZPsV+EM6wqmhzVxkZBsg5eIY47OZoBFq3B0=;
        b=THcCM191I8negWQU1CHD/66Z0CcH2oSz93oKvb+3W7ArzDmti5lNNjRQFevLC40Y0I
         0dZDsD3Ur+MqIEcsNDA2K7WZTJxHDLbwRjwNnxjCFl+ruHYPMSW+/Jglrz3KjTjWpj0f
         Skf/eYMPzzNexrzebZdYY1f0MXAsEOqgga9sPWMI1PeklNIkEtl+quJHj/dAbS05I3MP
         Qg5+y3ZgsxDT6DmDJ6lLA/unwrc6gc8WbulLbt5LqXB0LKc7qEOB5A8NvcEX2oKMpOj9
         5HihJTZUZxIEvULLgvNGn4qF7Q3u20+OtoFHA2nsXZQ4VLvBFTiDdFyu8W8Kh4+LidQs
         B7rg==
X-Gm-Message-State: AB4q+uEeq2QWD4DvirnJC54WPHxrBQZly5EKoB1RtHq0KbRfVaoK/QAW
	n2pXgbUymc+esLwJMuJjCl7il7uGfMT7RNWOt1KJDhJ9SSNkEU3UPfpY6Y6Bww==
X-Gm-Gg: AZFdTZcnHwCuTZk3MRxWBfyigB4M6Yvz7GZhNmiX/IEuZlx2XdqUmnpRw//23iX2ZqA
	ATOuqdNq5iJaRlKPBnsFmHi0KJZ+eL218wSr4Kl/ZgUo/S2fzMSzm/x1IEOrx39NYAxEc8qkXHl
	RBe8FSK4EiKowyuJh/NXguWlilOxHsx//TdZBMMeC7pJZhn9Plb4ObbAf3/LpXn8WZ3BTWAbCw8
	P/N+WlpDYggHJekRFuagRrJfZfauUrrOxAeFmAK6qRRrbkI08W4MVvCGUDddKzphgUvLE/v9hP4
	oJauVHqfsaEHSqSVCu1PFTxz7kWxVyAl93IsecRnbAjy0ra/jNwRSJPwqpgFjjbZaFTPwwdRUDw
	xap67nS1sAp7IrCGLeYSLcjhbOWCBK829luzxRPeBMABJ8+oKRtWgrv0c2+n60PJG7pQEiKNOu3
	3Lq3wfFHOByzR140sj4MKMFXHmvj80xFX61qUjxDvuICJNG6q2SjQZsGqT6QU+pdwM2xyzpBrK0
	vssK10miuOW+6Oo0agjwENXvvX40aOSopDscZYFsjNnOtTkVkj2l4qXxobivRcDsswN7aD+ZdRq
	EjvsIt1jeQq2A0f/2pUR4YyM2KMJOWG4mgudQ7l0Weh9CRmKqV2ZrbUQU0TXOFelxRy/aMv+0wU
	FUOYTCB76re5HuZceWQr6Eoo=
X-Received: by 2002:a17:90b:4987:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b8e9d2be69mr5554096a91.6.1797269197558;
        Mon, 14 Dec 2026 09:26:37 -0800 (PST)
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	michal.orzel@amd.com,
	jan@xenproject.org,
	julien@xen.org,
	roger.pau@amd.com,
	sstabellini@kernel.org,
	jserv@ccns.ncku.edu.tw,
	marscheng@google.com,
	eleanor15x@gmail.com,
	visitorckw@gmail.com
Subject: [PATCH 1/4] lib/list-sort: simplify and remove MAX_LIST_LENGTH_BITS
Date: Mon, 14 Dec 2026 17:26:20 +0000
Message-ID: <20261214172623.1971161-2-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214172623.1971161-1-visitorckw@gmail.com>
References: <20261214172623.1971161-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1797269199-ABAD09EA-C91B756F/0/0
X-purgate-type: clean
X-purgate-size: 10395
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: George Spelvin <lkml@sdf.org>

Rather than a fixed-size array of pending sorted runs, use the ->prev
links to keep track of things.  This reduces stack usage, eliminates
some ugly overflow handling, and reduces the code size.

Also:
* merge() no longer needs to handle NULL inputs, so simplify.
* The same applies to merge_and_restore_back_links(), which is renamed
  to the less ponderous merge_final().  (It's a static helper function,
  so we don't need a super-descriptive name; comments will do.)
* Document the actual return value requirements on the (*cmp)()
  function; some callers are already using this feature.

x86-64 code size 1086 -> 739 bytes (-347)

(Yes, I see checkpatch complaining about no space after comma in
"__attribute__((nonnull(2,3,4,5)))".  Checkpatch is wrong.)

Feedback from Rasmus Villemoes, Andy Shevchenko and Geert Uytterhoeven.

[akpm@linux-foundation.org: remove __pure usage due to mysterious warning]
Link: http://lkml.kernel.org/r/f63c410e0ff76009c9b58e01027e751ff7fdb749.1552704200.git.lkml@sdf.org
Signed-off-by: George Spelvin <lkml@sdf.org>
Acked-by: Andrey Abramov <st5pub@yandex.ru>
Acked-by: Rasmus Villemoes <linux@rasmusvillemoes.dk>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Daniel Wagner <daniel.wagner@siemens.com>
Cc: Dave Chinner <dchinner@redhat.com>
Cc: Don Mullis <don.mullis@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 043b3f7b6388

Define list_cmp_func_t in <xen/list_sort.h> with non-const
struct list_head * parameters instead of casting cmp, since
vgic_irq_cmp() locks the elements. Use Xen's __nonnull() macro and
replace the now-unused <xen/lib.h> include with <xen/compiler.h>.

Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
 xen/include/xen/list_sort.h |   9 +-
 xen/lib/list-sort.c         | 172 ++++++++++++++++++++++--------------
 2 files changed, 110 insertions(+), 71 deletions(-)

diff --git a/xen/include/xen/list_sort.h b/xen/include/xen/list_sort.h
index 13ce0a55ec..be622d9755 100644
--- a/xen/include/xen/list_sort.h
+++ b/xen/include/xen/list_sort.h
@@ -1,11 +1,14 @@
 #ifndef _LINUX_LIST_SORT_H
 #define _LINUX_LIST_SORT_H
 
+#include <xen/compiler.h>
 #include <xen/types.h>
 
 struct list_head;
 
-void list_sort(void *priv, struct list_head *head,
-	       int (*cmp)(void *priv, struct list_head *a,
-			  struct list_head *b));
+typedef int __nonnull(2, 3) (*list_cmp_func_t)(void *priv,
+		struct list_head *a, struct list_head *b);
+
+__nonnull(2, 3)
+void list_sort(void *priv, struct list_head *head, list_cmp_func_t cmp);
 #endif
diff --git a/xen/lib/list-sort.c b/xen/lib/list-sort.c
index 251764804c..2abbbe0fc4 100644
--- a/xen/lib/list-sort.c
+++ b/xen/lib/list-sort.c
@@ -15,37 +15,42 @@
  * this program; If not, see <http://www.gnu.org/licenses/>.
  */
 
-#include <xen/lib.h>
+#include <xen/compiler.h>
 #include <xen/list.h>
 #include <xen/list_sort.h>
 
-#define MAX_LIST_LENGTH_BITS 20
-
 /*
  * Returns a list organized in an intermediate format suited
  * to chaining of merge() calls: null-terminated, no reserved or
  * sentinel head node, "prev" links not maintained.
  */
-static struct list_head *merge(void *priv,
-				int (*cmp)(void *priv, struct list_head *a,
-					struct list_head *b),
+__nonnull(2, 3, 4)
+static struct list_head *merge(void *priv, list_cmp_func_t cmp,
 				struct list_head *a, struct list_head *b)
 {
-	struct list_head head, *tail = &head;
+	struct list_head *head, **tail = &head;
 
-	while (a && b) {
+	for (;;) {
 		/* if equal, take 'a' -- important for sort stability */
-		if ((*cmp)(priv, a, b) <= 0) {
-			tail->next = a;
+		if (cmp(priv, a, b) <= 0) {
+			*tail = a;
+			tail = &a->next;
 			a = a->next;
+			if (!a) {
+				*tail = b;
+				break;
+			}
 		} else {
-			tail->next = b;
+			*tail = b;
+			tail = &b->next;
 			b = b->next;
+			if (!b) {
+				*tail = a;
+				break;
+			}
 		}
-		tail = tail->next;
 	}
-	tail->next = a?:b;
-	return head.next;
+	return head;
 }
 
 /*
@@ -55,44 +60,52 @@ static struct list_head *merge(void *priv,
  * prev-link restoration pass, or maintaining the prev links
  * throughout.
  */
-static void merge_and_restore_back_links(void *priv,
-				int (*cmp)(void *priv, struct list_head *a,
-					struct list_head *b),
-				struct list_head *head,
-				struct list_head *a, struct list_head *b)
+__nonnull(2, 3, 4, 5)
+static void merge_final(void *priv, list_cmp_func_t cmp, struct list_head *head,
+			struct list_head *a, struct list_head *b)
 {
 	struct list_head *tail = head;
 	u8 count = 0;
 
-	while (a && b) {
+	for (;;) {
 		/* if equal, take 'a' -- important for sort stability */
-		if ((*cmp)(priv, a, b) <= 0) {
+		if (cmp(priv, a, b) <= 0) {
 			tail->next = a;
 			a->prev = tail;
+			tail = a;
 			a = a->next;
+			if (!a)
+				break;
 		} else {
 			tail->next = b;
 			b->prev = tail;
+			tail = b;
 			b = b->next;
+			if (!b) {
+				b = a;
+				break;
+			}
 		}
-		tail = tail->next;
 	}
-	tail->next = a ? : b;
 
+	/* Finish linking remainder of list b on to tail */
+	tail->next = b;
 	do {
 		/*
-		 * In worst cases this loop may run many iterations.
+		 * If the merge is highly unbalanced (e.g. the input is
+		 * already sorted), this loop may run many iterations.
 		 * Continue callbacks to the client even though no
 		 * element comparison is needed, so the client's cmp()
 		 * routine can invoke cond_resched() periodically.
 		 */
-		if (unlikely(!(++count)))
-			(*cmp)(priv, tail->next, tail->next);
-
-		tail->next->prev = tail;
-		tail = tail->next;
-	} while (tail->next);
-
+		if (unlikely(!++count))
+			cmp(priv, b, b);
+		b->prev = tail;
+		tail = b;
+		b = b->next;
+	} while (b);
+
+	/* And the final links to make a circular doubly-linked list */
 	tail->next = head;
 	head->prev = tail;
 }
@@ -103,55 +116,78 @@ static void merge_and_restore_back_links(void *priv,
  * @head: the list to sort
  * @cmp: the elements comparison function
  *
- * This function implements "merge sort", which has O(nlog(n))
- * complexity.
+ * This function implements a bottom-up merge sort, which has O(nlog(n))
+ * complexity.  We use depth-first order to take advantage of caching.
+ * (E.g. when we get to the fourth element, we immediately merge the
+ * first two 2-element lists.)
+ *
+ * The comparison function @cmp must return > 0 if @a should sort after
+ * @b ("@a > @b" if you want an ascending sort), and <= 0 if @a should
+ * sort before @b *or* their original order should be preserved.  It is
+ * always called with the element that came first in the input in @a,
+ * and list_sort is a stable sort, so it is not necessary to distinguish
+ * the @a < @b and @a == @b cases.
  *
- * The comparison function @cmp must return a negative value if @a
- * should sort before @b, and a positive value if @a should sort after
- * @b. If @a and @b are equivalent, and their original relative
- * ordering is to be preserved, @cmp must return 0.
+ * This is compatible with two styles of @cmp function:
+ * - The traditional style which returns <0 / =0 / >0, or
+ * - Returning a boolean 0/1.
+ * The latter offers a chance to save a few cycles in the comparison
+ * (which is used by e.g. plug_ctx_cmp() in block/blk-mq.c).
+ *
+ * A good way to write a multi-word comparison is::
+ *
+ *	if (a->high != b->high)
+ *		return a->high > b->high;
+ *	if (a->middle != b->middle)
+ *		return a->middle > b->middle;
+ *	return a->low > b->low;
  */
-void list_sort(void *priv, struct list_head *head,
-		int (*cmp)(void *priv, struct list_head *a,
-			struct list_head *b))
+__nonnull(2, 3)
+void list_sort(void *priv, struct list_head *head, list_cmp_func_t cmp)
 {
-	struct list_head *part[MAX_LIST_LENGTH_BITS+1]; /* sorted partial lists
-						-- last slot is a sentinel */
-	int lev;  /* index into part[] */
-	int max_lev = 0;
-	struct list_head *list;
+	struct list_head *list = head->next, *pending = NULL;
+	size_t count = 0;	/* Count of pending */
 
-	if (list_empty(head))
+	if (list == head->prev)	/* Zero or one elements */
 		return;
 
-	memset(part, 0, sizeof(part));
-
+	/* Convert to a null-terminated singly-linked list. */
 	head->prev->next = NULL;
-	list = head->next;
 
-	while (list) {
+	/*
+	 * Data structure invariants:
+	 * - All lists are singly linked and null-terminated; prev
+	 *   pointers are not maintained.
+	 * - pending is a prev-linked "list of lists" of sorted
+	 *   sublists awaiting further merging.
+	 * - Each of the sorted sublists is power-of-two in size,
+	 *   corresponding to bits set in "count".
+	 * - Sublists are sorted by size and age, smallest & newest at front.
+	 */
+	do {
+		size_t bits;
 		struct list_head *cur = list;
+
+		/* Extract the head of "list" as a single-element list "cur" */
 		list = list->next;
 		cur->next = NULL;
 
-		for (lev = 0; part[lev]; lev++) {
-			cur = merge(priv, cmp, part[lev], cur);
-			part[lev] = NULL;
+		/* Do merges corresponding to set lsbits in count */
+		for (bits = count; bits & 1; bits >>= 1) {
+			cur = merge(priv, cmp, pending, cur);
+			pending = pending->prev;  /* Untouched by merge() */
 		}
-		if (lev > max_lev) {
-			if (unlikely(lev >= ARRAY_SIZE(part)-1)) {
-				dprintk(XENLOG_DEBUG,
-					"list too long for efficiency\n");
-				lev--;
-			}
-			max_lev = lev;
-		}
-		part[lev] = cur;
+		/* And place the result at the head of "pending" */
+		cur->prev = pending;
+		pending = cur;
+		count++;
+	} while (list->next);
+
+	/* Now merge together last element with all pending lists */
+	while (pending->prev) {
+		list = merge(priv, cmp, pending, list);
+		pending = pending->prev;
 	}
-
-	for (lev = 0; lev < max_lev; lev++)
-		if (part[lev])
-			list = merge(priv, cmp, part[lev], list);
-
-	merge_and_restore_back_links(priv, cmp, head, part[max_lev], list);
+	/* The final merge, rebuilding prev links */
+	merge_final(priv, cmp, head, pending, list);
 }
-- 
2.56.1.987.g2ec0ab4260-goog


