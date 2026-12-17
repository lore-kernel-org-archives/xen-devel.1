Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657C3606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFVuZUAG
Received: from list by lists.xenproject.org with outflank-mailman.1537940.1717171 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGLj-0000Br-BD; Thu, 17 Dec 2026 18:37:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537940.1717171; Thu, 17 Dec 2026 18:37:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGLj-0000Bk-7V; Thu, 17 Dec 2026 18:37:07 +0000
Received: by outflank-mailman (input) for mailman id 1537940;
 Thu, 17 Dec 2026 18:37:06 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xeGLi-0000BF-CU
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 18:37:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeGLh-007Kfa-Pb
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:37:05 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b242bce-8faa-0a2a0a5109dd-0a2a4509daca-10
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 19:37:05 +0100
Received: from [74.125.82.52] (helo=mail-dl1-f52.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b242bd0-be1a-0a2a45090019-4a7d5234bc4c-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 19:37:05 +0100
Received: by mail-dl1-f52.google.com with SMTP id
 a92af1059eb24-1bbf8d5afe9so602408c88.0
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 10:37:04 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841be541sm19241891c88.10.2026.12.17.10.36.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:37:02 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797532623; x=1798137423; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oBLYWllQ47IcYh5nrwQBCASxMvprWtgQNP7Fz7xDuxU=;
        b=bFVuZUAG26alS+EzZBrHfmMu+wnZ4Z5SPo+w8UqITAuTWEIoXe89f7RAZi0r5Aimr5
         818ICXPH7r0BY90iJEPk+6u9V1gM25xJKnJoCxEpjAYPWeGEAYynpHIZ337IBVnwq9W4
         azfXmSpib/8YOIYQwFp6jBRTM3jDXhHWDRSTMlVpVOJW9wBmr95pW/VH0sl/Kjjl5HL2
         SwGT9TxmnvnuCo8RO9GJf+NSCo1pQ5ZTKnaLsLiqymQTZAwk9nWxeaEBozU9fE1NqCRT
         vvPz05ZvabQzK5o9E2TslYIKQILYpvAATqwmkXrgziEA8Qogob2Jp/63CngVtjJyGueM
         Uevg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532623; x=1798137423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oBLYWllQ47IcYh5nrwQBCASxMvprWtgQNP7Fz7xDuxU=;
        b=j4a6kdVsVFB0/DNmpNGZfGRGGxNv+iRoh2gMrhNkG6VHA2KzhX0Rtr8U+0uS5UaNDz
         gMiAC5uNC8Qsli+0uS9kmpP4NhdOvtpWf6p/5hzwDGr4KXA6HftXlXWgk3JkKHO13K3J
         k8gBZc+I8nmDrw25hQyp+7Xrl9cjGrvNJWaOOfzA311WkHc0QKJOmtuOQNbC5SG4hxtS
         ASRUVnoCPhtEMfM2Qayh/wjUKJeDl+U0TCpXXxBnjsbtFh3HG2t3hbXLfaeytKa16Wo4
         DHn1CTuX8zIUQaPdNI3pdozYfhuk0S7CYmZZCZv83uo3qzs1tYuj8RxS1WxI1iGAJbNa
         OZoQ==
X-Gm-Message-State: AB4q+uEtxQaooX182ujcabbl0n+keKT9KLucksuiJ0MgvERcNjdVt3Nl
	bfbRm0jpy6bsPf2NGTyigbiA0OyWXPe/qvOSC6EDgti73ocnaJppvQYqEIf7Sg==
X-Gm-Gg: AZFdTZeeOcfnYBMQAtzfEE2yhjSuJfScuu45NbpYuz3DeS/FOYsRCpehpp27erm9jAS
	m/yby/PoQ3kWDy4h18nOKpVMoZoJeJcwvyh/opUrHMFr9btIzm2WXFzuhCTy/D1nXC8rjvJzsFg
	wmk4uya2T8IuA1gZyXoPuvRPzV067xIiEV3TLYyJW2o/IrgJWsLOrcW/0e7Lv4vJHqk9KO7srzh
	xNW5edrglVuMvmP482rMdTApVzh9ceE+AhtFrCSf5ZZ38au4Pu2nkER8EGAJTVpm1SSZGRPEmrJ
	qj9nQ5TECciGG1EGFczOCjQLaIn6RuOs2h8O3k9sZmkwF9TMsrGRX51mtdDd3AFUqyYRG0s5gdv
	jum2yH0Qg4MObDk1fV0zlPy3Aj92E2UN8pa/AIQPmuK6W8Ad5Ec3oaBROcfa7zJlxZlBZ/nYWUN
	7UIXAjzAkSukHsbqx4wCdWvU/Zx+riX8OCzzG3vQEYEQB7kFV/hhnVtLqpI+9STd1ClkeztYVAr
	jRA+BEXYezyK2q/2QbMn8FI30g0idOxSs9CrX+Dbw0BCX43mtggpGJ9r96Qs9dy0d6Js2++p24V
	5fLSYV4AWMh8HhzAtKnvytd+mEW3BzOdAO3YzSyDP3JDgCnhIGDuxMP4Eo2YEUR52UctdPA1iqw
	Kech+3sOrCemiTsv9qP1IRtIRiG5piLWdFuGHJEBLLgOv
X-Received: by 2002:a05:701a:cbde:20b0:1bb:f42d:a90c with SMTP id a92af1059eb24-1bc0aeb4d6fmr2358600c88.15.1797532623082;
        Thu, 17 Dec 2026 10:37:03 -0800 (PST)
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
Subject: [PATCH v2 1/4] lib/list-sort: simplify and remove MAX_LIST_LENGTH_BITS
Date: Thu, 17 Dec 2026 18:36:32 +0000
Message-ID: <20261217183635.3517748-2-visitorckw@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217183635.3517748-1-visitorckw@gmail.com>
References: <20261217183635.3517748-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1797532625-FC610034-A7AF2D9A/0/0
X-purgate-type: clean
X-purgate-size: 10159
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

Feedback from Rasmus Villemoes, Andy Shevchenko and Geert Uytterhoeven.

[akpm@linux-foundation.org: remove __pure usage due to mysterious warning]
Signed-off-by: George Spelvin <lkml@sdf.org>
Acked-by: Andrey Abramov <st5pub@yandex.ru>
Acked-by: Rasmus Villemoes <linux@rasmusvillemoes.dk>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>

Port to Xen:
 * Define list_cmp_func_t from Linux commit 4f0f586bf0c8 ("treewide:
   Change list_sort to use const pointers"), keeping struct list_head *
   non-const since vgic_irq_cmp() locks the elements.
 * Include Linux commits f35a1abd9e7a ("lib/list_sort: fix kerneldoc
   build error") and 9dbbc3b9d09d ("lib: fix spelling mistakes").
 * Fix "cacheing" to "caching".
 * Use __nonnull() and replace <xen/lib.h> with <xen/compiler.h>.

Origin: https://git.kernel.org/torvalds/c/043b3f7b6388fca6be86ca82979f66c5723a0d10
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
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

