Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318E4606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnOmZBPd
Received: from list by lists.xenproject.org with outflank-mailman.1520569.1708278 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbSFw-0007GP-PS; Thu, 10 Dec 2026 00:43:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520569.1708278; Thu, 10 Dec 2026 00:43:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbSFw-0007GI-LT; Thu, 10 Dec 2026 00:43:32 +0000
Received: by outflank-mailman (input) for mailman id 1520569;
 Thu, 10 Dec 2026 00:43:31 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbSFv-0007G7-GZ
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 00:43:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbSFu-003t9j-Ti
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 01:43:30 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b19f5aa-bab6-0a2a0a5309dd-0a2a4507c9be-20
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 01:43:30 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b19f5b1-b4ea-0a2a45070019-ac6904feacb6-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 01:43:30 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 251E46119D;
 Thu, 10 Dec 2026 00:43:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A62471F0092B;
 Thu, 10 Dec 2026 00:43:27 +0000 (UTC)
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
	s=k20260515; t=1796863408;
	bh=DFym9hsH+JAIkxJTMWD+Zz+vLNyImPHiCTBnobHXcbg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=gnOmZBPd8M8TagL/A26qEncFsrZHVcCEHZYgv3mvlNZSgrTvFmgOqb9xuhdwnPtQK
	 9SOnMhdEWJUTZjxEe9aIZ7SdWxEFLP3ydFbFFFGEBSsCtbv0oaeO8WmTHNpwzDg/uM
	 UXkedvvZkkiyzZ7bTTW51fsqYPAMU81x8Zbqy7gxlrFRWvFmbD171nlF/4gsg2kFcJ
	 ofLNWeQJ9FK7CmMFqrZecuEERJVf3if8YlfqmNTrUvSmkH+H3+r0zK4dFZuTZqo8RF
	 vShG4W9HcG6dSfJsDZxUzTI2x4+g4Y7eQrCnkv6CellN5Hlbvs6yHdkoU4SSnQja9i
	 4+IuBYcUqqnaw==
Date: Wed, 9 Dec 2026 16:43:26 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH 3/3] MAINTAINERS: add myself as reviewer for Arm system
 suspend
In-Reply-To: <a97bd99556695bda273f6b8d6d1ab516d896dd2e.1796719824.git.mykola_kvach@epam.com>
Message-ID: <6c6fcb03-0337-e921-cd9a-4804cc527fba@kernel.org>
References: <cover.1796719824.git.mykola_kvach@epam.com> <a97bd99556695bda273f6b8d6d1ab516d896dd2e.1796719824.git.mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1796863410-360C5AE4-E077C0D2/10/73395122804
X-purgate-type: spam
X-purgate-size: 1335
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026, Mykola Kvach wrote:
> Add an ARM SYSTEM SUSPEND entry listing myself as a designated reviewer
> for the Arm suspend files and Arm suspend/resume symbols across GIC,
> ITS, PSCI, resume context, IOMMU, and UART drivers.
> 
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
>  MAINTAINERS | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 774a1a87b5..2c04e27b18 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -291,6 +291,16 @@ M:	Rahul Singh <rahul.singh@arm.com>
>  S:	Supported
>  F:	xen/drivers/passthrough/arm/smmu-v3.c
>  
> +ARM SYSTEM SUSPEND
> +R:	Mykola Kvach <mykola_kvach@epam.com>
> +F:	xen/arch/arm/include/asm/suspend.h
> +F:	xen/arch/arm/suspend.c
> +K:	(host|psci)_system_suspend|HAS_HWDOM_SYSTEM_SUSPEND
> +K:	\b(prepare_resume_ctx|hyp_resume|mmu_resumed)\b
> +K:	\b(resume_cpu_context|RESUME_CTX_\w+)\b
> +K:	\b(gic(v[23](_its)?)?|arm_smmu|ipmmu|scif_uart)_(suspend|resume)
> +K:	\b_?ns16550(_delayed)?_(suspend|resume)\b


I don't mind but this is a bit overengineered :-)
In any case:

Acked-by: Stefano Stabellini <sstabellini@kernel.org>



>  Change Log
>  M:	Oleksii Kurochko <oleksii.kurochko@gmail.com>
>  R:	Community Manager <community.manager@xenproject.org>
> -- 
> 2.53.0
> 

