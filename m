Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740A2606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOPZsBHD
Received: from list by lists.xenproject.org with outflank-mailman.1530475.1713154 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9pr-0006i3-Cn; Mon, 14 Dec 2026 17:27:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530475.1713154; Mon, 14 Dec 2026 17:27:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9pr-0006hv-9I; Mon, 14 Dec 2026 17:27:39 +0000
Received: by outflank-mailman (input) for mailman id 1530475;
 Mon, 14 Dec 2026 17:27:38 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xd9pp-0006d8-S7
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:27:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9pp-007kyJ-8f
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:27:37 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026ef-bab6-0a2a0a5309dd-0a2a450ba51c-48
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:27:37 +0100
Received: from [209.85.214.182] (helo=mail-pl1-f182.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b202707-b7e8-0a2a450b0019-d155d6b6d0f8-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:27:37 +0100
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f066274caeso23336905ad.2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:27:36 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307b73asm50098365ad.15.2026.12.14.09.27.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:27:34 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797269255; x=1797874055; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zZj+DqTTHcI8SfvejMOX9/Uy7PL6JNrkU+x7JBHzbLE=;
        b=MOPZsBHDHyi65eynMYvan08O8PcfRjqzAeQpy3B43waquqAWPIlug2WdCtUyBNhEyG
         kCeow9QISBCOyfNso2qj4sG6U67asD7dNhrV/Irqvk8/tKZ4OHx+oaDHMrfZmEOGOq6Q
         cK1szx7fugiO168XxLVBf9AYD3oxU58pDWmXo3vKctEgkgG3Lzptrkg8dL3IHjLtILz4
         B+vGe7R2aykf4dVnmAeE3HLJw+NGI02oacSzNnItIWWqleFNF9l6Llhw++IK3hmtBcmh
         6kw4lFGu7OB6iyeN7h3V/vadMGQvJBDocciRmaf4AhRD9B9GVT92Jrin59WCrTX0BVrq
         piYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269255; x=1797874055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zZj+DqTTHcI8SfvejMOX9/Uy7PL6JNrkU+x7JBHzbLE=;
        b=z1e+pN8l3QPZjm3i7oZ935Dlde6+zz6T2rMujDE8OPaAKUZToKH3+jW29PNxTQ44SN
         x2v2xwnGhqUgSxcp8K0TTSmAsFSODuHlmzdrJUshkyuY4juXWaOtbYXxTN8F3a7OEG83
         bPMbcw53WmytuvPGuwDcNRE8Gk7EePE1I6vzb3PBrKEwLhfZ0K/He1SgvfM7szkvbYKH
         7V3Adr0QOcf+CXDTw3LYGjIOaLuQ6sHAMiCqdqpXgfBxAh3yZzsoE3n81xXnHPdSFoAA
         48E0xZIm4J9h4XV582lJsj+JkZoZCyzcz2L5gv2YFzL2uaPjmxjfiox3+67IaieVspqH
         3mWA==
X-Gm-Message-State: APuU4Z988axX4cpTceCr9wVMm+9yXQlidoHsQV2+h0pu87cc3MNa20i2
	Xp2M8Y4qTBZ5APyN7RVVb2PxcNv38kPLfGTz/AOVi+zYy9E2CR8LAcMnj54z7A==
X-Gm-Gg: AZFdTZfGc16/EVIxqCokA9PzgAuiy8ShPrt1XpGZC3sHKljrYdxGJydg0f8ToB/ZBWJ
	t6O1vIF/a6o0GOtf/tJxE/kyV2t0bXeb/vGY/4ZEr/YPJRjbnYbd70OdG2cm3QYNG1OBFt9XIi6
	8Ud+uvFodNkONLUUu+XN2NkZ004EWNheZYEJeNRYynnXdRB3KHmsKpCAr5dkZbztxAPRG10rWda
	VhK8KHb/Dl97LDdXDa5Ui9z4brrQ28rn3SthKwKrYe13HuVxkdnt6PF0L9QH3uElwGyd7MWark6
	zQgqImSGItlou+5taFXN6hooV/CoTdZ9epFqN98UR2RQZEDQPfFLSAGFkHZLLPGpWbSd1wyiV8O
	ScEEoM2lAKm0IB2Oo7L1h7au5ND0ZjM6xPpoIVvqDjuOVprS7YZW8EXEiywgwid58jZOtYp+CgE
	ktuQD5+OAYQd4bu6NPHWqDi2iCLt5tq6y/x9arr83cGI9+z6k7cosYpbc7xT1jZupudg9NKuRd3
	qu2qYXAnv7bti2OKBqUkfRTGzroLl3h0ZG1D+I6S3ZKK5EXEg7/7XAAGTFUl8yOyUuc2pBjXOnZ
	qHTkKr10QAc00g/p1oaPNKbBdYRc3MqrSqcWKY6EL6tHUJMOjjSOGrivzV5Kncwy6RHMOkIkPoZ
	64THZPRu6wCbokTBlyBg476SVXYuiJcVWJsssHy8kBGrC
X-Received: by 2002:a17:903:298c:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f4a920d7e5mr58569245ad.8.1797269255093;
        Mon, 14 Dec 2026 09:27:35 -0800 (PST)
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
Subject: [PATCH 5/5] xen/sort: clarify comparison function requirements in sort()
Date: Mon, 14 Dec 2026 17:27:08 +0000
Message-ID: <20261214172708.1971765-6-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214172708.1971765-1-visitorckw@gmail.com>
References: <20261214172708.1971765-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1797269257-AB8D19EA-72207F40/0/0
X-purgate-type: clean
X-purgate-size: 3431
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch series "lib: clarify comparison function requirements", v2.

Add a detailed explanation in the sort_r/list_sort kernel doc comment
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


This patch (of 2):

Add a detailed explanation in the sort_r() kernel doc comment specifying
that the comparison function must satisfy antisymmetry and transitivity.
These properties are essential for the sorting algorithm to produce
correct results.

Issues have arisen in the past [1][2][3][4] where comparison functions
violated the transitivity property, causing sorting algorithms to fail to
correctly order elements.  While these requirements may seem
straightforward, they are commonly misunderstood or overlooked, leading to
bugs.  Highlighting these properties in the documentation will help
prevent such mistakes in the future.

Link: https://lkml.kernel.org/r/20250106170104.3137845-1-visitorckw@gmail.com
Link: https://lore.kernel.org/lkml/20240701205639.117194-1-visitorckw@gmail.com [1]
Link: https://lore.kernel.org/lkml/20241203202228.1274403-1-visitorckw@gmail.com [2]
Link: https://lore.kernel.org/lkml/20241209134226.1939163-1-visitorckw@gmail.com [3]
Link: https://lore.kernel.org/lkml/20241209145728.1975311-1-visitorckw@gmail.com [4]
Link: https://lkml.kernel.org/r/20250106170104.3137845-2-visitorckw@gmail.com
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: Ching-Chun (Jim) Huang <jserv@ccns.ncku.edu.tw>
Cc: <chuang@cs.nycu.edu.tw>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 4e0a15f8b4bd
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
 xen/include/xen/sort.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/xen/include/xen/sort.h b/xen/include/xen/sort.h
index 086d4f6d00..01c46abc61 100644
--- a/xen/include/xen/sort.h
+++ b/xen/include/xen/sort.h
@@ -15,6 +15,12 @@
  * This function does a heapsort on the given array. You may provide a
  * swap function optimized to your element type.
  *
+ * The comparison function must adhere to specific mathematical
+ * properties to ensure correct and stable sorting:
+ * - Antisymmetry: cmp(a, b) must return the opposite sign of cmp(b, a).
+ * - Transitivity: if cmp(a, b) <= 0 and cmp(b, c) <= 0, then
+ *   cmp(a, c) <= 0.
+ *
  * Sorting time is O(n log n) both on average and worst-case. While
  * quicksort is slightly faster on average, it suffers from exploitable
  * O(n*n) worst-case behavior and extra memory requirements that make

