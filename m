Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EBB606A335
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mMx9Z/t
Received: from list by lists.xenproject.org with outflank-mailman.1552276.1723963 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xicTb-0005G9-ED; Tue, 29 Dec 2026 19:03:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552276.1723963; Tue, 29 Dec 2026 19:03:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xicTb-0005G2-AU; Tue, 29 Dec 2026 19:03:15 +0000
Received: by outflank-mailman (input) for mailman id 1552276;
 Tue, 29 Dec 2026 19:03:14 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xicTZ-00053m-Rg
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 19:03:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xicTZ-005LKG-8Y
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 20:03:13 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3403cc-e002-0a2a0a5209dd-0a2a4504dcfa-26
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 20:03:13 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3403f1-b57f-0a2a45040019-d1558035ec83-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 20:03:13 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso60841945e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 11:03:13 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101d0a1sm802660935e9.5.2026.12.29.11.03.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 11:03:11 -0800 (PST)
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
        bh=gfFpWVg73QDRkFmE8k/SM4B0GApVz4tDwzxZEX7dyRk=;
        b=0mMx9Z/t5gX9detK12bPaUn0hpH95L40uStqfTOVw+rzstC6M7/3UCBwTQ2SQmfc//
         JwSSxrA6MefkawK6uphBC4iaSsJy3tcdpKqDB1LpHV2E4CiWF9qmP5b91nh9dckgTy35
         W+cbcLx7f2y2JfiDStQeNgjeqjcYQM4s+QqKaA/IGoGAIQykB99541IzJucClBURS07v
         jN63DnPgDfJgmE5S2hiwN8dA/zbgTR4116oq1mc0/sWKuUrl8SbDLOzurItve0ELzymQ
         3s3cv9I0FCBf+Wh7FmFrU0Gagzb76A30FSOkFjFQfFS17W7lSpU/aYdil9/wYTwtupbp
         q/OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570993; x=1799175793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gfFpWVg73QDRkFmE8k/SM4B0GApVz4tDwzxZEX7dyRk=;
        b=VrFndsY85rXs/3P0AHfvD331GDrspz2OS+Z6FI9N6BSKrM5u/hHJBnVRSEGMa10/g3
         6YeJmMn8bzsQqPyOPvT5I8UZk5iAjg/Bw9jLVXKBYhdhYd3p9RtAg2GbbfJsMp6Y1Rgv
         PMs0ExlVk0NPt6l29eepBpZNcHzA9DLDSMzdjcUtLOJ9TTd9qJq+bcyzt6Ag1xVSJ7gq
         7vw3MoUEzgpBCST9FPApKhws7MnbQrAkH8aC4ku3LYSCKL36e6oFK0dvHBI/3YDUr2J5
         4v3uDxax8xTTiuoqmgcyF3+lxAot8edaIgEb4GcPS/vJKwBChqXeSTRtJ+oZ+C+2a9rN
         jl+w==
X-Gm-Message-State: AB4q+uFvT0quko1EEC9SvnBSQOiqt14lCuw1aYL2RgzoUjWORhqdwFe2
	spZmU0zyBMUfEnmhYUxp9aQWZXo3fa2JCqnJSpy11IqqqUOaS5qQ9fp/K5o4nw==
X-Gm-Gg: AZFdTZfCeDQGskK4g5vLzD9RRyfjrYH6C5geIAe71bJv9mQvzIE479//gOe5xFRaQmL
	M3YrMOjVaEVLU3M6o8GYx7OQqisP3C8wxBMIjxy1GeeVMORdS6qaoSJcovS7auVi272xJuaxO12
	r+wZqFcPIb4n0eM2rN1IXv+PZUO5VA5e2MtZNNFa1bJyeix6bLa7LPsMo+bzpBtF/C45XmajWUZ
	+U9tdmi4LMwbyhTOHyyYKv0KpNmw+k6/DVc47C/LNKLGb6c4r51+GIjhwyYRqYR7jYYISPmmPMH
	Kjd5v4xG6UJrHgxE/T2/ac2HeUPovEOxBa25d5WJj8jrmcRDDkgmxNTXVnUDWsD2LJkhvj6Cmh1
	Manr/VUzsm6oLEtjNvYfxqoF55zjD3vQBZtcCZqj1+83B3c6kMaxJNkcRtvRbkv2MvZK37KeB7C
	078QXJM4eMKZDkv72AGHogRn1eDZBoItMSiH4ms+niUw7EFBo1U88mEpdpoUBSW++4GPvs67nGn
	+Exj4lGR0rjrfmC38NnN+tQzy0h0yyJ7lxb3R/1K3tpVLpX8zNcj80pmVCtqadc8SoCbxYUBhap
	h+Dwmtx9JBP6dG5xMhkhmGUA8BQ+f4MuHGbQmNjWhwmjlc/xYkReKsqk52DA3O3tGfcW1ndCco8
	BYK2pjvUd+8bQy44=
X-Received: by 2002:a05:600d:8:b0:4bd:b2e4:9892 with SMTP id 5b1f17b1804b1-4bdcf85ea62mr307715755e9.2.1798570992165;
        Tue, 29 Dec 2026 11:03:12 -0800 (PST)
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
Subject: [PATCH v2 1/2] xen/riscv: fix the number of IMSIC identities reported to guests
Date: Tue, 29 Dec 2026 20:03:07 +0100
Message-ID: <8772724bc3a7b24da3c9195c8146ce3652b0e230.1798539673.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798539673.git.oleksii.kurochko@gmail.com>
References: <cover.1798539673.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1798570993-52CCFB50-01F24752/0/0
X-purgate-type: clean
X-purgate-size: 3037
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A guest is told how many identities its interrupt file implements based on
riscv,num-guest-ids of the host's IMSIC node, which goes wrong in two
cases:

- The property is absent. The guest is then told GUEST_IMSIC_MAX_MSIS,
  while according to the DT binding the guest interrupt files implement as
  many identities as riscv,num-ids says, which may be fewer. An identity
  the file doesn't implement is ignored when an MSI is written to it, so
  the guest would never receive the interrupts it uses such an identity
  for.

- The property is out of the range the binding allows, 63 to 2047. It is
  limited only from above, by GUEST_IMSIC_MAX_MSIS, so with too small a
  value the guest gets a node which violates the binding, and may refuse to
  use its IMSIC, while Xen reports nothing.

So take the number from riscv,num-ids in the former case, which is why
riscv,num-guest-ids is now read only once riscv,num-ids has been
validated, and reject the host's node in the latter one, as is already done
for riscv,num-ids. The guest is still told about at most
GUEST_IMSIC_MAX_MSIS identities.

Fixes: 3559e1258532 ("xen/riscv: generate IMSIC DT node for guest domains")
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v2:
 - Check the range of riscv,num-guest-ids. This also makes the
   BUILD_BUG_ON() suggested by Baptiste Le Duc unnecessary, as
   guest_num_msis can't exceed IMSIC_MAX_ID anymore.
 - Update the commit subject and message accordingly.
---
---
 xen/arch/riscv/imsic.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 6cac9128586c..8fd899d663b1 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -332,11 +332,6 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
         return -ENOENT;
     }
 
-    if ( dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
-        guest_num_msis = min(GUEST_IMSIC_MAX_MSIS, tmp);
-    else
-        guest_num_msis = GUEST_IMSIC_MAX_MSIS;
-
     if ( (imsic_cfg.nr_ids < IMSIC_MIN_ID) ||
          (imsic_cfg.nr_ids > IMSIC_MAX_ID) )
     {
@@ -345,6 +340,23 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
         return -ENOENT;
     }
 
+    /*
+     * A guest interrupt file implements as many identities as
+     * riscv,num-guest-ids says, or as many as the S-file does if it is
+     * absent.
+     */
+    if ( !dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
+        tmp = imsic_cfg.nr_ids;
+
+    if ( (tmp < IMSIC_MIN_ID) || (tmp > IMSIC_MAX_ID) )
+    {
+        printk(XENLOG_ERR "%s: invalid number of guest interrupt identities\n",
+               node->name);
+        return -ENOENT;
+    }
+
+    guest_num_msis = min(GUEST_IMSIC_MAX_MSIS, tmp);
+
     /* Compute base address */
     *nr_mmios = 0;
     rc = dt_device_get_address(node, *nr_mmios, &base_addr, NULL);
-- 
2.56.1


