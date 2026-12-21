Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8644A606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:16:38 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1544046.1719468 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfdFS-0001ew-H7; Mon, 21 Dec 2026 13:16:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544046.1719468; Mon, 21 Dec 2026 13:16:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfdFS-0001ep-EW; Mon, 21 Dec 2026 13:16:18 +0000
Received: by outflank-mailman (input) for mailman id 1544046;
 Mon, 21 Dec 2026 11:57:30 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>) id 1xfc1B-00070I-V9
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:57:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfc1B-00Cag0-8G
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:57:29 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b291422-bab6-0a2a0a5309dd-0a2a450be0fc-6
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:57:24 +0100
Received: from [159.226.251.81] (helo=cstnet.cn)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b291421-b7e8-0a2a450b0019-9fe2fb51bb9c-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:57:24 +0100
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-03 (Coremail) with SMTP id rQCowACHE18dFClrRvqSAA--.1435S3;
 Mon, 21 Dec 2026 19:57:20 +0800 (CST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: xen-devel@lists.xenproject.org
Cc: alistair.francis@wdc.com, baptiste.le-duc@vates.tech,
 connojdavis@gmail.com, oleksii.kurochko@gmail.com
Subject: [PATCH] xen/riscv: mask sub-word values before shifting in emulated
 xchg/cmpxchg
Date: Mon, 21 Dec 2026 19:57:20 +0800
Message-ID: <179785424019.688048.13876168958445440839@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:rQCowACHE18dFClrRvqSAA--.1435S3
X-Coremail-Antispam: 1UD129KBjvJXoW7Ww4xJry3GrWDtF45Gry8Zrb_yoW8Zw17pF
	s29w1UKrWUXry0kFyjvwsxWr4rJ3sxK34Iyr429ryDAF45tFy5WFWqk39xXw1xCFs2vF48
	ArZxCF1rurs8JaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmab7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kE
	wVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcVCY1x
	0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF
	7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2
	jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2
	AFwI0_JF0_Jw1lc2xSY4AK67AK6r4kMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY
	6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17
	CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF
	0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIx
	AIcVC2z280aVAFwI0_Gr1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsG
	vfC2KfnxnUUI43ZEXa7IU5vJm5UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-purgate-ID: tlsNG-42698a/1797854244-A8ECE9EA-B5612136/0/0
X-purgate-type: clean
X-purgate-size: 2114
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In xen/arch/riscv/include/asm/cmpxchg.h, emulate_xchg_1_2() (line 44) and
emulate_cmpxchg_1_2() (lines 148-149) shift `new` / `old` left by
`new_val_bit` without masking them to the width of `*ptr`.

When a negative signed 8-bit or 16-bit value is passed (e.g. (int8_t)-1),
integer promotion/sign-extension fills the upper bits with 1s. Shifting left
leaves 1s outside `mask`, which corrupts adjacent bytes in the containing
32-bit word via `or %[scratch], %[scratch], %z[new_]` and can also cause
emulate_cmpxchg_1_2() to fail the `bne %[old_val], %z[old_], 1f` comparison
because `%[old_val]` is masked while `%z[old_]` is not.

Separately, please note _generic_cmpxchg() (lines 110-114) zero-masks `ret`
with `GENMASK(...)` while comparing against unmasked `old`, which can
mismatch sign-extended negative 32-bit values on RV64.

Note: full Xen hypervisor build was not run locally; patch verified by
source inspection against staging.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/xen/arch/riscv/include/asm/cmpxchg.h b/xen/arch/riscv/include/as=
m/cmpxchg.h
--- a/xen/arch/riscv/include/asm/cmpxchg.h
+++ b/xen/arch/riscv/include/asm/cmpxchg.h
@@ -41,7 +41,7 @@
         ((unsigned long)(ptr) & alignment_mask) * BITS_PER_BYTE; \
     unsigned long mask =3D \
         GENMASK(((sizeof(*(ptr))) * BITS_PER_BYTE) - 1, 0) << new_val_bit; \
-    unsigned int new_ =3D (new) << new_val_bit; \
+    unsigned int new_ =3D ((unsigned int)(new) << new_val_bit) & mask; \
     unsigned int old; \
     unsigned int scratch; \
     \
@@ -145,8 +145,8 @@
         ((unsigned long)(ptr) & alignment_mask) * BITS_PER_BYTE; \
     unsigned long mask =3D \
         GENMASK(((sizeof(*(ptr))) * BITS_PER_BYTE) - 1, 0) << new_val_bit; \
-    unsigned int old_ =3D (old) << new_val_bit; \
-    unsigned int new_ =3D (new) << new_val_bit; \
+    unsigned int old_ =3D ((unsigned int)(old) << new_val_bit) & mask; \
+    unsigned int new_ =3D ((unsigned int)(new) << new_val_bit) & mask; \
     unsigned int old_val; \
     unsigned int scratch; \
     \


