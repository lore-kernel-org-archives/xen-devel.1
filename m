Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0134A606A6AD
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7L3uqtm
Received: from list by lists.xenproject.org with outflank-mailman.1540954.1718287 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xefEH-0002gs-Gk; Fri, 18 Dec 2026 21:11:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540954.1718287; Fri, 18 Dec 2026 21:11:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xefEH-0002gk-E9; Fri, 18 Dec 2026 21:11:05 +0000
Received: by outflank-mailman (input) for mailman id 1540954;
 Fri, 18 Dec 2026 21:11:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xefEF-0002ge-TR
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 21:11:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xefEF-005b6t-A5
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 22:11:03 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25a167-8faa-0a2a0a5109dd-0a2a4502b016-0
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 22:11:03 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25a165-4900-0a2a45020019-aceafc1faeb0-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 22:11:02 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E854043ED5;
 Fri, 18 Dec 2026 21:11:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A8CC1F000D9;
 Fri, 18 Dec 2026 21:10:58 +0000 (UTC)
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
	s=k20260515; t=1797628260;
	bh=4ajFRB1uqa5t3IU7WCcQeHn6WgtY6xUY9FzDNPoGPwg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=H7L3uqtmCUVb1yKFxXF6RHv3K3qbsyI9WIAElym/ZsljGgiFjhElRYkgv2ufWwDm4
	 3CZeTLR1uWa9moFKOPxCyVGGv5iutW76LwZxsNHM+OlTpi3ByHNNkGxnDzCUvsimEH
	 90qOg4YB9K9F5lmjisGDJv3Mh1FswcA0pSYY/jF+r3Ft71eDMNJYLL10MUu6Z8jKyg
	 i4rc9i/KYreRou3Vtj+PHofLBVSsBqMuatXYszf8PDDTifspiVNMvvBamE2WshzeX/
	 uwSkxT5cg0Z94SW25aK9Jetg7xp5t16oXvEMzbrCtQ3k9d1/5sByP7zf+Y+Ohk88m4
	 B2nyV9xQuxJwA==
Date: Fri, 18 Dec 2026 13:10:58 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hiago De Franco <hfranco@baylibre.com>
cc: xen-devel@lists.xenproject.org, 
    Alistair Francis <alistair.francis@wdc.com>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Connor Davis <connojdavis@gmail.com>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Ronaldo Nunez <rnunez@baylibre.com>
Subject: Re: [PATCH 1/2] xen/riscv: implement SBI TIME extension for guests
In-Reply-To: <20261217-riscv-vsbi-v02-exts-v1-1-ddaedaee14dc@baylibre.com>
Message-ID: <000853d9-d6c3-6057-0210-ebb73d51cf1c@kernel.org>
References: <20261217-riscv-vsbi-v02-exts-v1-0-ddaedaee14dc@baylibre.com> <20261217-riscv-vsbi-v02-exts-v1-1-ddaedaee14dc@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797628263-F0D806C6-C341427B/0/0
X-purgate-type: clean
X-purgate-size: 2502
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026, Hiago De Franco wrote:
> Xen reports SBI v0.2 but does not implement the TIME extension, so
> SBI_EXT_BASE_PROBE_EXT reports TIME as unavailable and Linux falls back
> to the legacy SBI v0.1 SET_TIMER call.
> 
> The fallback is deprecated and only available when the guest is built
> with CONFIG_RISCV_SBI_V01, so a guest built without it never arms the
> timer.
> 
> Implement the TIME extension and handle SET_TIMER() by programming the
> vCPU virtual timer through vtimer_set_timer(). With the extension
> registered, SBI_EXT_BASE_PROBE_EXT reports TIME as available and Linux
> selects the v0.2 path.
> 
> Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Assisted-by: DeepSeek:v4.1-flash

Should be removed


> Signed-off-by: Hiago De Franco <hfranco@baylibre.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  xen/arch/riscv/vsbi/Makefile         |  1 +
>  xen/arch/riscv/vsbi/time-extension.c | 24 ++++++++++++++++++++++++
>  2 files changed, 25 insertions(+)
> 
> diff --git a/xen/arch/riscv/vsbi/Makefile b/xen/arch/riscv/vsbi/Makefile
> index 8ce470f787c5b04f985dfb76d076025b49ddef19..31ff8e86d1a20500b9321c826c1e48c0f84cde84 100644
> --- a/xen/arch/riscv/vsbi/Makefile
> +++ b/xen/arch/riscv/vsbi/Makefile
> @@ -1,3 +1,4 @@
>  obj-y += base-extension.o
>  obj-y += core.o
>  obj-y += legacy-extension.o
> +obj-y += time-extension.o
> diff --git a/xen/arch/riscv/vsbi/time-extension.c b/xen/arch/riscv/vsbi/time-extension.c
> new file mode 100644
> index 0000000000000000000000000000000000000000..76855d068235af60e0d72874425ff80b807d32c5
> --- /dev/null
> +++ b/xen/arch/riscv/vsbi/time-extension.c
> @@ -0,0 +1,24 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +
> +#include <xen/sched.h>
> +
> +#include <asm/current.h>
> +#include <asm/processor.h>
> +#include <asm/sbi.h>
> +#include <asm/vsbi.h>
> +#include <asm/vtimer.h>
> +
> +static int vsbi_time_ecall_handler(unsigned long eid, unsigned long fid,
> +                                   struct cpu_user_regs *regs)
> +{
> +    ASSERT(eid == SBI_EXT_TIME);
> +
> +    if ( fid != SBI_EXT_TIME_SET_TIMER )
> +        return SBI_ERR_NOT_SUPPORTED;
> +
> +    vtimer_set_timer(&current->arch.vtimer, regs->a0);
> +
> +    return SBI_SUCCESS;
> +}
> +
> +VSBI_EXT(time, SBI_EXT_TIME, SBI_EXT_TIME, vsbi_time_ecall_handler)
> 
> -- 
> 2.53.0
> 

