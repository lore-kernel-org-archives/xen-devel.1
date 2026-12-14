Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE39606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YpM4jvuO
Received: from list by lists.xenproject.org with outflank-mailman.1530501.1713173 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9s1-0000bC-V7; Mon, 14 Dec 2026 17:29:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530501.1713173; Mon, 14 Dec 2026 17:29:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9s1-0000b5-Qi; Mon, 14 Dec 2026 17:29:53 +0000
Received: by outflank-mailman (input) for mailman id 1530501;
 Mon, 14 Dec 2026 17:29:52 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xd9s0-0000a9-EZ
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:29:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9rz-00CMrC-Ri
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:29:51 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b20277a-2eae-0a2a0a5409dd-0a2a4501a2ac-34
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:29:51 +0100
Received: from [209.85.216.51] (helo=mail-pj1-f51.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026d9-5bcc-0a2a45010019-d155d833d921-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:26:50 +0100
Received: by mail-pj1-f51.google.com with SMTP id
 98e67ed59e1d1-3b421e8d111so2265686a91.3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:26:50 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5af653sm871682a91.17.2026.12.14.09.26.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:26:48 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797269209; x=1797874009; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O9rj9TlByh28oAKgRdas8sKn8fCE6/CEJnG/JAmhBR0=;
        b=YpM4jvuO4zWFajVnPku/NAYpowm/unBnQU0EMz5tCYklV6jsP+vhDKbET4iIzl4JOC
         eTBPjRlzBwyTRa3ts/L2Z86o8K2c5xIxhG+GtkgEsU+p57zHuumVypjTAzLen9wN6h9t
         3fNy48UtP3jKnvUz6SPYyofM2krdxjIx7nHKIwhDGg7EZVdSwNfDp5HrTC/vUrNw7hnw
         9PJ9eNSkhqrYdjUhp74JQgMpOYxoOGfFf67QTe/PoSMpThCZFOuoMM3GqXGjKEIe50Ey
         VMmoAXMixjdTAusJdXkH0k1eV1GtLWbC0OxC/5lQAqkehPOVHPHVY+9iyRwuH1dH+7lh
         1UtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269209; x=1797874009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O9rj9TlByh28oAKgRdas8sKn8fCE6/CEJnG/JAmhBR0=;
        b=qVGZ1JsMrwDpgUqcfzlYKnlBF5C2MEscQbHDFbpLnejuc0Ejj1CccBIUT2lhfIYZuq
         7iVg0eerOu67M0ksWjcg4+YJzMTHh05/mUK279rVtA87C8UwG4iFK25DrJ3SR2R9XEmu
         2DK3z3vvqvGm6IA0yLjGbzxMrf5lDUCcfJX/AzFGnFlUirSGFVyhEoNPMdHkgjzTcOAb
         COzDw4RVDiLKoxfNkiPi/qqfSN4CEu/PtiKaKAzn3IhcganynsVbJjhc6NwzsL9bFXjN
         rhQ7A+eof5Yhr5qlLShnkRjfEHpOqxU3EPtL3jUm7C51IrezQd5IHjJUvJMqcoxIWktt
         7BTg==
X-Gm-Message-State: AB4q+uFUY7/7MTr4P6flkgSsDbPzp1govoSoakfIoMmAyrHbZr90O0bH
	X8b6QyegK/XVhofL4J12SZpEfrRpTrrYeOJHTLZGmxavGGOPM9m1GxcZECT8bQ==
X-Gm-Gg: AZFdTZcUIln+NsxRz3q25wwQl8j3dYswTC5fFGb5dydhTYO3WDxh/5czUp4Sp84ex/1
	A4i2ZfJF2yeMviaJnUOb1jwAh37hnUSwNyZUvxiYfluHR55Y/HUm3nf0IM7dZwipCsA8IUeK/RT
	AsFbnXPp2ngUPWRQDFnM80xl44l2QSCt6fI9xgfLEiU83m7fJqN6OKuy77nnpxVWijHQsZ+JR0/
	oCzy+MteHKrIOCa+7mO0lN6cWekXw+AkPslxZvsfRIpJCV2+hGrcdVNygPIK81ywr9LUfDcxjTC
	kzhayEyM9HVwdfIjnkOToVAS+3x0ZjG+9XUc6pOxORDQe2bLGWJAxLVb7m46i5IeYQx+A+qjfc1
	Ps7F7s8U1GXeE3/PBKgDi3+dcmpz+hpfIXdfP/+De2vxwUIwZe5ndr0Zzf1v7gnNaKNQdT7u+Gn
	weAF7NIIFrCfejjI6eZpPfUk9WCYDABG2iJlJs01eA/2L7JFsZ8IAYU//P1vkGWG/V8XN30Km+C
	T9KSibZ06bZQnZZ+wXZxO7Pp0mLw7bIEVXS6Od5wmsHRzTQDHKim724EhDQ0lNXq5oXNq7/kJHY
	Vy6GW6MMv86O8poGRbgw81aOEsJHRY/X33PrT2to+0gXOvGxR0yznIB41nnu8ym8zgPN3BxjkOV
	kW5yrE5tK3UbuKt9YJcnl/DzAZLbI0JGx9VpKcUZ8USEy
X-Received: by 2002:a17:90b:180b:b0:3ac:8446:c1b5 with SMTP id 98e67ed59e1d1-3b8ea002e1amr5264149a91.31.1797269208839;
        Mon, 14 Dec 2026 09:26:48 -0800 (PST)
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
Subject: [PATCH 4/4] lib/list-sort: remove dummy cmp() calls to speed up merge_final()
Date: Mon, 14 Dec 2026 17:26:23 +0000
Message-ID: <20261214172623.1971161-5-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214172623.1971161-1-visitorckw@gmail.com>
References: <20261214172623.1971161-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1797269211-4F74C5FD-519F45B6/13/0
X-purgate-type: bulk
X-purgate-size: 3212
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Historically, list_sort() implemented a hack in merge_final():
    if (unlikely(!++count))
        cmp(priv, b, b);

This was introduced 16 years ago in commit 835cc0c8477f ("lib: more
scalable list_sort()") so that callers could periodically invoke
cond_resched() within their comparison functions when merging highly
unbalanced lists.

An audit of the kernel tree reveals that fs/ubifs/ was the sole user of
this mechanism.  Recent discussions and inspections by Richard Weinberger
confirm that UBIFS lists are strictly bounded in size (a few thousand
elements at most), meaning it does not strictly rely on these dummy
callbacks to prevent soft lockups.

For the vast majority of list_sort() users (such as block layer IO
schedulers and file systems), this hack results in completely wasted
function calls.  In the worst-case scenario (merging an already sorted
list where 'a' is exhausted quickly), it results in approximately
(N/2)/256 unnecessary cmp() invocations.

Remove the dummy cmp(priv, b, b) fallback from merge_final().  This saves
unnecessary function calls, avoids branching overhead in the tight loop,
and slightly speeds up the final merge step for all generic list_sort()
users.

[akpm@linux-foundation.org: remove now-unused local]
Link: https://lkml.kernel.org/r/20260320180938.1827148-3-visitorckw@gmail.com
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Cc: Ching-Chun (Jim) Huang <jserv@ccns.ncku.edu.tw>
Cc: Mars Cheng <marscheng@google.com>
Cc: Richard Weinberger <richard@nod.at>
Cc: Yu-Chun Lin <eleanor15x@gmail.com>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 86bda539fbcf

Xen has no caller relying on cond_resched() callbacks either, and
calling cmp() with the same element twice can self-deadlock
vgic_irq_cmp() because it locks both elements without checking for
equality.

Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
 xen/lib/list-sort.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/xen/lib/list-sort.c b/xen/lib/list-sort.c
index fed2315bb2..98a7a223ba 100644
--- a/xen/lib/list-sort.c
+++ b/xen/lib/list-sort.c
@@ -65,7 +65,6 @@ static void merge_final(void *priv, list_cmp_func_t cmp, struct list_head *head,
 			struct list_head *a, struct list_head *b)
 {
 	struct list_head *tail = head;
-	u8 count = 0;
 
 	for (;;) {
 		/* if equal, take 'a' -- important for sort stability */
@@ -91,15 +90,6 @@ static void merge_final(void *priv, list_cmp_func_t cmp, struct list_head *head,
 	/* Finish linking remainder of list b on to tail */
 	tail->next = b;
 	do {
-		/*
-		 * If the merge is highly unbalanced (e.g. the input is
-		 * already sorted), this loop may run many iterations.
-		 * Continue callbacks to the client even though no
-		 * element comparison is needed, so the client's cmp()
-		 * routine can invoke cond_resched() periodically.
-		 */
-		if (unlikely(!++count))
-			cmp(priv, b, b);
 		b->prev = tail;
 		tail = b;
 		b = b->next;
-- 
2.56.1.987.g2ec0ab4260-goog


