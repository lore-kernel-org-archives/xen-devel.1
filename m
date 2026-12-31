Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2DE606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 13:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=n1PLcDib
Received: from list by lists.xenproject.org with outflank-mailman.1553614.1724881 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjG79-0006sp-FS; Thu, 31 Dec 2026 13:22:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553614.1724881; Thu, 31 Dec 2026 13:22:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjG79-0006sg-C1; Thu, 31 Dec 2026 13:22:43 +0000
Received: by outflank-mailman (input) for mailman id 1553614;
 Thu, 31 Dec 2026 13:22:42 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc444a78000f201@swg.vates.tech>)
 id 1xjG78-0006sa-1d
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 13:22:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjG77-00AJ3L-Eq
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 14:22:41 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc444a78000f201@swg.vates.tech>)
 id 6b3656d8-e002-0a2a0a5209dd-0a2a4504da20-48
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 14:22:41 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc444a78000f201@swg.vates.tech>)
 id 6b365720-b57f-0a2a45040019-b9ff1c23af7f-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 14:22:41 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2cc444a78000f201.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 31 Dec 2026 13:22:37 +0000
Received: from leducb.tail4c4a28.ts.net
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 1515C92003E;
 Thu, 31 Dec 2026 13:22:36 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=OlD7qSOhql/TYIVvpee5s52O5xBdbMg2IxhHggvCIPI=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=n1PLcDib1R0991UhbcY+8yXE8o+iOkwkGo1XAwGtZA7Z41ZuUPKN1nKTiDads3zzOCiXB87HZ
 noMyaY2+uNzObv02ZeG/9CEEkDDrH4OLUM2xyzMv9dT5QD/ji/hSbQX8tAod5X327fjuREghEol
 JKQNmd9GYIREwPFhpdo6JTx3hKNXhUYoEFw8r/PWyWB/6YqpkVLkYXvayi+H5Txr/HoHfU5pkH9
 UzPkjoscxjeh8YH+sb4iPncdfZjxHbdkGvdLorqbH3W7kBZL0zKr9nIuV3xBcASO0l9wBZR0iN6
 zxV9cQX3UshgnJT7EYxnd5odXuly70+Tqn4jqyCMJZNw==
X-Zone-Loop: 74efb732bfe2de56fec760705d58bba1326bbd9763de
x-campaign-type: default
x-transaction-id: 53cb3cd3-7101-4c22-95f7-67688292738d
x-swg-uid: 01-bd69df05-a61a-4915-8253-cdd210c7ad8f
X-Mailer: Sweego
Message-ID:
 <1798723357.8631fc262581453bbf619ec5b2062170.1a2cc444a78000f201@vates.tech>
x-swg-bid: 1798723357.8631fc262581453bbf619ec5b2062170.1a2cc444a78000f201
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
Subject: [PATCH v3 1/2] xen/riscv: check that riscv,num-ids is 64 * n - 1
Date: Thu, 31 Dec 2026 14:22:28 +0100
In-Reply-To: <1798723177.8631fc262581453bbf619ec5b2062170.1a2cc418db6000f201@vates.tech>
References: <1798723177.8631fc262581453bbf619ec5b2062170.1a2cc418db6000f201@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798723106; l=1850; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=GL9w7/wC4sUkpf3Yhcq+RVCWV0WpyQYnN+HkzxEjSIk=; b=r2r0RwtFCgc7Xw9ouC/Li4xPiDYeYKKfbgFbzw2WacyBy42K4BfSUvetG/16D3w1TleC+jIFb GlLfEHKUUe9DGG9liQyPQ7y5zKHpW0mqG0pPOUi9/lph/LPQ78iGoeb
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798723356294
X-purgate-ID: tlsNG-ebf023/1798723361-C1AD0B50-C5102BBE/0/0
X-purgate-type: clean
X-purgate-size: 1907
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Oleksii Kurochko <oleksii.kurochko@gmail.com>

According to the AIA spec, the number of identities an interrupt file
implements is one less than a multiple of 64, from 63 to 2047. Only the
range of riscv,num-ids is checked though, so a host IMSIC node with e.g.
100 there is accepted, although no such interrupt file can exist.

Introduce imsic_nr_ids_valid(), which checks both the range and the form of
the number, and use it to reject such a node.

Fixes: c9bd8b322ecb ("xen/riscv: imsic_init() implementation")
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
[Baptiste: leave the riscv,num-guest-ids check to a separate patch]
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
 xen/arch/riscv/imsic.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 6cac912858..688c54d295 100644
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
@@ -337,8 +347,7 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
     else
         guest_num_msis = GUEST_IMSIC_MAX_MSIS;
 
-    if ( (imsic_cfg.nr_ids < IMSIC_MIN_ID) ||
-         (imsic_cfg.nr_ids > IMSIC_MAX_ID) )
+    if ( !imsic_nr_ids_valid(imsic_cfg.nr_ids) )
     {
         printk(XENLOG_ERR "%s: invalid number of interrupt identities\n",
                node->name);

-- 
2.56.1


