Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685D9606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 14:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VzjBrwL9
Received: from list by lists.xenproject.org with outflank-mailman.1543120.1718743 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfI8M-0007BY-Ll; Sun, 20 Dec 2026 14:43:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543120.1718743; Sun, 20 Dec 2026 14:43:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfI8M-0007BQ-J4; Sun, 20 Dec 2026 14:43:34 +0000
Received: by outflank-mailman (input) for mailman id 1543120;
 Sun, 20 Dec 2026 14:43:33 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <haseebashraf091@gmail.com>) id 1xfI8L-0007BK-8b
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 14:43:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfI8K-00FGom-5t
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 15:43:32 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b27e973-2eae-0a2a0a5409dd-0a2a45038dc2-18
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 15:43:32 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b27e994-fae8-0a2a45030019-d1558030a4dc-3
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 15:43:32 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso17923665e9.0
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 06:43:32 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.1.6]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda3704aaasm216611365e9.1.2026.12.20.06.43.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 06:43:30 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797777811; x=1798382611; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EWv6OP5ZFR+4zhN0UhXvjnCmN6+rjIhdd9wx0wSZn0Y=;
        b=VzjBrwL9yzsiBpJsTNsoupBqp1QUP2Jd0Kcs5XjJ9jhifjuG+8M2kukLVve+JaplBI
         28Wp3YNRrMg2HcfNg02YrMebAYXDT83SD32IYO60GwXWbPqbjLaPvnOLwDvI5AJ+sd0N
         3+8azPSAHgHwWcekkX9gDKNvW1y0RVbrp1jdU28Gpu3TOCvDpQIdEjmbjqouTj65FCRa
         puhJr6wlv5BuKY4THPDhy8R3rtd+ZdDrF06fMhSvlUAsuIR7mg2bloAPDJDLJ9GpmUVx
         wuE8yex8es8NoALGKhmQ5mEPdGzqfQ3xvq9FRXl5q2B09OtK/urrE4OJrj0K7DLtG71d
         TlRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777811; x=1798382611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EWv6OP5ZFR+4zhN0UhXvjnCmN6+rjIhdd9wx0wSZn0Y=;
        b=yL4HAFp/zbrenn61cgOqSb18w4+hV9clzapYb+rphBKI+5hUDM7mcgwL6K9SqZNkPN
         m6y8G7AVZ5auWCJwZmMT3l/07s+ZtY3NemVsL7cKT5x14Tul4UErizFoZVhaDipioAs1
         KKBj4lNXkmzhdOmWfL0HZrXZURppO5uZslMGt490mQ8n/JGECCLmGAN2pEbqIDxJo/cb
         gVvKucWm+BI9c8o/jfxw55ApwDOShTusu104DTdCWkWhwwTXI3hTBO7zo1DmPV3WlXSq
         kueBDekamvvVYQB3gkEteG0xiSLvTZmXzwM/HsZP986/V0ve7Jhl7QJv2VG/aNeG2xbs
         ZUlA==
X-Gm-Message-State: AB4q+uG9KIQl1f5yrpCb8bln1Wa28ER51fmmcFy2UC7dlGngw67fycFa
	j5R2nCPiQfa1jTtM/VSNZIggvMRlOYdPwRmmwEZmMtZagRJ3RT5Tm4U9
X-Gm-Gg: AZFdTZflbRz6PQ0gVyjNqwr+ebZ2TyYnmS5gRiQUPgi57cs7MggeaGWd4WwVJ0MnYsp
	+y0p/q1rfMzfJIDAVmQwGiurH8LL3k0T7uvbqTh/tSZlE35fTIPS6fN5huQADo16AkVPOHNAFte
	a7Aar0rAlXsYUjvHT+c3tj1MEc0JGZ3SxJAbWWJVABJKP/m9BjWPmKPyPBcK+o4ZF4jushhGpsQ
	B2IfgtS2N8SxQcGkFDyZdPGBPZ3jJ2KCmyNmGzy5zRdV1vSkn5M+I6YCDQLPMDhdadYzE00faMX
	/H5Cxjrr9/cmzfGpFkPIVIJcmIgiSp+qKsL/gO02rb899yzBfnEeVUhjKObrW0vBV45IgcqyvD1
	46beb9vWoDJtJ/tquDpfJbamdFR03ULTeZ8eFpPDzfP4tXtdK5GN/6Hdh/BC+0B64ROp84JGtAi
	YS/kF6IJh+2jFLQ8MW2Ia9WjT/iyDPGaKdL0uxO2FXNg7OxEBXzeVcBwhLXWcDsHcRghpr2FWL2
	2KnCcxzzS6IfFZEqJjn/MkDx5ygOdLlvjD7xzUhOU4K47oCXzoS+POLteB01e6GSVgQkWzV6iMd
	hq/WiqyrZQATbqNud272NGFwbrI3Nj/Q5f3p0K/xKhdWys2mfuimEvGqWEVOr0EM6hwGnY9nWcC
	qKOacZFBl2X9+5C5RHw3gI2f2rmLTrV5MuR1p1IsFWA==
X-Received: by 2002:a05:600c:34cc:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bdb24eeea0mr72467145e9.1.1797777811275;
        Sun, 20 Dec 2026 06:43:31 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: julien@xen.org,
	jbeulich@aol.com
Cc: xen-devel@lists.xenproject.org,
	haseebashraf091@gmail.com,
	haseeb.ashraf@siemens.com,
	sstabellini@kernel.org,
	bertrand.marquis@arm.com,
	michal.orzel@amd.com,
	Volodymyr_Babchuk@epam.com,
	andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	jbeulich@suse.com,
	roger@xenproject.org,
	oleksii.kurochko@gmail.com,
	community.manager@xenproject.org,
	dpsmith@apertussolutions.com
Subject: [RFC PATCH] xen/xlate_mmu: unmap foreign pages with batched hypercalls
Date: Sun, 20 Dec 2026 19:43:23 +0500
Message-ID: <20261220144323.478851-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6432783d-0142-44cc-beca-e73b7dcb6e55@xen.org>
References: <6432783d-0142-44cc-beca-e73b7dcb6e55@xen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1797777812-6E6CE4E9-20F2FE39/0/0
X-purgate-type: clean
X-purgate-size: 6100
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Unmapping a foreign mapping, for example a device model dropping an
entry of its mapcache, removes the frames of the range one
XENMEM_remove_from_physmap at a time. A 64 KiB mapping costs sixteen
hypercalls and sixteen TLB invalidations in the hypervisor, which adds
up when Xen itself runs on top of another hypervisor.

Add the XENMEM_remove_from_physmap_batch interface, which removes
several pages from the physical address space of a domain at once and
reports a result per entry in errs[], and use it to remove the frames
of the range, up to 128 per hypercall, 64 on 32-bit builds. As before,
the result of the individual removals is ignored. The buffers are on the
stack, and 64 entries keep them below the frame size limit of 32-bit
builds.

If the hypervisor does not implement the hypercall, which is remembered
after the first -ENOSYS or -EOPNOTSUPP, or the batch fails, fall back to
XENMEM_remove_from_physmap.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
Depends on the Xen patch "xen/memory: add XENMEM_remove_from_physmap_batch"
(hypercall number 29), which is not merged yet. Based on v6.12.111.
 drivers/xen/xlate_mmu.c        | 71 +++++++++++++++++++++++++++++++---
 include/xen/interface/memory.h | 43 ++++++++++++++++++++
 2 files changed, 109 insertions(+), 5 deletions(-)

diff --git a/drivers/xen/xlate_mmu.c b/drivers/xen/xlate_mmu.c
index f17c4c0..ddf45a7 100644
--- a/drivers/xen/xlate_mmu.c
+++ b/drivers/xen/xlate_mmu.c
@@ -171,19 +171,80 @@ int xen_xlate_remap_gfn_array(struct vm_area_struct *vma,
 }
 EXPORT_SYMBOL_GPL(xen_xlate_remap_gfn_array);
 
+/*
+ * Number of frames removed with one XENMEM_remove_from_physmap_batch. Xen
+ * processes 128 as one chunk. The buffers are on the stack: 32-bit builds use
+ * half of that, to stay below their frame size limit (1 KiB).
+ */
+#ifdef CONFIG_64BIT
+#define XEN_XLATE_UNMAP_BATCH	128
+#else
+#define XEN_XLATE_UNMAP_BATCH	64
+#endif
+
+/* Set once the hypervisor has told us it has no batch hypercall. */
+static bool xen_xlate_rm_batch_missing __read_mostly;
+
+struct unmap_batch {
+	unsigned int nr;
+	xen_pfn_t gpfns[XEN_XLATE_UNMAP_BATCH];
+	int errs[XEN_XLATE_UNMAP_BATCH];
+};
+
+static void unmap_batch_flush(struct unmap_batch *b)
+{
+	unsigned int i;
+
+	if (!b->nr)
+		return;
+
+	if (!READ_ONCE(xen_xlate_rm_batch_missing)) {
+		struct xen_remove_from_physmap_batch rb = {
+			.domid = DOMID_SELF,
+			.nr_gpfns = b->nr,
+		};
+		int rc;
+
+		set_xen_guest_handle(rb.gpfns, b->gpfns);
+		set_xen_guest_handle(rb.errs, b->errs);
+
+		/* As with single removals, the per entry results are ignored. */
+		rc = HYPERVISOR_memory_op(XENMEM_remove_from_physmap_batch, &rb);
+		if (!rc) {
+			b->nr = 0;
+			return;
+		}
+		if (rc == -ENOSYS || rc == -EOPNOTSUPP)
+			WRITE_ONCE(xen_xlate_rm_batch_missing, true);
+	}
+
+	/* No batching, or it failed: remove the frames one by one. */
+	for (i = 0; i < b->nr; i++) {
+		struct xen_remove_from_physmap xrp;
+
+		xrp.domid = DOMID_SELF;
+		xrp.gpfn = b->gpfns[i];
+		(void)HYPERVISOR_memory_op(XENMEM_remove_from_physmap, &xrp);
+	}
+	b->nr = 0;
+}
+
 static void unmap_gfn(unsigned long gfn, void *data)
 {
-	struct xen_remove_from_physmap xrp;
+	struct unmap_batch *b = data;
 
-	xrp.domid = DOMID_SELF;
-	xrp.gpfn = gfn;
-	(void)HYPERVISOR_memory_op(XENMEM_remove_from_physmap, &xrp);
+	b->gpfns[b->nr++] = gfn;
+	if (b->nr == XEN_XLATE_UNMAP_BATCH)
+		unmap_batch_flush(b);
 }
 
 int xen_xlate_unmap_gfn_range(struct vm_area_struct *vma,
 			      int nr, struct page **pages)
 {
-	xen_for_each_gfn(pages, nr, unmap_gfn, NULL);
+	struct unmap_batch b = { .nr = 0 };
+
+	xen_for_each_gfn(pages, nr, unmap_gfn, &b);
+	unmap_batch_flush(&b);
 
 	return 0;
 }
diff --git a/include/xen/interface/memory.h b/include/xen/interface/memory.h
index 1a371a8..99f3b0a 100644
--- a/include/xen/interface/memory.h
+++ b/include/xen/interface/memory.h
@@ -259,6 +259,49 @@ struct xen_remove_from_physmap {
 };
 DEFINE_GUEST_HANDLE_STRUCT(xen_remove_from_physmap);
 
+/*
+ * A batched version of XENMEM_remove_from_physmap: remove several pages from
+ * the guest physical address space of a domain with a single hypercall.
+ * Each entry gets the result XENMEM_remove_from_physmap would have returned.
+ *
+ * The entries are processed in order, a chunk at a time. A chunk is processed
+ * with the p2m of the domain locked, so each entry removes the mapping that
+ * is present at its GPFN when the entry is processed. The interface carries
+ * GPFNs only, it does not check that a mapping is the one the caller saw
+ * earlier, and the chunks are not processed atomically with respect to other
+ * changes of the p2m.
+ *
+ * The return value is 0 if the list was processed, and then errs[] holds the
+ * per entry results, or a negative error. -EOPNOTSUPP is returned where the
+ * operation is not implemented, and callers can fall back to
+ * XENMEM_remove_from_physmap. A hypervisor that predates the operation
+ * returns -ENOSYS, so callers should handle both.
+ * Processing is not transactional: a negative return may follow completed
+ * removals, including a chunk whose result copy failed.
+ *
+ * arg == addr of xen_remove_from_physmap_batch_t.
+ */
+#define XENMEM_remove_from_physmap_batch 29
+struct xen_remove_from_physmap_batch {
+    /* IN */
+    /* Which domain to change the mapping for. */
+    domid_t domid;
+
+    /* Number of entries in gpfns[] and errs[]. */
+    uint16_t nr_gpfns;
+
+    /* Must be zero. */
+    uint32_t pad;
+
+    /* GPFNs of the current mappings of the pages. */
+    GUEST_HANDLE(xen_pfn_t) gpfns;
+
+    /* OUT */
+    /* Per entry error code, 0 on success. */
+    GUEST_HANDLE(int) errs;
+};
+DEFINE_GUEST_HANDLE_STRUCT(xen_remove_from_physmap_batch);
+
 /*
  * Get the pages for a particular guest resource, so that they can be
  * mapped directly by a tools domain.
-- 
2.43.0


