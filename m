Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DBA606A320
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bY3CpeI4
Received: from list by lists.xenproject.org with outflank-mailman.1548256.1722517 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglS7-00052c-1W; Thu, 24 Dec 2026 16:14:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548256.1722517; Thu, 24 Dec 2026 16:14:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglS6-0004wD-3J; Thu, 24 Dec 2026 16:14:02 +0000
Received: by outflank-mailman (input) for mailman id 1548256;
 Thu, 24 Dec 2026 16:13:59 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglS2-0004OX-Lu
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglS2-00EDuG-13
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:58 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d449e-8faa-0a2a0a5109dd-0a2a450ae9b4-26
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:58 +0100
Received: from [209.85.218.45] (helo=mail-ej1-f45.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44c5-f2d2-0a2a450a0019-d155da2dd012-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:57 +0100
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c530a7692bcso351937266b.2
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:57 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:57 -0800 (PST)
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
        bh=9san6ErA17Qqpocwgqb5LXk7CK8zNl6MWUJBMucfNeo=;
        b=bY3CpeI4cjBwDNFmUAYpXXUkq1TCGGeJfUXna3FyPHSFGDYPSxHEuEmZZz8SwW+dMd
         eB1LxHOT9FRzTfmOjQwCxdaUQG0ZGsBbenGxw3ERdUTx43rYWiLC+j3X6JqOqvu87O76
         Yja+hfxE2gRc527yqJYOa2y45uI1Ty6ouh9c6B5ubpm8WOZQSOTIy5gKTiSe6lwxwmqt
         IqD1HOp/uYacLBW5aUuD+a8VOutgRMCrg/gKNVFKDW0QpMky2YhewCr+Bj3a69Pnuo2/
         tA3H+hbQwus3vATS1LtPpVvFhVgXJ92FF67Me+2/C2IfXs9JxYkDQIkrvJNLUlVv/qzM
         qWPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128837; x=1798733637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9san6ErA17Qqpocwgqb5LXk7CK8zNl6MWUJBMucfNeo=;
        b=TyAgkbduSM5Mu8kC03pDuG4VvdYZ931r8vCZr9VuI97b04aarzFtWtdU9fNvQ/KY2u
         sJbETGwMQKtWfSSg2dK3JR1tB80oVOvSBHvvQyT/qmIn5ztHAzabXw7U+s6u2oBXw4DV
         iJ+pKB98Uii973TkoUuWsHb8GSYKTtRTnGCe1gTmrHLIIRbg3Bi2blHYBGb/0nZqo1V5
         zt+yjyEdFBebsqVViujcfj6+dPzMU0xSZWZdqSPGX6zMNOtwbuX6B1Wd7FCptOO6IC/3
         k3j9n2gFlL4PQgpsI9cmUcq2r6LztCPsZGoCsisn2z95unDP7b76Zz6/ajX7ocExP2ql
         4Bpg==
X-Gm-Message-State: AB4q+uHOjHpXDHDVPpqsLXkeiyQZjp52CUsNnHWpk7KGGL1YgkYf9sYg
	NcRgU6bPeILa9mQHZ+zw/KP0+xDaLPGxH4mcoNL1YZGqFkM9qZIeGHNIBk/BZA==
X-Gm-Gg: AZFdTZdxEKmEDdPZadBzLDK2w5Y8wSSyzYIfFfGUl0pX4M9IRYpxBAalLsz30v+JS/b
	8Z3Nc/nn+kiL2zNXgXpoPsk9bd+eIOoAYmB+pboLx1d3r/dl31VAhArtaQWRam3xnBw2cNzJ2FR
	14rE+Ptwd6LE7lzIu7RA1SiSsg9IePCWW1cL8aRZKwvKMhIPyjB4hu2UU42wNsrLMb9l6SicRkY
	nWV5ejt5QKkB5QgJaaDrKHioNoguZB9/fP0QjaqQaEDrqSLsug/90SS+htBN6gWp1iWjlFjRiYU
	e7nr3jt48yGEJusxKe7c9yw3gOIIsP8/DoEblKiWS7j7e0fhGfb+/3qU5WT7F2Gg9zW2vXE2o5y
	JTA97X19wn3n7gmyMOB8bJ+dd2APepou5awLqhA5+AKaQBQVgUyAWihLRtbfqc6hS+nf+bgx9WD
	kbsGR/jLjiyLJzB0/w2sXnlp4hWEi2BLC/7PW1inBAp0+pQcBNMlQRjYWubjEAXj+R5JUwcZPNi
	/+pbbE9y6NF24q9QaDiNjw982HGNLoJvsW7LHzpkYHpws1L9tVWB7nksahPcS16aTyW7zS+h2tf
	eNK5I0YVLoRoFc0XHdxHHyBjByMeKjTxKWZjAqZ9uBM1SUCCekwM9IA846AXyqze+En1gi0NAZt
	xRF4Iiq5NExuexw==
X-Received: by 2002:a17:907:859f:b0:c40:5ee3:8698 with SMTP id a640c23a62f3a-c59ea828c7emr613803966b.31.1798128837466;
        Thu, 24 Dec 2026 08:13:57 -0800 (PST)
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
Subject: [PATCH v5 19/39] xen/riscv: add guest store emulation for trapped MMIO accesses
Date: Thu, 24 Dec 2026 17:12:53 +0100
Message-ID: <a0b92a94e9b12da633161a82770ded4f675a76ca.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1798128837-504CFCFC-969AA13C/0/0
X-purgate-type: clean
X-purgate-size: 4434
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend the guest page fault handler with store emulation to support MMIO
write accesses.

Like emulate_load(), emulate_store() obtains the trapped instruction with
insn_fetch(), which also deals with a fault taken while re-reading it, and
decodes it with decode_ldst_insn(). As with the load path, the access is
completed synchronously through do_mmio().

At the moment the only MMIO handler registered is the vAPLIC one, so in
practice every trapped guest store ends up in vaplic_mmio_ops' write
handler.

Together with load emulation, this completes the basic MMIO handling path
needed for virtual interrupt controller support on RISC-V.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Acked-by: Jan Beulich <jan@xenproject.org>
---
Changes in v5:
 - Add the Acked-by: Jan Beulich gave for v4, and keep the Reviewed-by:
   Baptiste Le Duc gave: the changes below only follow the new interfaces
   of the helpers.
 - Use insn_fetch(), the new name of insn_fetch_faulted(), which now
   returns true once the instruction has been obtained.
 - Obtain the guest's XLEN once, give up if it is unknown, and pass it to
   insn_fetch() as well as to decode_ldst_insn().
---
Changes in v4:
 - Update the commit message.
 - Add Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>.
---
Changes in v3:
 - Update the commit message.
 - Zero-initialize di, as decode_ldst_insn() expects it to start out zeroed.
 - Adjust to guest_gpr() taking the decoded instruction rather than a bare
   register number.
 - Don't change the prototype of emulate_store(): the stub takes a pointer
   to const already.
---
Changes in v2:
 - Move the emulation code to the new arch/riscv/emulate.c, leaving traps.c
   with trap dispatch only.
 - Split the patch up: the instruction fetch and the mask/match chain now
   live in "xen/riscv: add helpers for decoding a trapped load or store"
   (struct decoded_insn, insn_fetch_faulted(), decode_ldst_insn(),
   guest_gpr(), advance_pc()), so only emulate_store() itself is left here.
 - Since the decoder is now shared with the load path, reject an encoding
   which is not a store (!di.is_write) explicitly; in v2 the mask/match
   chain was store-only and could not match a load.
 - Recognize the XLEN=64-only encodings by the guest's effective XLEN
   (guest_xlen()) rather than by Xen's own (CONFIG_RISCV_32). Besides those
   encodings simply being reserved on RV32, the compressed ones are ambiguous
   there: C.SD and C.FSW share an encoding, and likewise C.SDSP and C.FSWSP.
 - Read the source register through guest_gpr() instead of the
   GET_RS2()/GET_RS2S()/GET_RS2C() macros; which of the three register
   fields an encoding names is now decided by decode_ldst_insn().
 - Take the faulting address from struct guest_fault, filled in by
   resolve_faulting_gpa(), rather than from the fault_addr parameter.
 - Drop the description of a fault taken while re-reading the trapped
   instruction: that code is now in the patch adding the decoding helpers,
   where a G-stage fault is reported to the guest as CAUSE_FETCH_ACCESS.
 - Update the commit message accordingly.
---
---
 xen/arch/riscv/emulate.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/xen/arch/riscv/emulate.c b/xen/arch/riscv/emulate.c
index 937a32a292bd..50601f599df3 100644
--- a/xen/arch/riscv/emulate.c
+++ b/xen/arch/riscv/emulate.c
@@ -468,7 +468,31 @@ static int emulate_load(const struct guest_fault *gf)
 
 static int emulate_store(const struct guest_fault *gf)
 {
-    return -EOPNOTSUPP;
+    struct cpu_user_regs *regs = gf->regs;
+    mmio_info_t info = { .is_write = true };
+    struct decoded_insn di = {};
+    unsigned int xlen = guest_xlen(regs);
+    int rc;
+
+    /* The guest's XLEN couldn't be determined (see guest_xlen()). */
+    if ( !xlen )
+        return -EOPNOTSUPP;
+
+    if ( !insn_fetch(gf, xlen, &di) )
+        return 0;
+
+    if ( !decode_ldst_insn(&di, xlen) || !di.is_write )
+        return -EOPNOTSUPP;
+
+    info.data = *guest_gpr(regs, &di);
+
+    rc = do_mmio(&info, gf->gpa, di.len);
+    if ( rc )
+        return rc;
+
+    advance_pc(regs, di.insn_len);
+
+    return 0;
 }
 
 static void inject_access_fault(const struct guest_fault *gf)
-- 
2.56.1


