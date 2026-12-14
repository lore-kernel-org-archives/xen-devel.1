Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDD0606A32D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6Jt8IFF
Received: from list by lists.xenproject.org with outflank-mailman.1530351.1713037 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9PA-0005EE-AO; Mon, 14 Dec 2026 17:00:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530351.1713037; Mon, 14 Dec 2026 17:00:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9PA-0005Df-6i; Mon, 14 Dec 2026 17:00:04 +0000
Received: by outflank-mailman (input) for mailman id 1530351;
 Mon, 14 Dec 2026 17:00:02 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xd9P8-0004s1-Lc
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:00:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9P8-00EGNv-2Q
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:00:02 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b20208c-e002-0a2a0a5209dd-0a2a4509963c-16
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:00:02 +0100
Received: from [209.85.215.169] (helo=mail-pg1-f169.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b202090-be1a-0a2a45090019-d155d7a9dd18-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:00:01 +0100
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-ce1babf0ab1so835830a12.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:00:01 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b57fbbbsm755134a91.10.2026.12.14.08.59.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:59:59 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797267600; x=1797872400; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O9rj9TlByh28oAKgRdas8sKn8fCE6/CEJnG/JAmhBR0=;
        b=c6Jt8IFFgfIyYLggNbJjADo7sMs2krOTQ6hmp+wmSHL/xk5owLiDBo+s6qoDr+oiGV
         sfC6WhbJks7PsGT0JU+nJfosssoXCQvM5OXC4XmUond5jbpPxCsa7jNn4WAd9AFBKco5
         jRUv9XUAWmMrXhSHdF9wGEKES4h3b9e/PbRrklQRn6lC2MYtMZjVUVehgsxQyQ2VhQEv
         Nud13E+63eD9109x54XuXjRmcSnUYVVjd7AfpTFHNEEuYzKeKUmUydoJEeAc7QLXiCO8
         PCidu9WRSzgaqrHWMWDuV6sWqm8C5EibNA19nXjFp3ehOyKZOuB24nwazyyQaSoKF1og
         /4DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267600; x=1797872400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O9rj9TlByh28oAKgRdas8sKn8fCE6/CEJnG/JAmhBR0=;
        b=Di5TDywfH3gBa0pBBr4QVIiedd95EuMD5+Mg4xlepJIExKlUdSByL4DNmfHkTu47bq
         Pz6jvAs6mA5JG9K4j3FSsseYmGlF55gTWUTO9+n8ei4CViZYpahAn0TdodJbnY77d1aQ
         TXHNESwIY1JjCMcrmIsupodczWgKNCQRkL32vIhToSt63aotGcBSs4S01PZOo43Z2jJl
         iozYmYQSYbwWzcJ8RC0XrrMSxKJLRymFOuUyDzkTAUN5skYFWEVIOuOYlOGD6SNKagAo
         m2/JwJQgWxiDoVqjOrXGkDROKsOCMWJ/JEWd+Tc97cm589HomaAeHZV4z9JAqWNJBVq+
         J4GA==
X-Gm-Message-State: AB4q+uHhhRgiSzBm/+y1A0sfwbMRAfm5nS4+A97AA8hiQZyCUwzodWFy
	mC/hpXXJ9+H7CmObWAhYpaWf3J874LN2azfAO0YotrC1iNf22i9liCCWmT67Aw==
X-Gm-Gg: AZFdTZfdrGgmO3o9zkGvyQpWN8ar4blcYHjepVAiZqLCfgimY66y7lX+h3gAssw/ejQ
	lE6J/bcMeASGxfhl+InvOMp2fH/bwJEY1s6RG544ppnY+hYFrXqHNGk9p0z8KbhGJC09aBCM1sl
	Th+Lv534UxH2XuaMsg5w1uhTXn7K9AHVOoo78PwbSMHr/5pOidH5gjMpDQT0gxPOSNzDbcdLVhM
	aKE63jz2c+Nfch9o+Q9UvPnFC4aRiA9PgmsSScQZouUs9tIyJUxzDpAw6FOsSfyygLFct0sQFu3
	BnZOjrciYuvJlB7l5ef0OT0DG9xneeYa0GwUUpyETh4czsTES3v3hmiy+mM383Apd0ZDWuC9UU7
	KnZ4rHSAMwpitsXYlcsZSsFAuK2DViAXuMT7X+QlYV8zamU6hJjr5j3BtQh0s03ziaapwMPuq8+
	5ByUebTGIikTxuFQMwljmV7XEU+xFVlKLL+XF4hkovz5M6OPMOMHE7jTn+u/hmiUfKN7Oe9qJNU
	BS1Yffl86wNSI+iT5zHn4RvKyHbK2GMpS7c/C83tvVBp5PR9D1DCtOVRLB5oEQe7k0nupy8AhDW
	I6di6UddZD+uPVBiUijmLvqGXqNGjnawDj3FlVxrwGhD6kdTU9aU42VhNJ5Kh+RxUEcABRC2NAX
	aFYp3XUPHJ6sbfLeOfBGS2/k=
X-Received: by 2002:a17:90b:2689:b0:3b3:b36e:8c40 with SMTP id 98e67ed59e1d1-3b8ea01859cmr5102170a91.62.1797267599942;
        Mon, 14 Dec 2026 08:59:59 -0800 (PST)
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
	eleanor15x@gmail.com
Subject: [PATCH 4/4] lib/list-sort: remove dummy cmp() calls to speed up merge_final()
Date: Mon, 14 Dec 2026 16:59:36 +0000
Message-ID: <20261214165937.1940511-5-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214165937.1940511-1-visitorckw@gmail.com>
References: <20261214165937.1940511-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1797267602-BD4C3034-278FEEB4/0/0
X-purgate-type: clean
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


