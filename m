Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166AF606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=cvr7R6pO
Received: from list by lists.xenproject.org with outflank-mailman.1523180.1710101 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqbz-0002rt-05; Fri, 11 Dec 2026 02:43:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523180.1710101; Fri, 11 Dec 2026 02:43:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqby-0002rl-Th; Fri, 11 Dec 2026 02:43:54 +0000
Received: by outflank-mailman (input) for mailman id 1523180;
 Fri, 11 Dec 2026 02:43:54 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xbqby-0002rf-Gk
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 02:43:54 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xbqby-00000007X5z-0sRT;
 Fri, 11 Dec 2026 02:43:54 +0000
Received: from [158.140.56.121] (helo=[10.30.129.112])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xbqby-0000000BXIJ-0BDb;
 Fri, 11 Dec 2026 02:43:54 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=xen.org;
	s=20200302mail; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID;
	bh=sJueOD8xgVlVjVx0H6e49OcAFfUifa9fmkS2vbJmFrE=; b=cvr7R6pOCA2emSKQzNnwMHfi+Y
	Rye3TnqC5LheQpPwWZOSjKCwOsdQg6q59AUiJgr//YsX11NzZDrPK+r6BLPBwf54ia1AcL5HiZInG
	/nrnklyhTHH4ixCxV8X4XkmFYM7jNBrx55O98j1JK+i8Qphh94lxV7vDak7LX3JZZ4A4=;
Message-ID: <532e0f2e-b3d6-4525-b08f-bb8e144c9f95@xen.org>
Date: Thu, 10 Dec 2026 18:43:51 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/arm: vITS: process queued commands when enabling the
 ITS
To: Mykola Kvach <Mykola_Kvach@epam.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261210191952.382937-1-mykola_kvach@epam.com>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <20261210191952.382937-1-mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On 10/12/2026 11:20, Mykola Kvach wrote:
> Software may program CWRITER while the ITS is disabled. Under Arm IHI
> 0069H.b section 12.19.4, setting GITS_CTLR.Enabled to 1 means "the
> command queue is processed". Previously, two issues broke this flow:
> 
> - GITS_CTLR reads only set Quiescent when CWRITER == CREADR. With queued
>    commands in a disabled ITS, Quiescent stayed 0 indefinitely, even
>    though section 12.19.4 requires Quiescent == 1 before changing Enabled
>    from 0 to 1.

Reading the specification, it is not clear to me that the ITS should be 
considered quiescent when there are still commands in flight. Also, 
looking at the vGIC in Linux they don't seem to check for enable.

Can you provide some details on how you discovered the problem you are 
trying to fix?
> Sections 12.19.1/12.19.2 also make GITS_BASER<n> and
>    GITS_CBASER writes UNPREDICTABLE while Quiescent == 0, which breaks
>    re-provisioning the ITS, for example on resume.
> - Enabling the ITS did not drain already-queued commands, leaving CREADR
>    unchanged until a further CWRITER write.
> 
> Report Quiescent when vcmd_lock is free and the ITS is disabled (no
> command processing is active), and process the command queue under
> vcmd_lock on a successful disabled-to-enabled transition after releasing
> its_lock. Writes that leave GITS_CTLR.Enabled unchanged do not start
> another command-processing pass.
> 
> Fixes: 4aa2e424061a ("ARM: vITS: add command handling stub and MMIO emulation")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
>   xen/arch/arm/vgic-v3-its.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/xen/arch/arm/vgic-v3-its.c b/xen/arch/arm/vgic-v3-its.c
> index b2103d820d..4eeef5e706 100644
> --- a/xen/arch/arm/vgic-v3-its.c
> +++ b/xen/arch/arm/vgic-v3-its.c
> @@ -1003,7 +1003,7 @@ static int vgic_v3_its_mmio_read(struct vcpu *v, mmio_info_t *info,
>           have_cmd_lock = spin_trylock(&its->vcmd_lock);
>           reg = its->enabled ? GITS_CTLR_ENABLE : 0;
>   
> -        if ( have_cmd_lock && its->cwriter == its->creadr )
> +        if ( have_cmd_lock && (!its->enabled || its->cwriter == its->creadr) )
>               reg |= GITS_CTLR_QUIESCENT;
>   
>           if ( have_cmd_lock )
> @@ -1257,6 +1257,12 @@ static int vgic_v3_its_mmio_write(struct vcpu *v, mmio_info_t *info,
>               its->enabled = vgic_v3_verify_its_status(its,
>                                                        reg32 & GITS_CTLR_ENABLE);
>           spin_unlock(&its->its_lock);
> +
> +        /* Commands queued while disabled become eligible on enable. */
> +        if ( !(ctlr & GITS_CTLR_ENABLE) && its->enabled &&
> +             vgic_its_handle_cmds(d, its) )
> +            gdprintk(XENLOG_WARNING, "error handling ITS commands\n");
 > +>           spin_unlock(&its->vcmd_lock);
>           return 1;
>       }

Cheers,

-- 
Julien Grall


