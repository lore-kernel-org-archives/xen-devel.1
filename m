Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31C8606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRPZHui6
Received: from list by lists.xenproject.org with outflank-mailman.1552735.1724231 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xix2T-0002Lg-Vf; Wed, 30 Dec 2026 17:00:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552735.1724231; Wed, 30 Dec 2026 17:00:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xix2T-0002LZ-SJ; Wed, 30 Dec 2026 17:00:37 +0000
Received: by outflank-mailman (input) for mailman id 1552735;
 Wed, 30 Dec 2026 17:00:36 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xix2R-0002LT-Pb
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 17:00:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xix2Q-00A3eF-0h
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 18:00:34 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3538a2-2eae-0a2a0a5409dd-0a2a450bed94-14
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 18:00:33 +0100
Received: from [209.85.221.43] (helo=mail-wr1-f43.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3538b1-c87a-0a2a450b0019-d155dd2bb5ac-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 18:00:33 +0100
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ef523ef9aeso6576645f8f.1
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 09:00:33 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f16cdb738dsm18930056f8f.22.2026.12.30.09.00.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 09:00:32 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798650033; x=1799254833; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5nxwMfdxNy8x5QnUnSxygVBgeRFX36M2U3VqMqpijk0=;
        b=TRPZHui6FzsaVa3FpV/1UWZwSGs0iwR63dfW/StAGj2Lanz9aw2pcPaUayr41f7x1L
         l/ZYc4lcjyqZU0bxf1gIFesdssFYixm2k+j8bLxzL21ATXqSc7Ab/nPd0WJDq5i32mIR
         EPpnzZVi33oYZxofh7DBpPhyjg6dgWoVUbhqxCZ2bFExt7/TTXCLgiVJc2xt42okuHgG
         2QP1ulXd4zy3v4Q+YkbWbf7+rD5aFu4jUQPnEBMjZNdI+8aLgogOGyZwnJ5/cKokB7db
         M0fH9/lzQXdisAL+eGIUpJQlbCG6SYjHMGs/vGAyMrArGb2T7vYFNXLHThH0pW0q3BpW
         iI+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650033; x=1799254833;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nxwMfdxNy8x5QnUnSxygVBgeRFX36M2U3VqMqpijk0=;
        b=Ry39aWYT9jMjZBAeNG/Jx0NgubRFmaAQRWvI+KkgJxM486mUu/E6FggHcuAF9eOrOG
         kOLsHQQpQus7xL+riFd+SAsQkWQWzcD9RfdFJU30+GTqyy047qcmJsm6okmkS90twJN4
         xVMc1XtUPjeJrKJByPZkxi1ufDwr/lxUJInVw/Lr+RfhA7a88ac0Melf88JE4M8JM5Zd
         yNLQmQwmdMvGBZDoyOfJRkTG33bX3qZ4DRF8AF7lS3PwaeQms2Txt+2wCOxt1DrA0j0F
         BXSrx3I7WIJFtqUq+VX/BFYtGnVFLqqznFRtAI2rc74EIt2XFBvKAAb7aPGkQUFM64AW
         zn/Q==
X-Forwarded-Encrypted: i=1; AL+hErERD149drSVPlGrE/MhU2IcpiJJ1RlHMvgCw2QQ6uo5z5VK/shgDXBEfKYE2K1FU91XWkXjHXFC9Mc=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHSXsl25DhONBQ2LwgQoAgdxAWZiAvMuFKyck7da/KW4YPIXJ68
	exXnV2OnBibA1gm1Eqsxz0PhNT96lq5tga+lkiT2klEz5Vo6KqRfIRZ+
X-Gm-Gg: AZFdTZeWRHF4jLRHIP3sI5YaTslGoqVwtknNO1LoN4mKTCmMrkw9Xe0HbWn1/t5w+IJ
	BcwG/Uby9wOoiU33Ryf1lbrGGY5AdY6txMqoparb3gvUWgfQKzcxCzLjfZjTjEZXIDoRx8LQGYP
	HUngTxgVQW3DFZFwuEZTyHbPpSr2eFfVbAXb3AVm9gnzWsgRV4cdSFBlLsvs+R2EioaKycLpDt1
	0X401Nvsdd7Wlc4N3ONg+R1p0OjSxCTx7QUKIZM1ukQNkoCfT6tha/fDKq3oGRYYC1WGFkN57ev
	bYtBS0aZl6DG+KNjnlWlsNqdAqPCf1ZzcblXj+/vLGDPMqxCDxK7qCQyxm+vXR4aFY6PI8rP3Zr
	Rbhw+UcqWxAusypHuGheSxqSwBpj51S9GcKmIYdCKvahM30CbY8YGD79naMl6ssvKPRHRk68AGa
	cGNotqZZdpn9aDCN+3VN/ZIDAqodjfwmN9Anv4VRl/ZH6ylvTqwl3s8KhP94fNtjcxo0B6J1rR8
	3HojC7o/9FelcUm6IMY6jf1ir/J84gykkmk8R7Z2h21R+4DM0cA71E53sAIE45OM2RnZNKKqnch
	ALwwrrfr7VZS+ydjDnqn0b1dKl40f4Gcv2+dU1+QjZw+L7dP+fMnshM2hsp3/mD9BVoI1a+q75e
	KqTfz/gLF72Jxw3Lvdk7FDr8=
X-Received: by 2002:a05:6000:4912:b0:4f0:1654:4cbb with SMTP id ffacd0b85a97d-4f016544d5fmr45519991f8f.50.1798650032947;
        Wed, 30 Dec 2026 09:00:32 -0800 (PST)
Message-ID: <46c9f93f-3f87-4a44-81ef-fca02baf8ee1@gmail.com>
Date: Wed, 30 Dec 2026 18:00:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XTF][PATCH v2 4/8] riscv: add minimal build support
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 xen-devel@lists.xenproject.org
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>
References: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
 <1798454465.8631fc262581453bbf619ec5b2062170.1a2bc3d52240005ffa@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798454465.8631fc262581453bbf619ec5b2062170.1a2bc3d52240005ffa@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-42698a/1798650033-F4B7F64D-FE39B75B/0/0
X-purgate-type: clean
X-purgate-size: 17496
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/26 11:40 AM, Baptiste Le Duc wrote:
> Lay the groundwork for running XTF tests as RISC-V guests, so that
> ARCH=riscv64, with a RISC-V CROSS_COMPILE=, can build a test image.
> 
> Only RV64 is supported, as Xen only runs RV64 guests for now. RISC-V has no
> PV/HVM split either, so a single riscv64 environment and a single default
> xl configuration are enough. Add it to ALL_ENVIRONMENTS, and build only it
> on RISC-V.
> 
> There is no common RISC-V setup code yet, so _image_start only clears .bss,
> points sp at a one page boot_stack and calls test_main() directly. .bss has
> to be cleared because the test binary doesn't include it. Add __start_bss
> to the common linker script for this, and clear up to the existing
> __end_user_bss, as the user .bss directly follows. While at it, fix the
> messages of the __start_user_bss and __end_user_bss asserts, which named
> the user data symbols.
> 
> Link at 0x80000000, the base of guest RAM where Xen places RISC-V guests
> (GUEST_RAM0_BASE). The image is not position independent, as absolute
> addresses in data are fixed at link time, so it relies on Xen loading it
> exactly there. As this address is out of reach of the default medlow code
> model, build with -mcmodel=medany.
> 
> Build with:
> 1. -march=rv64imac -mabi=lp64, rather than the toolchain default (usually
>     rv64gc/lp64d), because the guest never enables the FPU, so the compiler
>     must not emit F/D instructions.
> 2. -mno-relax, because ld.lld before LLVM 15, still in CI, rejects the
>     R_RISCV_ALIGN relocations that relaxation emits.
> 3. -msmall-data-limit=0, so that GCC puts small variables in .bss rather
>     than .sbss. The linker script doesn't list .sbss, so head.S wouldn't
>     clear it and these variables could start with stale values.

Right, I checked: without it a small global lands in an orphan .sbss
right after .bss, at _end, i.e. outside both the cleared range and
image_size. As an alternative (or in addition), listing
.sdata/.srodata/.sbss in common/link.lds.S, as Xen's xen.lds.S does,
would cover small-data sections whatever flags an object is built
with. Not a strong preference though.

> 
> Clang needs --target= to cross-compile, which was only passed with LLVM=.
> Derive it from CROSS_COMPILE in build/common.mk for any clang instead, so
> that CC=clang works along with CROSS_COMPILE= too.
> 
> Update INSTALL accordingly.
> 
> No test lists the riscv64 environment yet, so a RISC-V build produces
> nothing at this point.
> 
> Suggested-by: Andrew Cooper <andrew.cooper3@citrix.com>
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> ---
> Andrew, this is based on your "riscv" prototype (76b9fad), which carries no
> Signed-off-by. Would you be okay with me adding yours, or would you rather
> be credited some other way?
> ---
> Changes in v2:
> - Clear .bss in head.S, including the user .bss.
> - Build with -msmall-data-limit=0, so that GCC doesn't put small variables
>    in .sbss, which the linker script doesn't list and head.S wouldn't clear.
> - Declare boot_stack in C, in the new arch/riscv/setup.c.
> - Use a single lla to set up sp.
> - Add a wfi to the final loop.
> - Rename _elf_start to _image_start, as the image isn't an ELF.
> - Add a minimal arch/asm_macros.h, and use GLOBAL() in head.S.
> - Move the flags common to C and assembly to RISCV_FLAGS.
> - Pass --target= to any clang in build/common.mk, instead of only with
>    LLVM= in the Makefile.
> - Reject RV32 in the linker script, and ARCH=riscv32 in build/common.mk, as
>    it is not supported yet.
> - Document the RISC-V requirements and riscv64 in INSTALL.
> - Mention in the commit message that the image has to be loaded at
>    XTF_VIRT_START.
> - Export CROSS_COMPILE from the Makefile, as build/common.mk needs it for
>    --target= even when it is set in Makefile.local.
> - Set riscv64_arch to rv64, so that per-arch and per-environment objects
>    have different names.
> - Delete the intermediate ELF once converted, as for hvm64, instead of
>    keeping it as test-*-syms.
> - Drop Hiago's Reviewed-by because of the above changes.
> ---
>   INSTALL                              |  8 +++++---
>   Makefile                             |  4 ++--
>   arch/riscv/head.S                    | 28 ++++++++++++++++++++++++++++
>   arch/riscv/include/arch/asm_macros.h | 21 +++++++++++++++++++++
>   arch/riscv/include/arch/config.h     | 17 +++++++++++++++++
>   arch/riscv/include/arch/link.lds.h   | 18 ++++++++++++++++++
>   arch/riscv/include/arch/page.h       | 16 ++++++++++++++++
>   arch/riscv/include/arch/setup.h      |  9 +++++++++
>   arch/riscv/setup.c                   |  5 +++++
>   build/common.mk                      | 12 +++++++++---
>   build/riscv/arch.mk                  | 27 +++++++++++++++++++++++++++
>   build/riscv/files.mk                 |  4 ++++
>   common/link.lds.S                    |  6 ++++--
>   config/default-riscv.cfg.in          |  6 ++++++
>   14 files changed, 171 insertions(+), 10 deletions(-)
> 
> diff --git a/INSTALL b/INSTALL
> index 98442a3..cca19a7 100644
> --- a/INSTALL
> +++ b/INSTALL
> @@ -5,9 +5,11 @@ Build requirements:
>    - GNU compatible compiler, capable of:
>      -std=gnu99
>      -m64 and -m32, for x86
> +   -march=rv64imac and -mabi=lp64, for RISC-V
>   
>   Target architecture:
> - - Selected with ARCH= (e.g. x86_64), which defaults to the build host's, as
> -   reported by `uname -m`.
> + - Selected with ARCH= (e.g. x86_64, riscv64), which defaults to the build
> +   host's, as reported by `uname -m`.
>    - Building for an architecture different from the host's needs
> -   CROSS_COMPILE=, set to the prefix of a matching toolchain.
> +   CROSS_COMPILE=, set to the prefix of a matching toolchain, e.g.:
> +     make ARCH=riscv64 CROSS_COMPILE=riscv64-linux-gnu-

it is pretty standard well known way to do cross compilation so I am not 
sure that we need an example.

> diff --git a/Makefile b/Makefile
> index 52238d8..611e3f8 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -25,7 +25,7 @@ endif
>   
>   xtftestdir := $(xtfdir)/tests
>   
> -export DESTDIR ARCH xtfdir xtftestdir
> +export DESTDIR ARCH CROSS_COMPILE xtfdir xtftestdir
>   
>   ifeq ($(LLVM),) # GCC toolchain
>   CC              := $(CROSS_COMPILE)gcc
> @@ -36,7 +36,7 @@ else # LLVM toolchain
>   
>   # Optional -$NUM version when multiple toolchains are installed
>   ver := $(filter -%,$(LLVM))
> -CC              := clang$(ver) $(if $(CROSS_COMPILE),--target=$(notdir $(CROSS_COMPILE:%-=%)))
> +CC              := clang$(ver)
>   LD              := ld.lld$(ver)
>   OBJCOPY         := llvm-objcopy$(ver)
>   undefine ver

Shouldn't be this change part of one of earlier patch? It isn't 
something RISC-V specific here and I assume that the similar might be 
needed by other arch-s too.

> diff --git a/arch/riscv/head.S b/arch/riscv/head.S
> new file mode 100644
> index 0000000..b62ebf3
> --- /dev/null
> +++ b/arch/riscv/head.S
> @@ -0,0 +1,28 @@
> +#include <xtf/asm_macros.h>
> +
> +#include <arch/page.h>
> +
> +        .section ".text.head", "ax", %progbits
> +
> +GLOBAL(_image_start)
> +        /* Zeroing .bss section */
> +        lla t0, __start_bss
> +        lla t1, __end_user_bss
> +1:      sd zero, (t0)
> +        addi t0, t0, 8
> +        bltu t0, t1, 1b

Could we, at least, give a name for label '1' -  .L_clear_bss, for example?

I don't remeber the status of rv32 guest but I think probably we want to 
make this part arch bitness independent like Xen did it by introduction 
of REG_S and __SIZEOF_POINTER__:

         /* Clear the BSS */
         la      t0, __bss_start
         la      t1, __bss_end
.L_clear_bss:
         REG_S   zero, (t0)
         add     t0, t0, __SIZEOF_POINTER__
         bltu    t0, t1, .L_clear_bss


> +
> +        /* sp = &boot_stack[PAGE_SIZE] */
> +        lla      sp, boot_stack + PAGE_SIZE
> +
> +        call    test_main

Nit: the operands are aligned differently on each line. Like the rest
of the file:

         /* Zero .bss, including the user .bss. */
         lla     t0, __start_bss
         lla     t1, __end_user_bss
1:      sd      zero, (t0)
         addi    t0, t0, 8
         bltu    t0, t1, 1b

         /* sp = &boot_stack[PAGE_SIZE] */
         lla     sp, boot_stack + PAGE_SIZE

> +
> +1:      wfi
> +        j       1b
> +
> +/*
> + * Local variables:
> + * tab-width: 8
> + * indent-tabs-mode: nil
> + * End:
> + */
> diff --git a/arch/riscv/include/arch/asm_macros.h b/arch/riscv/include/arch/asm_macros.h
> new file mode 100644
> index 0000000..5453d0c
> --- /dev/null
> +++ b/arch/riscv/include/arch/asm_macros.h
> @@ -0,0 +1,21 @@
> +/**
> + * @file arch/riscv/include/arch/asm_macros.h
> + *
> + * Macros for use in riscv assembly files.
> + */
> +#ifndef XTF_RISCV_ASM_MACROS_H
> +#define XTF_RISCV_ASM_MACROS_H
> +
> +#define ALIGN .balign 16
> +
> +#endif /* XTF_RISCV_ASM_MACROS_H */
> +
> +/*
> + * Local variables:
> + * mode: C
> + * c-file-style: "BSD"
> + * c-basic-offset: 4
> + * tab-width: 4
> + * indent-tabs-mode: nil
> + * End:
> + */
> diff --git a/arch/riscv/include/arch/config.h b/arch/riscv/include/arch/config.h
> new file mode 100644
> index 0000000..7f9e376
> --- /dev/null
> +++ b/arch/riscv/include/arch/config.h
> @@ -0,0 +1,17 @@
> +#ifndef XTF_RISCV_CONFIG_H
> +#define XTF_RISCV_CONFIG_H
> +
> +/* Xen loads RISC-V guests at the base of guest RAM (GUEST_RAM0_BASE). */
> +#define XTF_VIRT_START 0x80000000
> +
> +#endif /* XTF_RISCV_CONFIG_H */
> +
> +/*
> + * Local variables:
> + * mode: C
> + * c-file-style: "BSD"
> + * c-basic-offset: 4
> + * tab-width: 4
> + * indent-tabs-mode: nil
> + * End:
> + */
> diff --git a/arch/riscv/include/arch/link.lds.h b/arch/riscv/include/arch/link.lds.h
> new file mode 100644
> index 0000000..10868d8
> --- /dev/null
> +++ b/arch/riscv/include/arch/link.lds.h
> @@ -0,0 +1,18 @@
> +#ifdef LINKER_HEADER
> +
> +#ifndef __riscv
> +# error Bad architecture to link with
> +#endif
> +
> +#if __riscv_xlen == 32
> +# error RV32 is not supported yet

Seeing this probably my comment about common bss doesn't make too much 
sense.

> +#elif __riscv_xlen == 64
> +OUTPUT_FORMAT("elf64-littleriscv")
> +#else
> +# error Bad __riscv_xlen to link with
> +#endif
> +
> +OUTPUT_ARCH(riscv)
> +ENTRY(_image_start)
> +
> +#endif /* LINKER_HEADER */
> diff --git a/arch/riscv/include/arch/page.h b/arch/riscv/include/arch/page.h
> new file mode 100644
> index 0000000..fa6249d
> --- /dev/null
> +++ b/arch/riscv/include/arch/page.h
> @@ -0,0 +1,16 @@
> +#ifndef XTF_RISCV_PAGE_H
> +#define XTF_RISCV_PAGE_H
> +
> +#define PAGE_SIZE 4096
> +
> +#endif /* XTF_RISCV_PAGE_H */
> +
> +/*
> + * Local variables:
> + * mode: C
> + * c-file-style: "BSD"
> + * c-basic-offset: 4
> + * tab-width: 4
> + * indent-tabs-mode: nil
> + * End:
> + */
> diff --git a/arch/riscv/include/arch/setup.h b/arch/riscv/include/arch/setup.h
> new file mode 100644
> index 0000000..4c86d1f
> --- /dev/null
> +++ b/arch/riscv/include/arch/setup.h
> @@ -0,0 +1,9 @@
> +#ifndef XTF_RISCV_SETUP_H
> +#define XTF_RISCV_SETUP_H
> +
> +#include <arch/page.h>
> +#include <stdint.h>

I don't know rules for XTF but in Xen suhc things will go in an opposite 
way. arch/page.h should be at the end.

> +
> +extern uint8_t boot_stack[PAGE_SIZE];
> +
> +#endif /* XTF_RISCV_SETUP_H */

Don't you miss:

 > +/*
 > + * Local variables:
 > + * mode: C
 > + * c-file-style: "BSD"
 > + * c-basic-offset: 4
 > + * tab-width: 4
 > + * indent-tabs-mode: nil
 > + * End:
 > + */

like you added in other header  files?

> diff --git a/arch/riscv/setup.c b/arch/riscv/setup.c
> new file mode 100644
> index 0000000..c46313a
> --- /dev/null
> +++ b/arch/riscv/setup.c
> @@ -0,0 +1,5 @@
> +#include <xtf/compiler.h>
> +
> +#include <arch/setup.h>
> +
> +uint8_t boot_stack[PAGE_SIZE] __page_aligned_bss;

Nit: these lack the "Local variables:" block the other new arch/riscv
files have. Also, the comment above ARCH in build/common.mk could
mention riscv64 like INSTALL now does.

> diff --git a/build/common.mk b/build/common.mk
> index e292c22..a7cb072 100644
> --- a/build/common.mk
> +++ b/build/common.mk
> @@ -2,10 +2,10 @@
>   
>   # Target architecture: ARCH= (e.g. x86_64), defaulting to the build
>   # host's (uname -m). SRCARCH names its arch/ and build/ directory.
> -SUPPORTED_ARCH := x86
> +SUPPORTED_ARCH := x86 riscv
>   ARCH := $(or $(ARCH),$(shell uname -m))
>   SRCARCH := $(shell echo '$(ARCH)' | \
> -    sed -e 's/x86.*/x86/' -e 's/amd64/x86/')
> +    sed -e 's/x86.*/x86/' -e 's/amd64/x86/' -e 's/riscv64/riscv/')
>   ifeq ($(filter $(SRCARCH),$(SUPPORTED_ARCH)),)
>   $(error Architecture '$(ARCH)' not supported)
>   endif
> @@ -15,7 +15,7 @@ BUILD_PATH := $(ROOT)/build/$(SRCARCH)
>   
>   ALL_CATEGORIES     := special functional xsa utility in-development
>   
> -ALL_ENVIRONMENTS   := pv64 pv32pae hvm64 hvm32pae hvm32pse hvm32
> +ALL_ENVIRONMENTS   := pv64 pv32pae hvm64 hvm32pae hvm32pse hvm32 riscv64
>   
>   PV_ENVIRONMENTS    := $(filter pv%,$(ALL_ENVIRONMENTS))
>   HVM_ENVIRONMENTS   := $(filter hvm%,$(ALL_ENVIRONMENTS))
> @@ -24,6 +24,12 @@ comma := ,
>   
>   COMMON_FLAGS := -pipe -nostdinc -fno-pic -I$(ROOT)/include -I$(ARCH_PATH)/include -MMD -MP
>   
> +# Clang is a cross compiler on its own: when used with a GNU CROSS_COMPILE
> +# toolchain, give it the matching target.
> +ifneq ($(and $(CROSS_COMPILE),$(findstring clang,$(CC))),)
> +COMMON_FLAGS += --target=$(notdir $(CROSS_COMPILE:%-=%))
> +endif

Minor: cc-option runs $(CC) without COMMON_FLAGS, so for clang it now
probes the host target, including with LLVM=, where --target used to be
part of CC. That's harmless for -Wa,--noexecstack, but an arch-specific
cc-option would give wrong answers. Maybe keep the target in its own
variable and pass it to cc-option too?

> +
>   cc-option = $(shell if [ -z "`echo 'int p=1;' | $(CC) $(1) -c -o /dev/null -x c - 2>&1`" ]; \
>   			then echo y; else echo n; fi)
>   
> diff --git a/build/riscv/arch.mk b/build/riscv/arch.mk
> new file mode 100644
> index 0000000..8164523
> --- /dev/null
> +++ b/build/riscv/arch.mk
> @@ -0,0 +1,27 @@
> +# Architecture specific configuration for riscv
> +
> +# Xen only runs RV64 guests for now.
> +ARCH_ENVS := riscv64
> +
> +# Default guest configfile
> +defcfg-riscv := $(ROOT)/config/default-riscv.cfg.in
> +
> +# $(env)_guest => defcfg-* selector
> +riscv64_guest := riscv
> +
> +# $(env)_arch mapping, only RV64 supported now.
> +riscv64_arch := rv64
> +
> +# Flags which must match between C and assembly.
> +RISCV_FLAGS := -march=rv64imac -mabi=lp64 -mno-relax -msmall-data-limit=0
> +
> +COMMON_AFLAGS += $(RISCV_FLAGS)
> +COMMON_CFLAGS += $(RISCV_FLAGS) -mcmodel=medany
> +
> +# Compilation recipe for riscv64
> +# riscv64 needs linking normally, then converting to a binary format
> +define build-riscv64
> +	$(LD) $$(LDFLAGS_riscv64) $$(DEPS-riscv64) -o $$@.tmp
> +	$(OBJCOPY) $$@.tmp -O binary $$@
> +	rm -f $$@.tmp
> +endef

Probably it was a part of my reply to v1 but was dropping the ELF 
intended? Unlike x86, where most test images are ELF and keep their 
symbols, the RISC-V image is a raw binary, so with this nothing with 
symbols is left for gdb/objdump/addr2line. The top-level "make clean" 
already removes executable test-* files, so I'd rather keep it (e.g. as 
test-*-syms, as in v1).

> diff --git a/build/riscv/files.mk b/build/riscv/files.mk
> new file mode 100644
> index 0000000..621db96
> --- /dev/null
> +++ b/build/riscv/files.mk
> @@ -0,0 +1,4 @@
> +# Architecture specific files compiled and linked for riscv
> +
> +obj-perenv += $(ROOT)/arch/riscv/head.o
> +obj-perenv += $(ROOT)/arch/riscv/setup.o
> diff --git a/common/link.lds.S b/common/link.lds.S
> index f5836b6..26b173e 100644
> --- a/common/link.lds.S
> +++ b/common/link.lds.S
> @@ -68,6 +68,7 @@ SECTIONS
>           } :text
>   
>           .bss : {
> +        __start_bss = .;
>                   *(.bss)
>           . = ALIGN(PAGE_SIZE);
>                   *(.bss.page_aligned)
> @@ -92,8 +93,9 @@ ASSERT(IS_ALIGNED(__start_user_text, PAGE_SIZE), "__start_user_text misaligned")
>   ASSERT(IS_ALIGNED(__end_user_text,   PAGE_SIZE), "__end_user_text misaligned");
>   ASSERT(IS_ALIGNED(__start_user_data, PAGE_SIZE), "__start_user_data misaligned");
>   ASSERT(IS_ALIGNED(__end_user_data,   PAGE_SIZE), "__end_user_data misaligned");
> -ASSERT(IS_ALIGNED(__start_user_bss,  PAGE_SIZE), "__start_user_data misaligned");
> -ASSERT(IS_ALIGNED(__end_user_bss,    PAGE_SIZE), "__end_user_data misaligned");
> +ASSERT(IS_ALIGNED(__start_bss,       PAGE_SIZE), "__start_bss misaligned");
> +ASSERT(IS_ALIGNED(__start_user_bss,  PAGE_SIZE), "__start_user_bss misaligned");
> +ASSERT(IS_ALIGNED(__end_user_bss,    PAGE_SIZE), "__end_user_bss misaligned");

Nit: it may be worth saying in the commit message why x86 doesn't
need this: its images are ELF, and libelf zero-fills p_memsz - p_filesz
of each segment, whereas the RISC-V image is a raw binary and Xen only
copies the file.

~ Oleksii


