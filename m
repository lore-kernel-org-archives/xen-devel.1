Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD81606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eE+mzVhZ
Received: from list by lists.xenproject.org with outflank-mailman.1535611.1716357 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdzTM-0003Gg-C6; Thu, 17 Dec 2026 00:35:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535611.1716357; Thu, 17 Dec 2026 00:35:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdzTM-0003GZ-8r; Thu, 17 Dec 2026 00:35:52 +0000
Received: by outflank-mailman (input) for mailman id 1535611;
 Thu, 17 Dec 2026 00:35:51 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdzTL-0003FK-Ch
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 00:35:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdzTK-006xsr-Bk
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 01:35:50 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b232e39-8faa-0a2a0a5109dd-0a2a45088d02-16
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 01:35:50 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b232e64-f659-0a2a45080019-aceafc1fa78c-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 01:35:50 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EACF244299;
 Thu, 17 Dec 2026 00:35:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC481F00936;
 Thu, 17 Dec 2026 00:35:45 +0000 (UTC)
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
	s=k20260515; t=1797467747;
	bh=4qdc6cW/uXpmJMLlwcxUW5C0tyhNx4F6v96OS6LqP/A=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=eE+mzVhZQMoUtERQIkXcJPR3n5+Ja/zYmNPVPgc1cJ86ZkDE50qq2QvUOb+YLO5T1
	 HRj2NBcexNAL/bmPsTb0/q9RkeaWrNeijT5+4JxxpzGiakuZmjMYUoPv4jYF0cbP7k
	 rjwuRVMAraPUlIzRvjrPzem9zvvHevXn8GIGq8SRQRcdxKlYVA322dqdL7cswcIhZD
	 u5DndLeJrdsCOFM6E/d/WXjR9eAlLA27U+Dc5GIxxMXXQKRTt3UvPwAh8rg5oEIC66
	 crMbcOjI/+nxfYG34Z+6+C/LM+N0bB6d7wmUEUMd2e5UqF4Z5mkT0YU5fXP+2LOqx3
	 jjDLXjAZ/N5Vw==
Date: Wed, 16 Dec 2026 16:35:44 -0800 (PST)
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
Subject: Re: [PATCH v2] xen/link: Move HYPFS_PARAM into .data.read_mostly
In-Reply-To: <20261216185519.1828868-1-andrew.cooper3@citrix.com>
Message-ID: <719d0437-af15-a117-ea8c-4f421808847d@kernel.org>
References: <20261216185519.1828868-1-andrew.cooper3@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1493223850-1797467747=:2370451"
X-purgate-ID: tlsNG-c1860d/1797467750-CF75B87B-2EA25170/0/0
X-purgate-type: clean
X-purgate-size: 3433
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1493223850-1797467747=:2370451
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Wed, 16 Dec 2026, Andrew Cooper wrote:
> When introduced, HYPFS_PARAM was inserted direct into .data.read_mostly on
> x86, but into .data on ARM.  ARM was then copied for RISC-V and PPC.

inserted directly typo


> For ARM, RISC-V and PPC, move it back to live with the other read_mostly data.
> 
> No functional change.
> 
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>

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
>  * New, split out of other changes.
> ---
>  xen/arch/arm/xen.lds.S   | 4 +---
>  xen/arch/ppc/xen.lds.S   | 4 +---
>  xen/arch/riscv/xen.lds.S | 4 +---
>  3 files changed, 3 insertions(+), 9 deletions(-)
> 
> diff --git a/xen/arch/arm/xen.lds.S b/xen/arch/arm/xen.lds.S
> index 41613b16e0dd..f0d0ff1b3fbe 100644
> --- a/xen/arch/arm/xen.lds.S
> +++ b/xen/arch/arm/xen.lds.S
> @@ -89,13 +89,11 @@ SECTIONS
>    . = ALIGN(SMP_CACHE_BYTES);
>    .data : {                    /* Data */
>         *(.data.read_mostly)
> +       HYPFS_PARAM
>  
>         . = ALIGN(SMP_CACHE_BYTES);
>  
>         *(.data.page_aligned)
> -
> -       HYPFS_PARAM
> -
>         *(.data .data.*)
>    } :text
>  
> diff --git a/xen/arch/ppc/xen.lds.S b/xen/arch/ppc/xen.lds.S
> index 424ac6493568..69496f099e04 100644
> --- a/xen/arch/ppc/xen.lds.S
> +++ b/xen/arch/ppc/xen.lds.S
> @@ -80,13 +80,11 @@ SECTIONS
>      . = ALIGN(PAGE_SIZE);
>      DECL_SECTION(.data) {                    /* Data */
>          *(.data.read_mostly)
> +        HYPFS_PARAM
>  
>          . = ALIGN(SMP_CACHE_BYTES);
>  
>          *(.data.page_aligned)
> -
> -        HYPFS_PARAM
> -
>          *(.data .data.*)
>      } :text
>  
> diff --git a/xen/arch/riscv/xen.lds.S b/xen/arch/riscv/xen.lds.S
> index a061b2ee8fbc..0731c402929d 100644
> --- a/xen/arch/riscv/xen.lds.S
> +++ b/xen/arch/riscv/xen.lds.S
> @@ -87,13 +87,11 @@ SECTIONS
>      . = ALIGN(PAGE_SIZE);
>      .data : {                    /* Data */
>          *(.data.read_mostly)
> +        HYPFS_PARAM
>  
>          . = ALIGN(SMP_CACHE_BYTES);
>  
>          *(.data.page_aligned)
> -
> -        HYPFS_PARAM
> -
>          *(.sdata .sdata.*)
>          *(.data .data.*)
>      } :text
> 
> base-commit: eddb12dab726f027e32800f5774b6cfd81767073
> prerequisite-patch-id: 70e391f6c7092b0d6459d42ef265b8f20066e25f
> prerequisite-patch-id: 53e0986bc74bdbbc1202ce5f8d11f5e94e001a13
> prerequisite-patch-id: 80d13386180913d41e03f07c3b8eaf3f6395d44c
> -- 
> 2.39.5
> 
--8323329-1493223850-1797467747=:2370451--

