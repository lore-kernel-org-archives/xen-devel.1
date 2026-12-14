Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF57E606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPAurMIW
Received: from list by lists.xenproject.org with outflank-mailman.1530462.1713120 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9pb-0005Rx-De; Mon, 14 Dec 2026 17:27:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530462.1713120; Mon, 14 Dec 2026 17:27:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9pb-0005Rq-9z; Mon, 14 Dec 2026 17:27:23 +0000
Received: by outflank-mailman (input) for mailman id 1530462;
 Mon, 14 Dec 2026 17:27:21 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xd9pZ-0005QM-NB
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:27:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9pY-007kth-Se
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:27:20 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026d1-2eae-0a2a0a5409dd-0a2a45068eb8-44
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:27:20 +0100
Received: from [209.85.216.52] (helo=mail-pj1-f52.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026f7-195a-0a2a45060019-d155d834d49e-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:27:20 +0100
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b8eab3b6b5so2263564a91.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:27:20 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307b73asm50098365ad.15.2026.12.14.09.27.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:27:18 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797269239; x=1797874039; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SgxM8VuIH6VWGZVzThL3MnhPaOXZuw6trhZQCE/fkFI=;
        b=SPAurMIWs8DkoprvQtbsntzWkKz9svrPTU+HH9CD9LBqdbfR1Q+DhJDahZ84Jtizm7
         6QnLdqlhepAvvJYlrYo8eX7lyVjmHTGd9iGuVjV1k7/xcx2Xl2M89x1fWlWGzoEWzNl2
         EbuJ6xCz4x6YfNw/VeOjLLJcGC5myW8UMVIKSW2wfTNAs0v1RXmBszaOFuw4O5MUmR1z
         fr7mXbDfv8irq0pnb6Ze0OBg8lWNCOivWbGbZQk1vCaT1G2/aW/q4OkFs+VI+Y10QvY7
         Rle9IRqDAgz5xZtf3vQ8eZ3HZLaVXMePiK2eTdTV7RbYyJqtYUBjcoH4mPdPvAzT1v87
         Eoqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269239; x=1797874039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SgxM8VuIH6VWGZVzThL3MnhPaOXZuw6trhZQCE/fkFI=;
        b=Gtb2f23eHLz3zjNrr9ElgeM6R2bG+OFzBtigOfrnVup07RLy4yZAGY5ATyPTvIMlJP
         EXh4ai4Wn+NGCvaf6IkTpOdVmsI3ODfMF6g+GanXgBe/VUgRPwKlq3dlBayzGGJ1ulV/
         k/Q6zv7t8FJBm4JK+gex5lgNjl97SY33XyrxNLn6ljdQZbXjLtV4If6wQgAU3heglnBX
         pMYD3gUAfB6GO1eDvGnuIZ1EzgP0cZhck91doXioiByrl5kmqKo/cqaqDt/9K1HO8LAU
         BuaoGXsf9SK7Kt+nQXlksEC/DdfXV7fkYEWvnZw488LHOfljmJZbJRzQMdoY/PreIryk
         g+Yg==
X-Gm-Message-State: AB4q+uH7hKm+BtNEXEe+dFaH0VpXsZyrtAXWJJMUXvdOWXCx9SU3RnKf
	2U8AHgUXCFAafKYZEqKQGfUr1wKzLQ8otU2/z4sCFhzNQ7h7fnndXKpZ+dag+g==
X-Gm-Gg: AZFdTZdbEVeREJmStCtH8Vngubgxundo1sEFICg3oTqjIsWInk1YYuKm3LwJhpMh1AM
	iItdgxnM5pk1WdFj4Ws7NlGR03jGwHTHZ2WlmChCqrez60hG4PQ0PopkPYFLK9h9QRo3Gq/Z7KB
	BNryGMezRHwQC8YxjF0xOUfdpgqVXS81CawrPq5rOkLcqk4yDThViDEu/X/+aol1gPFFKGfMiIk
	UHG9E9dUmOeljWVY5k90xYZzHF75sldvDY6L/xDNkB0suCylsXJ/1+d6Mdc5goOkKcs0TOacAe9
	NnlKYI2gxL5aJydBZCeIKFQpTk38er9BIdfTAOGCXJGq0ct6LCKMU+gmDMhtxz2ta7a8eL9SqqZ
	VQ+VJj3ZVhiOi2wkMQ+WvKhddn3zJBF0HQwBmxOTm+HQTqOmzwtXFhHToevdRqJUmN6JcI6kiS9
	GbkBdh0XeWQuKde2sHJ0jJHFvfhGLD8AfClI/9LeJpBCx7LXBF3XtjUtR6jNnKCXndq1swA0uAS
	hTVUARSauIpKK0Qq19gBZqbm+mmLsPtolMEPWkQ821Z7KD3f/N2iBMbew0s9jsDko/s3odylirL
	Lsn17hhhoBPJfKfGqclel1EalocgFk843rxOCoQR6i70atlrC6XqTTMAFOYyRfpt6cpexFMN+mi
	OdPZ/rpqgMAHzHguD9NxIb2A=
X-Received: by 2002:a17:90a:ec8f:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b8ea002fb7mr5103465a91.30.1797269238486;
        Mon, 14 Dec 2026 09:27:18 -0800 (PST)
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
Subject: [PATCH 1/5] xen/sort: use more efficient bottom-up heapsort variant
Date: Mon, 14 Dec 2026 17:27:04 +0000
Message-ID: <20261214172708.1971765-2-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214172708.1971765-1-visitorckw@gmail.com>
References: <20261214172708.1971765-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1797269240-F500977B-D40C5583/0/0
X-purgate-type: clean
X-purgate-size: 6967
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: George Spelvin <lkml@sdf.org>

This uses fewer comparisons than the previous code (approaching half as
many for large random inputs), but produces identical results; it
actually performs the exact same series of swap operations.

Specifically, it reduces the average number of compares from
  2*n*log2(n) - 3*n + o(n)
to
    n*log2(n) + 0.37*n + o(n).

This is still 1.63*n worse than glibc qsort() which manages n*log2(n) -
1.26*n, but at least the leading coefficient is correct.

Standard heapsort, when sifting down, performs two comparisons per
level: one to find the greater child, and a second to see if the current
node should be exchanged with that child.

Bottom-up heapsort observes that it's better to postpone the second
comparison and search for the leaf where -infinity would be sent to,
then search back *up* for the current node's destination.

Since sifting down usually proceeds to the leaf level (that's where half
the nodes are), this does O(1) second comparisons rather than log2(n).
That saves a lot of (expensive since Spectre) indirect function calls.

The one time it's worse than the previous code is if there are large
numbers of duplicate keys, when the top-down algorithm is O(n) and
bottom-up is O(n log n).  For distinct keys, it's provably always
better, doing 1.5*n*log2(n) + O(n) in the worst case.

(The code is not significantly more complex.  This patch also merges the
heap-building and -extracting sift-down loops, resulting in a net code
size savings.)

x86-64 code size 885 -> 767 bytes (-118)

(I see the checkpatch complaint about "else if (n -= size)".  The
alternative is significantly uglier.)

Link: http://lkml.kernel.org/r/2de8348635a1a421a72620677898c7fd5bd4b19d.1552704200.git.lkml@sdf.org
Signed-off-by: George Spelvin <lkml@sdf.org>
Acked-by: Andrey Abramov <st5pub@yandex.ru>
Acked-by: Rasmus Villemoes <linux@rasmusvillemoes.dk>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniel Wagner <daniel.wagner@siemens.com>
Cc: Dave Chinner <dchinner@redhat.com>
Cc: Don Mullis <don.mullis@gmail.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 22a241ccb2c1

Open-code the parent calculation inside sort() because an extern inline
function cannot call a static helper in C99. Use size_t with
ISOLATE_LSB() for lsbit and keep Xen's 2-argument swap callback.

Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
 xen/include/xen/sort.h | 86 ++++++++++++++++++++++++++++++------------
 1 file changed, 61 insertions(+), 25 deletions(-)

diff --git a/xen/include/xen/sort.h b/xen/include/xen/sort.h
index 1f2752434b..c176866355 100644
--- a/xen/include/xen/sort.h
+++ b/xen/include/xen/sort.h
@@ -1,6 +1,7 @@
 #ifndef __XEN_SORT_H__
 #define __XEN_SORT_H__
 
+#include <xen/macros.h>
 #include <xen/types.h>
 
 /*
@@ -15,7 +16,7 @@
  * swap function optimized to your element type.
  *
  * Sorting time is O(n log n) both on average and worst-case. While
- * qsort is about 20% faster on average, it suffers from exploitable
+ * quicksort is slightly faster on average, it suffers from exploitable
  * O(n*n) worst-case behavior and extra memory requirements that make
  * it less suitable for kernel use.
  */
@@ -26,36 +27,71 @@ void sort(void *base, size_t num, size_t size,
           int (*cmp)(const void *a, const void *b),
           void (*swap)(void *a, void *b))
 {
-    /* pre-scale counters for performance */
-    size_t i = (num / 2) * size, n = num * size, c, r;
+    /* Pre-scale counters for performance. */
+    size_t n = num * size, a = (num / 2) * size;
+    const size_t lsbit = ISOLATE_LSB(size); /* Used to find parent */
 
-    /* heapify */
-    while ( i > 0 )
+    if ( !a ) /* num < 2 || size == 0 */
+        return;
+
+    /*
+     * Loop invariants:
+     * 1. elements [a,n) satisfy the heap property (compare greater than
+     *    all of their children),
+     * 2. elements [n,num*size) are sorted, and
+     * 3. a <= b <= c <= d <= n (whenever they are valid).
+     */
+    for ( ; ; )
     {
-        for ( r = i -= size; r * 2 + size < n; r = c )
+        size_t b, c, d;
+
+        if ( a )                /* Building heap: sift down --a */
+            a -= size;
+        else if ( n > size )    /* Sorting: extract root to --n */
         {
-            c = r * 2 + size;
-            if ( (c < n - size) && (cmp(base + c, base + c + size) < 0) )
-                c += size;
-            if ( cmp(base + r, base + c) >= 0 )
-                break;
-            swap(base + r, base + c);
+            n -= size;
+            swap(base, base + n);
         }
-    }
+        else                    /* Sort complete */
+            break;
 
-    /* sort */
-    for ( i = n; i > 0; )
-    {
-        i -= size;
-        swap(base, base + i);
-        for ( r = 0; r * 2 + size < i; r = c )
+        /*
+         * Sift element at "a" down into heap.  This is the
+         * "bottom-up" variant, which significantly reduces
+         * calls to cmp(): we find the sift-down path all
+         * the way to the leaves (one compare per level), then
+         * backtrack to find where to insert the target element.
+         *
+         * Because elements tend to sift down close to the leaves,
+         * this uses fewer compares than doing two per level
+         * on the way down.  (A bit more than half as many on
+         * average, 3/4 worst-case.)
+         */
+        for ( b = a; c = 2 * b + size, (d = c + size) < n; )
+            b = cmp(base + c, base + d) >= 0 ? c : d;
+        if ( d == n )           /* Special case last leaf with no sibling */
+            b = c;
+
+        /*
+         * Now backtrack from "b" to the correct location for "a".
+         *
+         * Given child byte offset "b" (j * size), its parent offset
+         * ((j - 1) / 2) * size is computed branch-free using lsbit:
+         * lsbit is set in (b - size) iff (j - 1) is odd.
+         */
+        while ( b != a && cmp(base + a, base + b) >= 0 )
+        {
+            b -= size;
+            b -= size & -(b & lsbit);
+            b /= 2;
+        }
+        c = b;                  /* Where "a" belongs */
+        while ( b != a )        /* Shift it into place */
         {
-            c = r * 2 + size;
-            if ( (c < i - size) && (cmp(base + c, base + c + size) < 0) )
-                c += size;
-            if ( cmp(base + r, base + c) >= 0 )
-                break;
-            swap(base + r, base + c);
+            b -= size;
+            b -= size & -(b & lsbit);
+            b /= 2;
+            swap(base + b, base + c);
         }
     }
 }

