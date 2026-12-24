Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74C6606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCmGZneI
Received: from list by lists.xenproject.org with outflank-mailman.1548265.1722545 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSD-00064M-EI; Thu, 24 Dec 2026 16:14:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548265.1722545; Thu, 24 Dec 2026 16:14:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSB-00060F-Od; Thu, 24 Dec 2026 16:14:07 +0000
Received: by outflank-mailman (input) for mailman id 1548265;
 Thu, 24 Dec 2026 16:14:03 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglS6-00055G-PT
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglS6-00EYON-5A
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:02 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44bf-bab6-0a2a0a5309dd-0a2a4507ca64-14
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:02 +0100
Received: from [209.85.218.54] (helo=mail-ej1-f54.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44ca-b4ea-0a2a45070019-d155da36c463-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:02 +0100
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c566b9e2899so474139966b.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:02 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:01 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128842; x=1798733642; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=abp5FtHVMt3+fCdHHxYAVKdxo20fhxD9dBbm/4sI8Js=;
        b=HCmGZneIY2bLdRiSij+4SFixfFSu0AIiOxQWi5ZjREJG0u5af/fGxBc5kP2bC70iwr
         uwu2jK0ogybE6lSXZ30BGj2guMnzP64e1QVNfTtORklQhgjrJPRaUMONLyuALhACENRB
         oLslHN9eRBTabsgE8Ler8DVXCRRGEMVgKEwyIN5VfJVufd1Nh8C7IULnSULyLR67mIjj
         H/geIb1j7OAA0rl9f/MFchwWsS5Ae1IoJKMngskjCDDRBXSRp9CVuLJ6U1ArRJrk4+br
         mf3wxIgK7LuYq62HJ4PKZBMLy8mruA1tjFM6dSJFetkIHMRCzz/ts9KYDHgoXiwqdURs
         F4TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128842; x=1798733642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=abp5FtHVMt3+fCdHHxYAVKdxo20fhxD9dBbm/4sI8Js=;
        b=EIJzyaksOMi6C+Im0T6h5LpiQejg3VAhZaRSfYKZ1NDmQYYuy7zzBDGp7Q9XTn+VUb
         43ZsVu7u1W9Vj+mIG64YO7x9HG8eA+ioJgKPp6ibNkAvPsMz1WPmfiDDG3qd38CZLMOc
         BAXwvArigZDWkG888j1jz9vlKAmqgVytdd6vr6x5JJmkYQIpliFHM3ctt2YI67IPBPXQ
         5HdaqN5ZMFHSpOWy4dmXo0/JXjRbELky0PjBC8As4TS/wKMFrbjFXSA1B1MuIqJ+sUfD
         QcvB5SlT64QyhQznGMQZ0cPlWYinRUj9NujRX4Qnn9MvzGBd5AxvxqYOQzUJo9e7SPxR
         1RXw==
X-Gm-Message-State: AB4q+uEyRFuHZdoqgVLuCXzIjbx4AIRWRWkIbR5caPzXP9zP/1Vf4Oon
	sa7JByGnbwdCODYRjEiZc+8oX9hhXltBy523HoqoZt6ntolvZ/eX6jlenjPQMA==
X-Gm-Gg: AZFdTZcZoKiP7MCxZE6IPmT8m52FLHOvmXvbbAEoCgbzke+YwbGc8hjPqG0h+HYAX25
	JHOQiZoteec+EV79R/59Yv0Cz0LpUdeGWx/2bKPbvGv4QZx2ghM2cF/LOsBPhEv9SDcW80UnONk
	UzSH2mcPhotmozDTWwJ+Ln7YTHKANm9WAWFntN0GeM3ciGsY7bIHOCEviTB7DyaYV31vm+GF5Ts
	dOC/yI6pbEVRovRZKA6VQbA9iwIn/SiBsy9spNKsRPAwt1QLRQqiB31HSB/UgJX6XEjfsVLM+bv
	s3rcHzhCUTbyDQhEGO3ZVDFMjUiNDK7FOKvX1FORSx77DMN97aMe8hMnfcShdgLLPthdrvHw8RD
	DaxG2jZ/Q7guktlTDWu7qRqTtzC/XlDTxu2gt7r121icR3sMNpSx8/AnK9z0290HvXVxPnhnNuC
	9d6TICqGlpwagR5uzA/kiT2pJKR6FZA0f/pGTWMZbt1IuKoWZddbRPWYfsZ0TU0gvyDA4qHKXXb
	6gVV8IRRI9ZKvKnYKNx6xJMZLI28smWvhGSaSfKQDeimgvMxBHY70QN4rBQpw+GOOfcUBohH6nt
	JCf+oMwAtO9nEvCQDe7KFLLIxarEkChW9DRWq1lfJs6loO4FEtl5sMf7kbafvLqzrNoIP4wqrnE
	mnak/LIcLocKdx0KM4MRjGhZFd1K/GHmiR0Y=
X-Received: by 2002:a17:907:3f0a:b0:c54:db09:c7c6 with SMTP id a640c23a62f3a-c59ea804358mr623239366b.9.1798128841456;
        Thu, 24 Dec 2026 08:14:01 -0800 (PST)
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
	Stefano Stabellini <sstabellini@kernel.org>,
	Jan Beulich <jbeulich@suse.com>
Subject: [PATCH v5 23/39] xen/riscv: map IMSIC interrupt file for vCPUs
Date: Thu, 24 Dec 2026 17:12:57 +0100
Message-ID: <800e924bc2b460b1909c2506c9ca2c7671da207f.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1798128842-362C4AE4-6DE41480/0/0
X-purgate-type: clean
X-purgate-size: 6238
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A guest running in VS-mode expects its own IMSIC S-file at offset 0 of its
guest-physical IMSIC block. Physically, the guest-file (G-file) assigned to
this vCPU lives at a hart-relative offset given by guest_file_id (assigned
via the vGEIN allocator). Therefore, imsic_map_guest_file() uses stage-2
translation to redirect the guest's fixed per-vCPU GPA page (offset 0) to
the specific physical guest-file page.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Acked-by: Jan Beulich <jbeulich@suse.com>
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
imsic_map_guest_file() gets its user in "xen/riscv: introduce IMSIC h/w
interrupt file attaching to vcpu".
---
Changes in v5:
 - Nothing changed. Only rebase.
---
Changes in v4:
 - Move ahead of the patch using imsic_map_guest_file(), introducing it
   here instead of replacing a stub.
---
Changes in v3:
 - Add Acked-by: Jan Beulich <jbeulich@suse.com>
 - Use dprintk() instead of printk() for the IMSIC_DEBUG message in
   imsic_map_guest_file().
 - Add Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Changes in v2:
 - Use GUEST_IMSIC_S_BASE instead of imsic_cfg.base_addr as the base of the
   guest address to map to, and change the type of gaddr to paddr_t as it
   holds a guest physical address.
 - Rename guest_stride to guest_offset: it is an offset of the VS-file inside
   the pCPU's IMSIC block, not a stride.
 - Use PRIpaddr for physical addresses and %u for unsigned values in the
   debug/error messages.
 - Switch the mapping failure message from printk() to dprintk(XENLOG_ERR, ...).
 - Update the comment above imsic_map_guest_file(): vCPUs aren't pinned, they
   run on the pCPU chosen by the scheduler, and mention that on migration a
   VS-file is acquired on the new pCPU and mapped at the same GFN, so the
   stale mapping is replaced rather than explicitly torn down.
---
---
 xen/arch/riscv/imsic.c             | 70 ++++++++++++++++++++++++++++++
 xen/arch/riscv/include/asm/imsic.h |  2 +
 2 files changed, 72 insertions(+)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 2289d2ec1a20..48f6c794573f 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -26,6 +26,7 @@
 #include <xen/xvmalloc.h>
 
 #include <asm/imsic.h>
+#include <asm/p2m.h>
 
 /*
  * Limits of the riscv,imsics DT properties, bounded by the width of the
@@ -375,6 +376,75 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
     return 0;
 }
 
+/*
+ * Map the physical IMSIC guest interrupt file (G-file) assigned to vCPU
+ * into the domain's stage-2 guest-physical address space.
+ *
+ * In the machine's physical address space (SPA), each hart's IMSIC
+ * supervisor-level file (S-file) is located at offset 0 of its address
+ * block, followed contiguously by GEILEN guest files at offsets of
+ * 1, 2, ..., N pages.
+ *
+ * Because a guest OS running in VS-mode expects its own supervisor-level
+ * interrupt file to be at offset 0 of its guest-physical IMSIC block, the
+ * hypervisor must use stage-2 address translation to map the vCPU's
+ * guest-physical "supervisor" page (GPA offset 0) to the specific
+ * physical guest file page (SPA offset guest_file_id) on the physical hart.
+ *
+ * A vCPU runs on the pCPU the scheduler picked for it (v->processor), and
+ * the guest file it is given (guest_file_id, from the vGEIN allocator)
+ * belongs to that very pCPU's IMSIC. A guest_file_id of 0 indicates that no
+ * hardware guest file is selected (matching the architectural behavior where
+ * vGEIN = 0 in the hstatus CSR selects no guest external interrupt source),
+ * requiring the VS-file to be emulated in software.
+ *
+ * Consequently the mapping installed here is only valid as long as the vCPU
+ * stays on that pCPU. When it migrates, a VS-file is acquired on the new
+ * pCPU and mapped at the very same GFN, so the stale mapping needs no
+ * explicit tear-down: it is simply replaced.
+ *
+ * The base guest-physical address advertised to the guest in the device
+ * tree matches offset 0 of the vCPU's virtual IMSIC block. Stage-2
+ * translation ensures that guest supervisor accesses to this page are
+ * transparently routed to the real hardware VS-file granted to it on
+ * the pCPU it currently runs on.
+ */
+int imsic_map_guest_file(struct vcpu *v, unsigned int vsfile_id)
+{
+    struct domain *d = v->domain;
+    unsigned int cpu = v->processor;
+    paddr_t gaddr = GUEST_IMSIC_S_BASE + (IMSIC_MMIO_PAGE_SZ * v->vcpu_id);
+    paddr_t paddr, guest_offset;
+    int res;
+
+    /* Nothing to map in the case of sw interrupt file. */
+    if ( !vsfile_id )
+        return 0;
+
+    guest_offset = vsfile_id * IMSIC_MMIO_PAGE_SZ;
+
+    paddr = imsic_cfg.msi[cpu].base_addr + imsic_cfg.msi[cpu].offset +
+            guest_offset;
+
+#ifdef IMSIC_DEBUG
+    dprintk(XENLOG_DEBUG,
+            "%s: %pv: ga(%#"PRIpaddr") -> pa(%#"PRIpaddr"), cpu(%u), "
+            "guest_file_id(%u) base_addr(%#"PRIpaddr") offset(%#lx)\n",
+            __func__, v, gaddr, paddr, cpu, vsfile_id,
+            imsic_cfg.msi[cpu].base_addr, imsic_cfg.msi[cpu].offset);
+#endif
+
+    res = map_regions_p2mt(d, gaddr_to_gfn(gaddr),
+                           PFN_DOWN(IMSIC_MMIO_PAGE_SZ), maddr_to_mfn(paddr),
+                           arch_dt_passthrough_p2m_type());
+    if ( res )
+        dprintk(XENLOG_ERR,
+                "%s: Failed to map %#"PRIpaddr" to the guest at %#"PRIpaddr"\n",
+                __func__, paddr, gaddr);
+
+    return res;
+}
+
 int cf_check vcpu_imsic_init(struct vcpu *v)
 {
     struct vimsic_state *imsic_state;
diff --git a/xen/arch/riscv/include/asm/imsic.h b/xen/arch/riscv/include/asm/imsic.h
index b01756614d51..d619a5bb1280 100644
--- a/xen/arch/riscv/include/asm/imsic.h
+++ b/xen/arch/riscv/include/asm/imsic.h
@@ -101,4 +101,6 @@ unsigned int vcpu_guest_file_id(const struct vcpu *v);
 
 int vimsic_make_domu_dt_node(struct kernel_info *kinfo, unsigned int *phandle);
 
+int imsic_map_guest_file(struct vcpu *v, unsigned int vsfile_id);
+
 #endif /* RISCV_IMSIC_H */
-- 
2.56.1


