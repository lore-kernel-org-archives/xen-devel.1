Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C70606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=bLp772W6
Received: from list by lists.xenproject.org with outflank-mailman.1508750.1701613 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQ9z-0005Wn-Jn; Tue, 01 Dec 2026 15:52:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508750.1701613; Tue, 01 Dec 2026 15:52:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQ9z-0005Wg-Gz; Tue, 01 Dec 2026 15:52:51 +0000
Received: by outflank-mailman (input) for mailman id 1508750;
 Tue, 01 Dec 2026 15:52:50 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xYQ9y-0005WZ-6M
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 15:52:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYQ9x-00Erub-0R
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:52:49 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b0eed4e-2eae-0a2a0a5409dd-0a2a4506abf6-12
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:52:48 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b0eed50-195a-0a2a45060019-d155dd2aa464-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:52:48 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo1914747f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 07:52:48 -0800 (PST)
Received: from localhost.localdomain (host-78-146-248-75.as13285.net.
 [78.146.248.75]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b8e564e39asm34733545f8f.57.2026.12.01.07.52.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:52:47 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=citrix.com header.i="@citrix.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=citrix.com; s=google; t=1796140368; x=1796745168; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oS/VqkXA+omHeFCvFBO+8WJQgY3XcAfdhZc18gsqmw0=;
        b=bLp772W6c5wbDt4/s2H1+RbywfT6swiO4PoP0Z+BF9PVgRupYDe5sDBdOV7oAWK9Qs
         rlqxKsu48NJGyyZ9kjSZThpMdNP5kZR7Je3qYvm20++Ymi6VrsHpwzOq8O8rg9CJp75q
         JeODxY9FSh+aCAGALKGa0djwp3WwrnMHLRRgg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140368; x=1796745168;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oS/VqkXA+omHeFCvFBO+8WJQgY3XcAfdhZc18gsqmw0=;
        b=cPC9ol2QnYJCw9dSq/mKq857IFtgC2o9u0ManLx9LYwDkZ+XyJUREqcHbontNovWeA
         8N496cw5fFtTkc6fx4d8jy6uqH0c75nP6emTURACtqsPJ/a4Am6tjF+ui9gvVR21U2LR
         g1ADF+GhXnCzoJGhi0M4OmlFit6kS2lI+vKJa9v8MqAZcWswCL46WqSFmIlRaf1nR7dA
         0tDoCSgtRAdCPIGMTFIhdKJfe/8uvtD0VH0PXlAT6pPQ3r5SQr1PceO1p+m+dIYEO2Mx
         XK5/H4upMuy54nUkwNYD/qAOXdvuSE6/chgx/658RSgrOnjCJzDlOe0eGZdcPTkKvMRK
         t9AA==
X-Gm-Message-State: APuU4Z8G4SdSAR6SzJgPOMnhjw+IGpPYpZ5oSOiGkEb7VA99BXvjVWzd
	nVOnLJ+LvtUWruALXW5LO/0aIIGrSARgcU2xZKNj1MVzflwhEv4ffWs7cQGVSJK87bDdRfq1/89
	CfWMb
X-Gm-Gg: AZFdTZdBkExt1oDuR5lTxNSQsdaz/Bqao6F5+BgbOkmWWxwPOLkGIm89CPRHI6ekJyI
	MeEH+BxgWTa7oOrm2Zl8uB0tCwQo8RoN0JaQSemNQDEl2IBFCqIzQxM+CcPYruoVNPJL4XGAcma
	kVi4D8Ibz75jY/grr8qOzuwDEe4Q/ueAmIqfZC45OPyP78rjhTF2MAYX87reIiz0/I/jDawaobA
	zi2dIhApMZ3j7df3IkWin4LtmhjmlFF7LmGQJQyVArxTY+s1ECXmPsZtoEdxULZ5X8X6K3owCay
	Ciptd34bagwdNR/on/4LJyq1iaVI0QeepmTkoj0MtqCfh4IcVKzrvfnB8bDcb+1JsVMFhPXI+FY
	as6a7bRID4ruPQ7qR+qENi7vSGarAZvbaMvh6L9voaIvK9ddC0j3PdAXNDB/L32nhGgsHK7+tJy
	KcFpJTJ7kRzMOkC3eobhLYoyJ7ghQk87ZtAf7aFw3YjVvaj6LT0J5CS04tI2vOiwUpyIPLiLDc/
	Bxt/tH5R7eWtGujFDjUNVe0AV/BApVdTX/HxRsf80h2Kkj4YO0xDlcCHo6YPWqxY6o0znWJ0WVU
	MPa9wgzL3i1RbbUk2qlZNKw50low+MkpPK5vwgpznmCGaluM8qdHOx/9GWBXqHgp75NRjhqsJY2
	ZCUA=
X-Received: by 2002:adf:e00e:0:10b0:4bb:c87d:62bd with SMTP id ffacd0b85a97d-4bbc87d6304mr28822109f8f.23.1796140367859;
        Tue, 01 Dec 2026 07:52:47 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH] x86/cpufeatureset: Spelling and grammar fixes
Date: Tue,  1 Dec 2026 15:52:46 +0000
Message-Id: <20261201155246.954740-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1796140368-F607177B-69B5E196/0/0
X-purgate-type: clean
X-purgate-size: 8844
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No functional change.

Assisted-by: LLM
Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Jan Beulich <jbeulich@suse.com>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>

Review of the XSAVES patch pointed out the ADDR_MSK_EXT mistake, so I asked AI
to point out other mistakes too.
---
 xen/include/public/arch-x86/cpufeatureset.h | 38 ++++++++++-----------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/xen/include/public/arch-x86/cpufeatureset.h b/xen/include/public/arch-x86/cpufeatureset.h
index 16423d18f533..8cd56a929023 100644
--- a/xen/include/public/arch-x86/cpufeatureset.h
+++ b/xen/include/public/arch-x86/cpufeatureset.h
@@ -47,12 +47,12 @@ enum {
  * A featureset is a bitmap of x86 features, represented as a collection of
  * 32bit words.
  *
- * Words are as specified in vendors programming manuals, and shall not
- * contain any synthesied values.  New words may be added to the end of
+ * Words are as specified in vendors' programming manuals, and shall not
+ * contain any synthesised values.  New words may be added to the end of the
  * featureset.
  *
  * All featureset words currently originate from leaves specified for the
- * CPUID instruction, but this is not preclude other sources of information.
+ * CPUID instruction, but this does not preclude other sources of information.
  */
 
 /*
@@ -72,12 +72,12 @@ enum {
  *   'S' = All HVM guests (not PV guests).
  *   'H' = HVM HAP guests (not PV or HVM Shadow guests).
  *   Upper case => Available by default
- *   Lower case => Can be opted-in to, but not available by default.
+ *   Lower case => Can be opted in to, but not available by default.
  *
  * Migration: '|'
- *   This bit should be visible to a guest if any anywhere it might run has
- *   the bit set.  i.e. it needs accumulating across the migration pool,
- *   rather than intersecting.
+ *   This bit should be visible to a guest if anywhere it might run has the
+ *   bit set.  i.e. it needs accumulating across the migration pool, rather
+ *   than intersecting.
  */
 
 /* Intel-defined CPU features, CPUID level 0x00000001.edx, word 0 */
@@ -114,7 +114,7 @@ XEN_CPUFEATURE(PBE,           0*32+31) /*   Pending Break Enable */
 XEN_CPUFEATURE(SSE3,          1*32+ 0) /*A  Streaming SIMD Extensions-3 */
 XEN_CPUFEATURE(PCLMULQDQ,     1*32+ 1) /*A  Carry-less multiplication */
 XEN_CPUFEATURE(DTES64,        1*32+ 2) /*   64-bit Debug Store */
-XEN_CPUFEATURE(MONITOR,       1*32+ 3) /*   Monitor/Mwait support */
+XEN_CPUFEATURE(MONITOR,       1*32+ 3) /*   MONITOR/MWAIT support */
 XEN_CPUFEATURE(DSCPL,         1*32+ 4) /*   CPL Qualified Debug Store */
 XEN_CPUFEATURE(VMX,           1*32+ 5) /*h  Virtual Machine Extensions */
 XEN_CPUFEATURE(SMX,           1*32+ 6) /*   Safer Mode Extensions */
@@ -146,8 +146,8 @@ XEN_CPUFEATURE(HYPERVISOR,    1*32+31) /*!A Running under some hypervisor */
 XEN_CPUFEATURE(SYSCALL,       2*32+11) /*A  SYSCALL/SYSRET */
 XEN_CPUFEATURE(NX,            2*32+20) /*A  Execute Disable */
 XEN_CPUFEATURE(MMXEXT,        2*32+22) /*A  AMD MMX extensions */
-XEN_CPUFEATURE(FFXSR,         2*32+25) /*A  FFXSR instruction optimizations */
-XEN_CPUFEATURE(PAGE1GB,       2*32+26) /*H  1Gb large page support */
+XEN_CPUFEATURE(FFXSR,         2*32+25) /*A  FFXSR instruction optimisations */
+XEN_CPUFEATURE(PAGE1GB,       2*32+26) /*H  1GB large page support */
 XEN_CPUFEATURE(RDTSCP,        2*32+27) /*A  RDTSCP */
 XEN_CPUFEATURE(LM,            2*32+29) /*A  Long Mode (x86-64) */
 XEN_CPUFEATURE(3DNOWEXT,      2*32+30) /*A  AMD 3DNow! extensions */
@@ -155,7 +155,7 @@ XEN_CPUFEATURE(3DNOW,         2*32+31) /*A  3DNow! */
 
 /* AMD-defined CPU features, CPUID level 0x80000001.ecx, word 3 */
 XEN_CPUFEATURE(LAHF_LM,       3*32+ 0) /*A  LAHF/SAHF in long mode */
-XEN_CPUFEATURE(CMP_LEGACY,    3*32+ 1) /*!A If yes HyperThreading not valid */
+XEN_CPUFEATURE(CMP_LEGACY,    3*32+ 1) /*!A If yes, Hyper-Threading not valid */
 XEN_CPUFEATURE(SVM,           3*32+ 2) /*h  Secure virtual machine */
 XEN_CPUFEATURE(EXTAPIC,       3*32+ 3) /*   Extended APIC space */
 XEN_CPUFEATURE(CR8_LEGACY,    3*32+ 4) /*S  CR8 in 32-bit mode */
@@ -168,14 +168,14 @@ XEN_CPUFEATURE(IBS,           3*32+10) /*   Instruction Based Sampling */
 XEN_CPUFEATURE(XOP,           3*32+11) /*A  extended AVX instructions */
 XEN_CPUFEATURE(SKINIT,        3*32+12) /*   SKINIT/STGI instructions */
 XEN_CPUFEATURE(WDT,           3*32+13) /*   Watchdog timer */
-XEN_CPUFEATURE(LWP,           3*32+15) /*   Light Weight Profiling */
-XEN_CPUFEATURE(FMA4,          3*32+16) /*A  4 operands MAC instructions */
+XEN_CPUFEATURE(LWP,           3*32+15) /*   Lightweight Profiling */
+XEN_CPUFEATURE(FMA4,          3*32+16) /*A  4-operand MAC instructions */
 XEN_CPUFEATURE(NODEID_MSR,    3*32+19) /*   NodeId MSR */
 XEN_CPUFEATURE(TBM,           3*32+21) /*A  trailing bit manipulations */
-XEN_CPUFEATURE(TOPOEXT,       3*32+22) /*   topology extensions CPUID leafs */
+XEN_CPUFEATURE(TOPOEXT,       3*32+22) /*   topology extensions CPUID leaves */
 XEN_CPUFEATURE(DBEXT,         3*32+26) /*A  data breakpoint extension */
 XEN_CPUFEATURE(MONITORX,      3*32+29) /*   MONITOR extension (MONITORX/MWAITX) */
-XEN_CPUFEATURE(ADDR_MSK_EXT,  3*32+30) /*A  Address Mask Extentions */
+XEN_CPUFEATURE(ADDR_MSK_EXT,  3*32+30) /*A  Address Mask Extensions */
 
 /* Intel-defined CPU features, CPUID level 0x0000000D:1.eax, word 4 */
 XEN_CPUFEATURE(XSAVEOPT,      4*32+ 0) /*A  XSAVEOPT instruction */
@@ -279,7 +279,7 @@ XEN_CPUFEATURE(UINTR,         9*32+ 5) /*   User-mode Interrupts */
 XEN_CPUFEATURE(AVX512_VP2INTERSECT, 9*32+8) /*a  VP2INTERSECT{D,Q} insns */
 XEN_CPUFEATURE(SRBDS_CTRL,    9*32+ 9) /*   MSR_MCU_OPT_CTRL and RNGDS_MITG_DIS. */
 XEN_CPUFEATURE(MD_CLEAR,      9*32+10) /*!A| VERW clears microarchitectural buffers */
-XEN_CPUFEATURE(RTM_ALWAYS_ABORT, 9*32+11) /*! RTM disabled (but XBEGIN wont fault) */
+XEN_CPUFEATURE(RTM_ALWAYS_ABORT, 9*32+11) /*! RTM disabled (but XBEGIN won't fault) */
 XEN_CPUFEATURE(TSX_FORCE_ABORT, 9*32+13) /* MSR_TSX_FORCE_ABORT.RTM_ABORT */
 XEN_CPUFEATURE(SERIALIZE,     9*32+14) /*A  SERIALIZE insn */
 XEN_CPUFEATURE(HYBRID,        9*32+15) /*   Heterogeneous platform */
@@ -324,7 +324,7 @@ XEN_CPUFEATURE(MOVRS,        10*32+31) /*a  MOV-read-shared instructions */
 /* AMD-defined CPU features, CPUID level 0x80000021.eax, word 11 */
 XEN_CPUFEATURE(NO_NEST_BP,         11*32+ 0) /*A  No Nested Data Breakpoints */
 XEN_CPUFEATURE(FS_GS_NS,           11*32+ 1) /*S| FS/GS base MSRs non-serialising */
-XEN_CPUFEATURE(LFENCE_DISPATCH,    11*32+ 2) /*A  LFENCE always serializing */
+XEN_CPUFEATURE(LFENCE_DISPATCH,    11*32+ 2) /*A  LFENCE always serialising */
 XEN_CPUFEATURE(VERW_CLEAR,         11*32+ 5) /*!A| VERW clears microarchitectural buffers */
 XEN_CPUFEATURE(NSCB,               11*32+ 6) /*A  Null Selector Clears Base (and limit too) */
 XEN_CPUFEATURE(AUTO_IBRS,          11*32+ 8) /*S  Automatic IBRS */
@@ -338,7 +338,7 @@ XEN_CPUFEATURE(AVX512_BMM,         11*32+23) /*a  AVX512 Bitmap Manipulation Ins
 XEN_CPUFEATURE(SBPB,               11*32+27) /*A  Selective Branch Predictor Barrier */
 XEN_CPUFEATURE(IBPB_BRTYPE,        11*32+28) /*A  IBPB flushes Branch Type predictions too */
 XEN_CPUFEATURE(SRSO_NO,            11*32+29) /*A  Hardware not vulnerable to Speculative Return Stack Overflow */
-XEN_CPUFEATURE(SRSO_US_NO,         11*32+30) /*A! Hardware not vulnerable to SRSO across the User/Supervisor boundary */
+XEN_CPUFEATURE(SRSO_US_NO,         11*32+30) /*!A Hardware not vulnerable to SRSO across the User/Supervisor boundary */
 XEN_CPUFEATURE(SRSO_MSR_FIX,       11*32+31) /*   MSR_BP_CFG.BP_SPEC_REDUCE available */
 
 /* Intel-defined CPU features, CPUID level 0x00000007:1.ebx, word 12 */
@@ -386,7 +386,7 @@ XEN_CPUFEATURE(MCU_EXT,            16*32+16) /*   MCU_STATUS/ENUM MSRs */
 XEN_CPUFEATURE(FB_CLEAR,           16*32+17) /*!A| Fill Buffers cleared by VERW */
 XEN_CPUFEATURE(FB_CLEAR_CTRL,      16*32+18) /*   MSR_OPT_CPU_CTRL.FB_CLEAR_DIS */
 XEN_CPUFEATURE(RRSBA,              16*32+19) /*!  Restricted RSB Alternative */
-XEN_CPUFEATURE(BHI_NO,             16*32+20) /*A  No Branch History Injection  */
+XEN_CPUFEATURE(BHI_NO,             16*32+20) /*A  No Branch History Injection */
 XEN_CPUFEATURE(XAPIC_STATUS,       16*32+21) /*   MSR_XAPIC_DISABLE_STATUS */
 XEN_CPUFEATURE(OVRCLK_STATUS,      16*32+23) /*   MSR_OVERCLOCKING_STATUS */
 XEN_CPUFEATURE(PBRSB_NO,           16*32+24) /*A  No Post-Barrier RSB predictions */

base-commit: 091d3c200281ea44846ccdf1e5d39985321c643e
prerequisite-patch-id: 3e7784160b85d3cc590cc51477024aad54e18759
-- 
2.39.5


