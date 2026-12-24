Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28045606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXMJ4c/S
Received: from list by lists.xenproject.org with outflank-mailman.1548285.1722631 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSc-0002lQ-5j; Thu, 24 Dec 2026 16:14:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548285.1722631; Thu, 24 Dec 2026 16:14:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSa-0002f9-W0; Thu, 24 Dec 2026 16:14:32 +0000
Received: by outflank-mailman (input) for mailman id 1548285;
 Thu, 24 Dec 2026 16:14:12 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglSF-0006av-0R
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglSE-00EDuG-C3
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:10 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d449e-8faa-0a2a0a5109dd-0a2a450ae9b4-34
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:10 +0100
Received: from [209.85.218.42] (helo=mail-ej1-f42.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44d2-f2d2-0a2a450a0019-d155da2aa54c-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:10 +0100
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c56b64846dbso551163066b.1
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:10 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:09 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128850; x=1798733650; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Fpbz1LYJ9TFakwVWGbOTIUfFm0EB+isrCmJD0YGTZc=;
        b=PXMJ4c/SAJkUinTR3NSfIU5h4HguPBANZ1AONiUEgzEvoTVE5gzWNyrGhihmh1sqvj
         MJI9GivZuq2W8NU65p/Q7Wcvagr8kusWJkNw8jtrIxnL8XK2M6dyKB7mklqExrvOEEM5
         oTLYjKxHL3JB4Xl3BQISWlPkXbo0vWQDFO7eV5XRqBlvbKZ3hcxqG56YPMmfQTnRn8iB
         vovSw0Hj8+BIQs3M9XqXN08BcA5k9xh2SNVvQ8IDdCnpqdCedTksHUwRs1FGWFbMtEWr
         dMl14W5MDb0+sr4D9UEXUsLCRkxVPWRqW1U3HAz0yqj5pAEYUDvcCvwtTHY5lZa17Cjm
         vYiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128850; x=1798733650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Fpbz1LYJ9TFakwVWGbOTIUfFm0EB+isrCmJD0YGTZc=;
        b=CFYiYG6dRqaxr3DN0g629JQmeIKy1B1ua2oOAlY0r73pujI0PN9SCPQHWWnA+zihNQ
         enNCJPkgtcWRLdtA4dOuWF/fySJiLw+ME6evQH8njVG98sFCDvWM4nBVvR3RSZKO5mBz
         D5a+Q/lCfToL89PW2RcgKWw/ccSVi0IY7IIlTkbEw14qbn35IopFJrjVojxQDC3dxx6d
         r4rYFffEdJMqO1k64spYVBYNVfGUW6WS0SAoo2A9XxTAv9I+rVjV9iYc2DL0E0GKQu0k
         v7i0qyH7tS7i8QSpblE5SU994zO6Gt+OrradXgSbrGz0a0ZvRAXXVdnDzc2edWUyxaOu
         +cNg==
X-Gm-Message-State: AB4q+uGB+hucJEn716RZ06cZUBaeySInTcNPi6CYORj5ExOIxHssfEGq
	/xVFkyA90QdfphEZf78y1TSIb944o4YfAgwvFlpy3mMeJBnoz0tPgfSvjzTf/A==
X-Gm-Gg: AZFdTZfxdb6J3evzW7YrbwTUlKOsVNmiQJAtexAqW3X8zBYFv+75EyPZ3osR7OGbgK6
	qVNKS6Gk93VpX8lU5qgMtW0ncade/KguMT08GSEjfXQ2Btp38fp/VyZ64Rmq6HsJBmnTlh1v3sZ
	/9dj5oUbfgaGV9DIdnlRUjQwrihn11vjZF/epATls74Cr37/CV3KyamzCj00t0TcOup/0zyeGz6
	x+jn3hC5VQjt7hzFARtPJJJTA6hp8c5iCYZqpKBMxMJmea/Qrljo4onUqH50BUysoS0Pgg9WsJh
	4cCaajOCfldwPP+J0faDb09Q4wL2QGGNP36z7pkIo/DmD9U+7oSMfvrM8pm9VD9xQQiXULx35sf
	gEau/HNUoLZdJzoQUYsIfg0VS8uY5icF0CsMU40VyI2ZmViYnc2//SOGJOMo+BHqGHKA8qQSfkT
	QhPtfRq5oUOmhF7K/Z4hFXdI0Tu/pPgrlhy1YZW12Ta1Nc+ZOaajCLjVUZJ4ZN4sckcK9GkjHic
	4dPFB5IySHgLzQo4tIcFfFnAA6MP/LVbzJVeI8CRENY5iy8wOao9AUvE+ljjM7ozaRzrlH+kPLE
	pYQOSYNiTGJkvoMp8r+Tjg7sV3TNo7qKMDQqUH3wNicVbLAEl831UdzUMaYlA4skPeim0YtfK77
	Kh6tHesn9gvdRzg==
X-Received: by 2002:a17:907:86a0:b0:c56:cc8e:ea4a with SMTP id a640c23a62f3a-c59ea7be764mr613337766b.8.1798128849853;
        Thu, 24 Dec 2026 08:14:09 -0800 (PST)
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
Subject: [PATCH v5 32/39] xen/riscv: restore register state in the new IMSIC VS-file
Date: Thu, 24 Dec 2026 17:13:06 +0100
Message-ID: <4254a2b3680761da98a7cb44a81f6a4c8a2f141c.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1798128850-4B4D7CFC-4A85365E/0/0
X-purgate-type: clean
X-purgate-size: 6514
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Complete the migration of a vCPU's guest interrupt file: move the state
saved from the old IMSIC VS-file into the new one and make the vCPU use
the new VS-file.

The interrupt producers have already been retargeted to the new
VS-file, so MSIs may land in it before the saved state is restored.
Hence the saved eip/eie bits are ORed into the new VS-file rather than
written to it, so that such MSIs aren't lost. eithreshold and
eidelivery are restored last: the new VS-file was cleared when it was
acquired, so it doesn't deliver interrupts until its pending and enable
bits are complete.

As with reading the old VS-file, this has to be done on the pCPU owning
the new VS-file, with hstatus.VGEIN temporarily selecting it. That is
v->processor, the pCPU the vCPU runs on.

Finally, point hstatus.VGEIN in the registers restored when the vCPU
enters the guest at the new VS-file, so that it becomes the source of
the vCPU's VS-level external interrupts and the file the guest accesses
through its siselect/sireg. With that the migration is complete, so
drop the BUG_ON("unimplemented") placeholder from imsic_vsfile_move().

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v5:
 - Drop "64-bit" and the reference to imsic_eix_check() from the comment
   above imsic_eix_set64().
 - Use imsic_vsfile_restore(), the new name of imsic_vsfile_deselect().
---
Changes in v4:
 - Drop imsic_eix_set(), following the removal of the switchcase
   expansion pyramid: imsic_eix_set64() uses imsic_vs_csr_set() directly.
 - Name imsic_eix_check() in the comment above imsic_eix_set64() rather
   than saying "above".
 - Use imsic_vsfile_select() and imsic_vsfile_deselect().
 - Make mrif in imsic_vsfile_local_update() a pointer to const.
 - Don't arm HGEIE for the new interrupt file: the file is now moved by
   the vCPU itself, which runs meanwhile, and imsic_ctxt_switch_from()
   arms it once the vCPU is switched out.
 - Restore the state in imsic_vsfile_move(), which now does the move for
   imsic_migrate_vcpu().
 - Restore the new file with a direct call rather than through
   imsic_call_on_cpu(), as it belongs to the pCPU the vCPU runs on. Give
   imsic_vsfile_local_update() a typed pointer and drop its cf_check.
 - Update the commit message accordingly.
 - Point hstatus.VGEIN at the new file with imsic_vsfile_set_vgein(),
   which replaces the open-coded update and its comment.
---
Changes in v3:
 - Reword the commit message: explain why the saved state is ORed into
   the new VS-file and why eithreshold and eidelivery are restored last,
   drop the note about explanatory comments.
 - Leave the trailing semicolon of the switchcase macros to their users.
 - Drop the redundant parentheses around the arguments of
   imsic_vs_csr_set() as they are passed to csr_*() as whole
   expressions.
 - Add missing break after ASSERT_UNREACHABLE() in the default case of
   imsic_eix_set().
 - Restore the state on v->processor and take the id of the new IMSIC
   VS-file from vsfile_data.hgei, as imsic_migrate_vcpu() no longer has
   separate local variables for the new VS-file.
 - Explain why hstatus and vsiselect are saved and restored with a short
   comment in imsic_vsfile_local_update().
 - Introduce imsic_eix_set64() to set bits of a whole 64-bit EIx group,
   which lets the #ifdef CONFIG_RISCV_32 in imsic_vsfile_local_update()
   go.
 - Move the MASK_INSR() conversion and the comment rewording in
   imsic_vsfile_local_read_clear() to the patch introducing that
   function.
---
Changes in v2:
 - New patch.
---
---
 xen/arch/riscv/imsic.c | 56 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 55 insertions(+), 1 deletion(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index c091e0661bfb..e3600ddc908b 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -125,6 +125,12 @@ do {                            \
     csr_swap(CSR_VSIREG, v);        \
 })
 
+#define imsic_vs_csr_set(c, v)      \
+do {                                \
+    csr_write(CSR_VSISELECT, c);    \
+    csr_set(CSR_VSIREG, v);         \
+} while (0)
+
 #define imsic_vs_csr_write(c, v)    \
 do {                                \
     csr_write(CSR_VSISELECT, c);    \
@@ -166,6 +172,15 @@ static uint64_t imsic_eix_swap64(unsigned int ireg, uint64_t val)
     return old;
 }
 
+/* Set bits of a whole EIx group. */
+static void imsic_eix_set64(unsigned int ireg, uint64_t val)
+{
+    imsic_eix_check(ireg);
+    imsic_vs_csr_set(ireg, val);
+    if ( IS_ENABLED(CONFIG_RISCV_32) )
+        imsic_vs_csr_set(ireg + 1, val >> 32);
+}
+
 unsigned int vcpu_guest_file_id(const struct vcpu *v)
 {
     return ACCESS_ONCE(v->arch.vimsic_state->guest_file_id);
@@ -1134,6 +1149,42 @@ int __init vimsic_make_domu_dt_node(struct kernel_info *kinfo,
     return fdt_end_node(fdt);
 }
 
+static void imsic_vsfile_local_update(const struct imsic_vsfile_data *idata)
+{
+    unsigned int i;
+    const struct imsic_mrif *mrif = idata->mrif;
+    struct imsic_vsfile_ctx ctx;
+    unsigned long flags;
+
+    /* We can only update if we have a HW IMSIC context */
+    if ( !idata->hgei )
+        return;
+
+    /*
+     * No atomic accessors are needed to read the values out of the MRIF here,
+     * as this is always called with a pointer to a temporary MRIF on the
+     * stack.
+     */
+
+    /* Nothing on this pCPU is to run with the file selected meanwhile. */
+    local_irq_save(flags);
+
+    imsic_vsfile_select(idata->hgei, &ctx);
+
+    for ( i = 0; i < idata->nr_eix; i++ )
+    {
+        imsic_eix_set64(IMSIC_EIP0 + i * 2, mrif->eix[i].eip);
+        imsic_eix_set64(IMSIC_EIE0 + i * 2, mrif->eix[i].eie);
+    }
+
+    imsic_vs_csr_write(IMSIC_EITHRESHOLD, mrif->eithreshold);
+    imsic_vs_csr_write(IMSIC_EIDELIVERY, mrif->eidelivery);
+
+    imsic_vsfile_restore(&ctx);
+
+    local_irq_restore(flags);
+}
+
 /*
  * Take a h/w guest interrupt file on the pCPU @v runs on and make it the
  * vCPU's one.
@@ -1320,7 +1371,10 @@ static void imsic_vsfile_move(struct vcpu *v)
     /* Free-up old IMSIC VS-file */
     vgein_release(v, old_vsfile_id, old_vsfile_cpu);
 
-    BUG_ON("unimplemented");
+    /* Restore register state in the new IMSIC VS-file */
+    imsic_vsfile_local_update(&vsfile_data);
+
+    imsic_vsfile_set_vgein(v, vsfile_data.hgei);
 }
 
 /*
-- 
2.56.1


