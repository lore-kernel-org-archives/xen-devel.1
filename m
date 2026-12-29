Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AFD606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBuT9ejw
Received: from list by lists.xenproject.org with outflank-mailman.1552277.1723967 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xicTb-0005IG-LZ; Tue, 29 Dec 2026 19:03:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552277.1723967; Tue, 29 Dec 2026 19:03:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xicTb-0005Hv-G5; Tue, 29 Dec 2026 19:03:15 +0000
Received: by outflank-mailman (input) for mailman id 1552277;
 Tue, 29 Dec 2026 19:03:14 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xicTa-00053r-9p
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 19:03:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xicTZ-00BPA4-Mx
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 20:03:13 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3403cd-02d0-0a2a0a5309dd-0a2a4502b4f4-34
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 20:03:13 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3403f1-4900-0a2a45020019-d155802fa5a2-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 20:03:13 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bf3f0d44e6so5194625e9.1
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 11:03:13 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101d0a1sm802660935e9.5.2026.12.29.11.03.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 11:03:12 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798570993; x=1799175793; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=54MAIpcRsVvqq/i9rgxjdzkZNRoYa2r0M8x4VrtR8rI=;
        b=lBuT9ejwJelz0roxQ+qGyBWeXx9iNTT1k36M+ncZ5P+0vm87VvdzLtUr10MuYWHTrO
         1Dve7RLWT89n4iivWdYhntaJl6iAv3NswSNS2KHTHa09HP3O91LzFleLm0fb0PJCEMJh
         uvw6p3opoo43O7LLT78YGEg4NX+hOWtneG7ZTr64BGuMU3HPe38TRguaOtOfIR77Qwtk
         5Czs+sX1TzOHP8kuL0GxZdNjJThc5h2hmUI2/LYoLv1TM0nAU5Q5AnMad+K6tLGC2wKQ
         rmiZR6p7a60nPzn0d1pqMqmyzXl7mmNBURTXW/1ZHBIMEpJlaGEhPixj9Jxa6LiYt7ZL
         1hzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570993; x=1799175793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=54MAIpcRsVvqq/i9rgxjdzkZNRoYa2r0M8x4VrtR8rI=;
        b=U5pz7/80Cz/g/UAjBeSVdrukRs6GnA3p6pD+T9myHlAziquoQyXvrRYbKmyb1F/857
         eF/qFADH5GSIsdJrOsYDYlzu03PG7bSavlBNbA/oK+LB+G+36gbAEw3xs37KvjZc4Vuc
         W5p0Sh6WxPZghmLsxskGXT7nuUYf/K8Pp1ibT0+ckMAFbdbCA1ulQGMxXVpxjrsYj/3/
         IeUseFaYaZ7lU/6CsZ+2jWpeiiE5u/ejg2pLfmg4y3QYNtbjHztol5q4GSKnx0io7N9P
         IjkDAaeK9ph9OHlTX+e/w8CjkOdgxtOFYMVgikaxReD0B/azkJtm9fGx6UHeN9wuY94C
         zF+Q==
X-Gm-Message-State: AB4q+uEp1kQbpyTXtx9S+ArCWcMyz1QeLAtl4A7d3Dv1PmTEQkzm6PNW
	5pYhkmVhi4jCC5/DUKK1h9GCMVdrKVLBtncV6/zZEMpHn4ZJmqOxFL3zDl9/BQ==
X-Gm-Gg: AZFdTZcJYSVmGweWUrlP8sqGRJsUTY3tw923ziq0DUXVMhbF+ovS24uVsSTJyVw36xG
	V9P/QEDvn9nNY186N/FGo9JOlMSsZRICPjMimkiOD4AjntAzCEA2+mVFWlieH34ojK2pWXr2b8c
	EmS7ki/6KRmyabvUfqd+N5O1c3XhjEUVg5MZ0Auzl/ai07t4Sn20r+YL6fno0bVNKn5cR24/hJs
	YbchxdQ+HcYtab3B3x/0LSwc/n3FYMO81FhY68+rT/pjQqB7t3bvbkL14k+dAwKEMAFDL5mPKu9
	Vu7AdcpNRj1iYcSDKzNKm6P3G7ZW1dgNT7uWZJ4FKmJhWEV836t/IolnFqsHSjVd86aN+jWwKz1
	tehqdOesBUYfItIgurDttgiYeig4Dwl/NcU4zdGcfKv+R8+MjoxOBp9SIIfaF8Ab/tBxOJrKwSu
	aQv7bk/inasbGTuN+/fyRDC1awMtHhkXp1YMMQMyRxNFO1nLKfdN+QcaxCtQI50N35xdw6dlV5Q
	xFD2dXj7WoCcPBbT2y7en/gU92evblvxwFQaolJSyouFzdp+UfVJOd38V3KOZoZCiXx3bEmfS9p
	cDqsc0e3nXGUJGdOCSeBEjPKgdDN4JXtRFvp2BvbkJxeM/br6szmEzEn1XmwJ8m4OZPyrrnf9Cn
	/n6pQRCf6+BuWQA==
X-Received: by 2002:a05:600c:4e49:b0:4bd:c0f3:c07d with SMTP id 5b1f17b1804b1-4bdcf88fbaamr392963215e9.6.1798570993093;
        Tue, 29 Dec 2026 11:03:13 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v2 2/2] xen/riscv: check that IMSIC identity counts are 64 * n - 1
Date: Tue, 29 Dec 2026 20:03:08 +0100
Message-ID: <8e69877e4a5c61704add7db324e55fa49c2ee863.1798539673.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798539673.git.oleksii.kurochko@gmail.com>
References: <cover.1798539673.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1798570993-FA12B6C6-4F1413EF/0/0
X-purgate-type: clean
X-purgate-size: 2345
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

According to the AIA spec, the number of identities an interrupt file
implements is one less than a multiple of 64. Only the range of
riscv,num-ids and riscv,num-guest-ids is checked though, so a host IMSIC
node with e.g. 100 there is accepted, although no such file can exist.

The number is also reported to guests, in riscv,num-ids of their IMSIC
node. A guest which does check it refuses to use its IMSIC then, while Xen
reports nothing. Reject such a host node at boot instead.

GUEST_IMSIC_MAX_MSIS, which the number reported to guests is limited to,
is of the required form already.

Fixes: c9bd8b322ecb ("xen/riscv: imsic_init() implementation")
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v2:
 - New patch.
---
---
 xen/arch/riscv/imsic.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 8fd899d663b1..229f1d2cf11e 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -204,6 +204,16 @@ static int __init imsic_get_parent_hartid(const struct dt_device_node *node,
     return res;
 }
 
+/*
+ * According to the AIA spec, the number of identities an interrupt file
+ * implements is one less than a multiple of 64, from 63 to 2047.
+ */
+static bool __init imsic_nr_ids_valid(unsigned int nr_ids)
+{
+    return (nr_ids >= IMSIC_MIN_ID) && (nr_ids <= IMSIC_MAX_ID) &&
+           !((nr_ids + 1) % 64);
+}
+
 /*
  * Parses IMSIC DT node.
  *
@@ -332,8 +342,7 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
         return -ENOENT;
     }
 
-    if ( (imsic_cfg.nr_ids < IMSIC_MIN_ID) ||
-         (imsic_cfg.nr_ids > IMSIC_MAX_ID) )
+    if ( !imsic_nr_ids_valid(imsic_cfg.nr_ids) )
     {
         printk(XENLOG_ERR "%s: invalid number of interrupt identities\n",
                node->name);
@@ -348,7 +357,7 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
     if ( !dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
         tmp = imsic_cfg.nr_ids;
 
-    if ( (tmp < IMSIC_MIN_ID) || (tmp > IMSIC_MAX_ID) )
+    if ( !imsic_nr_ids_valid(tmp) )
     {
         printk(XENLOG_ERR "%s: invalid number of guest interrupt identities\n",
                node->name);
-- 
2.56.1


