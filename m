Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE78A606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zr3O4C9m
Received: from list by lists.xenproject.org with outflank-mailman.1548242.1722467 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRy-0003aD-Dx; Thu, 24 Dec 2026 16:13:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548242.1722467; Thu, 24 Dec 2026 16:13:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRx-0003X3-VA; Thu, 24 Dec 2026 16:13:53 +0000
Received: by outflank-mailman (input) for mailman id 1548242;
 Thu, 24 Dec 2026 16:13:52 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglRw-00038Y-4M
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglRv-00BzID-HT
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:51 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b9-2eae-0a2a0a5409dd-0a2a4508bef2-8
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:51 +0100
Received: from [209.85.218.48] (helo=mail-ej1-f48.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44bf-f659-0a2a45080019-d155da30f0fb-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:51 +0100
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c598e30a5a8so429898266b.2
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:51 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:50 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128831; x=1798733631; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0LZXXdILJ94u7vnVGbBT2q81iLxMMi1eM3OOlY3Iuk=;
        b=zr3O4C9mjkKz3HhLQC5p0o5p36EF2PBldPNNPZ/llDg6BZyb9LU4AkUyJLWLNzaTfM
         eAJf1ImBnh2aCt3+TFqIBUWv5e6kgoaAvgCjxTpHWNnKSadS2gJ7+mBvDnAfL5eKTrFc
         I27upxHNlNcOI49IrFPoaA3czpxMZdufu7A6SC1saXs671tgdjfJ8NNnAv3h6wjADYqo
         L+s/MH2sg9QCZnCqDHlChOaOkLucJzQ9BuD5Yb8/PjPEDXVCwdRGityw49VXS5nuoUFE
         tTw8EoeUlqoVr01CaydbfKh5AKPiDOTCjMJ+mZsUSonmslTPEoG3ZReJGLOWtl+9qIvH
         y1YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128831; x=1798733631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a0LZXXdILJ94u7vnVGbBT2q81iLxMMi1eM3OOlY3Iuk=;
        b=q/qJaXe88KausY2RqBa9J8hQNCJ8y2kMYTTBxATdcVlx9NVGdQDiBVhIVyfMzGTczr
         BdpnrjtetFZ2Av7NvRCvmQWp6H/Op8lZuoZ8hcTEmAhgahMQMwBndMw84t1BN25wFrI0
         sI32/hJCsso9AhDNalCD/8lNadelcIrGa3cRPxfQJ15lsndI82Y/k3xER+TcT/lLrHaF
         D+RsG27K7tZklowzGzLej0uLA6xySmxLt+galZlF/OMkph7bfXRrcpZptJ02jJ1XsxLj
         Dctop37e8fkF9g9s5WetQQDLTgSO7CAG3zNg8dDERwQtrivfJS4sYzAcGlwx+95pKsK7
         DPYQ==
X-Gm-Message-State: AB4q+uE7GRVflek+hof0l+cyH9SJUaOa7kkPc4/sOS/cEsLmlSTIogxD
	2WVmes05Ae9sda3hi/7Y0D8EKzcn4Sz59/0wXeRYT3fGY95OFhgFfl0rykaANQ==
X-Gm-Gg: AZFdTZc3PFAAsaGDUqY2C6KNx/iVP5D0uaFDXHO7+5A+MSIJfOz6jefIXOgnWNuIp7h
	qSXsRc5hjzvZhjZ0/YzPgg81oq7lxt2Sm0YYg74uTR2Hn3ivKWGjkrD+Bz+9GAOxImaCJFakm18
	D5yaqGKWtLcqT09FhPB8UdVk0FrXsi7wvFfbLaGdLuuTtXcJZyjHFxq3t0/rgmOp/8txYCpVkRK
	nns+YWMbT2DaVd9iM4ECgMolSIXxNFFAYlnBUuZAM+A/bFm4c1CSxlCOiQFqM6/zLB0atNs1FIs
	2How/f2Noik+EK6V8T+bqEjFYfEI26ZEF8nv8vOZas89CD4NFUayq5tHo7Kvj2789sVocwagGXh
	EGcOJKXr+3pfArrmz0iRWUUlLDuxbzU8/1XTE0rkSQhah2E2xZD4gwMx0LG3og8Q0VF3YqktbNX
	PUDXr+37S/otSO58HoaEMkiKfaOGoOo10lVkozE/xlUrFyTCDprjn61qINCDcGU8cezvVFBaUb+
	Q+9LdZEH6xmodL2HXhzvkT/RbF2WJgkb1GRVIv0UdKuQFC16/e8YGSFLHXL//jFhOgIJvarT3VA
	/e6J2eK5Uuj5sSVH9SN5Jw8R/NDjuu4kUXHg/dN2pTyINhiUms69QOK15x9JTFmYTF6LBbjcfND
	PRnsiygyJjod+Tw==
X-Received: by 2002:a17:907:3ccc:b0:c55:8e5d:8d98 with SMTP id a640c23a62f3a-c59ea7ef4a7mr635723866b.8.1798128830847;
        Thu, 24 Dec 2026 08:13:50 -0800 (PST)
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
Subject: [PATCH v5 12/39] xen/riscv: add guest page fault handling stub
Date: Thu, 24 Dec 2026 17:12:46 +0100
Message-ID: <78c0f7990d3760eb7d60f8dcb9babeafe8e3e703.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1798128831-DF6D687B-F005C2F1/0/0
X-purgate-type: clean
X-purgate-size: 13094
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a handler for guest page faults and hook it into the trap path,
providing the trap-side entry point for the MMIO dispatch.

This will be used, for example, to trap accesses to APLIC registers so
that a guest can initialize and drive an emulated interrupt controller.

A G-stage (stage-2) fault has one of three causes, reported via scause:
- Fetch fault: guest tried to execute from a guest-physical address
  that is unmapped or that G-stage marks non-executable. Never
  emulatable (nothing to emulate a fetch into). On real hardware
  this raises an instruction access fault, so Xen reflects the same
  fault back to the guest. Decided here.

- Load fault / Store fault: this is where MMIO emulation hooks in. Not
  in scope of this patch.

Any of these three faults is instead reported via a pseudoinstruction
in htinst, when both:

(a) the fault is caused by an implicit memory access for VS-stage
    address translation, and
(b) htval holds a nonzero value: the guest-physical address of that
    VS-stage PTE, not of the guest's original access.

However, none of these paths consult the p2m first, and the future MMIO path
won't either: RISC-V has no populate-on-demand, no paging, and no
mem_access, so every guest mapping is established eagerly. A G-stage
fault therefore never indicates a mapping Xen could lazily resolve to
let the access complete.

resolve_faulting_gpa() is a stub which always fails for now, so any guest
page fault other than one taken on an implicit access for VS-stage
translation currently crashes the domain. That one is reflected to the
guest through trap_redirect(), which is still a BUG_ON() placeholder
though, and so takes the host down. This is no worse than before this
patch, where these traps fell through to do_unexpected_trap() and die().

While at it, put <asm/extable.h> into alphabetical order in traps.c.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v5:
 - Reword the comment above htinst_is_pseudo().
 - Put <asm/extable.h> into alphabetical order in traps.c.
 - Baptiste Le Duc pointed out that an access fault has to be injected
   into the guest when the device rejects the access (-EIO). Agreed, but
   do it in "xen/riscv: add guest load emulation for trapped MMIO
   accesses" rather than here: emulate_load() and emulate_store() are
   only stubs here, and nothing can fail with -EIO before do_mmio() gets
   called there.
---
Changes in v4:
 - Drop the from_guest local and the paragraph on it in the commit
   message: "xen/riscv: look up the exception table for any trap taken
   in Xen context" introduces it now.
 - Update the commit message.
 - Rewrite the comment ahead of the htinst_is_pseudo() check along the
   lines of the commit message.
 - Drop __func__ from the domain_crash() messages: they are unique
   enough.
 - Drop the comment ahead of the definition of trap_redirect(): it
   duplicates the one on its declaration.
---
Changes in v3:
 - Update the commit message.
 - Make resolve_faulting_gpa() return an error, which the caller checks.
 - Add a FIXME about guest page tables residing in emulated MMIO.
 - Don't refer to fixup_exception() in the comment ahead of
   BUG_ON(!from_guest): it isn't consulted for guest page faults yet.
 - Mention the from_guest local in the commit message.
 - Say in the comment above resolve_faulting_gpa() that it stores the address
   in @gf->gpa.
 - Make emulate_store() take a pointer to const, as emulate_load() does:
   neither modifies *gf.
---
Changes in v2:
 - Introduce struct guest_fault.
 - Change the prototypes of emulate_{load,store}() to take a non-const
   struct guest_fault, as emulation has to write the destination
   register and advance sepc.
 - Add handling of pseudoinstructions before the call of
   emulate_{load,store}.
 - Rename get_fault_gpa to resolve_faulting_gpa and change its prototype
   to take struct guest_fault.
 - Add handling of CAUSE_FETCH_GUEST_PAGE_FAULT now.
 - Document why the p2m is not consulted before a fault is injected, and
   add a BUILD_BUG_ON() on CONFIG_VM_EVENT to catch that assumption
   breaking.
 - Print the fault cause in the domain_crash() message rather than
   deriving an access type string which cannot cover every case.
 - Move code to introduced emulate.c instead of having it in traps.c
---
---
 xen/arch/riscv/Makefile              |   1 +
 xen/arch/riscv/emulate.c             | 176 +++++++++++++++++++++++++++
 xen/arch/riscv/include/asm/emulate.h |  10 ++
 xen/arch/riscv/include/asm/traps.h   |   3 +
 xen/arch/riscv/traps.c               |  20 ++-
 5 files changed, 209 insertions(+), 1 deletion(-)
 create mode 100644 xen/arch/riscv/emulate.c
 create mode 100644 xen/arch/riscv/include/asm/emulate.h

diff --git a/xen/arch/riscv/Makefile b/xen/arch/riscv/Makefile
index 5454517724bd..2b84dace6bd5 100644
--- a/xen/arch/riscv/Makefile
+++ b/xen/arch/riscv/Makefile
@@ -6,6 +6,7 @@ obj-y += domain.o
 obj-y += domain-build.init.o
 obj-$(CONFIG_DOM0LESS_BOOT) += dom0less-build.init.o
 obj-$(CONFIG_EARLY_PRINTK) += early_printk.o
+obj-y += emulate.o
 obj-y += entry.o
 obj-y += extable.o
 obj-y += guestcopy.o
diff --git a/xen/arch/riscv/emulate.c b/xen/arch/riscv/emulate.c
new file mode 100644
index 000000000000..e8de719813f8
--- /dev/null
+++ b/xen/arch/riscv/emulate.c
@@ -0,0 +1,176 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+/*
+ * RISC-V instruction emulation for trapped guest accesses
+ */
+
+#include <xen/bug.h>
+#include <xen/errno.h>
+#include <xen/sched.h>
+#include <xen/types.h>
+
+#include <asm/csr.h>
+#include <asm/current.h>
+#include <asm/emulate.h>
+#include <asm/riscv_encoding.h>
+#include <asm/traps.h>
+
+/*
+ * The hardware-reported details of a guest page fault, gathered once by
+ * handle_guest_page_fault() and passed down to the emulation of the faulted
+ * access.
+ */
+struct guest_fault {
+    /* The guest register state. */
+    struct cpu_user_regs *regs;
+    /* scause: a fetch, a load or a store/AMO guest page fault. */
+    unsigned long cause;
+    /*
+     * htinst: the trapped instruction in its transformed form, or one of the
+     * special values (zero, or a pseudoinstruction).
+     */
+    unsigned long htinst;
+    /* htval: as written by hardware; see resolve_faulting_gpa(). */
+    unsigned long htval;
+    /* stval: the guest virtual address of the faulting access. */
+    unsigned long stval;
+    /* The faulting guest physical address, set by resolve_faulting_gpa(). */
+    paddr_t gpa;
+};
+
+/*
+ * Check whether @htinst holds a pseudoinstruction, which is reported when the
+ * guest page fault was taken on an implicit access for VS-stage address
+ * translation.
+ *
+ * Checking bits 1:0 is enough: per the spec, a transformed instruction or a
+ * custom value has bit 0 set, while every pseudoinstruction has bits 1:0 equal
+ * to 00. Zero means no information and is not a pseudoinstruction.
+ */
+static bool htinst_is_pseudo(unsigned long htinst)
+{
+    return htinst && !(htinst & 3);
+}
+
+/*
+ * Reconstruct the guest physical address the access faulted on into @gf->gpa.
+ */
+static int resolve_faulting_gpa(struct guest_fault *gf)
+{
+    return -EOPNOTSUPP;
+}
+
+static int emulate_load(const struct guest_fault *gf)
+{
+    return -EOPNOTSUPP;
+}
+
+static int emulate_store(const struct guest_fault *gf)
+{
+    return -EOPNOTSUPP;
+}
+
+static void inject_access_fault(const struct guest_fault *gf)
+{
+    struct trap_info utrap = {
+        .sepc = gf->regs->sepc,
+        .stval = gf->stval,
+    };
+
+    switch ( gf->cause )
+    {
+    case CAUSE_FETCH_GUEST_PAGE_FAULT:
+        utrap.scause = CAUSE_FETCH_ACCESS;
+        break;
+
+    case CAUSE_LOAD_GUEST_PAGE_FAULT:
+        utrap.scause = CAUSE_LOAD_ACCESS;
+        break;
+
+    case CAUSE_STORE_GUEST_PAGE_FAULT:
+        utrap.scause = CAUSE_STORE_ACCESS;
+        break;
+
+    default:
+        domain_crash(current->domain, "Impossible cause (%#lx)?\n", gf->cause);
+        return;
+    }
+
+    trap_redirect(&utrap);
+}
+
+void handle_guest_page_fault(struct cpu_user_regs *regs, unsigned long cause)
+{
+    struct guest_fault gf = {
+        .regs = regs,
+        .cause = cause,
+        .gpa = INVALID_PADDR,
+    };
+    int rc;
+
+    gf.htinst = csr_read(CSR_HTINST);
+    gf.htval = csr_read(CSR_HTVAL);
+    gf.stval = csr_read(CSR_STVAL);
+
+    /*
+     * htinst reports one of the special pseudoinstruction values when both:
+     *   (a) the fault is caused by an implicit memory access for VS-stage
+     *       address translation
+     *   (b) htval holds a nonzero value: the guest physical address of that
+     *       VS-stage PTE, not of the guest's original access, which is
+     *       unknown as VS-stage translation didn't complete.
+     *
+     * No access to emulate then: to match bare hardware behavior, inject an
+     * access fault of the ORIGINAL access type (Instruction, Load, or
+     * Store/AMO) that initiated the address translation.
+     *
+     * FIXME: This assumes that guest page tables never reside in an emulated
+     * MMIO region, i.e. that an implicit access faulting at G-stage always
+     * targets an unpopulated GPA. Guests may (even transiently) place page
+     * tables in MMIO-backed memory, e.g. a video frame buffer. Supporting
+     * that would require walking the VS-stage page tables in software,
+     * accessing the PTEs (including A/D updates) through the MMIO handlers,
+     * and then emulating the original access, instead of injecting a fault.
+     */
+    if ( htinst_is_pseudo(gf.htinst) )
+    {
+        inject_access_fault(&gf);
+
+        return;
+    }
+
+    rc = resolve_faulting_gpa(&gf);
+    if ( rc )
+        goto out;
+
+    switch ( cause )
+    {
+    case CAUSE_LOAD_GUEST_PAGE_FAULT:
+        rc = emulate_load(&gf);
+        break;
+
+    case CAUSE_STORE_GUEST_PAGE_FAULT:
+        rc = emulate_store(&gf);
+        break;
+
+    case CAUSE_FETCH_GUEST_PAGE_FAULT:
+        /*
+         * Guest is trying to reach unmapped/unpopulated, or G-stage PTE
+         * doesn't allow execution (X=0). Generate fetch fault in this case.
+         */
+        inject_access_fault(&gf);
+        return;
+
+    default:
+        ASSERT_UNREACHABLE();
+        rc = -EOPNOTSUPP;
+
+        break;
+    }
+
+ out:
+    if ( rc )
+        domain_crash(current->domain,
+                     "unable to handle guest page fault (cause=%#lx) at gpa %#"PRIpaddr"\n",
+                     cause, gf.gpa);
+}
diff --git a/xen/arch/riscv/include/asm/emulate.h b/xen/arch/riscv/include/asm/emulate.h
new file mode 100644
index 000000000000..59e69ca6794c
--- /dev/null
+++ b/xen/arch/riscv/include/asm/emulate.h
@@ -0,0 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#ifndef RISCV_EMULATE_H
+#define RISCV_EMULATE_H
+
+struct cpu_user_regs;
+
+void handle_guest_page_fault(struct cpu_user_regs *regs, unsigned long cause);
+
+#endif /* RISCV_EMULATE_H */
diff --git a/xen/arch/riscv/include/asm/traps.h b/xen/arch/riscv/include/asm/traps.h
index 3f2b5b7ccb5f..a7c79ae6165b 100644
--- a/xen/arch/riscv/include/asm/traps.h
+++ b/xen/arch/riscv/include/asm/traps.h
@@ -17,6 +17,9 @@ void do_trap(struct cpu_user_regs *cpu_regs);
 void handle_trap(void);
 void trap_init(void);
 
+/* Reflect @trap back to the guest, i.e. enter its VS-mode trap handler. */
+void trap_redirect(const struct trap_info *trap);
+
 #endif /* __ASSEMBLER__ */
 
 #endif /* RISCV_TRAPS_H */
diff --git a/xen/arch/riscv/traps.c b/xen/arch/riscv/traps.c
index efeba0a9ce03..1af5c4fea2b5 100644
--- a/xen/arch/riscv/traps.c
+++ b/xen/arch/riscv/traps.c
@@ -12,8 +12,9 @@
 #include <xen/sched.h>
 #include <xen/softirq.h>
 
-#include <asm/extable.h>
 #include <asm/cpufeature.h>
+#include <asm/emulate.h>
+#include <asm/extable.h>
 #include <asm/intc.h>
 #include <asm/processor.h>
 #include <asm/riscv_encoding.h>
@@ -225,6 +226,18 @@ void do_trap(struct cpu_user_regs *cpu_regs)
         vsbi_handle_ecall(cpu_regs);
         break;
 
+    case CAUSE_FETCH_GUEST_PAGE_FAULT:
+    case CAUSE_LOAD_GUEST_PAGE_FAULT:
+    case CAUSE_STORE_GUEST_PAGE_FAULT:
+        /*
+         * Xen doesn't access guest memory, so it can't take a guest page
+         * fault itself: only a guest can get here.
+         */
+        BUG_ON(!from_guest);
+
+        handle_guest_page_fault(cpu_regs, cause);
+        break;
+
     case CAUSE_ILLEGAL_INSTRUCTION:
         if ( do_bug_frame(cpu_regs, pc) >= 0 )
         {
@@ -294,3 +307,8 @@ enum mc_disposition arch_do_multicall_call(struct mc_state *state)
     BUG_ON("unimplemented");
     return mc_continue;
 }
+
+void trap_redirect(const struct trap_info *trap)
+{
+    BUG_ON("unimplemented");
+}
-- 
2.56.1


