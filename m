Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F40606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edDUyd9y
Received: from list by lists.xenproject.org with outflank-mailman.1540596.1718150 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xec3j-00079y-Re; Fri, 18 Dec 2026 17:47:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540596.1718150; Fri, 18 Dec 2026 17:47:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xec3j-00079r-Nt; Fri, 18 Dec 2026 17:47:59 +0000
Received: by outflank-mailman (input) for mailman id 1540596;
 Fri, 18 Dec 2026 17:47:59 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xec3j-00079l-4J
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 17:47:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xec3i-00D3xZ-DD
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 18:47:58 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2571bb-8faa-0a2a0a5109dd-0a2a450aacc4-28
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 18:47:58 +0100
Received: from [209.85.221.53] (helo=mail-wr1-f53.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2571ce-f2d2-0a2a450a0019-d155dd35b182-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 18:47:58 +0100
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4ed62c3bb67so700072f8f.3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 09:47:58 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net ([139.47.60.222])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ed325d63a4sm6866278f8f.29.2026.12.18.09.47.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 09:47:57 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797616078; x=1798220878; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hI3xBFbIlfzy9WCl5BImX/m3vZ7ripw5ZBCSxBiZpZs=;
        b=edDUyd9yIQ247jFqNI+iKaHPhH9OHwLNNUvttpknK44hWMl3SKF+RroLMfy0ZQdcIP
         tuPp4jLl3dJGcjCMYnKJrHZHd6WkbfO4S3wFcIjFa9v20ewXuAJ9VRMpwLVpPW7nZEFv
         RshUtNmfxgGKDG7cxZ7LbNDliqO/3yPK+fJwVpDkP71NVqiRzuG6hyYovZrmUlylTCBW
         dKXcd6CVTWWQQtEqcttJh1HDaysDhxWnIbN/aMzODHqsCHiKOiaKRNP0LOQqiJmdCPRI
         hFHHsSm1gg6cpNj7LSTF8KbuLfVC7d/j4sA3t+IE1VzBhyYDbirQeNao8So3AO0bssqe
         McgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616078; x=1798220878;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hI3xBFbIlfzy9WCl5BImX/m3vZ7ripw5ZBCSxBiZpZs=;
        b=IN3zj/KU5d+e5q3oosx/UYk6rbDg5LEzXC3WyF9PSYzEvxQFiieaNdX7bWTJLukEmC
         PtBlhaQt3VWssqwwlfwajnegBJ4d40DTkMQ1Rfw9t3Q7JvM4lCeUyCzPupr/+aB9enNy
         n3ybIUOcp9AhJwxVF0uFThjnQ8JTQbjoeVn8tuDfvcWGNSwjYHQUsUJleceTF5wHu7gP
         1wjit//kCKXeAXnhOMg8qLWnwNB6M4inBBBdiMT9qb40O0k6LUyONlTVVMNdrcqkq+UQ
         MJdXmnWwh4+LoEmZ6e//A97c7yD/ShL13RF3sqwI5MYQr/G4QPxgAiZf68+SqoX3CvSe
         HwKw==
X-Gm-Message-State: AB4q+uF6IVFsh1fjyWSX6MN4bMFLxjiRuckagJAmf5gYCcwHZHfkeGop
	FiNQkag8AglfdeojjWVCe0gt0V2XipvfHnBTcE/xQ17E+ATElNoDL0aoOxrJAg==
X-Gm-Gg: AZFdTZfjqlOoazAb0NnW6QLALPpDtC2049iHoxPvGM+MA5msoHzM8eDXj40ULr3N3IC
	XnvJqJyMhNA4m8jkPmJIIIbQ8YuuSXzU+o5Zij/Ff77yfHUC1wjRN96uffvzyFn84CZWj5/HGe8
	om/X0xVhdkXKwcAKWkLI8IX3Qgx67XUsl+BDDrEuDqw1VVCtgAl96LX6f+PT6GKaoEIg55rwbIk
	niBc01LBAHbji0WAJsTtD3sniHVqYTjaRaBaMQj13CABgG2zGqktYqzu798mkzlkSFI5SbbGv3C
	LUSaoXo/U9i0GULPwKdtSc4rEL64WIEbKY9l6jj7V2HaIrS2sx/P1hRxmLfm3+HsikrOomHs8Up
	XajCLTlmLaBiwnw/GkT3ltf0Gj3Z4eJxRFpkLyqibhLIYlT3wcthS15cNLqD+9miT5D67ZZjdPc
	4J4P7BXhJ4vKF4H4hlcOuMzTUB917bpfF2/CwnTlYz314GhQyuAXACCJAnp7Cd6KUQra6HNar8h
	5q7ThlLfFLmCIvCX8GR4FvTpe0RoY4ng4uwwryphXC4jt4qbj1SVLu5mvq2iZXhg9lpVd+5HD6x
	LAwZX0MdjqfoZVAg51K0JhJp/bJm5L2CRIkEBNQ1E3AGXJEKX5UcvPfKifrq0+0CqQe77tT+jg=
	=
X-Received: by 2002:a05:6000:2486:b0:4ec:39f6:ae06 with SMTP id ffacd0b85a97d-4ec39f6aef5mr10829139f8f.3.1797616077450;
        Fri, 18 Dec 2026 09:47:57 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2] xen/arm: vtimer: update the phys_timer line on CNTP_* writes
Date: Fri, 18 Dec 2026 18:47:25 +0100
Message-ID: <20261218174725.25115-1-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1797616078-51AC4CFC-1EC988CB/0/0
X-purgate-type: clean
X-purgate-size: 3981
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the new vGIC, the phys_timer line is updated at the start of every
trap, so a CNTP_* write is only reflected on the next trap. A guest whose
handler disables the timer with a CNTP_CTL write and then EOIs gets the
interrupt a second time.

The phys_timer state only changes on CNTP_* writes, which always trap,
or in phys_timer_expired(), which already injects. Update the line in
the CNTP_* write handlers instead of on every trap.

Fixes: b9db96f71a74 ("ARM: timer: Handle level triggered IRQs correctly")
Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
---
Changes in v2:
- Drop patch 1
- Keep vtimer_update_irqs() for the virt_timer
---
 xen/arch/arm/vtimer.c | 37 +++++++++++++++++++++++++++++++------
 1 file changed, 31 insertions(+), 6 deletions(-)

diff --git a/xen/arch/arm/vtimer.c b/xen/arch/arm/vtimer.c
index 18f5676158..34fa0e787a 100644
--- a/xen/arch/arm/vtimer.c
+++ b/xen/arch/arm/vtimer.c
@@ -167,6 +167,28 @@ void virt_timer_restore(struct vcpu *v)
     WRITE_SYSREG(v->arch.virt_timer.ctl, CNTV_CTL_EL0);
 }
 
+/**
+ * phys_timer_update_irq() - Refresh the physical timer virtual line level
+ * @v: The vCPU owning the physical timer.
+ *
+ * The level only exists in the emulated timer. If the guest writes a CNTP_*
+ * register, the virtual line has to be updated, and the IRQ queued if it
+ * goes high.
+ */
+static void phys_timer_update_irq(struct vcpu *v)
+{
+    register_t ptimer_ctl = v->arch.phys_timer.ctl;
+
+    if ( !IS_ENABLED(CONFIG_NEW_VGIC) )
+        return;
+
+    /* Filter for the three bits that determine the status of the timer */
+    ptimer_ctl &= (CNTx_CTL_ENABLE | CNTx_CTL_PENDING | CNTx_CTL_MASK);
+
+    vgic_inject_irq(v->domain, v, v->arch.phys_timer.irq,
+                    ptimer_ctl == (CNTx_CTL_ENABLE | CNTx_CTL_PENDING));
+}
+
 static bool vtimer_cntp_ctl(struct cpu_user_regs *regs, register_t *r,
                             bool read)
 {
@@ -199,6 +221,8 @@ static bool vtimer_cntp_ctl(struct cpu_user_regs *regs, register_t *r,
         }
         else
             stop_timer(&v->arch.phys_timer.timer);
+
+        phys_timer_update_irq(v);
     }
     return true;
 }
@@ -233,6 +257,8 @@ static bool vtimer_cntp_tval(struct cpu_user_regs *regs, register_t *r,
                       ? ticks_to_ns(v->arch.phys_timer.cval - boot_count) : 0;
             set_timer(&v->arch.phys_timer.timer, expires);
         }
+
+        phys_timer_update_irq(v);
     }
     return true;
 }
@@ -264,6 +290,8 @@ static bool vtimer_cntp_cval(struct cpu_user_regs *regs, uint64_t *r,
                       ? ticks_to_ns(v->arch.phys_timer.cval - boot_count) : 0;
             set_timer(&v->arch.phys_timer.timer, expires);
         }
+
+        phys_timer_update_irq(v);
     }
     return true;
 }
@@ -373,11 +401,11 @@ static void vtimer_update_irq(struct vcpu *v, struct vtimer *vtimer,
 }
 
 /**
- * vtimer_update_irqs() - update the virtual timers' IRQ lines after a guest run
+ * vtimer_update_irqs() - update the virtual timer's IRQ line after a guest run
  * @vcpu: The VCPU to sync the timer state
  *
- * After returning from a guest, update the state of the timers' virtual
- * interrupt lines, to model the level triggered interrupts correctly.
+ * After returning from a guest, update the state of the virtual timer's
+ * interrupt line, to model the level triggered interrupt correctly.
  * If the guest has handled a timer interrupt, the virtual interrupt line
  * needs to be lowered explicitly. vgic_inject_irq() takes care of that.
  */
@@ -396,9 +424,6 @@ void vtimer_update_irqs(struct vcpu *v)
      */
     vtimer_update_irq(v, &v->arch.virt_timer,
                       READ_SYSREG(CNTV_CTL_EL0) & ~CNTx_CTL_MASK);
-
-    /* For the physical timer we rely on our emulated state. */
-    vtimer_update_irq(v, &v->arch.phys_timer, v->arch.phys_timer.ctl);
 }
 
 /*
-- 
2.56.1


