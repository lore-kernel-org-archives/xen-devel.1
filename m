Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE7B606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnZFi9rP
Received: from list by lists.xenproject.org with outflank-mailman.1535605.1716347 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdzSp-0002pd-4J; Thu, 17 Dec 2026 00:35:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535605.1716347; Thu, 17 Dec 2026 00:35:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdzSp-0002pW-1A; Thu, 17 Dec 2026 00:35:19 +0000
Received: by outflank-mailman (input) for mailman id 1535605;
 Thu, 17 Dec 2026 00:35:18 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdzSo-0002pQ-Dw
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 00:35:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdzSn-006xm6-R7
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 01:35:17 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b232e3b-bab6-0a2a0a5309dd-0a2a450cda04-10
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 01:35:17 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b232e44-f479-0a2a450c0019-ac6904fe8f5c-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 01:35:17 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1FBAE60A78;
 Thu, 17 Dec 2026 00:35:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9E0F1F00936;
 Thu, 17 Dec 2026 00:35:13 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467715;
	bh=tzZpvL2EvCLW0IKQGvxjnIobBe6e31WIQcu3kW/Fsbw=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=YnZFi9rPks4SLqc0+Qb3EH3V72Ft13BbsUIn7coBiD4T/8hwFaBZQ1H55UQcDrB0B
	 lgYcmLM2WThhKYheG6/OBr+lCE2qmah449BxsiuKHSX/jzN8t+W6spFVm7oCZsmR26
	 Ldm34B/nQBYizKYGiA5YM4ZsHJG6W4Fo1VCcjpZKk1xZlwPHr+Da5nSQlvhf/TRXK4
	 PuF5Zj8BS19Cz8SGR3tVAZUpgNAXmIbTF/P1UybEW94FfIu8/YmuKlico0HeeRDGAq
	 1V0vaTnNHA4w7ujhrNM4t6ZRmduLfaKgkDoVm/3OxdLqsUWXXdIlAS0+fcPjtoOwIb
	 0nC0nbg1+ov5w==
Date: Wed, 16 Dec 2026 16:35:12 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Andrew Cooper <andrew.cooper3@citrix.com>
cc: Xen-devel <xen-devel@lists.xenproject.org>, 
    Jan Beulich <jan@xenproject.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Teddy Astie <teddy.astie@vates.tech>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Timothy Pearson <tpearson@raptorengineering.com>, 
    Ross Lagerwall <ross.lagerwall@citrix.com>
Subject: Re: [PATCH v2] xen/link: Merge .data.read_mostly section into
 .data
In-Reply-To: <20261216184931.1827463-1-andrew.cooper3@citrix.com>
Message-ID: <68d5ea38-588c-b942-6598-392209f94bfd@kernel.org>
References: <20261216184931.1827463-1-andrew.cooper3@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-2002041362-1797467715=:2370451"
X-purgate-ID: tlsNG-d25034/1797467717-50321A5B-73685635/0/0
X-purgate-type: clean
X-purgate-size: 4873
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-2002041362-1797467715=:2370451
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Wed, 16 Dec 2026, Andrew Cooper wrote:
> The Microsoft UEFI Signing Requirements require all sections to be aligned per
> the SectionAlignment attribute.
> 
> Xen.efi on x86 currently selects SectionAlignment=2M but does not honour this
> for the .data.read_mostly section.  There's no good reason to have it separate
> from .data, so merge it to avoid needing to pad to 2M.  Follow suit in the
> other architectures.
> 
> Use an explicit ALIGN(SMP_CACHE_BYTES) in all architectures, as that's the
> minimum separation required to make .data.read_mostly function as intended.
> Some architectures do not have any objects in .data.page_aligned, so do not
> gain minimum separation as a side effect.
> 
> No functional change.
> 
> Link: https://techcommunity.microsoft.com/blog/hardware-dev-center/updated-microsoft-uefi-signing-requirements/1062916
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>

With this, .data is now 2M aligned in xen.efi, but .buildid, .bss and
.reloc still aren't. Are those being handled separately?

Anyway:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>



> ---
> CC: Jan Beulich <jan@xenproject.org>
> CC: Roger Pau Monné <roger@xenproject.org>
> CC: Teddy Astie <teddy.astie@vates.tech>
> CC: Stefano Stabellini <sstabellini@kernel.org>
> CC: Julien Grall <julien@xen.org>
> CC: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
> CC: Bertrand Marquis <bertrand.marquis@arm.com>
> CC: Michal Orzel <michal.orzel@amd.com>
> CC: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> CC: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> CC: Timothy Pearson <tpearson@raptorengineering.com>
> CC: Ross Lagerwall <ross.lagerwall@citrix.com>
> 
> v2:
>  * Rewrite everything.
> ---
>  xen/arch/arm/xen.lds.S   | 8 ++++----
>  xen/arch/ppc/xen.lds.S   | 8 ++++----
>  xen/arch/riscv/xen.lds.S | 8 ++++----
>  xen/arch/x86/xen.lds.S   | 6 +++---
>  4 files changed, 15 insertions(+), 15 deletions(-)
> 
> diff --git a/xen/arch/arm/xen.lds.S b/xen/arch/arm/xen.lds.S
> index 9e92f51428f4..41613b16e0dd 100644
> --- a/xen/arch/arm/xen.lds.S
> +++ b/xen/arch/arm/xen.lds.S
> @@ -86,12 +86,12 @@ SECTIONS
>        __ro_after_init_end = .;
>    } : text
>  
> -  .data.read_mostly : {
> -       *(.data.read_mostly)
> -  } :text
> -
>    . = ALIGN(SMP_CACHE_BYTES);
>    .data : {                    /* Data */
> +       *(.data.read_mostly)
> +
> +       . = ALIGN(SMP_CACHE_BYTES);
> +
>         *(.data.page_aligned)
>  
>         HYPFS_PARAM
> diff --git a/xen/arch/ppc/xen.lds.S b/xen/arch/ppc/xen.lds.S
> index 57750515076d..424ac6493568 100644
> --- a/xen/arch/ppc/xen.lds.S
> +++ b/xen/arch/ppc/xen.lds.S
> @@ -77,12 +77,12 @@ SECTIONS
>          __ro_after_init_end = .;
>      } :text
>  
> -    DECL_SECTION(.data.read_mostly) {
> -        *(.data.read_mostly)
> -    } :text
> -
>      . = ALIGN(PAGE_SIZE);
>      DECL_SECTION(.data) {                    /* Data */
> +        *(.data.read_mostly)
> +
> +        . = ALIGN(SMP_CACHE_BYTES);
> +
>          *(.data.page_aligned)
>  
>          HYPFS_PARAM
> diff --git a/xen/arch/riscv/xen.lds.S b/xen/arch/riscv/xen.lds.S
> index bb5702394c7f..a061b2ee8fbc 100644
> --- a/xen/arch/riscv/xen.lds.S
> +++ b/xen/arch/riscv/xen.lds.S
> @@ -84,12 +84,12 @@ SECTIONS
>          __ro_after_init_end = .;
>      } : text
>  
> -    .data.read_mostly : {
> -        *(.data.read_mostly)
> -    } :text
> -
>      . = ALIGN(PAGE_SIZE);
>      .data : {                    /* Data */
> +        *(.data.read_mostly)
> +
> +        . = ALIGN(SMP_CACHE_BYTES);
> +
>          *(.data.page_aligned)
>  
>          HYPFS_PARAM
> diff --git a/xen/arch/x86/xen.lds.S b/xen/arch/x86/xen.lds.S
> index c19ccb3eeae4..038a08f0774d 100644
> --- a/xen/arch/x86/xen.lds.S
> +++ b/xen/arch/x86/xen.lds.S
> @@ -310,12 +310,12 @@ SECTIONS
>  
>    __2M_rwdata_start = .;       /* Start of 2M superpages, mapped RW. */
>    . = ALIGN(SMP_CACHE_BYTES);
> -  DECL_SECTION(.data.read_mostly) {
> +  DECL_SECTION(.data) {
>         *(.data.read_mostly)
>         HYPFS_PARAM
> -  } PHDR(text)
>  
> -  DECL_SECTION(.data) {
> +       . = ALIGN(SMP_CACHE_BYTES);
> +
>         *(.data.page_aligned)
>         *(.data .data.*)
>    } PHDR(text)
> 
> base-commit: eddb12dab726f027e32800f5774b6cfd81767073
> prerequisite-patch-id: 70e391f6c7092b0d6459d42ef265b8f20066e25f
> prerequisite-patch-id: 53e0986bc74bdbbc1202ce5f8d11f5e94e001a13
> -- 
> 2.39.5
> 
--8323329-2002041362-1797467715=:2370451--

