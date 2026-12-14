Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD14606A32D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLvo0EoG
Received: from list by lists.xenproject.org with outflank-mailman.1530348.1713029 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9P6-0004Ta-3A; Mon, 14 Dec 2026 17:00:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530348.1713029; Mon, 14 Dec 2026 17:00:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9P6-0004TR-0T; Mon, 14 Dec 2026 17:00:00 +0000
Received: by outflank-mailman (input) for mailman id 1530348;
 Mon, 14 Dec 2026 16:59:59 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xd9P5-0004SI-3n
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:59:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9P4-00EGN2-Gc
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:59:58 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b20208b-2eae-0a2a0a5409dd-0a2a450bb268-2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:59:58 +0100
Received: from [209.85.216.44] (helo=mail-pj1-f44.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b20208d-b7e8-0a2a450b0019-d155d82ce5d7-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:59:58 +0100
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3b54096b2d0so2415538a91.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 08:59:57 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b57fbbbsm755134a91.10.2026.12.14.08.59.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:59:56 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797267596; x=1797872396; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2bwldwXmsf5czB3js9jmHdXzv7VhYsJOG2e90NuDED0=;
        b=gLvo0EoGQN4FDf3xq4GStGPeLGY1T/PtuhiUDGFhF3CmbVjrxT+pO/FAkIQy0Ce5ad
         dr4tTCQd4I2TAH8A95B/i+iwXiDcYybMBN4KEYL6jvgUM5gz0R4gAYNPZzf8Tr8sZYyM
         eosBF1Om8ejGMGdNDkh3X3CxlgyBJv9LYqsx2DKQ+B7COmuPhKmA/JrHn9Sz04Oz2EZT
         ptTLhYHM+DopYiPmpDOaj1ZDi83W3Jv2OhQ4JrVLJMiH/Bl5nerHn5lFAAkv4VLUlrRh
         YBNLm86/6ZO7k9q7zkjrJxJSITZuE0F2xYrsUdlo3gSQu8xbEPb6y1ODFZ5viPJaeTva
         X1tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267596; x=1797872396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2bwldwXmsf5czB3js9jmHdXzv7VhYsJOG2e90NuDED0=;
        b=BNJbfaoWU8I1XsnHvdUBMo2n3pCSB7aXhIyOD/6v5CKCSA+teBZVQ+AinXc8a51bcm
         i3VYcH1txpuO0967QVJokYPXpS8GD8F3B82e7D5z6laZicnKmKeYLY0GgcN/QmmhasFm
         tws1ht5iQGT4ydBt/1GfAVuK4bKmE5e4C5kq6pXOK3N/EU4ivTUk+M6/cLaPuCgoD/8I
         KcMgWifuw/iSovKvTOuxnkux5RTaMnst6i/xT2tEOq78P8hfAjtKxext9Je97LIA2UiO
         R+YeKlvepy5m76UrrvyOJVXbemJdcwyia2BBJA47e1imAgGnXEsWljdDkhm7JA4llzOr
         nX5Q==
X-Gm-Message-State: AB4q+uFehBgmCXcaSKbL/TfMEqFF/YI+uH3mJKIQZSydz30EacECGzES
	EIQ2KEQ6G/1g93xz2rRxArkiWTDvHVpkP93S7r9jScgvqBNbE/VFkIJMsz59eQ==
X-Gm-Gg: AZFdTZc8zq5A6WRCwVbNCehhsk7X3UrD8biVlHVwRqLoxFnOv1wfmMBN+IAF6iqhrEf
	bVOEpOl/A7BdUaeSkbuKWa4g0DBHEQsq5M84YmPi6l7PpkcV3fZVdzbmKpRlVDItQAlG81tMVeY
	D6sArdhVEymIfNwQM/tctWE/9HrH6vCnttQzeciqQjkJKURRh/nW3Lf5tToL9Nvm8ckqjSIhImP
	kmauGG0f4GPYm70XJS1/CfEBKlLlMuFAKSq3wzXYrJvoJoQmPSzGXhAvZ1HyYyOibZE/6Ktmv5/
	2885eLUtQKd2HzluBsaZoHOziiEIyc6QTzJwQAx3jHrCFWEBZE8gEALsHCkisP5gXlH5moTtYjO
	7jrXLTTuideXt5cTrKidEPsNUmZvrntXz5Ln3IAUXOI+rxUADjSSpNI9FdTVFhSnSTUHKlGz+03
	21q2ZBTZFisg9iaAmqARxqR71WRme6uuARbeogULjYjHFh6qbFptkckq8SXILWRkGhOfKQ7/DI9
	uYSGgSNxIbeLHDfxgJ+SCM1r4pRTDqOclP+7x5TK0mWHLOn2TXOlOCSXiDQBHCsCgoVthYu541i
	qja/44YijPJZrvmgMjGT2CRokZSg/wsMiaf5ExZvz1chlDdwVPp2aRxiVOt+jmqp0ICpb2IR88U
	z0RnjQMBGjWH8grAwTj+ThZI=
X-Received: by 2002:a17:90b:4c4d:b0:3ad:ce24:acfa with SMTP id 98e67ed59e1d1-3b8e9fdd24emr5081895a91.20.1797267596390;
        Mon, 14 Dec 2026 08:59:56 -0800 (PST)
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
Subject: [PATCH 3/4] lib/list-sort: clarify comparison function requirements in list_sort()
Date: Mon, 14 Dec 2026 16:59:35 +0000
Message-ID: <20261214165937.1940511-4-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214165937.1940511-1-visitorckw@gmail.com>
References: <20261214165937.1940511-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1797267598-AB4D39EA-DA66299F/0/0
X-purgate-type: clean
X-purgate-size: 2318
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a detailed explanation in the list_sort() kernel doc comment
specifying that the comparison function must satisfy antisymmetry and
transitivity.  These properties are essential for the sorting algorithm to
produce correct results.

Issues have arisen in the past [1][2][3][4] where comparison functions
violated the transitivity property, causing sorting algorithms to fail to
correctly order elements.  While these requirements may seem
straightforward, they are commonly misunderstood or overlooked, leading to
bugs.  Highlighting these properties in the documentation will help
prevent such mistakes in the future.

Link: https://lore.kernel.org/lkml/20240701205639.117194-1-visitorckw@gmail.com [1]
Link: https://lore.kernel.org/lkml/20241203202228.1274403-1-visitorckw@gmail.com [2]
Link: https://lore.kernel.org/lkml/20241209134226.1939163-1-visitorckw@gmail.com [3]
Link: https://lore.kernel.org/lkml/20241209145728.1975311-1-visitorckw@gmail.com [4]
Link: https://lkml.kernel.org/r/20250106170104.3137845-3-visitorckw@gmail.com
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: Ching-Chun (Jim) Huang <jserv@ccns.ncku.edu.tw>
Cc: <chuang@cs.nycu.edu.tw>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git e420460ba443
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
 xen/lib/list-sort.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/xen/lib/list-sort.c b/xen/lib/list-sort.c
index a63da7cffd..fed2315bb2 100644
--- a/xen/lib/list-sort.c
+++ b/xen/lib/list-sort.c
@@ -123,6 +123,13 @@ static void merge_final(void *priv, list_cmp_func_t cmp, struct list_head *head,
  * and list_sort is a stable sort, so it is not necessary to distinguish
  * the @a < @b and @a == @b cases.
  *
+ * The comparison function must adhere to specific mathematical properties
+ * to ensure correct and stable sorting:
+ * - Antisymmetry: cmp(@a, @b) must return the opposite sign of
+ * cmp(@b, @a).
+ * - Transitivity: if cmp(@a, @b) <= 0 and cmp(@b, @c) <= 0, then
+ * cmp(@a, @c) <= 0.
+ *
  * This is compatible with two styles of @cmp function:
  * - The traditional style which returns <0 / =0 / >0, or
  * - Returning a boolean 0/1.
-- 
2.56.1.987.g2ec0ab4260-goog


