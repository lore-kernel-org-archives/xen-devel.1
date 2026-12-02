Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9E5606A6A4
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dx6s+9J5
Received: from list by lists.xenproject.org with outflank-mailman.1509626.1702245 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYft5-0003tf-SY; Wed, 02 Dec 2026 08:40:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509626.1702245; Wed, 02 Dec 2026 08:40:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYft5-0003tY-OE; Wed, 02 Dec 2026 08:40:27 +0000
Received: by outflank-mailman (input) for mailman id 1509626;
 Wed, 02 Dec 2026 08:40:27 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xYft5-0003tS-Ah
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:40:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYft4-007ojf-Fw
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:40:26 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b0fd96e-e002-0a2a0a5209dd-0a2a4505991c-40
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:40:26 +0100
Received: from [209.85.128.42] (helo=mail-wm1-f42.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b0fd97a-4cb1-0a2a45050019-d155802aa9db-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:40:26 +0100
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so17858525e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 00:40:26 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4abbd84e661sm70312409f8f.18.2026.12.02.00.40.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:40:25 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200826; x=1796805626; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d8LKGJRtcUj019tnDwNu3GKRldKmRXbyIAKgeEcuNxc=;
        b=dx6s+9J5fNKhwGBATHZjHTrcBLTNX8+CXmtaRXwBYJ6IYAQRXvrsPgH6NDZBTJmYY8
         4yZNQsXhRrP6XrraDgItgQpjbI/Rg7dXifHiKlzfxyJ9QG+DyTbLSzVBwaW27r9akkV/
         1mINTG7TWnTmTDI5VYXrjPOrTFOrPBYVQCfr2a5ptUcX4ioUek6Zlvvvm1MXmewnJHyR
         2KXv7MDYUkbs31rH79pK1K/43vWtFIDd0NFmZm7WcidwiY4gtkhOHml811kVvJ4m4K/i
         Z3H5BACweNRRzORwCVZO5auuCjm8c/UDeMn9Kqc/yaFcVJBF00+thrVNxh+sSz2y3OVt
         r/AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200826; x=1796805626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d8LKGJRtcUj019tnDwNu3GKRldKmRXbyIAKgeEcuNxc=;
        b=h2n+/fUQTMPpcC7y6675+f7St8MfOIrzxF9CRiE7yFYG4Dof4ingXdsGBpWzU1B7Rh
         LLiWU9B8pllgkOrfAYMC5fJg5mM0YN4Vxd0qanmkfrn6UhuZvCkWsg3cSm0XbBz6xgcg
         In/+GsVQOX3Va7iqFPabe4UcdN3ys6kjQYDPPi/ghzWxD8WbYvrPAe5KfFWdz6X/JKCD
         Glx1+XPAfo0mOPgeKru5nU7KeB4jGCSdJ/iZbvqPnfqLygW6wGwUr9zhUd7mpZDmuNu/
         mnvGt+aLu2X7Tf83cgm1JOqYqgGwP6VWu4ua0jECXrjttaYijtyeSbuvJsYRDIYogkMO
         1OnA==
X-Gm-Message-State: APuU4Z/tYje6S9/ZUWSZxBlBivKAGoMRP6sN2ZLikPo/tAabaCNh6D77
	q4cnsP/steiCUhh3cawscIzYUY0zhcbt4Vh2QSlEkAD3FyiVnVm7EYkJSIL7qw==
X-Gm-Gg: AZFdTZfB6mQdYfekxHRCvVc/TV+sbBkpgqd1IU1gCbNWloGB7Ln5Wb7TLdYI3CZ4pYH
	tjVdBtzaVThWwzXw0g8wyW4Z0NPT4Rk/7/FDXUI6TZvCCVQQHTa6HfMv55hbLyKUSupAifna26U
	xpYvjrSyIYa4fbkc5IXfzgOzeuKTBUZsLXXbnIUJoFJvn3MbK7rY/DfpotKLZ+JGUFboMeh100N
	gBk3nlDsI1e4q+r8KdReH/f11VLqcNpM86v/+YKIQtWQQKtBOjsV/RE+OwLL5bijNLFH3h3tLHm
	nHemFYeBj5RzJmYY3kwTzvOOBx1YpMjD0a49n+SpPsxry/EDLiTBMLIt6H8SE7YUQFuf2yWpWCm
	5xOAbVtQ5IJ70dD8BnYWwL2sgmHn1iw63zP5BaagsWtt1OzbjBQkbuO7ATQCGpkJ0D6guJwfzjY
	oQ8257NXk4CLEvYcud6yZgkqpy1Llh7ldYLlNElKDHOuiB7aXg2AV2kMjNFeFexFiYpQnnJSjri
	FQ4E85wztSp3SkJ0CG9wUMgPzkMAmok+vUuQuVfP7YqDqeGH8EGuSFe65lzJNOZPEZrk3STgnLn
	6UY/EDP8TeEEoImxWeK4Mk9b0HjqUBPuZ2Ts0Tu1iL9d3GUjkbxT+AIj23oDn0j0QJAK
X-Received: by 2002:a05:600c:5901:b0:4bb:5e8a:7c9c with SMTP id 5b1f17b1804b1-4bb861467c8mr640869665e9.7.1796200825770;
        Wed, 02 Dec 2026 00:40:25 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Alistair Francis <alistair.francis@wdc.com>,
	Connor Davis <connojdavis@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH] xen/riscv: simplify aplic_init_hw_interrupts()
Date: Wed,  2 Dec 2026 09:40:22 +0100
Message-ID: <20261202084022.42415-1-oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c201ff/1796200826-73ABF2A1-79BA74F5/10/73395122804
X-purgate-type: spam
X-purgate-size: 3061
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aplic_init_hw_interrupts() clears all enable bits via clrie[], then
writes 0 to sourcecfg[i] and APLIC_DEFAULT_PRIORITY to target[i] for
each source. However, writing 0 to sourcecfg[i] makes source i inactive
(D = 0, SM = Inactive) and, per the AIA spec, the pending and enable
bits and target[i] of an inactive source are read-only zero. Thus the
clrie[] loop is redundant and the target[i] write is ignored. Moreover,
domaincfg.DM is set right after, and in MSI delivery mode the low bits
of target[i] are EIID rather than IPRIO, so a default priority isn't
needed at all.

Drop the clrie[] loop, the target[i] write and APLIC_DEFAULT_PRIORITY.
To still prevent a source left active by firmware from raising an
interrupt while the sources are being made inactive, clear domaincfg.IE
first, keeping DM so as not to switch the delivery mode.

Also, as domaincfg.DM is WARL and Xen supports only MSI delivery mode,
check that DM reads back as 1 and panic otherwise, instead of relying
on the ASSERT()s in the IRQ paths.

Suggested-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
 xen/arch/riscv/aplic.c | 26 ++++++++++++--------------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/xen/arch/riscv/aplic.c b/xen/arch/riscv/aplic.c
index 20be48d4e658..8d54ebe31647 100644
--- a/xen/arch/riscv/aplic.c
+++ b/xen/arch/riscv/aplic.c
@@ -28,8 +28,6 @@
 #include <asm/io.h>
 #include <asm/riscv_encoding.h>
 
-#define APLIC_DEFAULT_PRIORITY  1
-
 static struct aplic_priv aplic = {
     .lock = SPIN_LOCK_UNLOCKED,
 };
@@ -131,23 +129,23 @@ static void __init aplic_init_hw_interrupts(void)
 {
     unsigned int i;
 
-    /* Disable all interrupts */
-    for ( i = 0; i < ARRAY_SIZE(aplic.regs->clrie); i++)
-        writel(~0U, &aplic.regs->clrie[i]);
+    /*
+     * Stop delivery, keeping the delivery mode, so that no source left
+     * active by firmware can raise an interrupt while being made inactive.
+     */
+    writel(APLIC_DOMAINCFG_DM, &aplic.regs->domaincfg);
 
-    /* Set interrupt type and default priority for all interrupts */
+    /*
+     * Make all sources inactive. Per the AIA spec, the pending and enable
+     * bits and target[i] of an inactive source are then read-only zero.
+     */
     for ( i = 0; i < aplic_info.num_irqs; i++ )
-    {
         writel(0, &aplic.regs->sourcecfg[i]);
-        /*
-         * Low bits of target register contains Interrupt Priority bits which
-         * can't be zero according to AIA spec.
-         * Thereby they are initialized to APLIC_DEFAULT_PRIORITY.
-         */
-        writel(APLIC_DEFAULT_PRIORITY, &aplic.regs->target[i]);
-    }
 
+    /* Xen supports only MSI delivery mode, so force it. */
     writel(APLIC_DOMAINCFG_IE | APLIC_DOMAINCFG_DM, &aplic.regs->domaincfg);
+    if ( !aplic_msi_mode() )
+        panic("APLIC: MSI delivery mode isn't supported\n");
 }
 
 static int __init cf_check aplic_init(void)
-- 
2.56.1


