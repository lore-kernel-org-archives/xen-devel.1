Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106C8606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPzFUwLA
Received: from list by lists.xenproject.org with outflank-mailman.1548254.1722510 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglS5-0004pw-Rk; Thu, 24 Dec 2026 16:14:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548254.1722510; Thu, 24 Dec 2026 16:14:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglS4-0004k5-Mm; Thu, 24 Dec 2026 16:14:00 +0000
Received: by outflank-mailman (input) for mailman id 1548254;
 Thu, 24 Dec 2026 16:13:58 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglS1-0004GY-QW
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglS1-00Fx0Z-7H
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:57 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d447d-e002-0a2a0a5209dd-0a2a45018556-38
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:57 +0100
Received: from [209.85.218.46] (helo=mail-ej1-f46.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44c5-5bcc-0a2a45010019-d155da2edca8-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:57 +0100
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-c598f0c533fso421268266b.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:57 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:56 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128837; x=1798733637; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iLPkNy6mMo9SvEKA1ForNXN9Y0mexycsU6o93/jb+BI=;
        b=aPzFUwLAWI4cDF1Cl7TRwd41zKoXxnBHNun8L4R2aUYnir3J88eFBqmJ6Pf7eJDyOT
         Emj8RJjvozegPnsT1iqo4EME4URtR9+mt28PL08mOoGA4EHe6WfbEHf9DECLKbbzU2ek
         QLAtKyml7/I40wIQr18sMwatInm68TJONQ/yJD0noi1tVVMXCA5qiiJdZa47bQ2Tf8Pl
         qaahHkhBLnLZJHWQ2ZviJRXxkIkXf3+Xbuh3O4FqKIb46Xbee4v8vNIpArN0Q1BlDX/j
         FiMTJ5FCazJ4nhHEu6XOhEPegw0x6NtgHzaRrys+mbXGh5D4Jflj34I48apZnVFCtWZs
         WxDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128837; x=1798733637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iLPkNy6mMo9SvEKA1ForNXN9Y0mexycsU6o93/jb+BI=;
        b=LOt0sDIXFJEqU43Skz7Uk0CoCkDO7ZWyTe6w/UaSBzCU173SuFnK5r4p+b2pnrRtfu
         FhCcJWSQjTV1uoT45jJPy3SXw1vb5qHNRM+4UifNA/1SxWnCaWr+Qy12woNYVOL23Vi8
         fOWk9OQDI7BMq50TlO6gM9EGcWXZVgyLLlrjfhw4Ing6a2x2NRkou6qYLp8Wd9J1zzFU
         VEplR5J1455Z+kZzDt6i/xgej1IXYJT6TVJZVCj4lXyzKeGlzV9Qz+HWBsdLLjhibEaG
         mURd53R8wtKynWb5bJ7A9tZKJAviB/1GNGHxfJGk341EL47bxGfPWf+OOzhzkSUqxfXX
         W/+A==
X-Gm-Message-State: AB4q+uGcGrjDW67+onKRqKyfWyZxkxy7tniqbdm6ABJyOaspjbAGitHB
	PlHy5qlBV5Po0p0R1QKNUO+cG8+Zw16QAawanB37rLJCRROBfrNJ5r8+1LKNCQ==
X-Gm-Gg: AZFdTZdPVSGW6GzA7Lawt149rUlFPm1HrpsSMRx8DVlxKESpa1G257N4z9bVkkVfmev
	lDAMj6YaqB+Ywdg98mX/ma4bgf60PwavOKLOfLqioK1mvz5nJvMZDPgdx0eeucobqJX+iH+NOSW
	g0ZeIo8vMhcfN/TPuHcZ3326aBCwST/Z1anTjYb+qMDhhYYGA0nshMIELiEXkkUKgZAU6nT6tTv
	Gj4bYfR/L0h4fKxs41Rn7tRjuLWUeCtfUUOv+b9U3vFWJzM9r7Ls1CZm9ppflfEk15O3hBgUz1U
	9nBhBv7BnR/Y3N/NSkFrzPRGy1hDHBIVKtsOyTL7+/TK6b3IvshKBFLXmFJpm4/SZhRXDeasCNk
	tH7yTWKxj7WJK0+8J6xPOg6sCHye5v5/BEmYjbYpPx0DBRCLtxFpxcXgkNvStWoueZIO3PXakou
	D07p46Unqt4QtmqJLq6X57mgVlGuaMRn5D3cEMVTXOWttilq788nbijSIHK3iH1xWUbINs7t1Vv
	3DCnM/mFTtMjWgbC8xrNU2YDThHcE8Ou9dyKUUhxcT6zuOoASA4wnOWB+6H6HBI+iFBsOI5syse
	5yPmUOClFSrwcRJQG+hqs2HEmZyXvWO1Pvl5Tcuuo0esVurozTpNQrNZiubKB2m+HzaLaM+eLJF
	iL6XaCRAQF6O2Ig==
X-Received: by 2002:a17:907:d310:b0:c52:7613:9b3e with SMTP id a640c23a62f3a-c59ea810e6dmr587979866b.18.1798128836556;
        Thu, 24 Dec 2026 08:13:56 -0800 (PST)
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
Subject: [PATCH v5 18/39] xen/riscv: add guest load emulation for trapped MMIO accesses
Date: Thu, 24 Dec 2026 17:12:52 +0100
Message-ID: <3f50ecf7cef09f02f9f751ba13f6aaa61d50b819.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1798128837-BD8E95FD-05A5C1A1/0/0
X-purgate-type: clean
X-purgate-size: 6620
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement emulate_load() on top of the decoding interface introduced by
the previous patch: fetch the trapped instruction, decode it, dispatch
the access to a registered MMIO handler via do_mmio(), write the result
back into the destination register and step over the instruction.

Xen dispatches MMIO synchronously to an in-hypervisor handler, so unlike
KVM RISC-V there is no userspace exit/return step and no equivalent of
the kvm_io_bus_read() / KVM_EXIT_MMIO / kvm_riscv_vcpu_mmio_return()
split; the result is consumed in place.

Sign and zero extension are done here rather than in the handlers: a
shift pair drops whatever lies above the access width in the value read
and, for a signed load, sign-extends it, so a handler need only report
the value it read.

At the moment vINTC is the only backend registered with the MMIO
dispatch, so in practice this only covers vINTC traps. An access which
is misaligned or which the device rejects gets an access fault injected
into the guest, as h/w would raise one. An access which no handler
claims currently crashes the domain; injecting an access fault for it
too is left for later.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v5:
 - Don't add the Reviewed-by: Baptiste Le Duc and the Acked-by: Jan
   Beulich gave for v4: the access fault injected on -EIO is new.
 - As suggested by Baptiste Le Duc, inject an access fault into the guest
   when the device rejects the access (-EIO), as h/w does.
 - Reword the comment on a load into x0.
 - Use insn_fetch(), the new name of insn_fetch_faulted(), which now
   returns true once the instruction has been obtained.
 - Obtain the guest's XLEN once, give up if it is unknown, and pass it to
   insn_fetch() as well as to decode_ldst_insn().
 - Update the commit message for the access fault now injected on -EIO.
---
Changes in v4:
 - Drop the bits above the access width from the value read for an
   unsigned load too, so that a handler need not clear them itself.
 - Update the commit message accordingly.
---
Changes in v3:
 - Shorten the comment above "if ( di.reg )" by dropping redundant part.
 - s/sizeof(unsigned long)/sizeof(info.data) in emulate_load().
 - Zero-initialize di, as decode_ldst_insn() expects it to start out zeroed.
 - Adjust to guest_gpr() taking the decoded instruction rather than a bare
   register number.
---
Changes in v2:
 - Move the emulation code to the new arch/riscv/emulate.c, leaving traps.c
   with trap dispatch only.
 - Split the patch up: struct decoded_insn and the decoding helpers are
   introduced by "xen/riscv: introduce the interface for trapped instruction
   decoding" and filled in by "xen/riscv: implement trapped instruction
   decoding", so only emulate_load() itself is left here.
 - do_mmio() is no longer defined alongside emulate_load(); it now lives in
   mmio.c, next to the dispatch it drives.
 - Don't write the result of a load into x0. SET_RD() wrote rd
   unconditionally, so a load into x0 clobbered regs->zero and broke the
   invariant that it reads as zero when x0 is a source operand elsewhere.
 - Recognize the XLEN=64-only encodings by the guest's effective XLEN
   (guest_xlen()) rather than by Xen's own (CONFIG_RISCV_32). Besides those
   encodings simply being reserved on RV32, the compressed ones are ambiguous
   there: C.LD and C.FLW share the encoding 0x6000 (mask 0xe003), and likewise
   C.SD/C.FSW, C.LDSP/C.FLWSP and C.SDSP/C.FSWSP.
 - Take the faulting address from struct guest_fault, filled in by
   resolve_faulting_gpa(), rather than from get_faulting_gpa().
 - Drop the description of a fault taken while re-reading the trapped
   instruction: that code is now in the patch implementing
   fetch_trapped_insn(), where a G-stage fault is reported to the guest as
   CAUSE_FETCH_ACCESS instead of hitting a BUG_ON().
 - Update the commit message accordingly.
---
---
 xen/arch/riscv/emulate.c | 55 +++++++++++++++++++++++++++++++++++-----
 1 file changed, 48 insertions(+), 7 deletions(-)

diff --git a/xen/arch/riscv/emulate.c b/xen/arch/riscv/emulate.c
index b284acfc38c7..937a32a292bd 100644
--- a/xen/arch/riscv/emulate.c
+++ b/xen/arch/riscv/emulate.c
@@ -14,6 +14,7 @@
 #include <asm/current.h>
 #include <asm/emulate.h>
 #include <asm/guest_access.h>
+#include <asm/mmio.h>
 #include <asm/processor.h>
 #include <asm/regs.h>
 #include <asm/riscv_encoding.h>
@@ -422,14 +423,47 @@ static bool decode_ldst_insn(struct decoded_insn *di, unsigned int xlen)
 
 static int emulate_load(const struct guest_fault *gf)
 {
-    /* Transient, until the helpers gain their users. */
-    (void)advance_pc;
-    (void)guest_xlen;
-    (void)guest_gpr;
-    (void)insn_fetch;
-    (void)decode_ldst_insn;
+    struct cpu_user_regs *regs = gf->regs;
+    mmio_info_t info = { .is_write = false };
+    struct decoded_insn di = {};
+    unsigned int xlen = guest_xlen(regs);
+    unsigned int shift;
+    int rc;
 
-    return -EOPNOTSUPP;
+    /* The guest's XLEN couldn't be determined (see guest_xlen()). */
+    if ( !xlen )
+        return -EOPNOTSUPP;
+
+    /* A fault taken re-reading the instruction is redirected to the guest. */
+    if ( !insn_fetch(gf, xlen, &di) )
+        return 0;
+
+    if ( !decode_ldst_insn(&di, xlen) || di.is_write )
+        return -EOPNOTSUPP;
+
+    shift = BITS_PER_BYTE * (sizeof(info.data) - di.len);
+
+#ifdef EMULATE_LOAD_DEBUG
+    gdprintk(XENLOG_DEBUG, "pc=%#lx, addr=%#"PRIpaddr", len=%u, shift=%u\n",
+             regs->sepc, gf->gpa, di.len, shift);
+#endif
+
+    rc = do_mmio(&info, gf->gpa, di.len);
+    if ( rc )
+        return rc;
+
+    /*
+     * Per the ISA, x0 always holds zero: a load into it still takes place,
+     * but its result is discarded, and regs->zero has to stay 0.
+     */
+    if ( di.reg )
+        *guest_gpr(regs, &di) = di.is_unsigned
+                                ? (info.data << shift) >> shift
+                                : (long)(info.data << shift) >> shift;
+
+    advance_pc(regs, di.insn_len);
+
+    return 0;
 }
 
 static int emulate_store(const struct guest_fault *gf)
@@ -535,6 +569,13 @@ void handle_guest_page_fault(struct cpu_user_regs *regs, unsigned long cause)
         break;
     }
 
+    /* The device rejected the access: inject an access fault, as h/w does. */
+    if ( rc == -EIO )
+    {
+        inject_access_fault(&gf);
+        return;
+    }
+
  out:
     if ( rc )
         domain_crash(current->domain,
-- 
2.56.1


