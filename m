Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8620A606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oibNuc7F
Received: from list by lists.xenproject.org with outflank-mailman.1548260.1722523 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglS8-0005Mi-IS; Thu, 24 Dec 2026 16:14:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548260.1722523; Thu, 24 Dec 2026 16:14:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglS7-0005KY-Pg; Thu, 24 Dec 2026 16:14:03 +0000
Received: by outflank-mailman (input) for mailman id 1548260;
 Thu, 24 Dec 2026 16:14:00 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglS3-0004Zl-Q8
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglS3-00EDuG-5a
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:59 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d449e-8faa-0a2a0a5109dd-0a2a450ae9b4-28
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:59 +0100
Received: from [209.85.218.46] (helo=mail-ej1-f46.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44c7-f2d2-0a2a450a0019-d155da2eb827-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:59 +0100
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so365983866b.2
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:59 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:58 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128839; x=1798733639; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dtJwbBYJezI+0qI/cFfCcYIErUM2MV+X189FKdug2j4=;
        b=oibNuc7Fykae/OFUEQOtxDN+JRsDZuX8CVL9MQpeNRG4vCQcyrwskWftPCKqtEHDoi
         DUr/JKduCAH+REcTqv/59IWCUTx1Y4heXfoivLWQXkTn/FBhYyvd2D8WCrAl96t1DDXC
         XDffqXnSqzy/WnHutUv2/nLvAjVcoDl45iG+swx38eJdwHW8IScyPoLwUi4rGo6Md0Xz
         YWQ/lWomfMwqeFI/TIHb1v6kPs1zQNO2B5P2yjl5nNlZmXcXCc63wKLQeWv+JSyNqhIB
         WTz16KAjTMFehobqxHBQ9Q3SePKnhFyt7rMEp9qmeJA/oGkTA6crD46EQXzUaG+7gw6n
         nEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128839; x=1798733639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dtJwbBYJezI+0qI/cFfCcYIErUM2MV+X189FKdug2j4=;
        b=xqOp7jmp9+2caUnfNdX6JgiajFNjNY20JLoo6zXNHF8E7oWm8UoTwP23GcqnB9Rbwt
         3oLLWs6OvHn1VTm3LK+oF6se+iwUdF3aABH/RzVbPgA7YtU8uQeqeFbNqW/H3uyMGl3U
         i97soH3e1GmvobWIcv0m+J+Qi8HlHawdUdotxobXs3u1HaGiRKkpMGkYR2baWz29OtdV
         AGVRSNKVsseMqFHvMoBOJMi48lI52YIfEP1J5Sl7rGJONW60Ab1sB3x9Tmo2PJENsMU9
         ZyKJkt2/zpymGR6uBDnUErz+Kj5589A1LgRQGawgx9crYIxqH5HsZ3y0xXnwxvLvlyGJ
         X+2g==
X-Gm-Message-State: AB4q+uFqUVAelh7keVv1b/PWACss9UhCsDFTe/t9oSiXp1iHQsODBYr0
	hHpYbeRh9RI8pOpNwrzEvcfHOlVZnrpmcPzDjkojFPGsPOW5N0sWtsci4RHWdQ==
X-Gm-Gg: AZFdTZdfyErnFJLLSoq4FvCRSl9WKa0GCAi9MS5hIcVQwGvn/47eVtu51MtYSsWGb11
	8/krejIuWrgoHCm3n3uR9f5AXbIu1SEDdO7cxY6cFCU+fSGHlPrwYsslc4PyYQS/aIenOBxjJfh
	yQy3GDt+lwowEIEU8NC4kSBAh1cxK7uOa3R3iB8zhh+7Tc11KJNKR9LOxiEaIEhTPxOZqC5GCDE
	vJPXDhD34S0AZ1ApLZEgRXsPRnwRnfzSSR28NpTjgfX3vHrzvyknpH4lBYoLI04uzniQCq04OOu
	FL2rn9a9naqeRsnpnVVeoocCc/dplsJYLBq4jKN/L/gkvn0e/n95DVrAFgGe9ud37+wKpTpN0mO
	Gvo+LWf5fK3EePhPKUHOTWjTTIa6wTA7RcD+21AJ0lUZqHWp1YRh1S18MQZmgaXX0WZfF4J/+xZ
	UMCZN7DQ5ON3iVTrsQATauXTQhYn/jUJYUzIw/q4HUpa4zsryiQN81Iw5FkK8aWU6KGa3dSH9ot
	Wl1BFC9bVrPJydyBrDSnIuJbfzaOTqdSeJrQhvsgD622B0d23R5BC859Wxqvzs8RYXJhHBo3jSB
	8KhfykiZt+CXKELM/VGXxruG9nD9HtcvMoAwjg/7dyL3lmiljJIks20HLNk85eQc5KkQFXGPMtD
	rmIbdVCKxnHs8FeNOezT+r/gZ9bFWjV5600c=
X-Received: by 2002:a17:907:2d25:b0:c55:822b:18ca with SMTP id a640c23a62f3a-c59ea812db3mr629053766b.18.1798128838427;
        Thu, 24 Dec 2026 08:13:58 -0800 (PST)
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
Subject: [PATCH v5 20/39] xen/riscv: set the guest's XLEN explicitly in hstatus.VSXL
Date: Thu, 24 Dec 2026 17:12:54 +0100
Message-ID: <90e68f1bedaead0aad79648c76c22b75f67604bb.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1798128839-508CDCFC-183C7CEC/0/0
X-purgate-type: clean
X-purgate-size: 11362
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The reset value of hstatus.VSXL isn't architecturally defined, so it
has to be programmed explicitly from the domain's type instead of
relying on whatever the hardware happens to leave there.

This matters beyond the guest's own view of itself: decoding of a
trapped instruction depends on the effective XLEN of the guest, as the
encodings which exist for XLEN=64 only must not be recognized for a
32-bit one.

The field is WARL: an implementation is permitted to make it read-only
with a value that always keeps VSXLEN == HSXLEN. Probe at boot which
encodings can really be set, from init_csr_masks() along with the other
H-level CSRs, and refuse to construct a domain whose width the hardware
cannot provide, rather than silently running it at the wrong XLEN.

The field occupies bits 33:32 and hence doesn't exist when HSXLEN=32,
where VSXLEN is always 32 and HSTATUS_VSXL isn't even defined. Hence
the split on CONFIG_RISCV_32, even though RV32 isn't buildable yet.

vCPU0 is created before kernel_probe() reads the guest kernel header,
from which set_domain_type() derives the domain's type, and hence the
guest's XLEN, so the field can't be set when the vCPU is created:
vcpu_csr_init() leaves it zero. vcpu_set_vsxl() is to fill it in from
continue_new_vcpu() instead, on the vCPU's first entry, which every
vCPU goes through whichever way its domain is built.
continue_new_vcpu() isn't implemented yet, so for now it only
references vcpu_set_vsxl() to keep the compiler from complaining about
it being unused.

By then the domain is built and about to run, so it is too late to
reject a width the hardware cannot provide. construct_domain()
therefore checks it up front, before any of the domain's images are
loaded.

domain_vsxl() only maps a domain type onto the encoding, and
hstatus_vsxl_settable() tells whether the hardware accepts it. The
switch() in domain_vsxl() deliberately has no default case, so that
adding a 128-bit domain type fails to build until the mapping is
updated. Should it nevertheless be left without a mapping, it returns
the reserved encoding, named XLEN_FIELD_RESERVED, which
hstatus_vsxl_settable() never accepts.

While at it drop HSTATUS_VSXL_SHIFT, which has no users and isn't
expected to gain any.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v5:
 - Call init_hstatus_vsxl_settable_mask() from init_csr_masks() instead
   of start_xen(), and make it static.
 - Reword the comment on the missing default case in domain_vsxl() and
   the one above vcpu_set_vsxl().

Changes in v4:
 - Move ahead of "xen/riscv: implement continue_new_vcpu()", so that
   hstatus is never loaded with the reserved VSXL encoding of 0.
 - Move the explanation of the missing default case into the switch() of
   domain_vsxl(), saying it is -Wswitch which fails the build.
 - Introduce XLEN_FIELD_RESERVED for the value domain_vsxl() returns
   when it can't map the domain's type.
 - Name kernel_probe() in the comment in vcpu_csr_init() and in the
   commit message, as "probe" could be taken for the probing of the
   settable hstatus.VSXL values.
---
Changes in v3:
 - Derive the width from the domain's type instead of hardcoding
   HSTATUS_VSXL_64, now that the preceding patches make d->type correct.
 - Probe at boot which VSXL encodings the hardware really accepts, and
   refuse in construct_domain() a domain whose width it cannot provide
   instead of silently running the guest at the wrong XLEN.
 - Move the write out of vcpu_csr_init(), which runs before the domain's
   type is known, into vcpu_set_vsxl() called from continue_new_vcpu().
   As a consequence the patch is moved after the one implementing
   continue_new_vcpu().
 - Handle RV32, where the field doesn't exist at all and VSXLEN is
   always 32.
 - Use XLEN_FIELD_{32,64} introduced earlier in the series instead of
   adding HSTATUS_VSXL_{32,64}: it is the same encoding, and unlike the
   latter it isn't hidden behind #if __riscv_xlen == 64, which the RV32
   paths need.
 - Drop HSTATUS_VSXL_SHIFT, which has no users.
 - Rework the commit message accordingly.
---
Changes in v2:
 - New patch.
---
---
 xen/arch/riscv/domain-build.c               |   8 ++
 xen/arch/riscv/domain.c                     | 125 ++++++++++++++++++++
 xen/arch/riscv/include/asm/domain.h         |   3 +
 xen/arch/riscv/include/asm/riscv_encoding.h |   2 +-
 4 files changed, 137 insertions(+), 1 deletion(-)

diff --git a/xen/arch/riscv/domain-build.c b/xen/arch/riscv/domain-build.c
index 4c8e505df0a0..42c2de93eff4 100644
--- a/xen/arch/riscv/domain-build.c
+++ b/xen/arch/riscv/domain-build.c
@@ -14,9 +14,17 @@ int __init construct_domain(struct domain *d, struct kernel_info *kinfo)
 {
     struct vcpu *v = d->vcpu[0];
     struct cpu_user_regs *regs = vcpu_guest_cpu_user_regs(v);
+    unsigned int vsxl = domain_vsxl(d);
 
     BUG_ON(v->is_initialised);
 
+    /* Refuse the domain before any of its images are loaded. */
+    if ( !hstatus_vsxl_settable(vsxl) )
+    {
+        printk(XENLOG_ERR "%pd: hstatus.VSXL cannot be set to %u\n", d, vsxl);
+        return -EOPNOTSUPP;
+    }
+
     /*
      * At the moment *_load() don't return value and will just panic()
      * inside.
diff --git a/xen/arch/riscv/domain.c b/xen/arch/riscv/domain.c
index 4a17360c8ab8..c06fcef10cb0 100644
--- a/xen/arch/riscv/domain.c
+++ b/xen/arch/riscv/domain.c
@@ -50,6 +50,121 @@ static struct csr_masks __ro_after_init csr_masks;
 #define HENVCFG_VALID_MASK 0xe0000003000000ffUL
 #define HSTATEEN0_VALID_MASK 0xde00000000000007UL
 
+/*
+ * Return the hstatus.VSXL value encoding the guest's XLEN. Whether the
+ * hardware can actually provide that width is a separate question, answered
+ * by hstatus_vsxl_settable().
+ */
+unsigned int domain_vsxl(const struct domain *d)
+{
+    switch ( d->type )
+    {
+    case DOMAIN_32BIT:
+        return XLEN_FIELD_32;
+
+    case DOMAIN_64BIT:
+        return XLEN_FIELD_64;
+
+    /*
+     * No default case, so that -Wswitch fails the build if a new
+     * domain_type (e.g. a 128-bit one) is added without updating
+     * this mapping.
+     */
+    }
+
+    ASSERT_UNREACHABLE();
+
+    /* Never accepted by hstatus_vsxl_settable(). */
+    return XLEN_FIELD_RESERVED;
+}
+
+#ifdef CONFIG_RISCV_32
+
+/*
+ * hstatus.VSXL occupies bits 33:32 and hence does not exist when HSXLEN=32.
+ * VSXLEN is then always 32, so there is nothing to probe and no width other
+ * than 32 to accept.
+ */
+static void __init init_hstatus_vsxl_settable_mask(void)
+{
+}
+
+bool hstatus_vsxl_settable(unsigned int vsxl)
+{
+    return vsxl == XLEN_FIELD_32;
+}
+
+static void vcpu_set_vsxl(struct vcpu *v)
+{
+    ASSERT(is_32bit_domain(v->domain));
+}
+
+#else /* CONFIG_RISCV_64 */
+
+/*
+ * Bitmap of the hstatus.VSXL values this hardware accepts, indexed by field
+ * value. Not one of csr_masks: those are bit masks ANDed into a CSR write,
+ * this is a set of legal values of a single WARL field.
+ */
+static unsigned int __ro_after_init hstatus_vsxl_settable_mask;
+
+/*
+ * hstatus.VSXL is WARL and, in particular, an implementation is permitted to
+ * make it read-only with a value that always keeps VSXLEN == HSXLEN. Probe
+ * once which values can really be set, so that a domain whose width the
+ * hardware cannot provide is refused rather than silently run at the wrong
+ * XLEN.
+ *
+ * Every encoding the field can hold is probed, XLEN_FIELD_128 included, so
+ * that a guest width added later needs no change here.
+ *
+ * Like the CSR masks below this assumes all harts behave the same way.
+ */
+static void __init init_hstatus_vsxl_settable_mask(void)
+{
+    register_t hstatus = csr_read(CSR_HSTATUS);
+
+    /* Encoding 0 is reserved, hence starting at the narrowest width. */
+    for ( unsigned int vsxl = XLEN_FIELD_32; vsxl <= XLEN_FIELD_128; vsxl++ )
+    {
+        register_t test = (hstatus & ~HSTATUS_VSXL) |
+                          MASK_INSR(vsxl, HSTATUS_VSXL);
+
+        csr_write(CSR_HSTATUS, test);
+
+        if ( MASK_EXTR(csr_read(CSR_HSTATUS), HSTATUS_VSXL) == vsxl )
+            hstatus_vsxl_settable_mask |= BIT(vsxl, U);
+    }
+
+    csr_write(CSR_HSTATUS, hstatus);
+}
+
+/*
+ * Whether the hardware really accepts the given hstatus.VSXL value, i.e.
+ * whether a guest of that XLEN can be run at all.
+ */
+bool hstatus_vsxl_settable(unsigned int vsxl)
+{
+    return hstatus_vsxl_settable_mask & BIT(vsxl, U);
+}
+
+/*
+ * Set the guest's XLEN in the saved hstatus.VSXL. The value was checked
+ * to be supported, so the WARL field keeps it once hstatus is loaded.
+ */
+static void vcpu_set_vsxl(struct vcpu *v)
+{
+    struct cpu_user_regs *regs = vcpu_guest_cpu_user_regs(v);
+    unsigned int vsxl = domain_vsxl(v->domain);
+
+    ASSERT(hstatus_vsxl_settable(vsxl));
+
+    regs->hstatus = (regs->hstatus & ~HSTATUS_VSXL) |
+                    MASK_INSR(vsxl, HSTATUS_VSXL);
+}
+
+#endif /* CONFIG_RISCV_32 */
+
 void __init init_csr_masks(void)
 {
     /*
@@ -84,12 +199,19 @@ void __init init_csr_masks(void)
 
 #undef INIT_CSR_MASK
 #undef INIT_RO_ONE_MASK
+
+    init_hstatus_vsxl_settable_mask();
 }
 
 static void vcpu_csr_init(struct vcpu *v)
 {
     v->arch.hedeleg = HEDELEG_DEFAULT & csr_masks.hedeleg;
 
+    /*
+     * hstatus.VSXL is left zero here: vCPU0 is created before
+     * kernel_probe() reads the guest kernel header, so the domain's type,
+     * and hence the guest's XLEN, is not known yet.
+     */
     vcpu_guest_cpu_user_regs(v)->hstatus = HSTATUS_SPV | HSTATUS_SPVP;
 
     v->arch.hideleg = HIDELEG_DEFAULT & csr_masks.hideleg;
@@ -133,6 +255,9 @@ static void vcpu_csr_init(struct vcpu *v)
 
 static void continue_new_vcpu(struct vcpu *prev)
 {
+    /* Avoid an unused-function error until this function is implemented. */
+    (void)vcpu_set_vsxl;
+
     BUG_ON("unimplemented\n");
 }
 
diff --git a/xen/arch/riscv/include/asm/domain.h b/xen/arch/riscv/include/asm/domain.h
index 0454614e230b..fa89dc81eb57 100644
--- a/xen/arch/riscv/include/asm/domain.h
+++ b/xen/arch/riscv/include/asm/domain.h
@@ -147,6 +147,9 @@ int vcpu_unset_interrupt(struct vcpu *v, unsigned int irq);
 void vcpu_sync_interrupts(struct vcpu *curr);
 void vcpu_flush_interrupts(struct vcpu *curr);
 
+bool hstatus_vsxl_settable(unsigned int vsxl);
+unsigned int domain_vsxl(const struct domain *d);
+
 #endif /* RISCV_DOMAIN_H */
 
 /*
diff --git a/xen/arch/riscv/include/asm/riscv_encoding.h b/xen/arch/riscv/include/asm/riscv_encoding.h
index 05892e6308c6..9ad53e55c977 100644
--- a/xen/arch/riscv/include/asm/riscv_encoding.h
+++ b/xen/arch/riscv/include/asm/riscv_encoding.h
@@ -69,13 +69,13 @@
  * Width encoded by the MXL, SXL, UXL and VSXL fields, all of which share one
  * encoding. 0 is reserved.
  */
+#define XLEN_FIELD_RESERVED		_UL(0)
 #define XLEN_FIELD_32			_UL(1)
 #define XLEN_FIELD_64			_UL(2)
 #define XLEN_FIELD_128			_UL(3)
 
 #if __riscv_xlen == 64
 #define HSTATUS_VSXL			_UL(0x300000000)
-#define HSTATUS_VSXL_SHIFT		32
 #endif
 #define HSTATUS_VTSR			_UL(0x00400000)
 #define HSTATUS_VTW			_UL(0x00200000)
-- 
2.56.1


