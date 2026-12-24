Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB024606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woGA86k1
Received: from list by lists.xenproject.org with outflank-mailman.1548252.1722496 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglS3-0004P0-BA; Thu, 24 Dec 2026 16:13:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548252.1722496; Thu, 24 Dec 2026 16:13:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglS2-0004Mt-BS; Thu, 24 Dec 2026 16:13:58 +0000
Received: by outflank-mailman (input) for mailman id 1548252;
 Thu, 24 Dec 2026 16:13:56 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglRz-0003w5-V6
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglRz-00Fx0Z-Bs
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:55 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44bf-e002-0a2a0a5209dd-0a2a450c8836-4
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:55 +0100
Received: from [209.85.218.51] (helo=mail-ej1-f51.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44c3-f479-0a2a450c0019-d155da33c518-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:55 +0100
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c521de65d01so419001666b.1
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:55 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:54 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128835; x=1798733635; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rkij+rq33JuoV2rh1qzVEDOk4CPJ+t3sJOjZwPy0gMQ=;
        b=woGA86k1D/DrBGHXfckRdakT4trm2oZz6Nhozz6xQRajCIBcucPHXX30BlSB+Ukqxc
         0pZFlZxfo8NJVt5/+9uS5cV+vLU562ODRd/5aEn7Q3TDXsxKvipmbUwAn2PYWAd5iYr7
         tnNIdAnViJu18R6jE5XysC3jnyOCADsxkpZNwb/OnbNaqHYlSQpGxQmcaFjQK71g2WQV
         2B1RDPguaLdIwNVahnttkUsWyLYFnq59KhrroFqlSLaTV5KN8aXdkcNLunk0uPQl+0QN
         o5Afzx10de3L9uGgqFIzfzUqOoT8ShohVF3sNDr/5YrAGZvaHCkyrK4AavChqCEjuZTL
         jFLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128835; x=1798733635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rkij+rq33JuoV2rh1qzVEDOk4CPJ+t3sJOjZwPy0gMQ=;
        b=T2Wd1wY/aqOvoSmafsywA+5klw7PS1e0v2m0XOlL6g1BxrsOD/0M76H8x8hufC4khw
         ZdTLxsQF00TDK6cf+Ot+CezSb0BVRdBXECWmq3dXvhubru0+/TqdY0hdE5qXaCi05hzN
         tQIXvz0kP1qvNDQfqvszvZDhm7WM4q/yz0zzf8ZiUaCx65xM3jPR4U1p++ca6dON6Adu
         Vx0r7v/cdAXLOu3bsMZa801mdzwndB11Qvw5DXegV9QzHXLm6Oe2W1LN4UQWvYUbVIUv
         CxF/+DAZJ3xUdbpAenpVoTfb0gyTKpPbq5bEfUllJ8NQ/v4A9j+8MUqa2hkiD0t++zEo
         jXPg==
X-Gm-Message-State: AB4q+uFmLrD6iVDF5mgincBB7F30BtLxc2DnjDdE2GRV8AtbjbvkrDXM
	JScL+vTEzDF5wyIKeQ/oCgOSZQBFJOlwgWFzqmmv48lBNiiHaq+ofQFrIcuVEg==
X-Gm-Gg: AZFdTZcp6zXLeqFwMu5yuwAfHk1pW+qnX3yRf/m090QtskRpfJKKDswq2kEC4upJACY
	DgYhKJyEJ6Zgiw8qHU0ldJE/zrVOZm6b6KwwbaHjObkSA54qJUcbzWAd3SQTInBNd+ddvCJDt1p
	Ug74tWNPB4B5hBf1WTiIl308IO/dQHkyN1dlhQLx8XMZVZ6s6hd5J5+w1NhBE1kdiL0GV55Kzv0
	SF2SEbkUzlI0sjotqh2w4IwbXSP4l5jl49WJuFp+91zJu3hJG59ne5HOewScKhSIgxNPMNd3UCr
	VFUVisGNdqPL+CiS8o6VGPnMKtoyqttJzxosYhP3Pv3PETyxTkSyyyVEbqnhUYI8WEHUYarfIJI
	syGk/+XRyWHr8KzbOp8/TPNVrRrzlLHPmzexfjmUXs1Oboxy5l4S2lnDdVDL3L2zXHMz3EDMFkh
	DNmtt2xe6Jk0h/1f4xQ6CM9FEWZh4k37r1iiJ93YQ27KbZQmpZck2vWdczfLgX4pAf4olmCPHh0
	ijc55saz16L4O3dTJARdQPsTyvBVVork3q4MNZPEiU46/GyqnEzagx/FwN9LKeyLSPMOWs0tWN3
	M96WhFHaB1ymvKCGyZEFyspLDw+AwGekrI1V5Auq6qb1/xdyAAs7o9pCUhsLMUVQk1QJCbJeI0O
	12O6qPH3NenuO9w==
X-Received: by 2002:a17:907:9488:b0:c54:cfb7:892d with SMTP id a640c23a62f3a-c59ea82c13fmr619409866b.32.1798128834743;
        Thu, 24 Dec 2026 08:13:54 -0800 (PST)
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
Subject: [PATCH v5 16/39] xen/riscv: add guest instruction read helper
Date: Thu, 24 Dec 2026 17:12:50 +0100
Message-ID: <1891821f70292cad88882bab4d4dbe1cef4d06c6.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1798128835-774D7A5B-665617F9/0/0
X-purgate-type: clean
X-purgate-size: 11763
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce read_guest_insn() to allow Xen to safely read an instruction
from guest memory using HLVX instructions while reliably capturing trap
context.

This is required for instruction fetch emulation and MMIO decoding, where
Xen must inspect guest memory that may not be directly accessible and may
fault.

The implementation is based on the instruction read of
kvm_riscv_vcpu_unpriv_read() from Linux, with these deviations:
- HLVX translates the guest address through the live vsatp/hgatp CSRs,
  i.e. through the address space of the currently running vCPU, so the
  function can only be called safely for current. Instead of taking a
  struct vcpu argument, it always operates on current directly.
- Only the HLVX accesses themselves are done in asm(); checking for a
  compressed encoding and combining the two halfwords are left to C.
- No data read is provided: nothing needs one yet, and it would need a
  size and the guest's XLEN rather than Xen's.
- The addresses read are taken modulo 2^XLEN of the guest, which may be
  narrower than Xen's: the spec doesn't say whether HLVX does so itself.

do_trap() looks up the exception table for any trap taken in Xen
context, so a fault of these accesses reaches its fixup. Update the
comments there, which still name only probing accesses and say that Xen
can't take a guest page fault itself.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v5:
 - Report an access fault taken while reading an instruction as an
   instruction access fault, as is already done for a page fault.
 - Leave only the hlvx.hu accesses in asm(), each done by the new
   read_guest_insn_parcel(), and check for a compressed encoding with
   INSN_IS_16BIT() and combine the two parcels in C.
 - Drop reading a machine word, which has no user, together with
   @read_insn, and rename read_guest() to read_guest_insn().
 - Update the commit message.
 - Take the guest's XLEN and read at the addresses modulo 2^XLEN: the spec
   doesn't say whether hlvx does so for a guest narrower than Xen.
 - Rename from "xen/riscv: add guest memory read helper", as only
   instructions are read now.
---
Changes in v4:
 - Update the comments in do_trap() on the exception table lookup and
   on the guest page fault case. "xen/riscv: look up the exception table
   for any trap taken in Xen context" used to do that, but went to
   staging without it.
 - Move the comment describing read_guest() to its declaration in
   asm/guest_access.h.
 - Explain the check of bits[1:0] of the first halfword fetched by
   read_guest().
---
Changes in v3:
 - Rename riscv_read_guest() to read_guest().
 - Document that @trap must be zero-initialised by the caller: it is
   written only when an access faults, so trap->scause == 0 on return is
   what tells the caller that the read succeeded.
 - Drop the ASSERT() on hstatus.SPV: vcpu_guest_cpu_user_regs(current)
   is the guest frame whatever context Xen is in, so SPV is always set in
   it and the check couldn't catch a call made from a nested trap. State
   in the comment above read_guest() that it must not be called from a
   nested trap taken in HS-mode instead.
 - Declare read_guest() in asm/guest_access.h.
---
Changes in v2:
 - Rename riscv_vcpu_unpriv_read() to riscv_read_guest() and make the guest
   address the first parameter. "unprivileged" described how hlv/hlvx perform
   the access rather than what the helper is for, and "unprivileged guest"
   reads as a synonym for DomU although the helper works for any domain.
 - Drop the hstatus save/restore and the local_irq_save() protecting it:
   hstatus already belongs to the vCPU which trapped, as Xen never installs
   a value of its own and does not reschedule before returning to the guest.
   ASSERT() hstatus.SPV in the saved copy instead, which also documents that
   the helper is only usable while handling a trap from a guest.
 - Poison val with ~0UL and make [val] "+&r": the fixup for the first access
   resumes past the loads without writing it, so a caller which checks
   trap->scause is no longer handed an uninitialized value.
 - Describe the trap_info write with a "+m" (*trap) operand instead of a
   "memory" clobber; the exception handler writes that structure and nothing
   else.
 - Combine the two halfwords with slli/or instead of sll/add, and use bnez
   for the instruction length check.
 - Turn the hlv.d/hlv.w selection into #if/#elif with an #error default,
   rather than silently using hlv.w for anything that is not RV64.
 - Document that at most two halfwords are fetched, i.e. that encodings
   wider than 32 bits are unsupported and cannot be completed by calling the
   helper again at guest_addr + 4, since the length check would then be
   applied to a continuation halfword.
---
---
 xen/arch/riscv/guestcopy.c                | 61 +++++++++++++++++++++++
 xen/arch/riscv/include/asm/guest_access.h | 29 +++++++++++
 xen/arch/riscv/traps.c                    | 13 +++--
 3 files changed, 98 insertions(+), 5 deletions(-)

diff --git a/xen/arch/riscv/guestcopy.c b/xen/arch/riscv/guestcopy.c
index 8a89212e0bea..97616cbf44c9 100644
--- a/xen/arch/riscv/guestcopy.c
+++ b/xen/arch/riscv/guestcopy.c
@@ -6,6 +6,7 @@
 #include <xen/string.h>
 
 #include <asm/guest_access.h>
+#include <asm/traps.h>
 
 #define COPY_from_guest     0U
 #define COPY_to_guest       BIT(0, U)
@@ -114,3 +115,63 @@ unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
     return copy_guest(buf, gpa, len, GPA_INFO(d),
                       COPY_to_guest | COPY_gpa);
 }
+
+/*
+ * Read the 16-bit instruction parcel at @addr with hlvx.hu. On a fault,
+ * @trap is filled in and ~0 is returned.
+ */
+static unsigned long read_guest_insn_parcel(unsigned long addr,
+                                            struct trap_info *trap)
+{
+    unsigned long val = ~0UL;
+
+    asm volatile ( "\n"
+        "1: hlvx.hu %[val], (%[addr])\n"
+        "2:\n"
+        ASM_EXTABLE_TRAP_INFO(1b, 2b, %[ti])
+        : [val] "+&r" (val), "+m" (*trap)
+        : [addr] "r" (addr), [ti] "r" (trap) );
+
+    return val;
+}
+
+unsigned long read_guest_insn(unsigned long guest_addr, unsigned int xlen,
+                              struct trap_info *trap)
+{
+    unsigned long mask, val;
+
+    ASSERT(xlen && xlen <= BITS_PER_LONG);
+
+    /*
+     * The guest's addresses are taken modulo 2^XLEN, XLEN being its own. The
+     * spec doesn't say whether hlvx does so where that is narrower than Xen's,
+     * so do it here: bits of @guest_addr above XLEN are to be ignored, and
+     * the address of the second parcel has to wrap around as the guest's
+     * own fetch would.
+     */
+    mask = GENMASK(xlen - 1, 0);
+
+    /*
+     * hlvx uses hstatus.SPVP for the privilege of the access, and the live
+     * vsatp/hgatp for the translation. Xen never installs a value of its own
+     * in hstatus (it is only saved on trap entry and restored before sret)
+     * and it doesn't reschedule before returning to the guest, so all three
+     * still belong to the vCPU which trapped.
+     */
+    val = read_guest_insn_parcel(guest_addr & mask, trap);
+
+    if ( !trap->scause && !INSN_IS_16BIT(val) )
+        val |= read_guest_insn_parcel((guest_addr + 2) & mask, trap) << 16;
+
+    /*
+     * Although HLVX instructions' explicit memory accesses require execute
+     * permissions, they still raise the same exceptions as other load
+     * instructions, rather than raising fetch exceptions instead.
+     */
+    if ( trap->scause == CAUSE_LOAD_PAGE_FAULT )
+        trap->scause = CAUSE_FETCH_PAGE_FAULT;
+    else if ( trap->scause == CAUSE_LOAD_ACCESS )
+        trap->scause = CAUSE_FETCH_ACCESS;
+
+    return val;
+}
diff --git a/xen/arch/riscv/include/asm/guest_access.h b/xen/arch/riscv/include/asm/guest_access.h
index e94aa838a3e7..ea9c7906e854 100644
--- a/xen/arch/riscv/include/asm/guest_access.h
+++ b/xen/arch/riscv/include/asm/guest_access.h
@@ -5,6 +5,7 @@
 #include <xen/types.h>
 
 struct domain;
+struct trap_info;
 
 unsigned long raw_copy_to_guest(void *to, const void *from, unsigned len);
 unsigned long raw_copy_from_guest(void *to, const void *from, unsigned len);
@@ -25,6 +26,34 @@ unsigned long raw_clear_guest(void *to, unsigned int len);
 unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
                                  unsigned long len);
 
+/*
+ * Read an instruction from guest memory
+ *
+ * @guest_addr: Guest address to read
+ * @xlen: Effective XLEN of the guest, 32 or 64. The addresses read are taken
+ *        modulo 2^XLEN, as by the guest's own fetch.
+ * @trap: Output pointer to trap details if something went wrong during read.
+ *        It must be zero-initialised by the caller: it is written only when
+ *        an access faults, so trap->scause == 0 on return is what tells the
+ *        caller that the read succeeded.
+ *
+ * The hlvx instructions translate guest_addr through the live
+ * vsatp/hgatp CSRs, so the read is only meaningful for the address
+ * space of the currently running vCPU. It must therefore only be called
+ * while handling a trap taken from that vCPU, never from a nested trap
+ * taken in HS-mode, which may have interrupted Xen at a point where
+ * hstatus, vsatp or hgatp don't belong to the vCPU.
+ *
+ * At most two halfwords are fetched, i.e. encodings wider than 32 bits are
+ * not supported. Such an encoding cannot be completed by calling this
+ * function again at @guest_addr + 4: the length check is applied to the
+ * first halfword read, which would then be a continuation of the
+ * instruction rather than its opcode. It is up to the caller to reject
+ * anything that is neither a 16- nor a 32-bit encoding.
+ */
+unsigned long read_guest_insn(unsigned long guest_addr, unsigned int xlen,
+                              struct trap_info *trap);
+
 #endif /* RISCV_GUEST_ACCESS_H */
 /*
  * Local variables:
diff --git a/xen/arch/riscv/traps.c b/xen/arch/riscv/traps.c
index 85de95673498..26467182de5f 100644
--- a/xen/arch/riscv/traps.c
+++ b/xen/arch/riscv/traps.c
@@ -198,9 +198,11 @@ void do_trap(struct cpu_user_regs *cpu_regs)
     bool from_guest = cpu_regs->hstatus & HSTATUS_SPV;
 
     /*
-     * A synchronous trap taken in Xen context may come from a probing access
-     * like csr_read_safe(), covered by an exception table entry which resumes
-     * execution past the faulting instruction.
+     * A synchronous trap taken in Xen context may come from an access done on
+     * a vCPU's behalf, e.g. the hlvx accesses in read_guest_insn(),
+     * or from a probing access like csr_read_safe(). Both are covered by
+     * exception table entries which record the fault details for the caller
+     * and resume execution past the faulting instruction.
      *
      * Traps taken from the guest must never be fixed up: sepc is then a guest
      * address, which the guest could point at an address listed in the
@@ -231,8 +233,9 @@ void do_trap(struct cpu_user_regs *cpu_regs)
     case CAUSE_LOAD_GUEST_PAGE_FAULT:
     case CAUSE_STORE_GUEST_PAGE_FAULT:
         /*
-         * Xen doesn't access guest memory, so it can't take a guest page
-         * fault itself: only a guest can get here.
+         * A guest page fault taken in Xen context comes from an hlv/hlvx
+         * access made on a vCPU's behalf and is dealt with by the
+         * fixup_exception() above, so only a guest can get here.
          */
         BUG_ON(!from_guest);
 
-- 
2.56.1


