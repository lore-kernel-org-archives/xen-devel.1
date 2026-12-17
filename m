Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA00F606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjiP18T3
Received: from list by lists.xenproject.org with outflank-mailman.1535599.1716339 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdzRZ-0002Ls-R1; Thu, 17 Dec 2026 00:34:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535599.1716339; Thu, 17 Dec 2026 00:34:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdzRZ-0002Ll-NY; Thu, 17 Dec 2026 00:34:01 +0000
Received: by outflank-mailman (input) for mailman id 1535599;
 Thu, 17 Dec 2026 00:34:00 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdzRY-0002Lc-B9
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 00:34:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdzRX-006dP4-KC
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 01:33:59 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b232dc1-8faa-0a2a0a5109dd-0a2a450acc06-14
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 01:33:59 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b232df6-f2d2-0a2a450a0019-ac6904fe841e-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 01:33:59 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C720B60A78;
 Thu, 17 Dec 2026 00:33:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F8381F00936;
 Thu, 17 Dec 2026 00:33:55 +0000 (UTC)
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
	s=k20260515; t=1797467637;
	bh=/SWNcnjqw+EUjXkjhOMy/ArJJsG7Ay6hbFpXb+gHcKk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=mjiP18T3cI9A1C4dxaVrWOSXFWniZ4EgHD96eVda4nUns2XdJHp9ST73e854d0CYV
	 aXSk2fez3w3fJ8+5hjf2imsSslENUHWw3SroaU8AYkI02mkkQ2yQTSSHNpSKMCKrqN
	 zX0qraSP/lBJOlWyLLVmTYrd8RGWkQeAj/y736pb4t4dfkhVyBNHpdm4m9LZsul+JW
	 UtDYy59gnd2X8M1CArN77h6QBJldr2SeEME4aRPTei6kxUu3XdsTiSYsJARWoh1pUk
	 qnQPDJWhQFvf+SKl1lb8ncORDFq2JVer91UpFwZdph0Tz6J3noUBpREFYYp2gr5rm6
	 z1r5oTJrXI0FQ==
Date: Wed, 16 Dec 2026 16:33:54 -0800 (PST)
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
    Timothy Pearson <tpearson@raptorengineering.com>
Subject: Re: [PATCH v2] xen/link: Move SCHEDULER_ARRAY into
 .data.ro_after_init
In-Reply-To: <20261216183358.1823129-1-andrew.cooper3@citrix.com>
Message-ID: <dff7bd70-bf29-f49f-be87-4509b362883a@kernel.org>
References: <20261216183358.1823129-1-andrew.cooper3@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1280132369-1797467637=:2370451"
X-purgate-ID: tlsNG-4011c0/1797467639-50ECACFC-C3A6B607/0/0
X-purgate-type: clean
X-purgate-size: 3822
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1280132369-1797467637=:2370451
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Wed, 16 Dec 2026, Andrew Cooper wrote:
> These pointers are only written by scheduler_init(), and read therafter.

thereafter typo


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
> 
> v2:
>  * Move into ro_after_init rather than rodata
> ---
>  xen/arch/arm/xen.lds.S   | 2 +-
>  xen/arch/ppc/xen.lds.S   | 2 +-
>  xen/arch/riscv/xen.lds.S | 2 +-
>  xen/arch/x86/xen.lds.S   | 3 +--
>  4 files changed, 4 insertions(+), 5 deletions(-)
> 
> diff --git a/xen/arch/arm/xen.lds.S b/xen/arch/arm/xen.lds.S
> index 1fc2ea21cdd0..9e92f51428f4 100644
> --- a/xen/arch/arm/xen.lds.S
> +++ b/xen/arch/arm/xen.lds.S
> @@ -81,6 +81,7 @@ SECTIONS
>    .data.ro_after_init : {
>        __ro_after_init_start = .;
>        *(.data.ro_after_init)
> +      SCHEDULER_ARRAY
>        . = ALIGN(PAGE_SIZE);
>        __ro_after_init_end = .;
>    } : text
> @@ -93,7 +94,6 @@ SECTIONS
>    .data : {                    /* Data */
>         *(.data.page_aligned)
>  
> -       SCHEDULER_ARRAY
>         HYPFS_PARAM
>  
>         *(.data .data.*)
> diff --git a/xen/arch/ppc/xen.lds.S b/xen/arch/ppc/xen.lds.S
> index 193ec2b3736e..57750515076d 100644
> --- a/xen/arch/ppc/xen.lds.S
> +++ b/xen/arch/ppc/xen.lds.S
> @@ -72,6 +72,7 @@ SECTIONS
>      DECL_SECTION(.data.ro_after_init) {
>          __ro_after_init_start = .;
>          *(.data.ro_after_init)
> +        SCHEDULER_ARRAY
>          . = ALIGN(PAGE_SIZE);
>          __ro_after_init_end = .;
>      } :text
> @@ -84,7 +85,6 @@ SECTIONS
>      DECL_SECTION(.data) {                    /* Data */
>          *(.data.page_aligned)
>  
> -        SCHEDULER_ARRAY
>          HYPFS_PARAM
>  
>          *(.data .data.*)
> diff --git a/xen/arch/riscv/xen.lds.S b/xen/arch/riscv/xen.lds.S
> index a2352d126b0c..bb5702394c7f 100644
> --- a/xen/arch/riscv/xen.lds.S
> +++ b/xen/arch/riscv/xen.lds.S
> @@ -78,6 +78,7 @@ SECTIONS
>          *(.data.ro_after_init)
>  
>          EX_TABLE
> +        SCHEDULER_ARRAY
>  
>          . = ALIGN(PAGE_SIZE);
>          __ro_after_init_end = .;
> @@ -91,7 +92,6 @@ SECTIONS
>      .data : {                    /* Data */
>          *(.data.page_aligned)
>  
> -        SCHEDULER_ARRAY
>          HYPFS_PARAM
>  
>          *(.sdata .sdata.*)
> diff --git a/xen/arch/x86/xen.lds.S b/xen/arch/x86/xen.lds.S
> index e25863f3312b..c19ccb3eeae4 100644
> --- a/xen/arch/x86/xen.lds.S
> +++ b/xen/arch/x86/xen.lds.S
> @@ -117,6 +117,7 @@ SECTIONS
>         *(.data.ro_after_init)
>  
>         EX_TABLE
> +       SCHEDULER_ARRAY
>  
>         . = ALIGN(PAGE_SIZE);
>         __ro_after_init_end = .;
> @@ -311,8 +312,6 @@ SECTIONS
>    . = ALIGN(SMP_CACHE_BYTES);
>    DECL_SECTION(.data.read_mostly) {
>         *(.data.read_mostly)
> -
> -       SCHEDULER_ARRAY
>         HYPFS_PARAM
>    } PHDR(text)
>  
> -- 
> 2.39.5
> 
--8323329-1280132369-1797467637=:2370451--

