Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10476606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGnXz39q
Received: from list by lists.xenproject.org with outflank-mailman.1552697.1724205 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiw48-0008Vk-Bi; Wed, 30 Dec 2026 15:58:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552697.1724205; Wed, 30 Dec 2026 15:58:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiw48-0008Vc-8l; Wed, 30 Dec 2026 15:58:16 +0000
Received: by outflank-mailman (input) for mailman id 1552697;
 Wed, 30 Dec 2026 15:58:14 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiw46-0008VW-KV
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 15:58:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiw46-007ZJ9-15
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 16:58:14 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3529de-02d0-0a2a0a5309dd-0a2a4501c5b6-44
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 16:58:14 +0100
Received: from [209.85.221.51] (helo=mail-wr1-f51.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b352a15-5bcc-0a2a45010019-d155dd33ec12-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 16:58:13 +0100
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4efce145bdbso4339853f8f.0
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 07:58:13 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134464036sm51867645f8f.10.2026.12.30.07.58.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 07:58:12 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798646293; x=1799251093; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XUc5U0H2iKfSfXt1VYTCIKV5YPWDq616cCfBR78hlgo=;
        b=MGnXz39qwoFkefrk1sSKh3jWKbQpp2R05+UrZEB+SgpfDTZwZh00L4+ZCA4Ec/pP9f
         vwJidbm1pdeABWLztyVtmEMq6XYK5GK9BzKpLTBHIvO/65FIIJUEcAHv9x3+MXwaOaIF
         3dwq9EiJJX1A7rAafswdQSm6oVnxyFOdX8TgmveIZPkdMmcAXr45AUEx22wqAvdMGL+K
         uKIe/hqByraA38wiU4jRR5BG2sJ4vgEmxvea+3+P8dfYG21DlOIQp7FI2wUtv7HRl+5a
         O2BvYAiovPsSrNoCq8oWuPIdl4D4Cj76sLHkTG8XovanvL+e/LLSKhRb6COQU/dFA/+a
         c2og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646293; x=1799251093;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XUc5U0H2iKfSfXt1VYTCIKV5YPWDq616cCfBR78hlgo=;
        b=ySnmoxUlN1MLuqEz3AW0H+zROmtCELCGbagZ+M0E/v5evn3Hy0b9gPgFbCh8KNapxT
         ssZZMoGlsRExAxJ/1cGj2OwsyCDCuz9THE9SFYOJ84pg9/gHlsH47N4MWqtGPrwLAII+
         2MWOHlyytySgY0fi9u4eQ0ZVwPzEVwQe+8uesVTkGaT00hfwtlDguiQrZp82JmezpW1D
         Y8+V81lHIOvVI2ARe2d2AYD3Fo+52Y9Bhh9QWomRv+t0srqH9PPfk97bor9FWh8lURaF
         zL95WINrcGWYBi3Zx5D4bXfbrYslavZzFNFyC4M5ikKvOx6pdMt6fN0Av5dCGDnRR+uD
         wTMw==
X-Forwarded-Encrypted: i=1; AL+hErGxiJauOfmS/cP6WFYsrMtJLxdSgPSqHn9gROR6a9IXPH3KKDbksmHFNbyh2H/VWXcyUzfqNpYoeoQ=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGpZKecjgxpNZzsKwR1nBgPsOV8A+O1S6H8r+187fsGr00WleOK
	pMJU1H57Fj99PJMkIIRjlP/ZXLYY5EQQX6ulz79jAsp3Nw/Ae0wCz3xw
X-Gm-Gg: AZFdTZeWpEo6KfrfNOR7BiBz44m275SEGTWTLvutWBXhJaO+3ARlVQzWVtQO6nAgiMI
	rnRYXi+/2jy99ljhBcKI0K18yRbsyJEkIz3QZYTBv8KgVd9rKMbDy6oThEz2EjcsVpC2TbG3NY4
	1J6S5lb/iCSC5Pk9+s24d54zo9R5NxEd1f+s7giJZYV60Xnot/MyZC6GnGJPDMBmOkdNudmhobq
	f/HzvVO8ykTV5ovLpv4s5ue+BqDP1pEQQrYifu83afeOkGWb9AXOQDk/IbD55Aaj+DwsDe/0tqb
	uIN54gw9i5f6mRBhTlPD0GTfjq8/v5cJL39DdVYhgevnrjQlVxIsGZQJB5uPHrv0YxK/jok/I5z
	uvDFQa4c2me26eD0O4fBbTL8HGDzCIknv6vLsXVKKI+22NYmfBpKzlXef60v6+VRHJZzoBlwnKP
	iqeCMTvctbTUrhHCv0xq/md9ae/x1lLJ6W4hEz6cRt4y69Hd3/p3Br2lhHLwDIVFQfoJwxy0Isl
	aAdF3SJcYNobbDqa12i0lJB9MNwQl9jdoc90Lxvx2APH49yhxF+GUMheIXiE2fxdh2cT+j5Huas
	3ZJV0KaSlLhZJgY0zkxTVcFcO76GYtVWQWqAvO28FKeMY14t4VhRgOkbCxpPpE+qdFsXviylmuF
	JghA8RJ4/VCLqEqgAiJruJ58=
X-Received: by 2002:a5d:5f83:0:b0:4f1:6e31:7f0c with SMTP id ffacd0b85a97d-4f16e318262mr15331918f8f.9.1798646293197;
        Wed, 30 Dec 2026 07:58:13 -0800 (PST)
Message-ID: <a0692707-e261-4035-87dc-210166fbd59a@gmail.com>
Date: Wed, 30 Dec 2026 16:58:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XTF][PATCH v2 7/8] CI: build-test RISC-V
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
 <1798454466.8631fc262581453bbf619ec5b2062170.1a2bc3d56100005ffa@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798454466.8631fc262581453bbf619ec5b2062170.1a2bc3d56100005ffa@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1798646293-4CD515FD-B3E453E1/0/0
X-purgate-type: clean
X-purgate-size: 8390
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/26 11:40 AM, Baptiste Le Duc wrote:
> Build RISC-V in CI so that the RISC-V support keeps compiling.
> 
> Add riscv entries to the matrix, so that RISC-V is built with the same
> toolchains as x86: each LLVM version, each clang version with GNU binutils,
> and the distro gcc-{12..15}-riscv64-linux-gnu. Leave the older GCC versions
> x86 only, as Xen requires at least GCC 12.2 on RISC-V. Each riscv entry
> gives its cross toolchain prefix.

Xen's README lists only "GCC 12.2 or later, GNU Binutils 2.39
or later" for RISC-V and doesn't mention Clang there at all, so Xen's
requirements explain dropping gcc-9..11 but not keeping clang/LLVM
14..22. As XTF is just a guest, Xen's toolchain requirements don't
really apply to it anyway so I think it is fine to have clang/LLVM 
builds here for XTF. For completeness it would be nice then to add 
information about why clang/llvm are in matrix for RISC-V.

> 
> Have each job set ARCH and CROSS_COMPILE in its environment, as Xen's CI
> does with XEN_TARGET_ARCH. Prefix CC= with CROSS_COMPILE, so that a gcc job
> is written the same way whether it cross-compiles or not. Clang needs no
> prefix, as the build system gives it the matching --target=, and links with
> the GNU binutils of CROSS_COMPILE.
> 
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> ---
> Changes in v2:
> - Rebase onto the Ubuntu 24.04/26.04 matrix, and build RISC-V with the
>    newer GCC, clang and LLVM versions it adds.

Nit: alignment, unnessary space before 'newer'? Or it is an issue of my 
e-mail app?

> - Leave --target= to the build system for clang jobs.
> - Use a separate pkg variable for the name of the compiler package.
> - Reword and rewrap the commit message, and explain why the older GCC
>    versions aren't used for RISC-V.

Nit: alignment, unnessary space before 'versions'? Or it is an issue of 
my e-mail app?

> - Drop Hiago's Reviewed-by because of the above changes.
> ---
>   .github/workflows/build.yml | 44 +++++++++++++++++++++++++++++++++++++++-----
>   1 file changed, 39 insertions(+), 5 deletions(-)
> 
> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> index 22003f7..e6983d5 100644
> --- a/.github/workflows/build.yml
> +++ b/.github/workflows/build.yml
> @@ -80,31 +80,65 @@ jobs:
>             - { os: ubuntu-26.04, arch: x86, compiler: llvm-21 }
>             - { os: ubuntu-26.04, arch: x86, compiler: llvm-22 }
>   
> +          # Xen requires at least GCC 12.2 on RISC-V.
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: gcc-12 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: gcc-13 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: gcc-14 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: gcc-15 }
> +
> +          - { os: ubuntu-24.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-14 }
> +          - { os: ubuntu-24.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-16 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-17 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-18 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-19 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-20 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-21 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-22 }
> +          - { os: ubuntu-24.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-14 }
> +          - { os: ubuntu-24.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-16 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-17 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-18 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-19 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-20 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-21 }
> +          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-22 }
> +

Not a request, just an option: with an arch x compiler matrix plus
"include" entries for the default os, the 24.04-only compilers and the
riscv cross prefix (and "exclude" for riscv gcc-9..11), the same 43 jobs
fit in ~20 lines instead of ~54. That would also rework the x86 part
Andrew just made explicit, though, so I'm fine either way.

So something like:

matrix:
   arch: [x86, riscv]
   compiler: [gcc-9, gcc-10, gcc-11, gcc-12, gcc-13, gcc-14, gcc-15,
              clang-14, clang-16, clang-17, clang-18, clang-19, 
clang-20, clang-21, clang-22,
              llvm-14,  llvm-16,  llvm-17,  llvm-18,  llvm-19,  llvm-20, 
  llvm-21,  llvm-22]

   # Xen requires at least GCC 12.2 on RISC-V.
   exclude:
     - { arch: riscv, compiler: gcc-9 }
     - { arch: riscv, compiler: gcc-10 }
     - { arch: riscv, compiler: gcc-11 }

   include:
     # Each compiler is built on the newest Ubuntu which packages it.
     - os: ubuntu-26.04
     - { compiler: gcc-9,    os: ubuntu-24.04 }
     - { compiler: gcc-10,   os: ubuntu-24.04 }
     - { compiler: clang-14, os: ubuntu-24.04 }
     - { compiler: clang-16, os: ubuntu-24.04 }
     - { compiler: llvm-14,  os: ubuntu-24.04 }
     - { compiler: llvm-16,  os: ubuntu-24.04 }

     - { arch: riscv, cross: riscv64-linux-gnu- }

As I mentioned above it is not really request so lets continue with what 
you have. I hope Andrew will find some time to look at what is suggested 
above and give his final decision on that. If it won't any reply on that 
from Andrew I will ask you to add the link to this suggestion in post 
commit message in v3 or if you think it is just bad idea then we could 
just ignore it.

>       runs-on: ${{ matrix.os }}
>       timeout-minutes: 20
>   
> +    env:
> +      ARCH: ${{matrix.arch}}
> +      CROSS_COMPILE: ${{matrix.cross}}
> +
>       steps:
>       - name: Install
>         run: |
>           c=${{matrix.compiler}}
> +        pkg=$c
>           v=${c##llvm-}
>           case $c in
>               # Need all {llvm,clang,lld}-$v packages
> -            llvm-*) EXTRA="clang-${v} lld-${v}" ;;
> +            llvm-*)  EXTRA="clang-${v} lld-${v}" ;;
> +            # Cross gcc-N is packaged as gcc-N-<triple>
> +            gcc-*)   pkg=$c${CROSS_COMPILE:+-${CROSS_COMPILE%-}} ;;
> +            # Clang cross-compiles natively, but links with GNU binutils
> +            clang-*) EXTRA=${CROSS_COMPILE:+binutils-${CROSS_COMPILE%-}} ;;
>           esac
>   
>           sudo apt-get update -q
> -        sudo apt-get install -y build-essential python3 ${{matrix.compiler}} ${EXTRA}
> +        sudo apt-get install -y build-essential python3 $pkg ${EXTRA}
>   
>       - uses: actions/checkout@v7
>   
>       - name: Build
>         run: |
> -        # Select appropriate LLVM= or CC=
>           c=${{matrix.compiler}}

variable 'c' is used in this file twice here and above. Probably, it 
would be better to move it to 'env:':
     env:
       ARCH: ${{matrix.arch}}
       CROSS_COMPILE: ${{matrix.cross}}
       COMPILER: ${{matrix.compiler}}
and then use it everywhere.

I am not going to insist to be part of this patch as this variable 
existed before and requested change is just stylistic so maybe it would 
be better to have a separate patch for that.

> +
> +        # Select appropriate LLVM= or CC=
>           case $c in
>               llvm-*)  COMP="LLVM=${c#llvm}" ;;
> -            *)       COMP="CC=$c" ;;
> +            clang-*) COMP="CC=$c" ;;
> +            *)       COMP="CC=${CROSS_COMPILE}$c" ;;
>           esac
>   
> -        make -j`nproc` ARCH=${{matrix.arch}} $CROSS $COMP
> +        make -j`nproc` "$COMP"
> 

Generally patch looks good to me. If it will be decided to not apply 
suggestion above in v3 then:

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

~ Oleksii

