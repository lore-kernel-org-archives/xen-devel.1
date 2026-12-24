Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C911D606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKXTc9Vr
Received: from list by lists.xenproject.org with outflank-mailman.1548276.1722607 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSW-0001So-JD; Thu, 24 Dec 2026 16:14:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548276.1722607; Thu, 24 Dec 2026 16:14:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSU-0001O5-RG; Thu, 24 Dec 2026 16:14:26 +0000
Received: by outflank-mailman (input) for mailman id 1548276;
 Thu, 24 Dec 2026 16:14:09 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglSC-000684-GD
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglSB-00EYSn-RM
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:07 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44bf-bab6-0a2a0a5309dd-0a2a4507ca64-26
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:07 +0100
Received: from [209.85.218.43] (helo=mail-ej1-f43.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44cf-b4ea-0a2a45070019-d155da2bc830-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:07 +0100
Received: by mail-ej1-f43.google.com with SMTP id
 a640c23a62f3a-c599178442fso450243666b.2
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:07 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:06 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128847; x=1798733647; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lF0/GBWkp6v6DCjBA6uls1JrwVPe/SQvfTsZrCGdN4k=;
        b=iKXTc9VrmJR//LSXk4evidX8z34oB3bz1BDizszBjAaggb8JisQcnQRazb2ma98oOW
         AF8HYetBCdoVOE+kVV16p09Z/Ipuz863UhXj/4apu6zanPlsbW2cvUPm35Mc7yKszYT9
         TBLISH83nRRJ40nlmrkYFD+RFJZV10d1Vz51/O5xTn4zwnv/nVtxRvPVOC2bvC92XyD1
         16EX7AWgZJd4AHp2rAO4VfvTs/tUrf+jerfiZn628lmp0AyKV99j31taHv6rsigNoTzo
         Hc22aRYm/d9hmdbTe9EqWeKC0oBy15GjaKeaXx+pEqqZ8if7yPgeYN68oajFgc82pWAT
         Z9Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128847; x=1798733647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lF0/GBWkp6v6DCjBA6uls1JrwVPe/SQvfTsZrCGdN4k=;
        b=ZymooBQ9ShAiltBG9GXFkWfV/dhKPznHoQGe05u21oS3bjET8XVeiL9Kgaxb5tHHvy
         qsmiiAdVubuy1lejPLAB78VWBAiCt2v/1DkiwZI3eL7DxFOVPDlNnJzklbRStKumCPme
         Fo5Z6LLZDKJ0zjmv5fkQW2ZCGQfVUKORawwdFebgfguW/uuS2DhovocIoXRKLKV+1hYm
         97iHCSIk6zGv/baRrBDVTGc0++DLkQnqUMJiXbx8YCpAfpIGzi+6j6/0hPCvy3C9wN5s
         YPQghi1+/o8HzmMcFIPUIb4cxgc+7uL1v6Ry7Fr3q8CQgcnr5+az33ackGZuJ0GrZf2m
         hNag==
X-Gm-Message-State: AB4q+uGQAC9IN+dKQrV8VK96pjIwRfP9XdudKFSqBQIiyTV2bbPep9uY
	fLEqlSxbMvO/0hBH8idH7uusrkSqGh9WfN8xj/YAgm5g6Rp5spAx8u+BqFwfcw==
X-Gm-Gg: AZFdTZc60da+bknZjpbbwtzZtaYZ9yj3UpbtU/CvesteoPGeQQ6ne7PEIrAsV/M0y89
	L2YitAJ6eUF+ttZVXim5zOTTLTasvajnb54tjhNdctz/6oNNxzvTFpK6mKwaAecXjY0rjVBk++S
	dwK3GmkHUSc0YYqmdGPt2iqwrj6jrCVg0//JeoDTjCmPquBc8kKtaevFz41Eo7iixYAhTH3HoCd
	ywumUmq8mnD2t7khnl5N4tIeQ+vU9LAZg3b2BHAMTl/sFcPys21Nyb7/aJxb06Zeq7XPj4dLKZJ
	VDe03asOEZYtnkdvjgoj5NowhxTed3UGlGiQXhcOEnLCNw3qTy3sSUzo1d/yN+RxmjT/L6YzWNo
	ljCNpx/R8ZbvkQTg+gmK+8XRGX4eYm5bNZI35lQss+qYBGFaajwG0hkeX6NvmLvG/H/5CBoBsXp
	nAEbrTaHnzJDcl2FitX+4uJI55DKT3VRCy/gcJJsdAGqI7+1iV0X5po1+AZo93dLMNqd7682wCz
	uv9grVSj5nUucpcKFjvQM+4+pjGn1frU7G+8HzcXMnuOHKbf/W9hUuPFK6ORDqOXvjqHyq8qpt5
	TgCKTHxWS+NadPTKt05Zcz2VkPdyblDWE32SUuamkSMxPeV0TWUeldfFrSamaMjt+2iyOKgGzqd
	JXi5/UI96zqoK55E=
X-Received: by 2002:a17:907:3f83:b0:c52:5592:14c1 with SMTP id a640c23a62f3a-c59ea94be52mr627918466b.46.1798128847150;
        Thu, 24 Dec 2026 08:14:07 -0800 (PST)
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
Subject: [PATCH v5 29/39] xen/riscv: introduce imsic_migrate_vcpu()
Date: Thu, 24 Dec 2026 17:13:03 +0100
Message-ID: <e76bd3d63958722610d4a238cf70e072594697b7.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1798128847-37AD0AE4-64653D83/0/0
X-purgate-type: clean
X-purgate-size: 4831
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Moving a vCPU's guest interrupt file to the pCPU the vCPU has been
moved to follows "Migrating a virtual hart to a different guest
interrupt file" in the AIA spec: take a new file, retarget the
interrupt producers to it, synchronize with them, move the state of the
old file into the new one and point hstatus.VGEIN at it. That is a
sizeable sequence, so it is implemented step by step, and
imsic_migrate_vcpu(), introduced here as its entry point, is
deliberately a stub for now: the move itself is left as
BUG_ON("unimplemented").

The function has to be called by the vCPU itself, right before it
enters the guest. The scheduler moves a vCPU to another pCPU only while
the vCPU is descheduled. Once it is current, it can neither run
elsewhere nor be moved, which makes it the right moment to move its
file. An ASSERT() checks that the vCPU is the current one.

What these requirements already allow is to tell whether there is
anything to move at all: the file has to be moved only once the
scheduler has moved the vCPU, not on every entry to the guest. Return
early unless the vCPU's h/w interrupt file belongs to a pCPU other than
the one the vCPU runs on, as told by the new imsic_vsfile_needs_move().
A vCPU without a h/w file has nothing to move, as s/w guest interrupt
files aren't supported yet: such a vCPU is one which couldn't be given
a h/w file, e.g. as imsic_vsfile_attach() failed and crashed its
domain. vsfile_cpu is read without the lock: once a vCPU runs, nothing
but the vCPU itself changes it.

Nothing calls imsic_migrate_vcpu() yet.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Changes in v5:
 - Use imsic_is_hw_vsfile() instead of open-coding the check of
   vsfile_cpu.
 - Make it explicit, in the commit message and in the comment on
   imsic_migrate_vcpu(), that the scheduler moves a vCPU to another pCPU
   only while the vCPU is descheduled.
 - Name the parameters of imsic_vsfile_needs_move() and
   imsic_migrate_vcpu() curr rather than v, as suggested by Jan Beulich:
   both are only called for the current vCPU.
---
Changes in v4:
 - New patch, replacing "xen/riscv: handle the case when no vCPU
   migration is needed": the vCPU's interrupt file is now moved by the
   vCPU itself on its way back to the guest rather than from
   arch_move_irqs(), so what has to be told first is whether the file
   belongs to another pCPU, rather than whether the vCPU has run yet.
   Why the file isn't moved from arch_move_irqs() is explained in more
   detail in "xen/riscv: introduce arch_move_irqs()".
---
---
 xen/arch/riscv/imsic.c             | 37 ++++++++++++++++++++++++++++++
 xen/arch/riscv/include/asm/imsic.h |  2 ++
 2 files changed, 39 insertions(+)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index c0db94b2e85d..56c31533eab6 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -1118,3 +1118,40 @@ void imsic_vsfile_attach(struct vcpu *v)
      */
     imsic_vsfile_set_vgein(v, hgei);
 }
+
+/*
+ * Whether the h/w guest interrupt file of @curr, the vCPU running on this
+ * pCPU, belongs to another pCPU, i.e. has to be moved here by
+ * imsic_migrate_vcpu(). A vCPU without a h/w file has none to move.
+ *
+ * No lock is needed: vsfile_cpu of a running vCPU is changed only by the vCPU
+ * itself, when it acquires a file in imsic_vsfile_attach().
+ *
+ * TODO: a s/w file, once supported, has to be moved too.
+ */
+static bool imsic_vsfile_needs_move(const struct vcpu *curr)
+{
+    unsigned int cpu = ACCESS_ONCE(curr->arch.vimsic_state->vsfile_cpu);
+
+    ASSERT(curr == current);
+
+    return imsic_is_hw_vsfile(cpu) && cpu != smp_processor_id();
+}
+
+/*
+ * Make the h/w guest interrupt file of @curr belong to the pCPU @curr runs on.
+ *
+ * Has to be called by @curr itself (see the ASSERT() below), right before it
+ * enters the guest. The scheduler moves a vCPU to another pCPU only while
+ * the vCPU is descheduled. While @curr is current, it can neither run
+ * elsewhere nor be moved, which makes it the right moment to move its file.
+ */
+void imsic_migrate_vcpu(struct vcpu *curr)
+{
+    ASSERT(curr == current);
+
+    if ( !imsic_vsfile_needs_move(curr) )
+        return;
+
+    BUG_ON("unimplemented");
+}
diff --git a/xen/arch/riscv/include/asm/imsic.h b/xen/arch/riscv/include/asm/imsic.h
index f02d30cfcce3..b9ccfde39a04 100644
--- a/xen/arch/riscv/include/asm/imsic.h
+++ b/xen/arch/riscv/include/asm/imsic.h
@@ -145,4 +145,6 @@ int imsic_map_guest_file(struct vcpu *v, unsigned int vsfile_id);
 
 void imsic_vsfile_attach(struct vcpu *v);
 
+void imsic_migrate_vcpu(struct vcpu *curr);
+
 #endif /* RISCV_IMSIC_H */
-- 
2.56.1


