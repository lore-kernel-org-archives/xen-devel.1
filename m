Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34AC606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFxGS7TG
Received: from list by lists.xenproject.org with outflank-mailman.1548237.1722441 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRu-0002oa-Qj; Thu, 24 Dec 2026 16:13:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548237.1722441; Thu, 24 Dec 2026 16:13:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRu-0002mx-Gu; Thu, 24 Dec 2026 16:13:50 +0000
Received: by outflank-mailman (input) for mailman id 1548237;
 Thu, 24 Dec 2026 16:13:49 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglRt-0002Ud-CC
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglRs-00BzID-PC
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:48 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d448c-2eae-0a2a0a5409dd-0a2a4506cfe2-38
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:48 +0100
Received: from [209.85.218.42] (helo=mail-ej1-f42.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44bc-3eaf-0a2a45060019-d155da2ab81e-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:48 +0100
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so365971866b.2
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:48 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:47 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128828; x=1798733628; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yoydTqwdfKsQh0Vjh2Oz5edZDnkjmOD3B9CoHGazM9U=;
        b=GFxGS7TG548985zznq7jjf+8sD6A0ky0cRdOiJYFvXkQ9oCWWNw91bBxGmGukaiDcH
         HpU+yakxqmteklY4DEjzCCK9F4V5Bh/6G3GdwdMzum2QnMeZhKbhV890DDdiUoFQiI9N
         3cPOX1LzvY3KQ6s55V24e2BZmRJP0aeHvZhqlflHXkit+JhoM3Ze2BzSLmzt37dPtZFY
         1IlGDUc+NxQRfEx2wYghWVq0/LTpkbSEkSUovrgqpkHm4J9FeihbhUgemha2sTpq4Hak
         0KxmhO+5JdIWe+RbnABM+kgpjxx6VcIax9mx5PYoTlOVieesZ8Ti86t3yh/1MIDEDudM
         lENQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128828; x=1798733628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yoydTqwdfKsQh0Vjh2Oz5edZDnkjmOD3B9CoHGazM9U=;
        b=AJEFeu1Q68sggAjRAyqElC/vtpq4hoUZ61JQm7fwiEhuOeDpO7cRP45i0SQTYD3XaP
         r0jQVCtmn4Ibl7ivv3Y1OdNu7ea9kGwG2V+AxgR+03e3pHTCj9eXNK3KtGqJyZ7LBg9n
         Br3LG4IIJawkXjWQ2OFZsDIPuUUmpf/Ca+0h66S/BBU03mWN4BrUplB6xsCgRxoRMF42
         uUubzSxRNn97m/FCdaZXxxIxs+vmjnsEe4pKU3F6PfqQmuM6seb71WIV/klzvCaRRbm+
         1jOdB19KqN3ExThaIx30AmOglqxDwwTsbCAo7Y5JU/OtntzpV2EXDhUs2TufPtZ+g7ON
         9Nxg==
X-Gm-Message-State: AB4q+uFdbeNOBDnLiLjuc5THeZXfAtyYOmhYMqNDdwNIN3UkXjH5WMi2
	vaiZp2EKCH/ZvmL/7K0W6kn/VlfuATZLJ58lO3jOcAZ8TupDDUCQlFP1OmWgsg==
X-Gm-Gg: AZFdTZf5qeWXMto9fo8zaB2fK+j26xGrBEo45kqC5XDiHsh9EB6uNnywEupQETqOqAx
	pFd/voM0u6dAVKs8TKHrbAP4n2wuRwk/cI1ErTPqjK7swZDQ34ci7pea/v4+goefId6/+htc2tV
	CJVhNF8BoueGBrV/lSZVOEKCc7cU3Cj/eWngpxxYrq6zy6KZGN2t83Aeup4cyvkSF70mwIZaSGd
	kT36jQxFveVtvqR/rpGYCwfxtw9g32cHBzF3/vFLCa7qG7O0eEPVOUvY7IWoqHZdzmvfpJJBbDW
	mW/1fp/9M2uiLsL39a1NQc3EfnH7kKU7mtEKxnjCDiWSYczx3AAf0oF5knglikN0p4z/Sx9wAXp
	1zHxR1OkEagDFIL6aIqiTX/mcdaRuGNRpy6FLreQB5sfvQ6nyr22FE7EM9sF+UUrWZBqBow5zcZ
	AxKDUAt6cl0rW+qT+0FedwgC70C+/csKL/lDGDZIy250lFgaYi9BNwPuLcn4inH6SldxWcqtZZw
	uLOEJWG4pn85e6GpUjGvPn4xZ0h0TJAef9qQQgtm6MiJFjCdFteqi+568Cj4O7NPRf+zBWQQqla
	Nom9oOglCPmuyS8LO15k/olrOOkz39XhILenh+b0Z53TJbr7wo+T7IlMX00qjSFDG0IeY/so0zs
	4tKB8+TbIAid8j9g4sbsNgJfgpMg6Yxnzi98=
X-Received: by 2002:a17:907:608a:b0:c56:b19:435b with SMTP id a640c23a62f3a-c59ea947585mr642295166b.46.1798128828297;
        Thu, 24 Dec 2026 08:13:48 -0800 (PST)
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
Subject: [PATCH v5 09/39] xen/riscv: save and restore vsiselect on vCPU context switch
Date: Thu, 24 Dec 2026 17:12:43 +0100
Message-ID: <9dbac7261b65a2d38b97f32d58fbfcd55461f870.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1798128828-87354099-9AD82037/0/0
X-purgate-type: clean
X-purgate-size: 4631
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vsiselect isn't saved/restored, yet the guest writes it directly
(VS-mode accesses to siselect go to vsiselect). After a context switch a
vCPU therefore sees the selector left by the previous vCPU on that hart:
a guest writing siselect, getting descheduled, then accessing sireg hits
a register it never selected, and it can observe another guest's
selector value.

When Smstateen is implemented, access to vsiselect and vsireg is gated by
hstateen0.CSRIND (bit 60, SMSTATEEN0_SVSLCT in Xen's headers), and
v->arch.hstateen0 holds the bits vcpu_csr_init() ended up with. A clear
bit there covers the two cases in which the CSR has to be skipped:

 - Xen didn't hand the guest access to it, so the guest can't have changed
   the CSR and there is no state to preserve;
 - M-mode denied the state altogether. Smstateen makes a bit which is zero
   in mstateen0 read-only zero in hstateen0, and a zero bit in mstateen0
   traps accesses from every privilege mode less privileged than M-mode,
   HS-mode included, so Xen couldn't even read the CSR to save it.

Without Smstateen no bit controls access to the CSR, so it is saved and
restored whenever Ssaia is available.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Acked-by: Jan Beulich <jbeulich@suse.com>
---
Changes in v5:
 - Nothing changed. Only rebase.
---
Changes in v4:
 - Reword the commit message.
 - Add Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>.
 - Add Acked-by: Jan Beulich <jbeulich@suse.com>.
---
Changes in v3:
 - Rename from "xen/riscv: save and restore AIA state on vCPU context
   switch", as only vsiselect is switched now.
 - Save and restore only vsiselect: drop hviprio1 and hviprio2.
 - Rename vcpu_has_aia_state() to vcpu_can_access_vsiselect() and drop
   its hstateen0 bit argument.
 - Move switching vsie to uint64_t and csr_{read,write}64() to "xen/riscv:
   implement vCPU context switching".
 - Update the commit message.
---
Changes in v2:
 - New patch.
---
---
 xen/arch/riscv/domain.c             | 28 ++++++++++++++++++++++++++++
 xen/arch/riscv/include/asm/domain.h |  1 +
 2 files changed, 29 insertions(+)

diff --git a/xen/arch/riscv/domain.c b/xen/arch/riscv/domain.c
index defab7ba695d..53fbeb064a5f 100644
--- a/xen/arch/riscv/domain.c
+++ b/xen/arch/riscv/domain.c
@@ -329,6 +329,28 @@ int arch_domain_create(struct domain *d,
     return rc;
 }
 
+/*
+ * vsiselect is a per-hart CSR, but a guest changes it on its own: when V=1,
+ * VS-mode accesses to siselect are really accesses to vsiselect. Hence it is
+ * part of the vCPU context.
+ *
+ * When Smstateen is implemented, hstateen0.CSRIND (SMSTATEEN0_SVSLCT) gates
+ * that access, and a bit staying clear in v->arch.hstateen0 (see
+ * vcpu_csr_init()) means either that the guest was never given access to the
+ * CSR, and so can't have changed it, or that M-mode denied the state
+ * altogether, in which case the CSR can't be accessed from HS-mode either.
+ */
+static bool vcpu_can_access_vsiselect(const struct vcpu *v)
+{
+    if ( !riscv_isa_extension_available(NULL, RISCV_ISA_EXT_ssaia) )
+        return false;
+
+    if ( !riscv_isa_extension_available(NULL, RISCV_ISA_EXT_smstateen) )
+        return true;
+
+    return v->arch.hstateen0 & SMSTATEEN0_SVSLCT;
+}
+
 static void csrs_ctxt_switch_from(struct vcpu *p)
 {
     /*
@@ -354,6 +376,9 @@ static void csrs_ctxt_switch_from(struct vcpu *p)
     p->arch.vscause = csr_read(CSR_VSCAUSE);
     p->arch.vstval = csr_read(CSR_VSTVAL);
     p->arch.vsepc = csr_read(CSR_VSEPC);
+
+    if ( vcpu_can_access_vsiselect(p) )
+        p->arch.vsiselect = csr_read(CSR_VSISELECT);
 }
 
 static void csrs_ctxt_switch_to(struct vcpu *n)
@@ -378,6 +403,9 @@ static void csrs_ctxt_switch_to(struct vcpu *n)
     csr_write(CSR_VSCAUSE, n->arch.vscause);
     csr_write(CSR_VSTVAL, n->arch.vstval);
     csr_write(CSR_VSEPC, n->arch.vsepc);
+
+    if ( vcpu_can_access_vsiselect(n) )
+        csr_write(CSR_VSISELECT, n->arch.vsiselect);
 }
 
 static void ctxt_switch_from(struct vcpu *p)
diff --git a/xen/arch/riscv/include/asm/domain.h b/xen/arch/riscv/include/asm/domain.h
index 32a9a874bed2..0454614e230b 100644
--- a/xen/arch/riscv/include/asm/domain.h
+++ b/xen/arch/riscv/include/asm/domain.h
@@ -76,6 +76,7 @@ struct arch_vcpu {
     register_t vscause;
     register_t vsepc;
     uint64_t   vsie;
+    register_t vsiselect;
     register_t vsscratch;
     register_t vsstatus;
     register_t vstval;
-- 
2.56.1


