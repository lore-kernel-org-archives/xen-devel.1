Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF11606A32F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mq8OP8hk
Received: from list by lists.xenproject.org with outflank-mailman.1530229.1712920 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8SC-0007RP-Av; Mon, 14 Dec 2026 15:59:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530229.1712920; Mon, 14 Dec 2026 15:59:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8SC-0007RI-8A; Mon, 14 Dec 2026 15:59:08 +0000
Received: by outflank-mailman (input) for mailman id 1530229;
 Mon, 14 Dec 2026 15:59:07 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xd8SA-0007RC-S0
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 15:59:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd8SA-00FgQU-8r
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:59:06 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b20122f-e002-0a2a0a5209dd-0a2a4506e6f0-28
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 16:59:06 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b20124a-195a-0a2a45060019-d1558030a8f4-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 16:59:06 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so1607815e9.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 07:59:06 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd853ecdf7sm44906745e9.3.2026.12.14.07.59.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 07:59:05 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263946; x=1797868746; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ux8fy7Mp2b6TWHCfdUFc0sXAIg+lz0LGdPiBBao9LSI=;
        b=mq8OP8hkJiqL2AK8VcBRF6OYNP/0i2hso6g63FkdzCVbwzXrXXfyqCzlGXqowOlNGG
         YPiPXTQxrAj/S99adReEm/tWr98NESZMXkK9ByguQJrf4Ikjqfc0gWQ4QFHn771UezLj
         W4oFwvIK3Hch5gAcbg7rZSEeL/5sY+UiyNZ8RAVSLatRlGclM1YuuzAmVihTTa0PCLS5
         fm4ytIsyYuktER+xUro42rPITTdWBNWq6Pnqcjqzj4fp/lWmpHPywa3FJC2/0fbIBqZo
         luW2PKttjABjy7F2OStaXAi4kDFpid6lq8eT4xCEIaRAdObZn2+g94E8mOHpd5nyXV88
         ct9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263946; x=1797868746;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ux8fy7Mp2b6TWHCfdUFc0sXAIg+lz0LGdPiBBao9LSI=;
        b=HJvK/AkN/oky1V234tqMhRJs2RAL41Etf7zp5WETlnz+XCHx+6KCu9d16zpQWPBEIe
         kInjaHKwzySVVXLZvehKvkCsylSHaOZ+KpZ5g0OXJb4iSNQJB/ugfqizVxN1/k5sSMqQ
         h2CFrZnvPRGRCrpAv0Pasz5JdqvbFbWu7//DCnRSqbqzRCCE6IkzdYwXD1xKwF4VzwbD
         /DoBOGLNgnjsmL3mS8eM8q1ACLqf1eo5i+mlF5+8nSNubJuVn73pKtvXq0i0zhJea9rD
         Qq0j+BLPmXFvVUXdrkUJn8bD/BavHLtrw47bvKZZkSsCvEJzvGEEmxz/UKQrRTIZpvpm
         yPJQ==
X-Forwarded-Encrypted: i=1; AL+hErF/exgMgJ5tVAqBxMA96uSSRPsrJ1BbRTEQT/kihoZBsrsi/LZ//QZMtlvcvzC9kQlDdK/HoMJdaCE=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8riK7lr+3REhYcC+a3YXblpXLhhSBADIn37NS1oRoHR2XR/JpV
	A6+Ns8vx7vW+NqFiAdvIY+SIrRgRn7OAYX/rNPN4HJBPq6gbqZpDdER/
X-Gm-Gg: AZFdTZdLaOfQRtwOPzYfeJUeD1+6nr+KCVItOrQwXGdJG7bYNF9w6RiIS3jbhZBKbW+
	Gj/X5gpY8ESm65dyE50I7+MKhopD9is2bttvlejy4ayTVnz8jYvRrJxY9t3Pkxjy8XEEZSFeUqK
	A8mm95rQe/a7nWekXCP5EFy0cbXG/fH4dWmOdWca6CQWl8iqoFv/bCUa3ne7Eg99y24KN5e5fuh
	t2Sys8f3nL4VmHTP14W/1RVrqYJ2TRouj4ljQB9LjsBr/DIo2ZOxfS+612KnmGjb14svAvLaGYa
	u7ZqlTdyMgVQvPxZ/N71o0DpyEct4F6NwnDSpBGvhMfG7d3uR9+tDHkGnT3+XJ4k8/iXm25yt5k
	zC97xYgAAigUMzhMYomc1iTafMp9dyHXisqasCRDYydt6NX1KBBQmdadFm4ynQB6jiiO3QXbXQM
	zGTVro6nWXUj7lKdgnL2EzGZTY6VmT9zDSZPNi97KdGZLAUkQQbYO4lBezrTZu+HLQnr9bx1ZLK
	f6QHlha51l6G0yKLVDrRPbHHgL8gAoD/FaduEP031l0Nd1jG7ehRZNAv4poOqzwBT4B6/90tdJA
	nuYSKCpC2+h6OlkLyCirntgXicY6qUlp0EQbA7bUOdHKIgXpBCivWlRaSTX9A9AKNznaMaNTMRF
	pOw==
X-Received: by 2002:a05:600c:630a:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd8967ae67mr8244805e9.9.1797263945418;
        Mon, 14 Dec 2026 07:59:05 -0800 (PST)
Message-ID: <02b1fb68-95c1-4e87-a5e4-e91a0039e38a@gmail.com>
Date: Mon, 14 Dec 2026 16:59:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: reject IMSIC DT nodes with out-of-range index
 bits and shift
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
References: <1796646505.8631fc262581453bbf619ec5b2062170.1a2507a0d460009f0f@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1796646505.8631fc262581453bbf619ec5b2062170.1a2507a0d460009f0f@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-16d1c6/1797263946-F7ACA77B-B1B335FC/0/0
X-purgate-type: clean
X-purgate-size: 9856
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 1:28 PM, Baptiste Le Duc wrote:
> imsic_parse_node() accepts index-bit and shift values that lead to
> undefined or wrapping shifts later on:
> 
> 1. riscv,guest-index-bits up to 52 is accepted, but IMSIC_HART_SIZE()
>     shifts a 32-bit constant by it. Even as an unsigned long, 52 guest bits
>     make the hart size 2^64, which wraps to 0 and is then used as a divisor.
> 2. guest + hart index bits of 52 are accepted, making the group size
>     BIT(64, UL), which is UB.
> 3. group-index-bits + group-index-shift - 1 is computed in 32 bits, so a
>     group-index-shift close to UINT32_MAX wraps and passes the check.
> 4. group-index-shift is only checked against the minimum of 24. The AIA
>     spec also recommends the group shift E to be >= k + D, i.e. hart index
>     bits + guest index bits + 12, so that the group field does not overlap
>     the hart field. OpenSBI's imsic_data_check() already enforces this, even
>     without groups, but its IMSIC driver only probes M-level nodes and its
>     APLIC parsing ignores the failure on the S-level node, so that node
>     reaches Xen unchanged.
> 
> Issues 1-3 rely on device tree nodes that do not conform to the
> riscv,imsics binding, while issue 4 can also occur in a conforming one, as
> the binding does not enforce the AIA spec layout recommendation.

This description actually made me wonder whether the approach taken in
the patch (and the approach which was originally introduced) is really 
the right way to do these checks. Please see my comment [A] below.

> 
> Therefore, use an unsigned long constant in IMSIC_HART_SIZE() and require
> guest-index-bits (1) and guest + hart index bits (2) to be below
> BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT, i.e. 52. Check group-index-shift on
> its own before adding group-index-bits to it (3), and reject a group shift
> that overlaps the hart field when groups are in use (4).
> 
> While at it, compute the group size once before the MMIO regset loop
> instead of on every iteration.
> 
> Fixes: c9bd8b322ecb ("xen/riscv: imsic_init() implementation")
> Reported-by: Andrew Cooper <andrew.cooper3@citrix.com>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> ---
>   xen/arch/riscv/imsic.c | 37 ++++++++++++++++++++++++++-----------
>   1 file changed, 26 insertions(+), 11 deletions(-)
> 
> diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
> index 13fd438bac..db4f886fff 100644
> --- a/xen/arch/riscv/imsic.c
> +++ b/xen/arch/riscv/imsic.c
> @@ -27,7 +27,7 @@
>   
>   #include <asm/imsic.h>
>   
> -#define IMSIC_HART_SIZE(guest_bits) (BIT(guest_bits, U) * IMSIC_MMIO_PAGE_SZ)
> +#define IMSIC_HART_SIZE(guest_bits) (BIT(guest_bits, UL) * IMSIC_MMIO_PAGE_SZ)

[B] With what is suggested in [A], an overflow here becomes impossible
even with the current U constant: the binding limits 
riscv,guest-index-bits to 7, so the worst case is:

   IMSIC_HART_SIZE(7) = BIT(7, U) * IMSIC_MMIO_PAGE_SZ = 2^7 * 2^12 = 2^19

BIT(7, U) is a valid 32-bit shift, and the multiplication is done in
unsigned long anyway, as IMSIC_MMIO_PAGE_SZ is (1UL << 12). So this
change wouldn't be needed.

>   
>   struct imsic_mmios {
>       paddr_t base_addr;
> @@ -245,7 +245,7 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
>                                  &imsic_cfg.guest_index_bits) )
>           imsic_cfg.guest_index_bits = 0;
>       tmp = BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT;
> -    if ( tmp < imsic_cfg.guest_index_bits )
> +    if ( tmp <= imsic_cfg.guest_index_bits )

[A] I'll use this check as an example, but the same applies to the other
ones, so I won't quote them.

This check does protect against something, but I'm not convinced it
checks what we actually want to check here. As your commit message
says, at this point we have 52 free bits where we could technically put
the guest index bits, and from that point of view everything is fine.
What the check misses is that guest_index_bits = 8 still passes it,
although it is already invalid according to the DT binding. The 52 bits
budget only guarantees that the shifts don't overflow but it doesn't 
tell whether the configuration is a valid one.

So IMO it would be more correct to check against what the binding
says. The binding limits are also the widths of the LHXS, LHXW, HHXW
and HHXS fields of the APLIC {m,s}msiaddrcfgh registers. So IMO the 
following will be better (note that i refactored other checks too):

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -27,6 +27,13 @@

  #include <asm/imsic.h>

+/* Limits of the riscv,imsics DT binding. */
+#define IMSIC_MAX_GUEST_INDEX_BITS  7
+#define IMSIC_MAX_HART_INDEX_BITS   15
+#define IMSIC_MAX_GROUP_INDEX_BITS  7
+#define IMSIC_MIN_GROUP_INDEX_SHIFT (IMSIC_MMIO_PAGE_SHIFT * 2)
+#define IMSIC_MAX_GROUP_INDEX_SHIFT 55
+
  #define IMSIC_HART_SIZE(guest_bits) (BIT(guest_bits, U) * 
IMSIC_MMIO_PAGE_SZ)

  struct imsic_mmios {
@@ -241,11 +248,21 @@ static int __init imsic_parse_node(const struct 
dt_device_node *node,

      xvfree(irq_range);

+    /*
+     * The limits below are the ones of the riscv,imsics DT binding. They
+     * match the widths of the LHXS, LHXW, HHXW and HHXS fields of the 
APLIC
+     * {m,s}msiaddrcfgh registers, and they keep every shift done with 
these
+     * values within an unsigned long.
+     */
+    BUILD_BUG_ON(IMSIC_MAX_GUEST_INDEX_BITS + IMSIC_MAX_HART_INDEX_BITS +
+                 IMSIC_MMIO_PAGE_SHIFT >= BITS_PER_LONG);
+    BUILD_BUG_ON(IMSIC_MAX_GROUP_INDEX_BITS + IMSIC_MAX_GROUP_INDEX_SHIFT >
+                 BITS_PER_LONG);
+
      if ( !dt_property_read_u32(node, "riscv,guest-index-bits",
                                 &imsic_cfg.guest_index_bits) )
          imsic_cfg.guest_index_bits = 0;
-    tmp = BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT;
-    if ( tmp < imsic_cfg.guest_index_bits )
+    if ( imsic_cfg.guest_index_bits > IMSIC_MAX_GUEST_INDEX_BITS )
      {
          printk(XENLOG_ERR "%s: guest index bits too big\n",
                 dt_node_name(node));
@@ -257,8 +274,7 @@ static int __init imsic_parse_node(const struct 
dt_device_node *node,
                                 &imsic_cfg.hart_index_bits) )
          /* Assume default value */
          imsic_cfg.hart_index_bits = fls(*nr_parent_irqs - 1);
-    tmp -= imsic_cfg.guest_index_bits;
-    if ( tmp < imsic_cfg.hart_index_bits )
+    if ( imsic_cfg.hart_index_bits > IMSIC_MAX_HART_INDEX_BITS )
      {
          printk(XENLOG_ERR "%s: HART index bits too big\n",
                 dt_node_name(node));
@@ -269,8 +285,7 @@ static int __init imsic_parse_node(const struct 
dt_device_node *node,
      if ( !dt_property_read_u32(node, "riscv,group-index-bits",
                                 &imsic_cfg.group_index_bits) )
          imsic_cfg.group_index_bits = 0;
-    tmp -= imsic_cfg.hart_index_bits;
-    if ( tmp < imsic_cfg.group_index_bits )
+    if ( imsic_cfg.group_index_bits > IMSIC_MAX_GROUP_INDEX_BITS )
      {
          printk(XENLOG_ERR "%s: group index bits too big\n",
                 dt_node_name(node));
@@ -278,20 +293,28 @@ static int __init imsic_parse_node(const struct 
dt_device_node *node,
      }

      /* Find first bit position of group index */
-    tmp = IMSIC_MMIO_PAGE_SHIFT * 2;
      if ( !dt_property_read_u32(node, "riscv,group-index-shift",
                                 &imsic_cfg.group_index_shift) )
-        imsic_cfg.group_index_shift = tmp;
-    if ( imsic_cfg.group_index_shift < tmp )
+        imsic_cfg.group_index_shift = IMSIC_MIN_GROUP_INDEX_SHIFT;
+    /* APLIC encodes the group shift as HHXS = E - 24, hence the 
minimum. */
+    if ( imsic_cfg.group_index_shift < IMSIC_MIN_GROUP_INDEX_SHIFT ||
+         imsic_cfg.group_index_shift > IMSIC_MAX_GROUP_INDEX_SHIFT )
      {
-        printk(XENLOG_ERR "%s: group index shift too small\n",
+        printk(XENLOG_ERR "%s: group index shift out of range\n",
                 dt_node_name(node));
          return -ENOENT;
      }
-    tmp = imsic_cfg.group_index_bits + imsic_cfg.group_index_shift - 1;
-    if ( tmp >= BITS_PER_LONG )
+
+    /*
+     * With groups, the group index has to sit above the HART index:
+     * E >= k + D in the terms of the AIA spec.
+     */
+    if ( imsic_cfg.group_index_bits &&
+         imsic_cfg.group_index_shift < imsic_cfg.guest_index_bits +
+                                       imsic_cfg.hart_index_bits +
+                                       IMSIC_MMIO_PAGE_SHIFT )
      {
-        printk(XENLOG_ERR "%s: group index shift too big\n",
+        printk(XENLOG_ERR "%s: group index overlaps HART index\n",
                 dt_node_name(node));
          return -ENOENT;
      }

With these limits, the worst cases are:
  - group size: BIT(7 + 15 + 12, UL) = BIT(34, UL);
  - group mask: (BIT(7, UL) - 1) << 55, i.e. bits 55..61;
  - the sum group-index-bits + group-index-shift is at most 62, so it
    can't wrap anymore.

None of them can overflow, and the BUILD_BUG_ON()s make sure it stays so
if the limits are ever changed. Issues 1-3 then can't happen, and the
budget arithmetic with tmp goes away. Moving group_size out of the loop
is fine to keep, but the ASSERT() in imsic_init() becomes redundant: the
values are already bounded by imsic_parse_node(), and the 
BUILD_BUG_ON()s prove at build time that the maximum ones fit. The 
overlap check for issue 4 is still needed, but I'd give it its own 
message: "group index shift too small" is misleading when the shift is 
 >= 24.

Any thoughts?

Thanks for the patch!

~ Oleksii


