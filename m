Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65A9606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/d/yG8v
Received: from list by lists.xenproject.org with outflank-mailman.1537952.1717188 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGLx-0000rY-Sr; Thu, 17 Dec 2026 18:37:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537952.1717188; Thu, 17 Dec 2026 18:37:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGLx-0000rN-Q4; Thu, 17 Dec 2026 18:37:21 +0000
Received: by outflank-mailman (input) for mailman id 1537952;
 Thu, 17 Dec 2026 18:37:20 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xeGLv-0000nU-Vw
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 18:37:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeGLv-009uL9-Cd
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:37:19 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b242bce-2eae-0a2a0a5409dd-0a2a45048d3e-10
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 19:37:19 +0100
Received: from [74.125.82.53] (helo=mail-dl1-f53.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b242bdd-b57f-0a2a45040019-4a7d5235ac11-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 19:37:18 +0100
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-1a2761c69fbso2494750c88.0
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 10:37:18 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841be541sm19241891c88.10.2026.12.17.10.37.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:37:16 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797532637; x=1798137437; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHJHpgYUxEe/964dPezRSfRQ2kilNxClmVlLgNyDOfk=;
        b=P/d/yG8vPya/oj+gIBe+7/ZDtUZXNCSPOA3Xuv7vhErSiVqE2vy89SsvD3TzVtMF2a
         h0auH+UGz3DBqWGYVdnV+z/xlkLsxfBM3ST7bqZhpPNEnLsx5j1A2tKb/C9cKk/7GX7e
         mJAZs0s8qtNraaN7Y9Q9lcqaHgtGhsdx1VtXAfiYp0U32Gpi3CkmHfdWf61wd51SauIM
         Ahxqw3iEGrZPP0+d8/K6E4QnRZkIu6XfNmXHMB0fMmXoAvgOyHou1A1uMU5QKwoc7cS3
         /NaisA4XnGIX8PJ05zlMY3XU1FA4d9FR7kX+TtF8q1NvklsYZrJYgEYc9X3QEBkXNSyh
         fSHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532637; x=1798137437;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sHJHpgYUxEe/964dPezRSfRQ2kilNxClmVlLgNyDOfk=;
        b=buAkYZ3oTtNaWp5WTadr9iffTUMCfp2m/fj7kQnkZyWnyPKKGS7bwo+fEIcaKgoPds
         /msAyTCXT1iQ5Rw74zhshoIyIjyT71oKZ4wHsLQeYA8U3D2hsMKx7MCXgla4fuONL00T
         u6JreU3TTSozB+4UpbDMG9R0zADl7J87iphcMAJEG400ovJaTds96CI6adHeAsA0mzuG
         fFrxUE6fPdo9UHHQKcF937gPjGf7wbvAjBrjR09ubeEaYV0pvjfzH+HH9tI9KvPvOogw
         k7HZz5/RmeeLAHpjxFiqiX64FGtkXeF7pv3/OfLxWqyGw9UhbfQI1t1d6DezNt5tUQuA
         FolA==
X-Gm-Message-State: AB4q+uEj5zMbBsaK54vMnRP5y+qPz2pAJaNZBaS3AknhuHdjJ4MG8at7
	nwMe5iE4oXTyioscImLHyZtN634nP0A006PkYZZwESIxVTAm1A5umYqcHLBSZA==
X-Gm-Gg: AZFdTZcFGBwusCOBbNexi5UjvstBYYCwyTvIr+qcgY/WRuZo/CywS8MNwg6ST6nKn9m
	hY/UQ4fh5GHBJNf28p/U3BpvnsH4XuVFH8SbQ9+X9LUM7n0Ak/C8Y1WwZ5NSur9drqeei+ot35i
	kPqfN9PmrnvXBwChCZ+f6rsm7aqbWWBLy/FTc+or8rH2tjsLBnh88daERyeRjvKRA0OIvm6K88q
	BcR6Oi0aIdlOYRHkC0okTRCjX+/O3QLaMtSaCshbaqFCJ5yj6AXTsE17uwEP6kV41aImmiEj2ri
	29rJexdvREnrq2CO+tbTAe+0gQdmwIpvtFlgRLPYdg7jAjVXK878oJEeSHCC3ZHn2ihInT8mjuA
	UxpfMfvBEYH9P9q0uN4s36sJ63ONJYqcVprMFrMNnkmOY79diJQNHLPNCnAbawtAqGDaxiKYqZJ
	nNbY0hadpXNj58kH3A6xzvziQyl2AF9HmxtEhEZPcnBzruXaMMx3H48aNscbLdu2z5e4w4Y6iMu
	CJpnPkAyhF9Zr1eVKJqpeUTZ1DLA34xj4r5W8zhtQ2A4QOOXiwt7iS0sc1BN/qxpSBDQDEu/99F
	RaTmNEtHssghoJvA/JCCuvPwW2qBMWOL1DNwloiDxFwcE8OlUJ7x1N8sncD7nkTE5Kuvi2egz+q
	TjhA2gctSKz9dyGrWyZumdFTV/Qrhb7G+5VIg5xjJM2fE
X-Received: by 2002:a05:701a:6950:20b0:1bb:5bd:be0a with SMTP id a92af1059eb24-1bc0c4e5b70mr2517390c88.29.1797532636727;
        Thu, 17 Dec 2026 10:37:16 -0800 (PST)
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
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH v2 3/4] lib/list-sort: clarify comparison function requirements in list_sort()
Date: Thu, 17 Dec 2026 18:36:34 +0000
Message-ID: <20261217183635.3517748-4-visitorckw@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217183635.3517748-1-visitorckw@gmail.com>
References: <20261217183635.3517748-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1797532638-C26CAB50-93662984/0/0
X-purgate-type: clean
X-purgate-size: 2176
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
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Origin: https://git.kernel.org/torvalds/c/e420460ba443e8ad1cd71568c50b6e09d13fb106
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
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

