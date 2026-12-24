Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD1B606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rr2yTaUM
Received: from list by lists.xenproject.org with outflank-mailman.1548245.1722475 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglS0-0003v4-2c; Thu, 24 Dec 2026 16:13:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548245.1722475; Thu, 24 Dec 2026 16:13:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRz-0003u0-JV; Thu, 24 Dec 2026 16:13:55 +0000
Received: by outflank-mailman (input) for mailman id 1548245;
 Thu, 24 Dec 2026 16:13:53 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglRx-0003M8-5H
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglRw-00EYON-I4
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:52 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b5-bab6-0a2a0a5309dd-0a2a450bc3b4-20
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:52 +0100
Received: from [209.85.218.42] (helo=mail-ej1-f42.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44c0-c87a-0a2a450b0019-d155da2aad30-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:52 +0100
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c525b413cceso493957766b.1
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:52 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:51 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128832; x=1798733632; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qZtH0Yv4/5MAGqK+AYz7h1Kh/yKL4Pt3FftvCkIxMdc=;
        b=Rr2yTaUMOXTBXq54MooTTARL/5l8ZolhVkpOyMFrobnWMeN+c8Z5w1DpOf9dfWXHW0
         GaDQGmeAypmFHQitAEk/JSzfk/8tuvgrL1088ksm7NJ/ZECiQuVDx6wC+5e4S9r72HJ1
         w5Qd1GHXb5bpUH7KeKf6pK/uiSlHZN3En6IgeCxe1XnHGCGDWrXrF5NY5Zgrsqm+2Hk+
         /PSrGrzqdgVf6bilkKxC++Xs4kMY+W7Bc05jQyeHvEjJDQQQ5dasysJ/VSbgt5LGUnPQ
         u72POBrmc1jFz/OlaKBu/s62nE37ganDHpQczRpck0LIL8ygMF6htOd5xscauL+ddAOh
         8DZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128832; x=1798733632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qZtH0Yv4/5MAGqK+AYz7h1Kh/yKL4Pt3FftvCkIxMdc=;
        b=YrahjTJb/F+UZSSSMaHEizzCUYDirDg3bsdHxC+u18fUpUu7wlGrU6kQi3MpKpIvwq
         nfIujdt+MULcbxZVF+tVSFvs9nE0uLovorhVUbfLISF0ZgPPy7H53ondPCjhqDQS2uzu
         FKA2H8l6mRRaxOBRHSneEoxyyfoSMDBcIE+N+MIF3QXC1fFoUKuZZa5JjAgEzYwNpW0d
         pmV+qsLf3k37DXn9N0gqhqP4mVwea5TKWujpIh364bzcIaEnoWN5tbSD+sxwY6R5ZvqX
         qHw8ptt01q8fO/sdmfoQ7/wv++/5x0iqsRAy/VjR39CyYG2S8NkPefNVOyXUblhieuFq
         JvRg==
X-Gm-Message-State: AB4q+uGMAJMxsfZ3ph03EHLWP9W96VeOsgl1qPcnn0JrG18tOBB9mp0I
	71NIX2G4PG9ArH59Cku3r3zMoUuvvKIT5doltcMOvV7ylXc3nOB/ie3u00R+9A==
X-Gm-Gg: AZFdTZeM3d8GaN4J9glFvGuSDwuy8QpyvQrqKOZaTOCiN+OWRdHxqQfPR5yTdjB7w0U
	rx8GH2koqF1CyF62OpisRmM0kRy+Wte6JBi6ftVR015g6e8CvvSa5i19+A3aN3t4o9p7y0XKKRS
	8uWD7BimjIJnkHEvrni2dvufIh8ox8+cZRkzvWj0WhhhnDHyr7KnkraRzYpm0qxbCpn21B6D0Ho
	ycWo+c3aLkRmPwSAWYuRCynVbnrEufeTMtmJlKXVlqvYd86yFYHiC8pVn52AobCXuSwVSXO20D1
	9lCJA5UxPLnegT2nRuIMRSto16nSy9aoKnvZNAR5N4VfBlWFRsDfE7TFVYCKj6WbTbQmGz3NrZl
	9rzhWtkY5x8WDTnffN76ER0Zzf4v3SEln8fKn6BlhZiXSRnzwyFO1Si7yqMR8fKTJKJ6Yl+JzXI
	T0qWez/AeL29eSWvRktMeizJxFHlG34MPoQ2aOBStbukty4/00F3stCYBTGddMAgVULeKHkn8Nu
	O/FMSHwyfxJi9sIm4kYQraDXY0EUmwycRSPhUK/Kou+lhUXhxh5J9Qo70ivaNhBprZWPXuw2zLO
	l5QL9pHrdsHd6AO+q02KTC3w6aGj1uUSiL81rxu1UjQoygDY1/Vqrh3GuwrrCuzD+pzujcn/Xg9
	xRJWGjAFow7Ggeg==
X-Received: by 2002:a17:906:4fca:b0:c55:8b99:e60b with SMTP id a640c23a62f3a-c59ea92bb2bmr601256266b.48.1798128831904;
        Thu, 24 Dec 2026 08:13:51 -0800 (PST)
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
Subject: [PATCH v5 13/39] xen/riscv: implement trap redirection to a guest
Date: Thu, 24 Dec 2026 17:12:47 +0100
Message-ID: <7554d953c51acf24b405678f4d38f401cf8c06f5.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1798128832-F776564D-D0B60FE2/0/0
X-purgate-type: clean
X-purgate-size: 5816
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two kinds of traps can't or shouldn't be handled by the hypervisor and
have to be reflected to the guest's own S-mode trap handler instead:
- Traps Xen takes on the guest's behalf, such as those taken by the
  hlv/hlvx sequences Xen uses to access guest memory.
- Access faults handle_guest_page_fault() injects for a guest-page
  fault that can never become an emulated access.

Implement trap_redirect(), until now a BUG_ON() placeholder, for that
purpose. It makes the trap appear to the guest as if it had been taken
directly in VS-mode: the trap information is transferred to the guest's
virtual supervisor CSRs and the vCPU is resumed at its exception vector in
supervisor mode, following the trap entry rules of the RISC-V privileged
specification.

The implementation is based on kvm_riscv_vcpu_trap_redirect() from Linux,
with a few deviations:
 - The function reads and writes physical VS-mode CSRs, so it is only
   meaningful for the currently running vCPU. Instead of taking a
   struct vcpu argument, it always operates on current.
 - The MODE field of vstvec is masked off explicitly when computing the
   exception target PC (exceptions always vector to BASE), rather than
   relying on the hardwired zero bit of sepc to drop it on VM entry.
 - Assertions document the preconditions: the trap must have been taken
   from virtualized mode (hstatus.SPV set), and only synchronous
   exceptions may be redirected - interrupts must be injected via hvip
   instead, so that the hardware performs VS-mode trap entry itself,
   respecting vsstatus.SIE and vectored vstvec dispatch.

STVEC_MODE_DIRECT and STVEC_MODE_VECTORED are unused for now and are
added only for completeness alongside STVEC_MODE_MASK.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Changes in v5:
 - Use guest_mode(), which staging now implements, instead of
   open-coding the check of hstatus.SPV.
---
Changes in v4:
 - Add extra tab to definition of STVEC_MODE_MASK.
 - Add Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>.
---
Changes in v3:
 - Update the commit message.
 - Drop STVEC_BASE_MASK for now and use ~STVEC_MODE_MASK instead.
---
Changes in v2:
 - Add new defines STVEC_*. The STVEC_MODE_DIRECT/_VECTORED values are
   currently unused and were included because riscv encoding header is a
   spec mirror full of unused encodings.
 - Use STVEC_BASE_MASK instead of open-coding it.
 - Rename riscv_vcpu_trap_redirect() to trap_redirect(): unlike its KVM
   counterpart the function takes no vCPU argument, it implicitly operates
   on current, so "vcpu" in the name describes nothing.
---
 xen/arch/riscv/include/asm/riscv_encoding.h |  5 ++
 xen/arch/riscv/traps.c                      | 51 ++++++++++++++++++++-
 2 files changed, 55 insertions(+), 1 deletion(-)

diff --git a/xen/arch/riscv/include/asm/riscv_encoding.h b/xen/arch/riscv/include/asm/riscv_encoding.h
index 0475a01b983b..09afb1db65c7 100644
--- a/xen/arch/riscv/include/asm/riscv_encoding.h
+++ b/xen/arch/riscv/include/asm/riscv_encoding.h
@@ -107,6 +107,11 @@
 #define SIP_SSIP			MIP_SSIP
 #define SIP_STIP			MIP_STIP
 
+/* stvec/vstvec: MODE is bits [1:0], BASE is bits [XLEN-1:2] */
+#define STVEC_MODE_MASK			_UL(0x3)
+#define STVEC_MODE_DIRECT		_UL(0x0)
+#define STVEC_MODE_VECTORED		_UL(0x1)
+
 #define PRV_U				_UL(0)
 #define PRV_S				_UL(1)
 #define PRV_M				_UL(3)
diff --git a/xen/arch/riscv/traps.c b/xen/arch/riscv/traps.c
index 1af5c4fea2b5..85de95673498 100644
--- a/xen/arch/riscv/traps.c
+++ b/xen/arch/riscv/traps.c
@@ -17,6 +17,7 @@
 #include <asm/extable.h>
 #include <asm/intc.h>
 #include <asm/processor.h>
+#include <asm/regs.h>
 #include <asm/riscv_encoding.h>
 #include <asm/traps.h>
 #include <asm/vsbi.h>
@@ -310,5 +311,53 @@ enum mc_disposition arch_do_multicall_call(struct mc_state *state)
 
 void trap_redirect(const struct trap_info *trap)
 {
-    BUG_ON("unimplemented");
+    struct cpu_user_regs *regs = vcpu_guest_cpu_user_regs(current);
+    unsigned long vsstatus = csr_read(CSR_VSSTATUS);
+
+    /*
+     * Redirecting a trap makes sense only if the trap was taken from
+     * virtualized mode, i.e. sret is going to return to VS-mode.
+     */
+    ASSERT(guest_mode(regs));
+
+    /*
+     * Only synchronous exceptions can be redirected. Interrupts must be
+     * injected via hvip instead, so that the hardware itself performs
+     * VS-mode trap entry, respecting vsstatus.SIE and the vectored
+     * dispatch (BASE + 4 * cause) if vstvec is configured so.
+     */
+    ASSERT(!(trap->scause & CAUSE_IRQ_FLAG));
+
+    /* Change Guest SSTATUS.SPP bit */
+    vsstatus &= ~SSTATUS_SPP;
+    if ( regs->sstatus & SSTATUS_SPP )
+        vsstatus |= SSTATUS_SPP;
+
+    /* Change Guest SSTATUS.SPIE bit */
+    vsstatus &= ~SSTATUS_SPIE;
+    if ( vsstatus & SSTATUS_SIE )
+        vsstatus |= SSTATUS_SPIE;
+
+    /* Clear Guest SSTATUS.SIE bit */
+    vsstatus &= ~SSTATUS_SIE;
+
+    /* Update Guest SSTATUS */
+    csr_write(CSR_VSSTATUS, vsstatus);
+
+    /* Update Guest SCAUSE, STVAL, and SEPC */
+    csr_write(CSR_VSCAUSE, trap->scause);
+    csr_write(CSR_VSTVAL, trap->stval);
+    csr_write(CSR_VSEPC, trap->sepc);
+
+    /*
+     * Set Guest PC to Guest exception vector.
+     *
+     * vstvec's MODE field is not part of the address. Exceptions always
+     * target BASE regardless of MODE, so mask it off explicitly instead of
+     * relying on the hardwired zero bit of sepc to drop it.
+     */
+    regs->sepc = csr_read(CSR_VSTVEC) & ~STVEC_MODE_MASK;
+
+    /* Set Guest privilege mode to supervisor */
+    regs->sstatus |= SSTATUS_SPP;
 }
-- 
2.56.1


