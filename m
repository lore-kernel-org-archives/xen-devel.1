Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A92606A321
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZANx8Zu
Received: from list by lists.xenproject.org with outflank-mailman.1548298.1722681 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSo-0005Bn-T1; Thu, 24 Dec 2026 16:14:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548298.1722681; Thu, 24 Dec 2026 16:14:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSm-00054K-Px; Thu, 24 Dec 2026 16:14:44 +0000
Received: by outflank-mailman (input) for mailman id 1548298;
 Thu, 24 Dec 2026 16:14:17 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglSK-0007WS-AO
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglSJ-00Fx0Z-Hk
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:15 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d447d-e002-0a2a0a5209dd-0a2a45018556-44
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:15 +0100
Received: from [209.85.218.51] (helo=mail-ej1-f51.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44d7-5bcc-0a2a45010019-d155da33e4a3-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:15 +0100
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c55ca0025c1so474939266b.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:15 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:14 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128855; x=1798733655; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TaNzhB3HW1ugWyo7TvlAsdb77biGMMtiVXs3YNJw7JI=;
        b=FZANx8ZuDMcLF7qGPXU5JH42D9G2/0ZcVWXxK3NqadQHfuxXlYrn/aac3SBdYJ3QBp
         50kjA4GT3vLIQUL7HxVcVO3dMikFjcPbLeeOdk2jlZLJW4qsXqJW5UUakW3PrrIMT9RH
         ciju5lfegKAvb+pb+mal3PzTGeBk53JNdfg8f7eQZBrcSKkh6ClJnCnKyUsITN53AEj3
         f98F/RKW4SENGZBso0zcJCblSuwJvla8bTJj83gSw7WjaBkedOifoOCzTqX31Eic38vU
         hBZcBbP51hMtIoYJT877CpvEPcCICThUdieV5QuZ33yUO0FzNqoPzKdUeEvDCn7lBvgX
         98dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128855; x=1798733655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TaNzhB3HW1ugWyo7TvlAsdb77biGMMtiVXs3YNJw7JI=;
        b=q9lY3Lt4trkRBB09e6AWBcySunzcwHbHaRqh4ndUIlMMC1D/6DYbwIJXMy1WwOrP9K
         E2JYURxCS653YU0Jj03+Wc57IkRIVvPObkY3/P589+j8TbD2q3fE8kFGWebOPDLZJhk3
         z76f+WMAq/2zfh2PmYP8EofCUXaA6Y8ZT+WU0ElFY3NpD9+xk90gCtdBZ1aaIo/XYbgT
         h8PWc/EbWgZVYeWO7vA214vj0F3tm8GtyGLuDKnq4mY4e8ajNucDwHLoqVKIjz3WN6P7
         6h5juoihA72D1cvrtN5ZndCliN2x27qnIh3bC5yFbdSmR+yLXxWXatHPJ0mJtTY67n5f
         /d1A==
X-Gm-Message-State: AB4q+uGtYGBGreEi8ZHwTHHsAA74T3KTJuTc6ye8k9mJWOFad3xACRmK
	J+xWsIItJ6iA8S8sruFpf20zm7ht5L78Sk2KwNNVJSqWhKgRcDhhbQa1bQWnjw==
X-Gm-Gg: AZFdTZdUyu+lx5epdbjtl3hD/L0+n4DiTxbOwKGnErb274Kc3rUxX3/xr6lvuS9l1P6
	xzyYEuCgxBB3jVAyrMIhSnarT2Qm8vdCEAp2HFSEqF0b/etUECpdoyqTyS5ds+BuuoOODaCauZC
	vRlOit+JXmscv2M+kReik+2JbIYzwPgrq0WkXFBv8gZ49iwdt7lnddmg9ewK7+wfxi3zttCsKpR
	pU/1CKhYkb3AT88TcTu7pCiacel7z5ZmYAa0F8+Z2AZFGMInUU0vJf33H68kM6PK5Sow9Z6PPag
	K558TRWRDmg24wq5eS2KeX9ud/gQ3PGompoIzDANAVGYDjwpt/w5aMRKwDj/oploB7ZUmGroRYZ
	dWlCjUKSOc4b1INcC7MnkpAGTwc/651HeqAyYDu6P58UZ2nhUZvq3y1ZzhW/P11y4E7+HQtGRkg
	2POhxVzp1vpJMlGA2wgX0ql8Z310uPmV2xIVziCIkI1MdyN8mD8bQDfksqFAJhLfNS41l3Lg0di
	m900fIs8W834PD3IKGMlUs7ELQhN4Ij08t9Ev1K52FdFH6fyG34CZzkJs0dB3NO4Drqn1gANeqv
	S1hvJtTJ17oDyaaiIKazcj/m5wklkGnP2DHdlRqMJrl+Mw5yWYLjx5iyC5+k0LBWHFSh3cGIhZk
	aAJVs5yb9pbMDwWk=
X-Received: by 2002:a17:907:3f09:b0:c55:416a:a906 with SMTP id a640c23a62f3a-c59ea804372mr535797266b.18.1798128854925;
        Thu, 24 Dec 2026 08:14:14 -0800 (PST)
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
Subject: [PATCH v5 37/39] xen/riscv: emulate target[] of virtual vAPLIC sources
Date: Thu, 24 Dec 2026 17:13:11 +0100
Message-ID: <0b62a26e7ac8a4860d2c85d5d8584a5db9d95363.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1798128855-4E35A5FD-6B11FB42/0/0
X-purgate-type: clean
X-purgate-size: 5027
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

So far, target[] of a virtual source has read as zero and ignored
writes, like that of a source not assigned to the domain. Let it be
accessed like that of a h/w source: as it has no h/w register, only the
stored copy is updated.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v5:
 - Follow the shorter wording of the comment above vaplic_is_hw_source()
   in "xen/riscv: implement virtual APLIC MMIO emulation".
 - Drop the comments saying that only a h/w source is emulated, which
   "xen/riscv: implement virtual APLIC MMIO emulation" now adds, and say
   in vaplic_target_write() that a write to target[] of a source not
   assigned to the domain is ignored.
 - Use vaplic_hw_target_write(), now introduced by "xen/riscv: implement
   virtual APLIC MMIO emulation", to update the h/w register of a h/w
   source in vaplic_target_write().
 - Leave the comment above vaplic_target_read() and the read of target[]
   in vaplic_emulate_load() alone: "xen/riscv: implement virtual APLIC
   MMIO emulation" now adds the former and checks for a h/w source in
   vaplic_target_read() itself.
---
Changes in v4:
 - New patch.
---
---
 xen/arch/riscv/vaplic.c | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/xen/arch/riscv/vaplic.c b/xen/arch/riscv/vaplic.c
index e48bc910ffb8..4065f6a324b0 100644
--- a/xen/arch/riscv/vaplic.c
+++ b/xen/arch/riscv/vaplic.c
@@ -31,9 +31,9 @@ unsigned int __ro_after_init guest_aplic_num_sources;
 
 /*
  * Only sources with a h/w IRQ routed to the domain (see vintc.hw_irqs) are
- * backed by the h/w. Of the registers of virtual sources, only sourcecfg[]
- * and the enable bits are emulated yet: the others read as zero and ignore
- * writes, like those of sources not assigned to the domain.
+ * backed by the h/w. Of the registers of virtual sources, only sourcecfg[],
+ * target[] and the enable bits are emulated yet: the others read as zero and
+ * ignore writes, like those of sources not assigned to the domain.
  *
  * A write passed through to the h/w can thus affect only the h/w sources of
  * the domain: a write to setip[], clrip[], setie[] or clrie[] is masked
@@ -125,8 +125,8 @@ static uint32_t vaplic_target_read(const struct domain *d, unsigned int irqn)
     unsigned long flags;
     uint32_t val = 0;
 
-    /* Only a h/w source is emulated so far; any other reads as zero. */
-    if ( !vaplic_is_hw_source(d, irqn) )
+    /* target[] of a source not assigned to @d is read-only zero. */
+    if ( !vaplic_is_assigned(d, irqn) )
         return 0;
 
     irqn = array_index_nospec(irqn, vaplic->vintc.nr_virqs);
@@ -204,8 +204,8 @@ static void vaplic_target_write(const struct domain *d, unsigned int irqn,
     struct vaplic_source *src;
     unsigned long flags;
 
-    /* Only a h/w source is emulated so far; otherwise, ignore the write. */
-    if ( !vaplic_is_hw_source(d, irqn) )
+    /* A write to target[] of a source not assigned to @d is ignored. */
+    if ( !vaplic_is_assigned(d, irqn) )
         return;
 
     irqn = array_index_nospec(irqn, d->arch.vintc->nr_virqs);
@@ -227,8 +227,8 @@ static void vaplic_target_write(const struct domain *d, unsigned int irqn,
      * spec makes it read-only zero unless the domain's harts implement the
      * H extension, which a guest's harts don't. Bit 11 is reserved and reads
      * as zero, so only Hart Index and EIID are kept.
-     * What ends up in the h/w register is Xen's own value anyway:
-     * aplic_msi_target_gen() takes only EIID from it.
+     * What ends up in the h/w register of a h/w source is Xen's own value
+     * anyway: aplic_msi_target_gen() takes only EIID from it.
      */
     value &= APLIC_TARGET_HART_IDX | APLIC_TARGET_EIID;
 
@@ -237,7 +237,10 @@ static void vaplic_target_write(const struct domain *d, unsigned int irqn,
     spin_lock_irqsave(&src->lock, flags);
 
     write_atomic(&src->target, value);
-    vaplic_hw_target_write(d, irqn, value);
+
+    /* Only a h/w source has a h/w register to update. */
+    if ( vaplic_is_hw_source(d, irqn) )
+        vaplic_hw_target_write(d, irqn, value);
 
     spin_unlock_irqrestore(&src->lock, flags);
 }
@@ -469,10 +472,8 @@ static void vaplic_sourcecfg_write(const struct domain *d, unsigned int irqn,
     spin_unlock(&vaplic->lock);
 
     /*
-     * TODO: when the pending bit and target[] of a virtual source are
-     * emulated:
-     *  - making the source inactive has to clear the pending bit too, and
-     *    target[] has to read as zero while the source is inactive;
+     * TODO: when the pending bit of a virtual source is emulated:
+     *  - making the source inactive has to clear it too;
      *  - a write which leaves the source active may change its rectified
      *    input value, which may set its pending bit (or, for a
      *    level-sensitive source, clear it). If domaincfg.IE is 1, a source
-- 
2.56.1


