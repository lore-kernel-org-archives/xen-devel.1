Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B77606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzKtxA6r
Received: from list by lists.xenproject.org with outflank-mailman.1509248.1701960 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYdYi-0007Sy-Sc; Wed, 02 Dec 2026 06:11:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509248.1701960; Wed, 02 Dec 2026 06:11:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYdYi-0007SR-OY; Wed, 02 Dec 2026 06:11:16 +0000
Received: by outflank-mailman (input) for mailman id 1509248;
 Wed, 02 Dec 2026 03:17:12 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ericcurtin17@gmail.com>) id 1xYaqG-00062c-5m
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 03:17:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYaqF-009gat-2t
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 04:17:11 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ericcurtin17@gmail.com>)
 id 6b0f8d42-bab6-0a2a0a5309dd-0a2a4507a1ba-22
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 04:17:11 +0100
Received: from [209.85.221.53] (helo=mail-wr1-f53.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ericcurtin17@gmail.com>)
 id 6b0f8db6-b4ea-0a2a45070019-d155dd35ad74-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 04:17:11 +0100
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so7949245f8f.1
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 19:17:10 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 19:17:09 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796181430; x=1796786230; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mZQVyr58FLeZrJT4c2eA1afU4lT521vudEi1NTFyPk4=;
        b=AzKtxA6rkZz+uffOIP5XEVbUbVKYxZalOAtGmGe3evNQMlmijFkOtBemlSRjvigQr7
         h665ICMVUm7UIm8MN4oPg1D3Ok3hiR1suWKZ5Jl1FBXXso3q6KDN8oVUAgbPttO4Zdrw
         7beFoKyqhaH0BESb+JGa4qSltVKWitcefR0WJ95wwrJuuh+06riXFwU/YpnyAHBl5bB7
         GtiK3iP1a3X26l2LGWO6um00cvvI1VfPjnz3llG5qPXSsOFz59S0g19n5zVtRE1761vQ
         La3McIxVKZMV26bUdBvE0QRPhpcogjDat7BG3FloD2EzQJ9Qu5U+jozFaqehqwiRQpnM
         mU4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181430; x=1796786230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mZQVyr58FLeZrJT4c2eA1afU4lT521vudEi1NTFyPk4=;
        b=ZqsxpLblc9uTjwMkAyj1dXKnwP2S00wE0LdJDWBo6iT+3pgcCiAkODcxmRVWLm4xJc
         iRieWCJVPBJ0r4rzVWnCWmiOX9vsUsdpdg28uUAwGT2FJqwY8LGg6XMztInMVjA3uI8k
         8MjhuLr2AKYvcQEeGv+CF6l7eIK1P95W8J6R9RZ1kWCDuF0+kPKWmCo6lTQ+y/tM0amA
         NSR/DUGYn+P34xxrLDZIPnAY/dnXG4DTj/VIwuuS2m0SBJrtmyI2FIGAmMoFboZOOVFZ
         kxTgZqmKG2dGbFBRKg2kPZtcZARwvAs+RhHASzyYKTYVWUD/z7UddmsBzGmN28YN3tq5
         NzmQ==
X-Forwarded-Encrypted: i=1; AL+hErHm9W0+0BUN4xVtCBdOhANf+K0kPPOmK1HgRsvjiaVR5CG3Qw5cSCwdpITmf4kau//BnxDwhmINmHQ=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+woEFNQc1s630dBT6fpsA/MLmlVyCh4rlqYTGLRYbtse9qWYXk
	IUJn2DTU7iOCQbEeYDVm5lefRMiYATkzB3VI6iEp9SEAfXpmdUG+RqjD8AEUqU6RaU4klgzV
X-Gm-Gg: AZFdTZfMdYU1dHUuUfpE3+1isGWeppg5dPa/IH0vdBj90r+qCd3uvyg//oaBqv603v1
	d73bXuJTgJ8XvgYK6CqBwY8vs5bW3KOGm1aN/oJR8paUO7GjmuJYQlIreyKvXXnMd0z5lwutzXc
	YANJiGfCkn88xDxkBQ/T93wZ7Q1SgWnthK4oo9KbatNNyXov0Y6s+lmFphQBcO+ZTSdTaCXZpWg
	3WGNhJ7DVOoavFIygZIarMih9q8n4BXxvPIyw/iOUaYSnUUIaYHthxW1k2wjNvvYJwvf9w39OUt
	WAFAPEA1Z61vwwBRaVa1SyHYOMktzUmDKJ5OJ+Wo5lX7fPHRjJEeibnPu58UZ3FToLJ91Y8zWdy
	zcS5YUSuxDPUvSkW6UKY/pne2uwic2BI6SRX+aeKXDRM6WtW9eQPOrGShkyjLap25zTIPt4HoFI
	ODlFKYqq9fYn/i3GfmQgcBNo/ujNjGAq2Zt0hMHC/f0J36HKKQMLuRMtC/n7DfMvbpNpyIITpzc
	0orvjPvx3n71UsSLJd+evMswpG9a4lSxOoIsQW2D/Cd9837EPrDS59lpa/4CMKRUWdykaQMLJDz
	UfDHPtlbT3ku9qI+F76GIJ+mCwWwxK7HSQ7Ukg==
X-Received: by 2002:a05:6000:2902:b0:4ba:e268:831a with SMTP id ffacd0b85a97d-4bae2688342mr49340793f8f.6.1796181430419;
        Tue, 01 Dec 2026 19:17:10 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Jens Axboe <axboe@kernel.dk>,
	xen-devel@lists.xenproject.org,
	linux-block@vger.kernel.org
Subject: [RFC PATCH v2 06/13] xen/blkback: Size indirect_pages for the largest page size
Date: Wed,  2 Dec 2026 03:16:27 +0000
Message-ID: <20261202031647.1690622-7-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1796181431-348C9AE4-49A6F3EF/0/0
X-purgate-type: clean
X-purgate-size: 2612
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a
compile-time constant. MAX_INDIRECT_PAGES depends on the number of
segments that fit in an indirect frame, which depends on the guest page
size, so it cannot size the indirect_pages array in struct pending_req.

Add SEGS_PER_INDIRECT_FRAME_MIN, computed with the largest page size
(the fewest segments per frame), and MAX_INDIRECT_PAGES_MAX derived from
it, and use that for the array. Check the maximum against
BLKIF_MAX_INDIRECT_PAGES_PER_REQUEST in xen_blkif_alloc().

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/block/xen-blkback/common.h | 7 ++++++-
 drivers/block/xen-blkback/xenbus.c | 2 +-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/block/xen-blkback/common.h b/drivers/block/xen-blkback/common.h
index f5890b3f1df9..14c244aa8807 100644
--- a/drivers/block/xen-blkback/common.h
+++ b/drivers/block/xen-blkback/common.h
@@ -65,6 +65,11 @@ extern unsigned int xenblk_max_queues;
 
 #define MAX_INDIRECT_PAGES \
 	((MAX_INDIRECT_SEGMENTS + SEGS_PER_INDIRECT_FRAME - 1)/SEGS_PER_INDIRECT_FRAME)
+#define SEGS_PER_INDIRECT_FRAME_MIN	\
+	(XEN_PAGES_PER_INDIRECT_FRAME / XEN_PFN_PER_PAGE_MAX)
+#define MAX_INDIRECT_PAGES_MAX \
+	((MAX_INDIRECT_SEGMENTS + SEGS_PER_INDIRECT_FRAME_MIN - 1) / \
+	 SEGS_PER_INDIRECT_FRAME_MIN)
 #define INDIRECT_PAGES(_segs) DIV_ROUND_UP(_segs, XEN_PAGES_PER_INDIRECT_FRAME)
 
 /* Not a real protocol.  Used to generate ring structs which contain
@@ -353,7 +358,7 @@ struct pending_req {
 	struct list_head	free_list;
 	struct grant_page	*segments[MAX_INDIRECT_SEGMENTS];
 	/* Indirect descriptors */
-	struct grant_page	*indirect_pages[MAX_INDIRECT_PAGES];
+	struct grant_page	*indirect_pages[MAX_INDIRECT_PAGES_MAX];
 	struct seg_buf		seg[MAX_INDIRECT_SEGMENTS];
 	struct bio		*biolist[MAX_INDIRECT_SEGMENTS];
 	struct gnttab_unmap_grant_ref unmap[MAX_INDIRECT_SEGMENTS];
diff --git a/drivers/block/xen-blkback/xenbus.c b/drivers/block/xen-blkback/xenbus.c
index 8d0ff8fcac22..d2d51fe6081d 100644
--- a/drivers/block/xen-blkback/xenbus.c
+++ b/drivers/block/xen-blkback/xenbus.c
@@ -174,7 +174,7 @@ static struct xen_blkif *xen_blkif_alloc(domid_t domid)
 {
 	struct xen_blkif *blkif;
 
-	BUILD_BUG_ON(MAX_INDIRECT_PAGES > BLKIF_MAX_INDIRECT_PAGES_PER_REQUEST);
+	BUILD_BUG_ON(MAX_INDIRECT_PAGES_MAX > BLKIF_MAX_INDIRECT_PAGES_PER_REQUEST);
 
 	blkif = kmem_cache_zalloc(xen_blkif_cachep, GFP_KERNEL);
 	if (!blkif)

