Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B864606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=If5vQmru
Received: from list by lists.xenproject.org with outflank-mailman.1530470.1713145 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9pn-0006JP-5c; Mon, 14 Dec 2026 17:27:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530470.1713145; Mon, 14 Dec 2026 17:27:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9pn-0006JH-22; Mon, 14 Dec 2026 17:27:35 +0000
Received: by outflank-mailman (input) for mailman id 1530470;
 Mon, 14 Dec 2026 17:27:33 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xd9pl-0006FI-Hb
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:27:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9pk-00FLtt-UN
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:27:32 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026cf-e002-0a2a0a5209dd-0a2a450482bc-36
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:27:32 +0100
Received: from [209.85.214.178] (helo=mail-pl1-f178.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b202703-b57f-0a2a45040019-d155d6b2b47f-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:27:32 +0100
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so18915495ad.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:27:32 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307b73asm50098365ad.15.2026.12.14.09.27.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:27:30 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797269251; x=1797874051; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0U0JB0eQLj+16gXRhD7vuorTdZiPbutYezL3Wz4Mow=;
        b=If5vQmrunf6fZeqVNGkoWw/17lkEiRIAKq05xYAKB5G9E2iGHDH7MXZHPZU8OhLQpl
         JT30gQRo5ltocqS3NvuKi/Sp2oCy57uxX9G5B8shdFeWQj+8IZX6rLz1bqdfR0JM7NXA
         TLbxRS3e501Jzs29l5Q8rrcGz335wHvPvVJNdAuBbm07Wwmren9vrLr97I3OQqK04YWv
         /eN7WN8ZIjWmGykkHlbrX7eifrV/2nd4fw7GbW3pJ0pVd6MlzxREaeFLjE+IYPswIATy
         Fp761KDXd7dqTq3YQ7A6G4WEn4oE6Bj0B2fZ9w7VT+erQBppv4+/x4TOChtL4PwDkz6g
         ZkxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269251; x=1797874051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b0U0JB0eQLj+16gXRhD7vuorTdZiPbutYezL3Wz4Mow=;
        b=rKpvkGTmWyF19XjHEcjvaC5o2Y7oJSksSMNc8oqOwDSDkTBuDBLgR7bLHvgQ1qCU0Y
         USm9CkqWZREv+v7PhEBHGH4wgx0Tx/XbB2hjuW018fZeTdFBVsFi2523f2ncTa9Eedmr
         ZFq4NujptQlmbt3INfqXbWyEIeLIRkxxIRZ7R5MHGQP0MqXRKwMjCblKyDGnijhUiyr6
         MW+qxnEAjDoftNBQUp7VsqI8WTLsraLpi2CIp8xL68wb0e3N/Jc/XseZZuZfhcchvyKc
         ODB6Fsxl3dTTZ/TUGY+N/ZcxJyK1nmHTFc/4fZHOHSl4AiPgx3WzOgQLcE85GSQ0bZFQ
         Tidw==
X-Gm-Message-State: AB4q+uEEmngOSaaSgwAzjVq4f/QNwF8IcCNbSVK1XFjB1z8y1Oww6trD
	4Bmcv8jFXQ3ucRCDpXvlPN0pXJ96YOzDO0hNv2Ct59xr+S8rLjLlOX9s1njERQ==
X-Gm-Gg: AZFdTZccdr59as2J+YRpwOCx5PobaAUgUtcj2Eu/dNlXGKUyHFVKVTF8Sf6SAoGIi5C
	x6W0gQD/BXg3xIg6/p2j7CKqnS78I2oHGz+wltRaCju8aAAnOrcjRHEFnlRMd0s/2cqYMc2mDEG
	fNlJQ19qUYTTxfmytJboYNQdHssQe/cKD4WYAp+b3Zf/zfHKY2gWHuVv6MnXCUp4siR+3mbb7QM
	qO+P3PfrQ2DYT8ouf/FlgKAHNlLC++/CIMQAQG+60+tlxxXUnj1gjcOPO8TcZwzxoLQbLHsyClq
	UHI5Gj5tyOpc6kgH0SNhtle6ymtgy03lgNWfMMZHiJ/s3y2U6n7G73b5yAZNmDpj9Y34Nt3XRL0
	iX58a9qsS+Wr51peLFASYjXj9EUZikNBKWIqrUkPbUyLLHXW71ijJR/5pIupMhz9RAe48MXGYHB
	8n0SvJfeQcjpNBndzScbW7Bf85nHrUw7Kz8NzeJHioX8Jd5oH3w0TPj4LdqcGa3cH+SRtCmlckD
	lkPMkCfuqQVFgo/jsAbMGXY6xKOUV8UN/2sTefES6phM87+Fj1DD/bcnNi3dzmkZVD6fOYqWWwd
	Rzm1bu5Q031JZWJhWgWuBNo6IlPRLlTgExej6Rr9HOk/5aby2k6FIxMVb4z5ezt48Fdqc7O8jTW
	OQuDaf4USjfXPuQ1EQGyLOks=
X-Received: by 2002:a17:902:ce02:b0:2ef:e5a3:e5b9 with SMTP id d9443c01a7336-2f49f278f91mr55278485ad.0.1797269250714;
        Mon, 14 Dec 2026 09:27:30 -0800 (PST)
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
Subject: [PATCH 4/5] xen/sort: optimize heapsort for handling final 2 or 3 elements
Date: Mon, 14 Dec 2026 17:27:07 +0000
Message-ID: <20261214172708.1971765-5-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214172708.1971765-1-visitorckw@gmail.com>
References: <20261214172708.1971765-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1797269252-C0AD8B50-8A545A23/0/0
X-purgate-type: clean
X-purgate-size: 2364
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After building the heap, the code continuously pops two elements from the
heap until only 2 or 3 elements remain, at which point it switches back to
a regular heapsort with one element popped at a time.  However, to handle
the final 2 or 3 elements, an additional else-if statement in the while
loop was introduced, potentially increasing branch misses.  Moreover, when
there are only 2 or 3 elements left, continuing with regular heapify
operations is unnecessary as these cases are simple enough to be handled
with a single comparison and 1 or 2 swaps outside the while loop.

Eliminating the additional else-if statement and directly managing cases
involving 2 or 3 elements outside the loop reduces unnecessary conditional
branches resulting from the numerous loops and conditionals in heapify.

This optimization maintains consistent numbers of comparisons and swaps
for arrays with even lengths while reducing swaps and comparisons for
arrays with odd lengths from 2.5 swaps and 1 comparison to 1.5 swaps and 1
comparison.

Link: https://lkml.kernel.org/r/20240527203011.1644280-4-visitorckw@gmail.com
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: Ching-Chun (Jim) Huang <jserv@ccns.ncku.edu.tw>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 41ed78043508
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
 xen/include/xen/sort.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/xen/include/xen/sort.h b/xen/include/xen/sort.h
index 95568cb9b5..086d4f6d00 100644
--- a/xen/include/xen/sort.h
+++ b/xen/include/xen/sort.h
@@ -57,11 +57,6 @@ void sort(void *base, size_t num, size_t size,
             n -= size;
             swap(base + a, base + n);
         }
-        else if ( n > size )     /* Sorting: extract root */
-        {
-            n -= size;
-            swap(base, base + n);
-        }
         else                     /* Sort complete */
             break;
 
@@ -104,6 +99,11 @@ void sort(void *base, size_t num, size_t size,
             swap(base + b, base + c);
         }
     }
+
+    n -= size;
+    swap(base, base + n);
+    if ( n == size * 2 && cmp(base, base + size) > 0 )
+        swap(base, base + size);
 }
 
 #endif /* __XEN_SORT_H__ */

