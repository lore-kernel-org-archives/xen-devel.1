Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA2F5606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zok/p/f4
Received: from list by lists.xenproject.org with outflank-mailman.1530467.1713138 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9pj-00060C-R1; Mon, 14 Dec 2026 17:27:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530467.1713138; Mon, 14 Dec 2026 17:27:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9pj-000603-M5; Mon, 14 Dec 2026 17:27:31 +0000
Received: by outflank-mailman (input) for mailman id 1530467;
 Mon, 14 Dec 2026 17:27:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xd9ph-0005xa-Kp
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:27:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9ph-007kth-1X
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:27:29 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026ee-2eae-0a2a0a5409dd-0a2a45088c24-42
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:27:29 +0100
Received: from [209.85.214.175] (helo=mail-pl1-f175.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026ff-f659-0a2a45080019-d155d6afb90f-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:27:28 +0100
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f4b1592265so11706415ad.3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:27:28 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307b73asm50098365ad.15.2026.12.14.09.27.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:27:26 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797269247; x=1797874047; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QkmFcC3ZEgo6FCP+eGTaBYT9Kd71Jh155BOzixkEfkA=;
        b=zok/p/f4Ma1TymyMsxER6CGfXvYIz4k6/0LRM67Q5HpYpTnhRvu3t+hG+BirTDn94M
         nHcP5mJxncASekzB1rYj+bDehSRj+sKj+K/YnWEg4+A7vBV2s7HB1LdNJCOhjzJhD02H
         XFGJj40Zj2b0qz8qK/capuLSQHM1Ca98cTt+eeEgFB3cczroYz36TtF4BPjwKWa3LADf
         Z+8A9KZYYQEWuq0is0gtq6svhDIYDtP69731VTI0ipMGkyLt1/td8yHfEwaGwrN/QITm
         je852eFxqM5neXLtrOB0b/3jhwLTNf3xOds52XupFmyi5LnKfuhSb6xLzHpzI+mY6Cph
         /TNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269247; x=1797874047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QkmFcC3ZEgo6FCP+eGTaBYT9Kd71Jh155BOzixkEfkA=;
        b=NKmfEIjT4UeWGNsXGcSH8ISFzZdy4xu+jUXvbZmB9HMdvxsRIIlSjhmhr8KEfE5mtT
         zs9v2I1l+LqLRb6FMPiIgIM5dg3V5nl7IADET4MLjdX11QRH6gObq80FN+dt9cKXIUIZ
         S6QxmrbJbrM9m+Rw7wkpG/cbpKagKvYrrOGEV3/3Yaetxh5CQZqsYvsIkDql9CQD7VZC
         8viiX+AxBczsovIYj7JEyuHQ5d+Z+wHeBgDOJ5gp7sFIMMAeLCfA25+FyXvFisk3hooZ
         SLUdXOPK7m0DEBZWXNs5uk++u0n4KVgcXbxBfvYcvIGccoBwCrj21qPdcSXKaZZ3QwSW
         DYAg==
X-Gm-Message-State: AB4q+uHMJPQ9JGvi1G0Q69zkOlScgUndYeuhCENQPQNVB5hProBWWCfu
	oufEaVc8PKd9n3VdfkSf+egGrYe8tTavrt8td5dqUUNVin0SjCxzx0ubEU3xZA==
X-Gm-Gg: AZFdTZe0HZ+r5Nm4j1X83zCohoGp1+0IzlOqrC3xrrWhw6zQ+sxxSuyt8YkJ/w8T1oZ
	jRfgmBzfP8v78VHF+63U1hfblXbCyaJmdSp7DWPGdTWNXFcpy783m8GFZQvw1M/deae2ZV4E7UT
	lVI6noyS6M1UtxRY3jrgbXey+qV77T74AfR02FlkehP8GMgdj3XnfLYDcEQyLrtNmeDy4OBYOIC
	8cymEomIZL0/Kc/KY9A6NxW9r7mqq9d1sk+h+5+aBS/VvqIRjbw4CLBzKXpnJtWiIiczGW7C7jB
	b9i9t77DS2v6EnPLhbapShaSzAoWLD5szLDH8cDJr+rmI2uPC8WMtsmarx1UWubKwhBjo/17Yt/
	7b1SyZ7SxTF9SBigCweKfl33QcZ18NruOzj4sMcO08EnguqWk7GwrVo8uLNgsvjtR2E670znpbH
	/L7k7iLwUiBR4XGyIFMLQmCvdkvoNtxxzC0xkGnGs6HzdbUpkviPnujGVEaAGJGzWvz9EdEXk1W
	zaK9KeRItEuPkQUbbKIE4S49BtPcyt1JJiUrpLqTOqFOh7neiH1+y06h9D4jyo6hXBX0RYJZ8tM
	FuQ6m2zlHS5AV7ygaqNUiFA09Agu4xw5qltzMvcmSVFLwZIJG995EsBew7lnJ6IgQmWhr4yfUq0
	IxLX9axYZDuH3Lt8fQfampYs=
X-Received: by 2002:a17:902:e80e:b0:2f2:dc2:368c with SMTP id d9443c01a7336-2f49f389e31mr62637545ad.6.1797269246725;
        Mon, 14 Dec 2026 09:27:26 -0800 (PST)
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
Subject: [PATCH 3/5] xen/sort: optimize heapsort with double-pop variation
Date: Mon, 14 Dec 2026 17:27:06 +0000
Message-ID: <20261214172708.1971765-4-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214172708.1971765-1-visitorckw@gmail.com>
References: <20261214172708.1971765-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1797269249-D514E87B-A92EB8B5/0/0
X-purgate-type: clean
X-purgate-size: 3851
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of popping only the maximum element from the heap during each
iteration, we now pop the two largest elements at once.  Although this
introduces an additional comparison to determine the second largest
element, it enables a reduction in the height of the tree by one during
the heapify operations starting from root's left/right child.  This
reduction in tree height by one leads to a decrease of one comparison and
one swap.

This optimization results in saving approximately 0.5 * n swaps without
increasing the number of comparisons.  Additionally, the heap size during
heapify is now one less than the original size, offering a chance for
further reduction in comparisons and swaps.

The following experimental data is based on the array generated using
get_random_u32().

| N     | swaps (old) | swaps (new) | comparisons (old) | comparisons (new) |
|-------|-------------|-------------|-------------------|-------------------|
| 1000  | 9054        | 8569        | 10328             | 10320             |
| 2000  | 20137       | 19182       | 22634             | 22587             |
| 3000  | 32062       | 30623       | 35833             | 35752             |
| 4000  | 44274       | 42282       | 49332             | 49306             |
| 5000  | 57195       | 54676       | 63300             | 63294             |
| 6000  | 70205       | 67202       | 77599             | 77557             |
| 7000  | 83276       | 79831       | 92113             | 92032             |
| 8000  | 96630       | 92678       | 106635            | 106617            |
| 9000  | 110349      | 105883      | 121505            | 121404            |
| 10000 | 124165      | 119202      | 136628            | 136617            |


Link: https://lkml.kernel.org/r/20240113031352.2395118-3-visitorckw@gmail.com
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: Ching-Chun (Jim) Huang <jserv@ccns.ncku.edu.tw>
Cc: George Spelvin <lkml@sdf.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 0e02ca29a563

Use unsigned int with an explicit ternary for shift to comply with
MISRA C rules.

Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
 xen/include/xen/sort.h | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/xen/include/xen/sort.h b/xen/include/xen/sort.h
index b020c9ac46..95568cb9b5 100644
--- a/xen/include/xen/sort.h
+++ b/xen/include/xen/sort.h
@@ -30,6 +30,7 @@ void sort(void *base, size_t num, size_t size,
     /* Pre-scale counters for performance. */
     size_t n = num * size, a = (num / 2) * size;
     const size_t lsbit = ISOLATE_LSB(size); /* Used to find parent */
+    unsigned int shift = 0;
 
     if ( !a ) /* num < 2 || size == 0 */
         return;
@@ -45,14 +46,23 @@ void sort(void *base, size_t num, size_t size,
     {
         size_t b, c, d;
 
-        if ( a )                /* Building heap: sift down --a */
-            a -= size;
-        else if ( n > size )    /* Sorting: extract root to --n */
+        if ( a )                 /* Building heap: sift down a */
+            a -= size << shift;
+        else if ( n > 3 * size ) /* Sorting: extract two largest elements */
+        {
+            n -= size;
+            swap(base, base + n);
+            shift = cmp(base + size, base + 2 * size) <= 0 ? 1 : 0;
+            a = size << shift;
+            n -= size;
+            swap(base + a, base + n);
+        }
+        else if ( n > size )     /* Sorting: extract root */
         {
             n -= size;
             swap(base, base + n);
         }
-        else                    /* Sort complete */
+        else                     /* Sort complete */
             break;
 
         /*

