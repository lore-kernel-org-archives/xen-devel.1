Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52891606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 13:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=qzXcsZpb
Received: from list by lists.xenproject.org with outflank-mailman.1553615.1724889 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjG7E-00076B-KA; Thu, 31 Dec 2026 13:22:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553615.1724889; Thu, 31 Dec 2026 13:22:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjG7E-000764-Ha; Thu, 31 Dec 2026 13:22:48 +0000
Received: by outflank-mailman (input) for mailman id 1553615;
 Thu, 31 Dec 2026 13:22:46 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc444ecc000f201@swg.vates.tech>)
 id 1xjG7C-00075F-Pc
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 13:22:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjG7B-00BxuC-VB
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 14:22:45 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc444ecc000f201@swg.vates.tech>)
 id 6b365721-2eae-0a2a0a5409dd-0a2a4504d2ae-4
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 14:22:45 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc444ecc000f201@swg.vates.tech>)
 id 6b365720-b57f-0a2a45040019-b9ff1c23af7f-4
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 14:22:44 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2cc444ecc000f201.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 31 Dec 2026 13:22:38 +0000
Received: from leducb.tail4c4a28.ts.net
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id C1E4A92003E;
 Thu, 31 Dec 2026 13:22:37 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=v/b8XJiTKjhamNvaU7VwH72Ckvdx7gbFxBegYPt/m1g=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=qzXcsZpb2WHTdFoUiDUP3wSzK4nozh1P2l/iLsRy6mO0XHFqSYevj2vW05e+wjsKlmfscypmU
 uA9Bz9Hpvhfdwu5Q+iIrJSGsRVJzKehwSq6ZGvsUnOG2mgB+LPTLvyQC9Xy593q+ihVHtMKfdTg
 EOLwZ6J3R/bLkFNSyPbT3zy+KBGR++SYa3zC5e1yRfV9XkuMvviU6WwoTcXyQ91hV0q4NDGhJ2B
 eiTTMFGi6zICcnyYgq9qdExVbzvLt5SIL0D9fYIIniFLkNc/CQhl5oVIO7wkh//Ns66vHit/Sol
 SqfWu04iZYAOaY+7WN+rMHxSv5gtOSPLH1k42OFxzVDg==
X-Zone-Loop: cbaf00ccfa64f9592903a9e140fdc34c4daf2e8491ef
x-campaign-type: default
x-transaction-id: 50dc75a0-e895-4e61-9cbf-6efe095b5f46
x-swg-uid: 01-a8b71225-0354-4a58-a1a8-25ecefe6102a
X-Mailer: Sweego
Message-ID:
 <1798723358.8631fc262581453bbf619ec5b2062170.1a2cc444ecc000f201@vates.tech>
x-swg-bid: 1798723358.8631fc262581453bbf619ec5b2062170.1a2cc444ecc000f201
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Alistair Francis <alistair.francis@wdc.com>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v3 2/2] xen/riscv: fix the number of IMSIC identities reported to guests
Date: Thu, 31 Dec 2026 14:22:29 +0100
In-Reply-To: <1798723177.8631fc262581453bbf619ec5b2062170.1a2cc418db6000f201@vates.tech>
References: <1798723177.8631fc262581453bbf619ec5b2062170.1a2cc418db6000f201@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798723106; l=3663; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=xwqAqTTj4le51ty9xM7BzuVgbrlFj7yfHrf0Xf3QJRs=; b=I1zI1BamFLZXSbfbyRmRHbxoMCnqhmTXZmF6KKN9PYw7TA9EDrYEjm9mlRoRPFCFXs+eiru+y oRq81abjbzOByWmT4KBcq2P01z0OK5hVUaHGFdRp6XhcavJS/owrMKY
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798723357984
X-purgate-ID: tlsNG-ebf023/1798723365-C36C2B50-C700649A/0/0
X-purgate-type: clean
X-purgate-size: 3720
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Oleksii Kurochko <oleksii.kurochko@gmail.com>

A guest is told how many identities its interrupt file implements based on
riscv,num-guest-ids of the host's IMSIC node, which goes wrong in these
cases:

- The property is absent. The guest is then told GUEST_IMSIC_MAX_MSIS,
  while according to the DT binding the guest interrupt files implement as
  many identities as riscv,num-ids says, which may be fewer. An identity
  the file doesn't implement is ignored when an MSI is written to it, so
  the guest would never receive the interrupts it uses such an identity
  for.

- The property is invalid, i.e. not one less than a multiple of 64, or out
  of the range from 63 to 2047. It is only limited from above, by
  GUEST_IMSIC_MAX_MSIS, so the guest may get a node which violates the
  binding, and may refuse to use its IMSIC, while Xen reports nothing.

Take the number from riscv,num-ids in the former case. Reject the host's
node in the latter one, using imsic_nr_ids_valid() as is already done for
riscv,num-ids.

Keep limiting the number to GUEST_IMSIC_MAX_MSIS, even though any valid
number could be reported as is: a guest keeps using the number it was given
at boot, so reporting all the identities the host implements would prevent
migrating the guest to a host implementing fewer of them. Say so in the
comment, which only mentioned QEMU.

Fixes: 3559e1258532 ("xen/riscv: generate IMSIC DT node for guest domains")
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
[Baptiste: validate riscv,num-guest-ids with imsic_nr_ids_valid(), explain
why GUEST_IMSIC_MAX_MSIS is needed]
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
 xen/arch/riscv/imsic.c | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 688c54d295..ed6b314d74 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -58,8 +58,9 @@ static unsigned int __ro_after_init guest_num_msis;
 #define GUEST_IMSIC_COMPATIBLE "riscv,imsics"
 
 /*
- * Value is inspired by what QEMU is using for riscv,num-ids property for IMSIC
- * node.
+ * Upper limit on the number of identities reported to a guest. Hosts may
+ * implement more, but a guest using them couldn't be migrated to a host which
+ * doesn't. The value is the one QEMU uses for riscv,num-ids.
  */
 #define GUEST_IMSIC_MAX_MSIS 255U
 
@@ -342,11 +343,6 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
         return -ENOENT;
     }
 
-    if ( dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
-        guest_num_msis = min(GUEST_IMSIC_MAX_MSIS, tmp);
-    else
-        guest_num_msis = GUEST_IMSIC_MAX_MSIS;
-
     if ( !imsic_nr_ids_valid(imsic_cfg.nr_ids) )
     {
         printk(XENLOG_ERR "%s: invalid number of interrupt identities\n",
@@ -354,6 +350,23 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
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
+    if ( !imsic_nr_ids_valid(tmp) )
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


