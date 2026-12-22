Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C93606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9NcF7uh
Received: from list by lists.xenproject.org with outflank-mailman.1544697.1719877 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfp7t-0002Zi-Dm; Tue, 22 Dec 2026 01:57:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544697.1719877; Tue, 22 Dec 2026 01:57:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfp7t-0002Zb-Az; Tue, 22 Dec 2026 01:57:17 +0000
Received: by outflank-mailman (input) for mailman id 1544697;
 Tue, 22 Dec 2026 01:57:15 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xfp7r-0002ZV-U4
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 01:57:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfp7q-00EYtd-UJ
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 02:57:14 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29d8f4-2eae-0a2a0a5409dd-0a2a4505c8f4-6
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 02:57:14 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29d8f9-4cb1-0a2a45050019-ac6904fec0f0-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 02:57:14 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3C7F360CEC;
 Tue, 22 Dec 2026 01:57:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 143CC1F000DB;
 Tue, 22 Dec 2026 01:57:10 +0000 (UTC)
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
	s=k20260515; t=1797904632;
	bh=K8adC5BxlDYOemL8h1f2OcVzavh3DQjRT9XqWz4edU8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=c9NcF7uhXjOySNJ1Ks5VhkK+8jvuy95X8yYit1PX/e12WnOJ1OpdYbE0VOct0YAMS
	 tpH1j36UGnn3wDwItXGHATWRh5h0QQZ3QAn2dpdlfAGkUkQozKtMSCRDb8vqTQxYh+
	 zXLtorOhYOOUjq2pfjV5WShLNlIsnLoCLZGxHiRFE8gOwNTLgE86tTCnKHGzH6/ouD
	 7xuq47hFqC7Vw0ZMEKQvLeSgp6MEWkpyUGOEjufrmqGyICpnUrWx5klqbkz7r5rTaK
	 DAB1SEg808clm3RdW8fqSH9dNyXbEsy9CXl2ycQN4wUf4lf30zqq3TiATmjEtl2adL
	 TYU0ractyMF4w==
Date: Mon, 21 Dec 2026 17:57:10 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
cc: Xen-devel <xen-devel@lists.xenproject.org>, 
    Alistair Francis <alistair.francis@wdc.com>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Connor Davis <connojdavis@gmail.com>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    "Orzel, Michal" <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH] xen/riscv: use the SBI SRST extension to power off in
 machine_halt()
In-Reply-To: <MA0PR01MB9217C5C2D22325A14A11B077FD592@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Message-ID: <e872cf89-a593-2bfd-fe76-4ef1959f70eb@kernel.org>
References: <MA0PR01MB9217C5C2D22325A14A11B077FD592@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1797904634-71AAF2A1-BB48D14E/0/0
X-purgate-type: clean
X-purgate-size: 3092
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Anandu Padinhare wrote:
> machine_halt() only uses the legacy SBI v0.1 SHUTDOWN call, which the
> SBI specification deprecates in favour of the System Reset (SRST)
> extension. Commit 5cf9c567c40d ("xen/riscv: use the SBI SRST extension
> to reboot in machine_restart()") already moved machine_restart() to
> SRST.
> 
> Request the shutdown through SRST first, and keep the legacy call as a
> fallback for when SRST isn't available or the call returns. Firmware
> that implements SRST but not the legacy extension (e.g. RustSBI) now
> powers off instead of hanging. If the SRST shutdown fails, an error is
> printed before the fallback. Without SRST, only the legacy call is
> made, as before. This also applies when machine_restart() falls back
> to machine_halt() after a failed reboot.
> 
> As Arm and x86 do, call console_start_sync() before the SBI calls, so
> that pending console output is flushed. panic() and machine_restart()
> already do this before calling machine_halt(), but start_xen() doesn't.
> 
> Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
> Tested in QEMU (virt, OpenSBI v1.8, debug and release builds), also
> with OpenSBI built without the legacy extension. With SRST, halt powers
> off through SRST and the legacy call isn't reached. Without the legacy
> extension, the old code hangs and this powers off. When the SRST
> shutdown isn't supported, the error is printed and the legacy call is
> still made. Without SRST, behaviour is unchanged. Not tested on
> hardware.
> 
> I left the TODO in machine_halt() as is. It is now only reached when
> neither SBI call powered the system off. Should it stay, or be dropped?
> 
>  xen/arch/riscv/include/asm/sbi.h | 1 +
>  xen/arch/riscv/shutdown.c        | 7 +++++++
>  2 files changed, 8 insertions(+)
> 
> diff --git a/xen/arch/riscv/include/asm/sbi.h b/xen/arch/riscv/include/asm/sbi.h
> index 5b56c6b072..7499019891 100644
> --- a/xen/arch/riscv/include/asm/sbi.h
> +++ b/xen/arch/riscv/include/asm/sbi.h
> @@ -54,6 +54,7 @@
>  #define SBI_EXT_SRST_RESET              0x0
>  
>  /* SBI SRST reset types */
> +#define SBI_SRST_RESET_TYPE_SHUTDOWN    0x0
>  #define SBI_SRST_RESET_TYPE_COLD_REBOOT 0x1
>  
>  /* SBI SRST reset reasons */
> diff --git a/xen/arch/riscv/shutdown.c b/xen/arch/riscv/shutdown.c
> index 7047a0df3e..ee04dea037 100644
> --- a/xen/arch/riscv/shutdown.c
> +++ b/xen/arch/riscv/shutdown.c
> @@ -7,6 +7,13 @@
>  
>  void machine_halt(void)
>  {
> +    /* Flush pending console output and make later printk() synchronous. */
> +    console_start_sync();
> +
> +    sbi_system_reset(SBI_SRST_RESET_TYPE_SHUTDOWN,
> +                     SBI_SRST_RESET_REASON_NONE);
> +
> +    /* Fall back to the legacy call if SRST isn't supported or failed. */
>      sbi_shutdown();
>  
>      /* TODO: Cope with sbi_shutdown() not being implemented. */
> 
> base-commit: 4d908c5ec815a81eb4c98108ec3eb5492fa62671
> -- 
> 2.53.0
> 

