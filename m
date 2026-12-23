Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563F5606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=S+NglZbl
Received: from list by lists.xenproject.org with outflank-mailman.1546723.1721832 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgO75-0000m3-9F; Wed, 23 Dec 2026 15:18:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546723.1721832; Wed, 23 Dec 2026 15:18:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgO75-0000k6-2Q; Wed, 23 Dec 2026 15:18:47 +0000
Received: by outflank-mailman (input) for mailman id 1546723;
 Wed, 23 Dec 2026 15:18:45 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xgO73-0000eA-3z
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 15:18:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgO71-00Cx4B-VY
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 16:18:43 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2be653-e002-0a2a0a5209dd-0a2a450998b0-6
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 16:18:43 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2be653-be1a-0a2a45090019-d1558035b160-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 16:18:43 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so13641085e9.3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 07:18:43 -0800 (PST)
Received: from localhost.localdomain ([84.64.189.253])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb1056a43sm349500025e9.14.2026.12.23.07.18.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:18:42 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=citrix.com header.i="@citrix.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=citrix.com; s=google; t=1798039123; x=1798643923; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/UbLsoyQklEEixFMrLh5e/ghnXXx3zYbXEoszSLXhs8=;
        b=S+NglZblbFtkj78+Rxr1lkErC+BeO+ga57dCRCsCR10gXhyCRVmqx+JJF0tMisZD56
         h8IYpW9mVZxtypSqYw+WWf30Ff7xZWq7bl0EZoyzSDmillsdNCjXAAiR6m6esl9g9pv4
         5OIKNPynOAumfQfWF/cdjSW9ssmLN3VmzlsFY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039123; x=1798643923;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/UbLsoyQklEEixFMrLh5e/ghnXXx3zYbXEoszSLXhs8=;
        b=l+o63ppPoLyMquh6kwHsZ2ev2Nv+zMSXhOrseFSYERTCC6K9HQ7SN53ld8y312t4NI
         pkwF+RJw5ezDSInndVINqSJdGU80Mbo/u2F4tzlY5JA/6DB0gQmae2vwIx96w1JGhObm
         IYMOHr9h/oyoqI41mxPvQ1MIQHmBzwsrBD+xmhdyAPSPHKwGqa8kfJWUDU3UHawPFY8k
         nna9gkjdEN56NNxqXeQZGyhNIwFS0oDV9FEG6AxKXHIsbn1LhkdstVmDRRcr3aZMPUOA
         9N7pCeFkPLv6g9qFEXP0/PnCqcdqkIfzSZPyVIHfiDxAEmNSMG0yuStV9fA+BGP/lJTh
         C2zQ==
X-Gm-Message-State: AB4q+uGRzneCXkL2XXQd58Bp8qes9NJ9n2/ICIOH52ESvagmvM1JBUIJ
	W0itrbMCv0NgGAvcBcFTA1yugQzj2a+qofSKiV3qrL86/EEC5hNBDI7gVbXrN1Jez+3BI9MK1je
	44SpKnnk=
X-Gm-Gg: AZFdTZfLxda9NDlaVxLkMbAkXf8vuv77y94+VYq1oH4dQqFGo0Ro8k8G1amvMS9QQL6
	19vZ8A3ZLZEVuWfkZrM7bG2LiQtH6Xci3ZuxtpGJVM+DxgVP9I0nF9P7qZW2N7WMLFuHC5mQK4u
	+V+Ov0NLzYRJvMdZr/34DFKEOR5LKbjbVkvEkPobaNidqkJlayEDEKyqSZRs9/TOVTmBUghNxtX
	x395doF8jPHkMLGlzIeAE7RQdXDSw8GIchDMuiVRrB1bpID6xGaz7Bubjlv3aaDrBspc9+6dR2p
	whw8kyEFJaBSb+gchMGsX1fnSLYPi2QyNGtYKlLpxVit+XpStmdwcyyADMLvSLoVgTqB1lshaNd
	Q2pT1jObfGVfk8jPjw3Z/XX0N1x+Kv3P0VraG9b8UnKIF89Jx7QeiLN648FITspX42A7I3YN4jC
	lolkhGZBjdGf9BUEdn3gVHpsS0lS5dFTGR5T+/oN9ewvQpfHCVVd+NWWEOWKSO3zKsVHwPZX4x9
	JmeErXVAsKA/vxyO6FectJjA7nzStwbixMKJUmZFlSWmrRKKxAU8QzvT7iW0G+mLemoQQHZooQZ
	cpOlBD3BhG0Ip7lhm8iWS6d8vBjqQjF5g0hpZfeUcXQSIemQvuH5fo5DG23qbtPVC0P7Qw==
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr113014435e9.24.1798039123027;
        Wed, 23 Dec 2026 07:18:43 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 1/2] x86/IO-APIC: Remove unsafe irqflags pattern in timer_irq_works()
Date: Wed, 23 Dec 2026 15:18:39 +0000
Message-Id: <20261223151840.155226-2-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261223151840.155226-1-andrew.cooper3@citrix.com>
References: <20261223151840.155226-1-andrew.cooper3@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1798039123-39EC6034-25BE0B56/0/0
X-purgate-type: clean
X-purgate-size: 4093
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

timer_irq_works() uses the pattern:

    local_irq_save(flags);
    local_irq_enable();
    local_irq_restore(flags);

where generally local_irq_restore() re-disables interrupts.

It is explicitly unsafe to enable interrupts behind the back of the caller
like this.  It is only safe to enable interrupts when you know for certain
that all outer contexts are not in a critical region.

This code functions because timer_irq_works()'s single caller check_timer() is
called with interrupts enabled, and only has them disabled in order to
configure interrupt routing.

Drop all saving/restoring, and switch to local_irq_{enable,disable}().
check_timer() asserts that it enters with interrupts enabled, and
timer_irq_works() asserts that it enters with interrupts disabled.  The one
case where this wasn't true was the final call to timer_irq_works() after
falling back to ExtINT.  Rearrange the caller so the interrupt state is
consistent.

This mirrors the Linux commit 058df195c234 ("x86/ioapic: Cleanup the
timer_works() irqflags mess") with which this code shares its history, but we
have diverged substantially in the intervening time.

No practical change.

Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Jan Beulich <jan@xenproject.org>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>
---
 xen/arch/x86/io_apic.c | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/xen/arch/x86/io_apic.c b/xen/arch/x86/io_apic.c
index b51108e2ee1e..2932d29a2639 100644
--- a/xen/arch/x86/io_apic.c
+++ b/xen/arch/x86/io_apic.c
@@ -1414,15 +1414,16 @@ void disable_IO_APIC(void)
  */
 static int __init timer_irq_works(void)
 {
-    unsigned long t1, flags;
+    unsigned long t1;
+
+    ASSERT(!local_irq_is_enabled());
 
     t1 = ACCESS_ONCE(pit0_ticks);
 
-    local_save_flags(flags);
     local_irq_enable();
     /* Let ten ticks pass... */
     mdelay((10 * 1000) / HZ);
-    local_irq_restore(flags);
+    local_irq_disable();
 
     /*
      * Expect a few ticks at least, to be sure some possible
@@ -1806,9 +1807,9 @@ static void __init check_timer(void)
 {
     int apic1, pin1, apic2, pin2;
     int vector, ret;
-    unsigned long flags;
 
-    local_irq_save(flags);
+    ASSERT(local_irq_is_enabled());
+    local_irq_disable();
 
     /*
      * get/set the timer IRQ vector:
@@ -1849,7 +1850,7 @@ static void __init check_timer(void)
          */
         unmask_IO_APIC_irq(irq_to_desc(0));
         if (timer_irq_works()) {
-            local_irq_restore(flags);
+            local_irq_enable();
             return;
         }
 
@@ -1875,7 +1876,7 @@ static void __init check_timer(void)
                 printk(XENLOG_DEBUG
                        "IRQ test with HPET Legacy Replacement Mode worked - disabling it again\n");
                 hpet_disable_legacy_replacement_mode();
-                local_irq_restore(flags);
+                local_irq_enable();
                 return;
             }
 
@@ -1897,7 +1898,7 @@ static void __init check_timer(void)
          */
         setup_ExtINT_IRQ0_pin(apic2, pin2, vector);
         if (timer_irq_works()) {
-            local_irq_restore(flags);
+            local_irq_enable();
             printk("works.\n");
             if (pin1 != -1)
                 replace_pin_at_irq(0, apic1, pin1, apic2, pin2);
@@ -1920,7 +1921,7 @@ static void __init check_timer(void)
     enable_8259A_irq(irq_to_desc(0));
 
     if (timer_irq_works()) {
-        local_irq_restore(flags);
+        local_irq_enable();
         printk(" works.\n");
         return;
     }
@@ -1936,9 +1937,9 @@ static void __init check_timer(void)
 
     unlock_ExtINT_logic();
 
-    local_irq_restore(flags);
-
-    if (timer_irq_works()) {
+    ret = timer_irq_works();
+    local_irq_enable();
+    if (ret) {
         printk(" works.\n");
         return;
     }

base-commit: 6dbe0f67f1cb1df41c233e52881898d27c87eb39
-- 
2.39.5


