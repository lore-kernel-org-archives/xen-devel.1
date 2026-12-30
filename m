Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D30606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMWVfAUh
Received: from list by lists.xenproject.org with outflank-mailman.1552725.1724222 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiwZQ-0006UZ-Q6; Wed, 30 Dec 2026 16:30:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552725.1724222; Wed, 30 Dec 2026 16:30:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiwZQ-0006UR-NH; Wed, 30 Dec 2026 16:30:36 +0000
Received: by outflank-mailman (input) for mailman id 1552725;
 Wed, 30 Dec 2026 16:30:35 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiwZP-0006UL-Mk
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 16:30:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiwZO-0002N4-UH
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 17:30:34 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3531a5-2eae-0a2a0a5409dd-0a2a450c88c6-10
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 17:30:34 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3531aa-f479-0a2a450c0019-d1558030d8d0-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 17:30:34 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so53487045e9.2
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 08:30:34 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad9a82sm577651465e9.3.2026.12.30.08.30.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 08:30:33 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798648234; x=1799253034; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3gq0YURi/edflWri4iIwruiM+PLC7kFjL2JHsrSjHPY=;
        b=WMWVfAUhlSjlFGRhzPwWEMxsPmo3iUTBB2deB1sKNeEtBap42ldrHN6ohorswa22yi
         I/cFbaxxdcPgDmUIpXgFZ9rPfOOI1oPNLqP34e/3Nw2NpSW8R5FeqDcrR1S75/bZw4JT
         /sf1mO2bO3Ygv607gWg2xVIwcVv21Na+LyYSh8hwqZs9wBfHkZAKxNI0n6qf9GIDVgfl
         V5G6NQSlgdL2ODNXnmPjcK8j/7ePtcmbcF2fZKWQqYWIiwztd7VSIdlKaFHaqTI2Os8S
         ef/GgWLCEktO53J4hu3IjXdyOkfkq4opIX/P1lptMOW1PNZcI71VsgPymcopV4PYpiuD
         qRtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648234; x=1799253034;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3gq0YURi/edflWri4iIwruiM+PLC7kFjL2JHsrSjHPY=;
        b=Uio5+BU3slvulYJtNzL7rhiw+gOruhJXRVtMaXuBFYta86GzPQFczn8XCkPlpURykw
         /yc/CkkLeCCaGTkrz8n0zdyJb1GDOtqzBZNHQTGmC4Aanl7MEOV/XGNqmFv1yJ1tDE4W
         J+GPCY+ZidLO8pTzkqSWJKz8TWG/myUJiiDO2nTNo0rNHBNAWWNaMVyXMTf/MewEWQGg
         cprHglS1X3F27v8vb8aXq6cB5lqHczByG7U8EhuFf/Dzt//JAv94ivOs0VupDW0nCmFH
         QiIY4UPqKd56pmDdi9cALgy2PzqB6B8agkI67aW54c5Ma7lDpcdINj+eXPJay5Px1lOc
         DdRg==
X-Forwarded-Encrypted: i=1; AL+hErHOxzcVflTD/qPGc8e1rBjLDH/IOvhPvXDFZqB+l6NtRFUUkekqA5ZbOF4mP3kIeJMBrw8TKJD7LUo=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHa65dQbnJFYxIw/LIkrEifARsmy/eLfarMBCOyEMKP2gfg0c4d
	YuviYq7o+Jhm0kLquM9nkITraPYB6Qy2sP6drmbtr6+BYipV7SIYQz60
X-Gm-Gg: AZFdTZcXCwVPWdMxNO4vqHPy3YtGXYj+Zb5Ikc84UdCdgrlRGwEGTiGnULAZqKOcRHV
	dNt26gOMgtpkCBG7FLQegzMKNLlhlmmLhliDRMzK1Yiw2Z+65keJXXFInakhDnRyjvEHycWpy7C
	FTsABK2eqrhB/YTxvGO4IvPELq9OFop07nEMfmGw6zxr2x3teeUzYXdCgLofBwnTAYOKsPFQzGA
	rjEHo1ROf52JUXuh2EYW9qFjVK8I36ISoecbOpBTggEXWIZW6G+TWSUZYV1r8UA3b9a8rUQELB7
	J7WQWyn6LGDFZcfIjlfy92IAvnrN4eZVKu7gmZkwzVXQH7uUFCDHT7qox+V+EF0SUFyKyJOVqmQ
	4pe/O5vqFN0KXW6W1JCnC7PR6PZM8GmvInmPBVLDk95MhdoXSMZYh5gm2ugsgJBE5hWVPBCSfS9
	bucIx+IBdTfj4Z48LWRveQRBolL2JUUCkJeXKwH5d27+datFU33FnxChz4jHsD99FLDArNq5mHu
	euUZdwEydv3VNxhOkOW40EBo8XH4I8+RmUSzelws3N3M2NAXSRUZIkoTEji2rfuvjShAxZujYnA
	PeuDApIz+EGX7BT3LDqEQ3ZGm4uNvR6f/GW9gMKSls96yGutNkXjUgpA+z6iP/PE8v8cmFQ0zgC
	FfeX/io8KpAKp+oCCNDoFks4=
X-Received: by 2002:a05:600c:6610:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdcf8c0573mr396386165e9.32.1798648234119;
        Wed, 30 Dec 2026 08:30:34 -0800 (PST)
Message-ID: <a97bab40-7b57-44b6-b747-cc530f70288b@gmail.com>
Date: Wed, 30 Dec 2026 17:30:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XTF][PATCH v2 5/8] riscv: make the test image loadable by Xen
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 xen-devel@lists.xenproject.org
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>, Hiago De Franco <hfranco@baylibre.com>
References: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
 <1798454465.8631fc262581453bbf619ec5b2062170.1a2bc3d53710005ffa@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798454465.8631fc262581453bbf619ec5b2062170.1a2bc3d53710005ffa@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1798648234-772D8A5B-1C1DF801/0/0
X-purgate-type: clean
X-purgate-size: 5415
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/26 11:40 AM, Baptiste Le Duc wrote:
> Xen loads a RISC-V domain kernel only if it carries the Linux RISC-V Image
> header (magic2 "RSC\x05"), and always places it at the base of guest RAM
> (0x80000000), treating it as position independent. Currently, the raw

Nit: "always" is a bit strong: kernel_image_place() picks the first
(aligned) RAM bank the image fits in, which is GUEST_RAM0_BASE in
practice. Maybe "currently places it"? The dependency itself is now well
described in patch 4, thanks.

> binary XTF produces has no header, so Xen rejects it.
> 
> Start the image with the RISC-V Image header described in Linux's
> Documentation/arch/riscv/boot-image-header.rst, which Xen requires to load
> a domain kernel.
> 
> Use header version 0.2, with code0 jumping over the header to the entry
> point. Wrap that jump in ".option norvc": with the C extension enabled, the
> assembler would otherwise emit a 2-byte c.j and shift code1 to offset 2.
> Xen doesn't read code0/code1, but this keeps the layout exactly as the spec
> describes it.
> 
> Compute its image_size field as __image_size in the linker script, rather
> than as "_end - _start" in head.S. Both symbols are undefined when head.S
> is assembled, so the difference needs an R_RISCV_ADD64/R_RISCV_SUB64
> relocation pair. LLVM before 13 only emits such pairs with linker
> relaxation, which XTF builds without, and fails with "symbol '_start' can
> not be undefined in a subtraction expression". Defined in the linker
> script, __image_size is a plain absolute symbol, so head.S only needs an
> R_RISCV_64 relocation for it.
> 
> Define the header magics and version in a dedicated arch/image.h, only
> included by head.S.
> 
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Reviewed-by: Hiago De Franco <hfranco@baylibre.com>
> ---
> Changes in v2:
> - Move the header magics and version from arch/config.h, which is included
>    everywhere, to a new arch/image.h.
> - Reword the explanation of __image_size in the commit message.
> - Only mention Xen in the commit message about code0/code1, as kexec reads
>    more fields than it said.
> ---
>   arch/riscv/head.S                  | 22 ++++++++++++++++++++++
>   arch/riscv/include/arch/image.h    | 13 +++++++++++++
>   arch/riscv/include/arch/link.lds.h |  6 ++++++
>   3 files changed, 41 insertions(+)
> 
> diff --git a/arch/riscv/head.S b/arch/riscv/head.S
> index b62ebf3..a3632b4 100644
> --- a/arch/riscv/head.S
> +++ b/arch/riscv/head.S
> @@ -1,10 +1,32 @@
>   #include <xtf/asm_macros.h>
>   
> +#include <arch/image.h>
>   #include <arch/page.h>
>   
>           .section ".text.head", "ax", %progbits
>   
> +/*
> + * Linux RISC-V Image header (Documentation/arch/riscv/boot-image-header.rst),
> + * which Xen requires to load a domain kernel.
> + */
>   GLOBAL(_image_start)
> +        .option push
> +        .option norvc                   /* code0 must be a 4-byte insn */
> +        j       entry                   /* code0 */
> +        .option pop
> +        .word   0                       /* code1 */
> +        .balign 8
> +        .dword  0                       /* text_offset */
> +        .dword  __image_size            /* image_size */
> +        .dword  0                       /* flags */
> +        .word   RISCV_HEADER_VERSION
> +        .word   0                       /* reserved 1 */
> +        .dword  0                       /* reserved 2 */
> +        .ascii RISCV_IMAGE_MAGIC
> +        .ascii RISCV_IMAGE_MAGIC2
> +        .word   0                       /* reserved 3 */
> +
> +entry:
>           /* Zeroing .bss section */
>           lla t0, __start_bss
>           lla t1, __end_user_bss
> diff --git a/arch/riscv/include/arch/image.h b/arch/riscv/include/arch/image.h
> new file mode 100644
> index 0000000..f69809b
> --- /dev/null
> +++ b/arch/riscv/include/arch/image.h
> @@ -0,0 +1,13 @@
> +#ifndef XTF_RISCV_IMAGE_H
> +#define XTF_RISCV_IMAGE_H
> +
> +#define RISCV_IMAGE_MAGIC  "RISCV\0\0\0"
> +#define RISCV_IMAGE_MAGIC2 "RSC\x05"
> +
> +#define RISCV_HEADER_VERSION_MINOR 2
> +#define RISCV_HEADER_VERSION_MAJOR 0
> +
> +#define RISCV_HEADER_VERSION (RISCV_HEADER_VERSION_MAJOR << 16 | \
> +                              RISCV_HEADER_VERSION_MINOR)
> +
> +#endif /* XTF_RISCV_IMAGE_H */

Nit: the other arch/riscv headers end with the "Local variables:"
block (and asm_macros.h has an @file comment), could image.h follow
the same style?

> diff --git a/arch/riscv/include/arch/link.lds.h b/arch/riscv/include/arch/link.lds.h
> index 10868d8..2af365b 100644
> --- a/arch/riscv/include/arch/link.lds.h
> +++ b/arch/riscv/include/arch/link.lds.h
> @@ -16,3 +16,9 @@ OUTPUT_ARCH(riscv)
>   ENTRY(_image_start)
>   
>   #endif /* LINKER_HEADER */
> +
> +#ifdef LINKER_FOOTER
> +
> +__image_size = _end - _start;
> +
> +#endif /* LINKER_FOOTER */
> 

As CI now starts at LLVM 14, is the linker script indirection still
needed? With current toolchains ".dword _end - _start" in head.S
produces an identical image (checked with GCC, CC=clang and LLVM=y but 
not all versions mentioned in CI). If it's only for LLVM < 13, maybe say 
so, or just drop it.

By the way, shouldn't we include information somewhere about the 
compiler requirements for building XTF for RISC-V?

~ Oleksii

