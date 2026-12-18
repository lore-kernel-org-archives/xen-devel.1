Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29690606A336
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mhsZcqxU
Received: from list by lists.xenproject.org with outflank-mailman.1539765.1717861 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeUiz-0005J6-0G; Fri, 18 Dec 2026 09:58:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539765.1717861; Fri, 18 Dec 2026 09:58:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeUiy-0005Iz-T5; Fri, 18 Dec 2026 09:58:04 +0000
Received: by outflank-mailman (input) for mailman id 1539765;
 Fri, 18 Dec 2026 09:58:04 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xeUiy-00058u-2e
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 09:58:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeUix-009NAx-Fe
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 10:58:03 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b2503a7-e002-0a2a0a5209dd-0a2a4505a930-10
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 10:58:03 +0100
Received: from [209.85.221.52] (helo=mail-wr1-f52.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b2503ab-4cb1-0a2a45050019-d155dd34b85f-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 10:58:03 +0100
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so1418904f8f.2
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 01:58:03 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327e6asm19300810f8f.35.2026.12.18.01.58.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:58:02 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=baylibre.com header.i="@baylibre.com" header.h="Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797587883; x=1798192683; darn=lists.xenproject.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AjmckaJSErOoGFXk5P/HNXK4PaLk1OsE582oKTT995E=;
        b=mhsZcqxUeSVJbcSDo7FUUxVFZt871+rAbYCG4/86T0OgNr7wW0bi7qY+2nmtYXirOT
         PO8s4T46uskRgI4g5ZU9zttHezJ9rup83Kr5UylyN4GbkCHR/AeAMl5MHd8Iq3LLZMaD
         xwW2OCOLUQZbbDvtvnuNLBnOtezaUh7A8CObcA+8roijYFkO7kjYvEzluqopMO/ag4b9
         pZVu0hOqBqLVLBgghd+Fu2JA9UUXVBDzthfR6bdkrFPMeC2uiyGPy1tmU9TD1pYWAlSr
         MoDja06JRPJtKB7yozZiHIo0acoSFAZNXaQs19kzwrikNftmQX3ZMTVA053owcoBeEba
         Js1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587883; x=1798192683;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AjmckaJSErOoGFXk5P/HNXK4PaLk1OsE582oKTT995E=;
        b=zHMThOoL5gldCgBVhv9PcK3EKSv1IkpSvZAHWFSXXfTv1PKY85PRDlwan1Twwc7ghY
         bzhrceIlAbZFhxZH2qB9omhs/KILPQNVj6I+xgxJV3Oufx5DD/fjIjEOLQcyoVYOpHm2
         2EciJFPWMwhNGuLy4xHjs9lq4VQPDdrOR5sHpDIGcXLFwcWDygVp/+Q05Q6/3tfWIOsE
         gSgCcP/6bW4Dx/0MelR6e9A1yUJg/zjsVzdVQ9K87rUzh9N/vN/EWRduspqDNesafr0l
         aLVZUisez5b7m4Fq7Z1AQd6zFdY7a8BZgU6p4BQ6+fQVQPOhmVqAuHw8ghDKJ58YteOb
         +xrA==
X-Gm-Message-State: AB4q+uEyecWhhvVmz4JFT393Y2Go4QX7J6sae3v23+18RTzC/1Kf53On
	wl6rXdvJ3X2MMKkDJQyfpVHNdeAEH2cJMOjkEa5H9GmeRh0gOgkYGoUxx3KpWeHKci0=
X-Gm-Gg: AZFdTZfvfTrffRX0GwG4X1I5hdCO3bK7sCIilWsMhUoJqsYy6QgrSzhXipTC2Cyo2dq
	4p/C/gXkRFB/XPoxIa4R3Py+olNut6zIMJpvDwir131YYFFAc56ldAk7ktNMzKhwdxA3OysWgCy
	zcRb8TYb/1ZEku1r1dqSq7JAzRrPPojEvZjx30deYr3JotG3JAGYjiv+zp2nNYXNSdNeZON5O9E
	1T8TD9iNVAVuCfsp7AJMJHcQ8jmENtjWhSIs3hQ/hGB96Uziux0as0FRMAHvx+YH/bfvOyYOEr9
	hepHYToGxE+4cC+eE7RB+371c6w4LJ2M3q0ufU7vSZLALm940ANvovgXoXHmM1g9M44KT7J4DxY
	L2WrDNKLJ6n5A0hwwjR41hv9VdAeCXXm5PGXe8vubypVo3fCZ5eqlH238e6K7eLAy82lqGsmZFl
	UWc2oq/8IxmEZjQy3VcQ/vSL0SsG5EYC8d+1Evw4+JcdwuEsE1hKJzdsrGht3kGlaChmrnLp/io
	BICPnR8KnV9+AsLpmK+S9gR4aWAF+P4uz+57iSNGMNR0+2Cpm4uRagmM+KaX2oJxnFDiYvxY5wh
	iSXJqc9EUS6uSAYATTfB+DpvUqYa/IgPoedfoYk2bKHyFjyTtr8U5abJuEI9eKSnJo0U3eBthvH
	IdeAaxQ+Qy4ZF49G6at5rqEo=
X-Received: by 2002:a05:6000:2009:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4ed70fae945mr2286958f8f.31.1797587882889;
        Fri, 18 Dec 2026 01:58:02 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 18 Dec 2026 10:57:58 +0100
Subject: [PATCH 1/2] xen/riscv: set the IRQ regs in do_IRQ()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-riscv-debug-key-v1-1-a2f5fceeb838@baylibre.com>
References: <20261218-riscv-debug-key-v1-0-a2f5fceeb838@baylibre.com>
In-Reply-To: <20261218-riscv-debug-key-v1-0-a2f5fceeb838@baylibre.com>
To: xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.13.0
X-purgate-ID: tlsNG-c201ff/1797587883-F5AAF2A1-BA684CF5/0/0
X-purgate-type: clean
X-purgate-size: 1070
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

do_IRQ() never calls set_irq_regs(), so get_irq_regs() is NULL in the
interrupt handlers. When the 'd' debug key is pressed, dump_registers()
then falls back to guest_cpu_user_regs(), which is not the interrupted
context and is still a BUG_ON("unimplemented") stub, so Xen crashes.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 xen/arch/riscv/irq.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/xen/arch/riscv/irq.c b/xen/arch/riscv/irq.c
index 9fc5a1bb70..6f0f0e3643 100644
--- a/xen/arch/riscv/irq.c
+++ b/xen/arch/riscv/irq.c
@@ -206,6 +206,7 @@ void do_IRQ(struct cpu_user_regs *regs, unsigned int irq)
 {
     struct irq_desc *desc = irq_to_desc(irq);
     struct irqaction *action;
+    const struct cpu_user_regs *old_regs = set_irq_regs(regs);
 
     irq_enter();
 
@@ -250,6 +251,7 @@ void do_IRQ(struct cpu_user_regs *regs, unsigned int irq)
 
     spin_unlock(&desc->lock);
     irq_exit();
+    set_irq_regs(old_regs);
 }
 
 static struct irq_guest *irq_get_guest_info(struct irq_desc *desc)

-- 
2.43.0


