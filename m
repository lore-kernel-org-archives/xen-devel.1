Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79A8606A323
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAzfs17n
Received: from list by lists.xenproject.org with outflank-mailman.1537960.1717198 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGM3-0001CJ-3w; Thu, 17 Dec 2026 18:37:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537960.1717198; Thu, 17 Dec 2026 18:37:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGM3-0001C8-0l; Thu, 17 Dec 2026 18:37:27 +0000
Received: by outflank-mailman (input) for mailman id 1537960;
 Thu, 17 Dec 2026 18:37:25 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xeGM1-00019C-T8
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 18:37:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeGM1-009uL9-9t
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:37:25 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b242bc1-2eae-0a2a0a5409dd-0a2a4505cf56-40
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 19:37:25 +0100
Received: from [74.125.82.44] (helo=mail-dl1-f44.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b242be3-4cb1-0a2a45050019-4a7d522ced46-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 19:37:25 +0100
Received: by mail-dl1-f44.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so1440994c88.1
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 10:37:24 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841be541sm19241891c88.10.2026.12.17.10.37.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:37:22 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797532643; x=1798137443; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNGYS3fu52mxLhbpy2YfHJQK5kwTyMpFsF+k/XJHIQ8=;
        b=yAzfs17n/nzv7xIB4e8Jtc42QrH3gy0jaKNKedFO98vQhwLSP5uy1Y8e2Kw1ulXmjA
         WKBg3evWhYcaVs6vSLWgj9+JdfTCXBkGgAvKGawid5cnfywl9/fu7XfASuE1t8nXNtBj
         dWaxhlxhZTKkppQ39lSv7fMAeLUwjo1YSatcVEx9w1jNy04IjoCdTbfRNohBwaaSs9xh
         T1llYjKN3haS2VZ4pePaJ7/oZK0d4e5g6vq2MDHxEEqoAq6cZ4qp9GP/w+EC6kJPSfIK
         Tejf9/hBN8og37UIoVvZzOvzuBV6MinT6yRCIUZgtT3pTmKJ/zgyXRkGwPd1Onia8z/m
         K1Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532643; x=1798137443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TNGYS3fu52mxLhbpy2YfHJQK5kwTyMpFsF+k/XJHIQ8=;
        b=YY9G3Rr4aZbcMEDl2N+YFKtNKkIX5I3nqDHjUnJmRIdDUNl/JJ2jqlzW7E/+NgIfst
         QVJ0sgvXB/A/D8VpVIW4nvihkvHdtmFOsx6GZ4gz+mJXONf9MFTTm+V4NwsrPnTSXcMf
         MENplBbimRUsH0i1KOPzLbs8bfbkpBFq8CKMWlUwmyVyNM2kCXskvBF47yJPnd1U9cMi
         6yzMCuwJIAKjc0kX9qCTQyRbxZtWoCtLlE8K2fifEj0clo4ydJBs4sJ1WxxbaAW3tnm9
         bY556uP3jf70eo0AfN2JmWNob/Ks6VX2cIrvhFDJs7YCSXjIEEY6DKyGY7EzdrM+xdqg
         mixg==
X-Gm-Message-State: AB4q+uHmF9ysTPdhGiWZyg7W3eZmIdr6TlvHN6rnpdJVlEk9p8uIaZXp
	TO106Rsv7HGUbELybIkJPnUudVzQ4RAerRyZlfjvcyd7u6BfKrwMKd4TNul5Ag==
X-Gm-Gg: AZFdTZfS4MshMtNdgV7c7tdOl5rjwZVHU7Dz53+3vtz2Ekslfw3lXkMp4Cy4B/RBByC
	GN0o0BOQQekjF0jvQ5Ga8UwJ3Ul7IiWbyyYt2XQwrbwc7wwV7hVAJkSOQIj4gtn/VyQAihUAGqo
	DTJ3a2qa5fov5xzavHocqWCMWVDcuU2050pj6ifwIuW/56wJq63ZBiSyN7mBRuP7vM625CXQibj
	f4LNeZ5pn3KaOvM/kRAIlmVQncvRVub+X0ydb5aZ0P3nFg8mhtr17yXynF9eAHoZXsVjvWW/oYD
	+155o0xBOv2NzVEHRcJfekK/ncj4leUSvjrorx2Ux2T3FC7s0PvHrokmm+V6uLcLGZcxY/6r+/f
	78Dj71q4jGIkmLxa0G4BzxchA3mynVB5nsOJ8I4LfZoregKQqcVuCrpTiuF1PZkDzLTCKkud5E5
	n3rGTmwecEo7CYzG8nwk+8ymufmyEogigl+rYwevUYpjEwtijO279gJNa8jhHOe5SgOccG5Wd3K
	4ph9Fqf59pNwQzGjhAnNCHCrcH+/2I+yTGSL8LleD23SvB/lT5rrIb4CGuS+62P9Ave2Wq5b3df
	saNVOiqhC/tJQ3K4FrBu5XfF9ygWDWVFIQXxQQP7Wy2rVQ3ARC5pKxjBKXg8GzRerjEsIRU7VSw
	ZL3P0VUrpSoFY10XeP0ijj02gBGxNMHDyJK/yLeRhd3X2
X-Received: by 2002:a05:7022:299:20b0:1b7:78dc:ad96 with SMTP id a92af1059eb24-1bc09c51a43mr2472467c88.30.1797532642964;
        Thu, 17 Dec 2026 10:37:22 -0800 (PST)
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
	Kuan-Wei Chiu <visitorckw@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH v2 4/4] lib/list-sort: remove dummy cmp() calls to speed up merge_final()
Date: Thu, 17 Dec 2026 18:36:35 +0000
Message-ID: <20261217183635.3517748-5-visitorckw@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217183635.3517748-1-visitorckw@gmail.com>
References: <20261217183635.3517748-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c201ff/1797532645-722AB2A1-FACD8A7D/0/0
X-purgate-type: clean
X-purgate-size: 3005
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
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

Port to Xen:
Xen has no caller relying on cond_resched() callbacks either, and
calling cmp() with the same element twice can self-deadlock
vgic_irq_cmp() because it locks both elements without checking for
equality.

Origin: https://git.kernel.org/torvalds/c/86bda539fbcf17c077b7ff4899968a2dc7c31e2d
Fixes: 73a10cb91a4e ("ARM: new VGIC: Add IRQ sorting")
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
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

