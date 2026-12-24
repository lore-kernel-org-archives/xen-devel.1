Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F2A606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEZg6MrV
Received: from list by lists.xenproject.org with outflank-mailman.1548249.1722489 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglS1-0004EJ-O8; Thu, 24 Dec 2026 16:13:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548249.1722489; Thu, 24 Dec 2026 16:13:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglS1-0004BA-9c; Thu, 24 Dec 2026 16:13:57 +0000
Received: by outflank-mailman (input) for mailman id 1548249;
 Thu, 24 Dec 2026 16:13:55 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglRy-0003ja-Vn
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglRy-00EYON-Bu
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:54 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d4498-bab6-0a2a0a5309dd-0a2a45099cba-38
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:54 +0100
Received: from [209.85.218.48] (helo=mail-ej1-f48.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44c2-be1a-0a2a45090019-d155da30d8d7-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:54 +0100
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c59b602888cso457644766b.2
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:54 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:53 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128834; x=1798733634; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jby6gxBDh0KW5s5we+lvubEyfbNnLRTwNGI9JTCimdM=;
        b=vEZg6MrVHqavjYx36TXMIY1ZaSppBzUR7C/PlamS+Bg6Vjc+1LaMQ5gP8hmEbXxAnQ
         RY7PgfNS3YIGmjzJi/iHPSJiDzc2GWbEfz5fCxH7vzyiNj82xI6jXWE4ishjFcAANIb+
         AyDUzM3bp/JrdmP5oNjfUgHy6jRELWDwCT7/pYZatQhNPcwrROy4hnjCpn75xsQd3UNi
         KhvOF+pSPj0eR7rCjGRKm54uF/ehKIE6z+ytdGqM7IjgChk/6Rg4eEJmZqCOvLV8h3ew
         oDq9/gHSCZiuY7boqpsm/f62DGDWG09hmvxLsuzcXEtbtzzDmN1qeYAj5Z3ml/isZjl2
         oiJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128834; x=1798733634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jby6gxBDh0KW5s5we+lvubEyfbNnLRTwNGI9JTCimdM=;
        b=OYhgIGjFfI3PGhHPZKx59JyH5gGp452rXr5eYqllLUMtBaLmodm5zVyJQEwaBUgYeJ
         9Zs56rCjx36sV8v3Ondn7rxk8IdkEmswQG0rt4XWqtC6YWMVusbBIU2ozbjEgM4gxxUe
         7GYIcV+Tk8vphDEoHP0hmCxVlLaxuYkV4D40DY16RMSMgaZzlor4wYJjWBLSuzDgW+jo
         SfNdpBJkJB1/Cq1Z1lr9V2V0dSixW8K4rdMC/gyjNPDYyEsRSSs3OT6nqtfXuviDaOE2
         NHDktZ05N0AS/4m5pPEFzogmbC1B7/wQW0YtCgnbTOYyOk1O6XaisNrV3hzv8cAcsfue
         YiNA==
X-Gm-Message-State: AB4q+uE3gBdj6WyQq1B02HCUZaVfB0y9QwuEaQE/KyKi12fFd7I+rR7m
	hRMgWTnPLwT69ytW4Eq/OfuCG/8BCfwhDNBrKke7/zCsiYp4q/5MSQELHfiibg==
X-Gm-Gg: AZFdTZcffl7fnonjv/a1WMgbEKKIi925ddflCX4fH4igy2VOndcnywc8QUP1OuEKAtb
	KZdCLXkGOIDBkPI+L5btehyxrQsEA72w2b0+0WuwXHayx/Fg218dQcjK4Dd09lqJPowsAhX0lOG
	xtdarsXWpnhqGf9VChlcECSoFHk2ItzD/mDg1foZce8XcT5nwzK7d8XMOa+bwVODWXGDzqsOyVw
	Er39nTz7PPmq3+R0h5nIxgI+Xw+TD192ywBlsMGF/g0rDuByWK+9anr8+jdenD2OQZ5OFbAAxE9
	I6STVStpL3BdoA464+JPwUdNXZLwlP/ylS+Y1sZ95mme436TSALrbwl64wnctUdvF5dvA720OmN
	sX/uHZp5iBq24Pu30GFy030cbs7FTuPdF3yg6R5aVDKVcglZdJbDluh0llSMtNug1ly5typnmrV
	z5wrWHtRATEk6uMX1W1FLHdPxvLXqLeW4vBDZ6qxWeU12xnoyecYdIyASBs5ODtWksa03csDPZa
	UZprVeaVt8P3Oi245hs88PpdpGFkIE9D4QMy23KfbU7GBWY4NIXWu1fvS3DUv/oRcL62CjXZRZD
	sTzvJSmlfVPrqoCgFl+36jQayHU9D9XW+nFez3g+6ABnqZ8bfOiTzX35Yh6Dgfo6sFwQhwseb9D
	qLe7N3W/moBbuJg==
X-Received: by 2002:a17:906:99c2:b0:c4d:31cd:9dec with SMTP id a640c23a62f3a-c59ea8257e2mr577554766b.30.1798128833636;
        Thu, 24 Dec 2026 08:13:53 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>
Subject: [PATCH v5 15/39] xen/riscv: resolve the faulting guest physical address
Date: Thu, 24 Dec 2026 17:12:49 +0100
Message-ID: <40996ef8fb46a3b87eccab3e46c31b930e5df5e3.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1798128834-BD2CC034-DC706633/0/0
X-purgate-type: clean
X-purgate-size: 5271
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Recover the guest physical address from htval and stval. On a guest-page
fault to hypervisor, htval holds the guest physical address shifted
right by 2, so that an address wider than HSXLEN fits, and stval holds
the faulting guest virtual address. Shift htval back left by 2 and take
the two low bits from stval. htval is first converted to paddr_t, then
shifted: a guest physical address is 34 bits wide on RV32 with Sv32x4,
so shifting the XLEN-wide register itself would drop the top two bits.

However, there are two cases to distinguish when recovering the
faulting GPA:
- Explicit memory access: the two least significant bits of stval are
  the same as those of the guest physical address.
- Implicit memory access for VS-stage translation: the two least
  significant bits of the guest physical address (GPA[1:0]) are zero.
These two cases can be distinguished using the value provided in
register htinst.

stval needs no check against an ISA extension: a guest-page fault writes it
with the faulting guest virtual address regardless. Sstvala would not be the
right thing to test for either (it covers stval across every trap type
which writes it, a wider guarantee than what is needed here).

htval does need one. The H extension lets an implementation write it with
either the faulting address or zero, so without Shtvala a zero htval cannot
be told apart from a genuine fault on guest physical address 0-3, and the
address has to be recovered by decoding the access and walking the VS-stage
page tables in software instead. That is left as a TODO; until it is
written, such a fault crashes the domain rather than acting on an address
which may not be the one which faulted.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Changes in v5:
 - Nothing changed. Only rebase.
---
Changes in v4:
 - Update the commit message.
 - Add Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>.
---
Changes in v3:
 - Update the commit message.
 - Drop panic() inside resolve_faulting_gpa() and return -EOPNOTSUPP +
   printk_once().
 - Leave the comment above resolve_faulting_gpa() alone: it already says
   what the function does since "xen/riscv: add guest page fault handling
   stub".
 - Document in docs/misc/riscv/booting.txt why Shtvala is recommended.
---
Changes in v2:
 - New patch.
---
---
 docs/misc/riscv/booting.txt | 11 +++++++++++
 xen/arch/riscv/emulate.c    | 27 ++++++++++++++++++++++++++-
 2 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/docs/misc/riscv/booting.txt b/docs/misc/riscv/booting.txt
index 14212ed62f99..283aa49a3b64 100644
--- a/docs/misc/riscv/booting.txt
+++ b/docs/misc/riscv/booting.txt
@@ -35,3 +35,14 @@ Other extensions recognised by Xen are listed in riscv_isa_ext[] in
 xen/arch/riscv/cpufeature.c. Xen uses them when present, but they are not
 needed to boot. The second column of that table says whether the extension
 is also exposed to guests.
+
+Some of them are nevertheless recommended, as functionality depends on them:
+- Shtvala:
+  Guarantees that htval is written with the faulting guest physical address
+  on a guest-page fault. Without it an implementation may write zero instead,
+  which can't be told apart from a genuine fault on guest physical addresses
+  0-3. Xen needs that address to emulate a guest's MMIO accesses; recovering
+  it in software (by walking the guest's VS-stage page tables) isn't
+  implemented, so on such hardware a guest-page fault reported with a zero
+  htval crashes the domain. See resolve_faulting_gpa() in
+  xen/arch/riscv/emulate.c.
diff --git a/xen/arch/riscv/emulate.c b/xen/arch/riscv/emulate.c
index e8de719813f8..435944c8d4e6 100644
--- a/xen/arch/riscv/emulate.c
+++ b/xen/arch/riscv/emulate.c
@@ -9,6 +9,7 @@
 #include <xen/sched.h>
 #include <xen/types.h>
 
+#include <asm/cpufeature.h>
 #include <asm/csr.h>
 #include <asm/current.h>
 #include <asm/emulate.h>
@@ -57,7 +58,31 @@ static bool htinst_is_pseudo(unsigned long htinst)
  */
 static int resolve_faulting_gpa(struct guest_fault *gf)
 {
-    return -EOPNOTSUPP;
+    /*
+     * A zero htval is either a genuine fault on guest physical address 0-3, or
+     * an implementation which does not report the address at all; only Shtvala
+     * tells the two apart.
+     *
+     * TODO: where it is absent, recover the address in software rather than
+     * giving up.
+     */
+    if ( !gf->htval &&
+         !riscv_isa_extension_available(NULL, RISCV_ISA_EXT_shtvala) )
+    {
+        printk_once(XENLOG_WARNING
+                    "Shtvala isn't supported by h/w; s/w VS-stage walk required\n");
+        return -EOPNOTSUPP;
+    }
+
+    /*
+     * htval does not carry the two low bits of the address: for an explicit
+     * access they are those of the faulting guest virtual address in stval,
+     * and for an implicit access made for VS-stage translation they are zero.
+     */
+    gf->gpa = ((paddr_t)gf->htval << 2) |
+              (htinst_is_pseudo(gf->htinst) ? 0 : (gf->stval & 3));
+
+    return 0;
 }
 
 static int emulate_load(const struct guest_fault *gf)
-- 
2.56.1


