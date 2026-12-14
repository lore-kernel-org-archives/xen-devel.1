Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E17606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bEGtoDVF
Received: from list by lists.xenproject.org with outflank-mailman.1530463.1713128 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9pe-0005hS-J3; Mon, 14 Dec 2026 17:27:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530463.1713128; Mon, 14 Dec 2026 17:27:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9pe-0005hJ-G3; Mon, 14 Dec 2026 17:27:26 +0000
Received: by outflank-mailman (input) for mailman id 1530463;
 Mon, 14 Dec 2026 17:27:25 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xd9pd-0005fl-9G
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:27:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9pc-00CMUy-MP
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:27:24 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026e8-8faa-0a2a0a5109dd-0a2a45098c8a-36
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:27:24 +0100
Received: from [209.85.214.172] (helo=mail-pl1-f172.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026fb-be1a-0a2a45090019-d155d6acdd1d-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:27:24 +0100
Received: by mail-pl1-f172.google.com with SMTP id
 d9443c01a7336-2f04f61282dso18336005ad.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:27:24 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307b73asm50098365ad.15.2026.12.14.09.27.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:27:22 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797269242; x=1797874042; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MOqSo95hCWr/w0fD2inkNak70EK25GJfOWHl0clS9Cs=;
        b=bEGtoDVF4p6vGj1Ytg6ep6qj4uBpHSRV0RQVe601+3xMq0HwGd4gurUqMOCnO2cSiE
         OmM3aaqw5SLbT5soQNvzM5M9/62QgxKHQOpKd5K6P2d4VpQL1esqgL7+HU+sFmGBbVN+
         0Sz12FAwGQiEDk5RuuNHHSkc3Q14lKsR14oEEfCeVhMN3lgvR+xpCfBrDIPfiIyiZkka
         N+PVR7B08PNYQD5RUMxXYnjjuadOv+6EFo0Ii5uYy64e/ZlbjMjmmDpqT6OX9icyulAN
         HPEU0O3DT4yZzieukjhUJRWpHU32cUdsNChEy32arPgcdWJQBq04Muxt/BbVt61RvudT
         3V5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269242; x=1797874042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MOqSo95hCWr/w0fD2inkNak70EK25GJfOWHl0clS9Cs=;
        b=SCghM3ZcLinerMROz7kWOpISiJB1WZCbNHDdpbfV8jWtetFxKeaiE1RsY7OEDgzmPx
         5Xiyx8WgT/pcmDF8TpM2fEzxK/BxPy3SxqXJJimc3ZM/x5c1soH+pw9rBhvqABAEkH09
         SaOnk1s6YsILl5+58o4Iq/G2iJfv9+W8PGWHgSKMdseRWQ5N1xJOeyBNLPfIuzlo33M4
         ux2SQXOavD5BJSNnfHagUG2RkEzQsgc6eWQECz9CADTgfmnFYpDPF5vSYgLh408z1Hc1
         7aO1Q/xbpEluXMgESFoCIukr3P9utoo0PYkBqZkK1yShfIcw/Ew2mf/FGvmM5greFjPz
         O5cw==
X-Gm-Message-State: AB4q+uHn63rK5B7m0+AO/cI6rtWXY88FQJakxoKIaSLuu233h0V5N6zb
	2Ndml890skFVaPM9wITHrXNUXumzofSwOTL/SqmuVeD5mH62CZ7lXETTjudGzQ==
X-Gm-Gg: AZFdTZcaOWeMvKflKlvbxkrIHDZItOAlLyyZBbUPhwZazrxdMtxkh882jE9xqtfiAT6
	N8S49Kt/EukQwxqiKS/zOJfRCRwFHjJm5l1QRMAs6JkqL1+BJaixcYtxvymmY/7m4rCaf95Om2m
	BV03Z5+ewB9jncCpzzy6MlZgqc3gDwAyJj6JnZmf9ihFBI87GC78rZJV3Ov3nfng+EPFGKOFG5u
	l7AWVay0nQ3ETY8MCR9Gq9zGnFccoaKsSfd1JYJqdaJ873wqFQc0v6rcYotteCLCK95A3FsOAL7
	7BWf5Kq0x/fFUAXW0RvK/PCAw1vURgVcVhd6ZyjcWBRt6NbZhFGL5m/S7dctk2nm0UxA3YZ2H6V
	xP5xxFkkMHeY+Rg3QFsWxC7bgH8H8zqF01gNzQualf81u/nJSn/tHaCZba1RF07Cf/X3Mkc2s2m
	plum1R9RP3Cax8kbRO7yts03b+APW51TC0ozPvfAPEMy6qf2SeJQdMwPJec4vERlxaM1K7QfUJ6
	noOV4fFlBKiMp4jYMD+yvPjm6+DYTpCIoO4qOsmUhC630QaOf+1bmXozjfbaRGsycFpMD4IbC1u
	PB8/D5AlqVM1sKtOZq9AEx8oqjq/kJGkxbaGLCOMD5XfMVz41ElP69UL5sysa7wn5fj1AufNrAL
	RnZpC1bgTPFkNxen9+NmY0fk=
X-Received: by 2002:a17:902:d2ca:b0:2e9:787c:8e68 with SMTP id d9443c01a7336-2f4a8e47b75mr58548515ad.0.1797269242443;
        Mon, 14 Dec 2026 09:27:22 -0800 (PST)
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
Subject: [PATCH 2/5] xen/sort: optimize heapsort for equal elements in sift-down path
Date: Mon, 14 Dec 2026 17:27:05 +0000
Message-ID: <20261214172708.1971765-3-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214172708.1971765-1-visitorckw@gmail.com>
References: <20261214172708.1971765-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1797269244-BF8D1034-0E8A528F/0/0
X-purgate-type: clean
X-purgate-size: 1828
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch series "lib/sort: Optimize the number of swaps and comparisons".

This patch series aims to optimize the heapsort algorithm, specifically
targeting a reduction in the number of swaps and comparisons required.


This patch (of 2):

Currently, when searching for the sift-down path and encountering equal
elements, the algorithm chooses the left child.  However, considering that
the height of the right subtree may be one less than that of the left
subtree, selecting the right child in such cases can potentially reduce
the number of comparisons and swaps.

For instance, when sorting an array of 10,000 identical elements, the
current implementation requires 247,209 comparisons.  With this patch, the
number of comparisons can be reduced to 227,241.

Link: https://lkml.kernel.org/r/20240113031352.2395118-1-visitorckw@gmail.com
Link: https://lkml.kernel.org/r/20240113031352.2395118-2-visitorckw@gmail.com
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git db946a422260
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
 xen/include/xen/sort.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/include/xen/sort.h b/xen/include/xen/sort.h
index c176866355..b020c9ac46 100644
--- a/xen/include/xen/sort.h
+++ b/xen/include/xen/sort.h
@@ -68,7 +68,7 @@ void sort(void *base, size_t num, size_t size,
          * average, 3/4 worst-case.)
          */
         for ( b = a; c = 2 * b + size, (d = c + size) < n; )
-            b = cmp(base + c, base + d) >= 0 ? c : d;
+            b = cmp(base + c, base + d) > 0 ? c : d;
         if ( d == n )           /* Special case last leaf with no sibling */
             b = c;
 

