Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB24606A324
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3d5Wmx0
Received: from list by lists.xenproject.org with outflank-mailman.1548304.1722696 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSr-0005oj-PH; Thu, 24 Dec 2026 16:14:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548304.1722696; Thu, 24 Dec 2026 16:14:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSq-0005jf-Am; Thu, 24 Dec 2026 16:14:48 +0000
Received: by outflank-mailman (input) for mailman id 1548304;
 Thu, 24 Dec 2026 16:14:20 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglSM-00080j-SX
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglSM-00Fx0Z-5B
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:18 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44bf-e002-0a2a0a5209dd-0a2a450c8836-22
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:17 +0100
Received: from [209.85.218.51] (helo=mail-ej1-f51.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44d9-f479-0a2a450c0019-d155da33b15f-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:17 +0100
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c567aacc198so447739066b.3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:17 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:16 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128857; x=1798733657; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kl4f7URT/Q1pMB+K+KY3eiWl8ays+LtVva7GntdkyKE=;
        b=G3d5Wmx0wr3Iq/RmfXrvWiFtELdfvDkhkbKgHaoE9teb/Xbj7QAxfGRqcB4FYpBtXF
         p6ymj1DzKjM7A05e5W5KEVwe0Jtg7tzUq/ougFx/pj5B4EHOnsb1ygS9tNYQPXdrcvJY
         W5XVReVhTLdr5+8plUI5matNCspYRUun5HYuoH/9aJd3gQuWv7CespIIaEjwTCs99u6T
         czvYqvPgn7R7G9OTyZTd3ZPiP8NZJwpFQEZnhn0La2pBa0Da0MxpcwnS/iDejkaJjSoS
         bsSRZn3vkcRSx6qTqtbHeY75A8UfnfXGXdq35UwGSJV3jVK0LcrVhXNljfWnaV9ypSXU
         DxTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128857; x=1798733657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kl4f7URT/Q1pMB+K+KY3eiWl8ays+LtVva7GntdkyKE=;
        b=JCfde+RsvfHNqctn1N5VMZxNugrgcj4ROEga1iQvxhMq2tJGNHqQHxkwacWA0qC6kU
         32M2kFSuQqy9eHMDIvy1CGOp7VBgqaajS/e/fDkeW5W7qQ3usrjWfaiW4TST3Z/vltxR
         N6bj7mpd+UAYcVTfbEHbfSlwPV2S0yfF5wXGNeyRyD6VBJPB1E4q1ttot0KA6n9fXsoB
         2g/JC75p1lrafnbaLUnbFCxnwDnrcNN49xz78QWFjOuWmAG7IRolrF4LSGTcfZp/RNnU
         WHSQW9pEqx64sF/r7Uf5qCqmp8zr9ObJalA/AQ9bqI0JVQdq+KOltT7dNnecVeNlZ3Xa
         J6kA==
X-Gm-Message-State: AB4q+uEqH0+xduCfg1+TakL+sMvwOOz4I6jiAnB6QUYap9JB6ViFkb5b
	V7SsYSnQfOeFRzMSVRSXu8sp53DNaFKvXXuJDlR9AV/MXsZo6tPWMPDHqoX2yA==
X-Gm-Gg: AZFdTZdQwg15TaSZwTNng1qinJffrWvA7d2cqrQmZCPA3AzjvOvVd/7o4rfBdSD0V1F
	z3Gxid5wP811OeF9ps/e6GqwKuZXAKYQ3nkxFDqovctBB5prTDf+5vcksLDsXD221QxPsWQPa6U
	nX+zsDVBwxcncU/fNVw+fDy0GjLbnfMAJvhggk0wa2cv25epZlkN7DeIOZ0DfdKW4ZIgaYqw9J1
	1N/8izbjNcJlT3qMxkqolkuSE1S/25qXvCvhRYsNcq3AH66wqpq0Fse29iRhJHH4qLeNImlgDW2
	JB1Biug0Bey2PdKAt/0RLw7xOKWYZDPyZGoESdLngYD+HIDE7fmY+9HQGGTVZrHIjELzeQsaxaF
	Luh7yVn8l7pUDzJYV80Jq8ZapxCDlMeEcOMlDYY3TZ6YFv/Jw8UDMim7jJ4k3Twe6OFSzMzGswZ
	MNozA1NChBGAxwS1h0kCeo/se+S6yhkrfd6IOnjQLHf1UuMmC0WOcDqHys7Y7MA4fAShK1bN1/l
	CvT6WeisCwMKoUhgNgvLOFPJ0L0XdkZuNPZYbcQ3nO/rEiIKvUONOv6cGo1Wn382zec5PW6Rw3R
	PRHA7aJ3E5wZGS7FFLRwipfIWWgQQCpNUG05TNgWJoQYBVf5LH8BkgkPMVPAZVtkLrS5mkiJcRz
	RLdpK8QCuQBXx1WTRoqWyDrVPEQpRVTauc98=
X-Received: by 2002:a17:907:940f:b0:c56:a3dd:a412 with SMTP id a640c23a62f3a-c59ea80ccd2mr608680166b.29.1798128856971;
        Thu, 24 Dec 2026 08:14:16 -0800 (PST)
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
Subject: [PATCH v5 39/39] xen/riscv: drive the line of a virtual vAPLIC source
Date: Thu, 24 Dec 2026 17:13:13 +0100
Message-ID: <546820f7cc71df472d650b000f40aa6db11c4c04.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1798128857-76EDAA5B-630E6548/0/0
X-purgate-type: clean
X-purgate-size: 6536
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The line of a virtual vAPLIC source is driven by the emulator of a device
in Xen, but nothing lets such an emulator do it yet: vaplic_source.level is
never set.

Introduce vintc_set_irq_level(), which an emulator calls whenever the level
of its interrupt line changes, and implement it for vAPLIC as a new
vintc_ops.set_irq_level callback.

vAPLIC supports MSI delivery mode only, where, according to the AIA spec, a
low-to-high transition of the rectified input value of a source makes it
pending, whether it is edge- or level-sensitive, and the pending bit of a
level-sensitive source is cleared whenever the value is low. A source made
pending and enabled gets its MSI right away, through vaplic_forward_msis().

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
All the patches connected to virtual interrupts support for vAPLIC/vIMSIC
were tested on [1]. This branch is based on Denis M's framework which should
be soon sent to ML. Note that in [1] RISC-V is only draft version and
it has been ported in a quick way just to verify virtual interrupts are
working.

[1] https://gitlab.com/xen-project/people/olkur/xen/-/tree/riscv-vuart-support-wip?ref_type=heads
---
Changes in v5:
 - Nothing changed. Only rebase.
---
Changes in v4:
 - New patch.
---
---
 xen/arch/riscv/include/asm/intc.h   |  9 +++++
 xen/arch/riscv/include/asm/vaplic.h |  8 ++---
 xen/arch/riscv/intc.c               | 14 ++++++++
 xen/arch/riscv/vaplic.c             | 51 +++++++++++++++++++++++++++++
 4 files changed, 77 insertions(+), 5 deletions(-)

diff --git a/xen/arch/riscv/include/asm/intc.h b/xen/arch/riscv/include/asm/intc.h
index ead62f7550e1..e177c14f64d7 100644
--- a/xen/arch/riscv/include/asm/intc.h
+++ b/xen/arch/riscv/include/asm/intc.h
@@ -8,6 +8,8 @@
 #ifndef RISCV_INTC_H
 #define RISCV_INTC_H
 
+#include <xen/types.h>
+
 struct dt_device_node;
 
 enum intc_variant {
@@ -76,6 +78,10 @@ struct vintc_ops {
      * guest.
      */
     void (*enter_guest)(struct vcpu *curr);
+
+    /* Set the level of the line of a virtual source */
+    void (*set_irq_level)(const struct domain *d, unsigned int virq,
+                          bool level);
 };
 
 struct vintc {
@@ -111,4 +117,7 @@ void vintc_ctxt_switch_to(struct vcpu *n);
 
 void vintc_enter_guest(struct vcpu *curr);
 
+void vintc_set_irq_level(const struct domain *d, unsigned int virq,
+                         bool level);
+
 #endif /* RISCV_INTC_H */
diff --git a/xen/arch/riscv/include/asm/vaplic.h b/xen/arch/riscv/include/asm/vaplic.h
index f2c768e84b11..1d5b9840be6c 100644
--- a/xen/arch/riscv/include/asm/vaplic.h
+++ b/xen/arch/riscv/include/asm/vaplic.h
@@ -41,11 +41,9 @@ struct vaplic_source {
     uint32_t sourcecfg;
 
     /*
-     * Level of the line of a virtual source, protected by vaplic->lock.
-     *
-     * TODO: nothing drives it yet. The emulator of a device with an interrupt
-     * line will have to, and to call vaplic_forward_msis() for a source a
-     * change of the level makes pending.
+     * Level of the line of a virtual source, as the emulator of the device
+     * in Xen drives it through vintc_set_irq_level(). Protected by
+     * vaplic->lock.
      */
     bool level;
 };
diff --git a/xen/arch/riscv/intc.c b/xen/arch/riscv/intc.c
index bdeaa0469a20..d3e4f04ae08d 100644
--- a/xen/arch/riscv/intc.c
+++ b/xen/arch/riscv/intc.c
@@ -215,3 +215,17 @@ void vintc_enter_guest(struct vcpu *curr)
     if ( ops->enter_guest )
         ops->enter_guest(curr);
 }
+
+/*
+ * Set the level of the line of virtual source @virq of @d. To be used by the
+ * emulator of a device in Xen, the line of which is connected to @virq: such
+ * a source has to be reserved with vintc_reserve_virq(), and no h/w IRQ may be
+ * routed to it.
+ */
+void vintc_set_irq_level(const struct domain *d, unsigned int virq,
+                         bool level)
+{
+    const struct vintc_ops *ops = d->arch.vintc->ops;
+
+    ops->set_irq_level(d, virq, level);
+}
diff --git a/xen/arch/riscv/vaplic.c b/xen/arch/riscv/vaplic.c
index e9986cd95537..095ce16083d9 100644
--- a/xen/arch/riscv/vaplic.c
+++ b/xen/arch/riscv/vaplic.c
@@ -839,6 +839,56 @@ static void vaplic_ip_write(const struct domain *d, unsigned int word_idx,
     spin_unlock_irqrestore(&vaplic->lock, flags);
 }
 
+/*
+ * Set the level of the line of virtual source @virq of @d, as the emulator of
+ * the device in Xen driving it does.
+ */
+static void cf_check vaplic_set_irq_level(const struct domain *d,
+                                          unsigned int virq, bool level)
+{
+    struct vaplic *vaplic = to_vaplic(d);
+    struct vaplic_source *src;
+    unsigned int word_idx;
+    unsigned long flags;
+    uint32_t bit;
+    bool was_high;
+
+    /* Only a virtual source of @d has its line driven by an emulator. */
+    if ( !vaplic_is_assigned(d, virq) || vaplic_is_hw_source(d, virq) )
+    {
+        ASSERT_UNREACHABLE();
+        return;
+    }
+
+    virq = array_index_nospec(virq, d->arch.vintc->nr_virqs);
+    src = &vaplic->regs.sources[virq];
+    word_idx = virq / IRQS_PER_WORD;
+    bit = BIT(virq % IRQS_PER_WORD, U);
+
+    spin_lock_irqsave(&vaplic->lock, flags);
+
+    was_high = vaplic_rectified_input(src);
+    src->level = level;
+
+    /*
+     * According to the AIA spec, in MSI delivery mode a low-to-high
+     * transition of the rectified input value sets the pending bit of an
+     * edge- as well as of a level-sensitive source, and the pending bit of a
+     * level-sensitive one is cleared whenever the value is low. Neither
+     * happens to an inactive or a Detached source, whose rectified input
+     * value is always low.
+     */
+    if ( !was_high && vaplic_rectified_input(src) )
+        vaplic->regs.ip[word_idx] |= bit;
+    else if ( vaplic_is_level(src) && !vaplic_rectified_input(src) )
+        vaplic->regs.ip[word_idx] &= ~bit;
+
+    /* An enabled source the new level has made pending gets its MSI now. */
+    vaplic_forward_msis(d, word_idx, bit);
+
+    spin_unlock_irqrestore(&vaplic->lock, flags);
+}
+
 static uint32_t vaplic_genmsi_read(const struct domain *d)
 {
     /*
@@ -1221,6 +1271,7 @@ static const struct vintc_ops vintc_ops = {
      * vCPU itself.
      */
     .enter_guest = imsic_migrate_vcpu,
+    .set_irq_level = vaplic_set_irq_level,
 };
 
 int domain_vaplic_init(struct domain *d)
-- 
2.56.1


