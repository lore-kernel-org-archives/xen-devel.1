Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208E5606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnwLoqgn
Received: from list by lists.xenproject.org with outflank-mailman.1530500.1713164 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9rx-0000NM-NU; Mon, 14 Dec 2026 17:29:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530500.1713164; Mon, 14 Dec 2026 17:29:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9rx-0000NE-KM; Mon, 14 Dec 2026 17:29:49 +0000
Received: by outflank-mailman (input) for mailman id 1530500;
 Mon, 14 Dec 2026 17:29:48 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xd9rv-0000N8-Vu
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:29:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9rv-00CMrC-Ci
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:29:47 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b20277a-2eae-0a2a0a5409dd-0a2a4501a2ac-30
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:29:47 +0100
Received: from [209.85.210.176] (helo=mail-pf1-f176.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026d5-5bcc-0a2a45010019-d155d2b0a91d-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:26:46 +0100
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8c700d6cc0bso169684b3a.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:26:46 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5af653sm871682a91.17.2026.12.14.09.26.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:26:44 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797269205; x=1797874005; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2bwldwXmsf5czB3js9jmHdXzv7VhYsJOG2e90NuDED0=;
        b=GnwLoqgnH221W640lc0Fe+Gnll8Sz1DE4kEPpjEqvkel1+KE1sriA9xb7WML2Hj+GP
         Zizh0zmHcSmwHQF1DPspYoaDD311/nhxImLJ1N5JEnECKVxMwPNeCbkwX8+ZL+No8Pu6
         NpNTQwk982/KXcOCymo0OtKuC2ZoGOV276wkl3jAqMw4MFIE3qCQlDaWgrZeHay/pcMj
         FpKGS8cxZWsTxuWO0YRuhnK8Mw/06YZoMjgivoo+4vYHXX6LjjRxVcS5GtSRYYbhfjF+
         TSHFyJfWN6joQguSMs+yOrjnChVeM5XtGiP/jEI8MVa2v5N6TSOMeilaxCt5dF/64feE
         vCng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269205; x=1797874005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2bwldwXmsf5czB3js9jmHdXzv7VhYsJOG2e90NuDED0=;
        b=kMXEiIPxCfElxF3N10Qd++jM5CxK92cHgM9iH41xbJFKoh/ewR+U3Ot4YfhI9pYJ7w
         kxgFcwLszOW2H2CCGQUnkOqKlneDmHqDcLTCPVZA833eDdqwUojDsxBNGrej1piWyC+0
         t39TqKZCb5GMj6Z4N1fYOMYO2+r+VlzdSre93YvQPKYAM+UCXNOEy0PhGBuY9v2RWjZ0
         YPzd0ZMqFJDmJ61bSH6aZjvkt+acClgT85xQsuURRF5nHZzTZlmIDVc9qRWu2Z5LA4wt
         Mr7LSg8QAQP5L3NdC8lCy7BaN3uHh7QhmNcFGnThKajblagtbdL3Kb6fglUq7P0AF6G7
         LhTQ==
X-Gm-Message-State: AB4q+uFkewi/CqQPELWfYXdrx5fz6gEOePpHaR7M9PvqN/rlhHDcscyj
	Qs+lGsJsfkGb2ycIuofuE2wRtvqlHcUwFH5fZC3wwMN62Mkk31LH+ch8v0qJ5g==
X-Gm-Gg: AZFdTZcQOQcT3s66P7DLkBqN9ApD6eRV7E4SYNVfH3fv/LaWjitLVEQvHhqBcmDeurL
	Q7NFl9DJMT1t5/E3AXrM2G4Buc6VVKJKnrMlFaIsyA5QBJWveBmqkzlQOise7x2O0GECuh/Aotb
	IC+yPJheskrkivvMWIPXJKS/IG7jhG48gaCgmiIIJAC3tWgwACbZp1658dz8wgYsH9IVgCTtNJA
	fgwrCWLPjsG4+C/zfTIO0W1D/SM9XU+gqyQd3xBn+5PV6+KBF4h+lmXo+59rorFVfCvz78joAf7
	dBxtOODACQ5bbYwiDV+LnfUfq3e63WeSmhAaY9K1lw5TqGrcfeZwu2gfaNN1ISPo9FudJVtGpul
	6GWfpkMCYo11TwdHY2XQQzoaWI2Fs6kKQXVcshjUmrWg9Q7SnNzcMCoWyis+r4U9JFsLp4uy0V6
	hsvm/QJoxvy6uJXYOFA6wB8M3ewjctt8ahzUtBmMPdjx8En1eFMm5JddYk1nNV94WEfZHX1763T
	aSwSRM+VEN5y/54AczkUL15LCdZ57HVgGYNvT4w4hkOKXFdQk02E/efwqgqfePWAPzzFMrTnMNr
	8mbZYC8furLiClq0/+QW2AhWEIdP6DBQCyKzC04KgwVB9ClEdHq4+A6NGcqQdrHA7q/fEKWSGAs
	IMe58EPjeh+q397poAHSS8as=
X-Received: by 2002:a17:90a:dfc4:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b92b4234cfmr554818a91.41.1797269204956;
        Mon, 14 Dec 2026 09:26:44 -0800 (PST)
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
Subject: [PATCH 3/4] lib/list-sort: clarify comparison function requirements in list_sort()
Date: Mon, 14 Dec 2026 17:26:22 +0000
Message-ID: <20261214172623.1971161-4-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214172623.1971161-1-visitorckw@gmail.com>
References: <20261214172623.1971161-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1797269207-4EF405FD-74332009/13/0
X-purgate-type: bulk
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


