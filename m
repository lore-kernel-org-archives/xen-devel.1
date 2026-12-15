Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB09D606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9EwNyhI
Received: from list by lists.xenproject.org with outflank-mailman.1531189.1713761 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHdj-0005N4-0x; Tue, 15 Dec 2026 01:47:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531189.1713761; Tue, 15 Dec 2026 01:47:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHdi-0005Mx-UR; Tue, 15 Dec 2026 01:47:38 +0000
Received: by outflank-mailman (input) for mailman id 1531189;
 Tue, 15 Dec 2026 01:47:37 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdHdh-0005Mr-EP
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:47:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdHdg-001ZJQ-Ri
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:47:36 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209c25-2eae-0a2a0a5409dd-0a2a4504d854-10
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:47:36 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209c37-b57f-0a2a45040019-aceafc1f8b8e-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:47:36 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D5BDC43F82;
 Tue, 15 Dec 2026 01:47:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C430B1F01564;
 Tue, 15 Dec 2026 01:47:33 +0000 (UTC)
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
	s=k20260515; t=1797299254;
	bh=Mg5+EZMe90+DnlvK4A+2ydnvVmyB6anoAnicMRo4QCs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=m9EwNyhI3hI6DgXrJYTp0kI3NRLXonZHDT6yTsxDdrhlQJjU2zW87t36Uwe/CFZAp
	 dd/vxVKJubEZFQ78XcXe14bYsdQGHOAexXF2nCnrP+BGz0OVlA4XipYSCCUi7DaBW9
	 xSvpYtzO4+PkfrlENEbmPgb314uBrKVuomI29dItLGdp0CsF543KmRVre26mxY/koU
	 GaB8KCiavZzkdL5g6myXi6syMV8Zr9Y8UrI5LUwl3ey0I85Tm4TJo7Ra1Ku41UkA3r
	 r8in6p+kkR791Kg25j7AjOggnpbWlpHjNGgL+EDWFMHfBUaxUbGcewg4B95dMQrNWt
	 TpqoyIrBBjkeQ==
Date: Mon, 14 Dec 2026 17:47:32 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v2] xen/arm: vITS: ignore CLEAR for an unbound event
In-Reply-To: <20261214223916.167293-1-mykola_kvach@epam.com>
Message-ID: <9cdc85b4-8bc5-5dc1-217f-b8d02348f5f3@kernel.org>
References: <20261214223916.167293-1-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1797299256-C1CD7B50-D1E91151/0/0
X-purgate-type: clean
X-purgate-size: 2221
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Mykola Kvach wrote:
> MAPD allocates zeroed pending_irq storage for every event of a device,
> leaving the inflight and lr_queue list heads as NULL pointers until
> MAPTI or MAPI initializes the slot and assigns an LPI. If collection 0
> is mapped, a CLEAR for an unbound event passes read_itte() with
> INVALID_LPI (0) and dereferences NULL in vgic_remove_irq_from_queues()
> (via list_del_init()), crashing the hypervisor.
> 
> Check that the table entry contains an LPI and that the slot belongs to
> that same LPI before accessing its queue state. This also covers a slot
> that has been reset by DISCARD. Arm IHI 0069H.b section 5.3.3 specifies
> a command error for an unmapped event.
> 
> Fixes: 70a7fe3a55da ("ARM: vITS: handle CLEAR command")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
> Changes in v2:
> - Split the !is_lpi(vlpi) check from read_itte() into a separate
>   statement with goto out_unlock (Volodymyr Babchuk).
> - Reword the comment above the pending_irq binding check
>   (Volodymyr Babchuk).
> - Drop the Assisted-by trailer and rebase onto staging.
> ---
>  xen/arch/arm/vgic-v3-its.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/xen/arch/arm/vgic-v3-its.c b/xen/arch/arm/vgic-v3-its.c
> index b2103d820d..dfc039516e 100644
> --- a/xen/arch/arm/vgic-v3-its.c
> +++ b/xen/arch/arm/vgic-v3-its.c
> @@ -349,10 +349,13 @@ static int its_handle_clear(struct virt_its *its, uint64_t *cmdptr)
>      if ( !read_itte(its, devid, eventid, &vcpu, &vlpi) )
>          goto out_unlock;
>  
> +    if ( !is_lpi(vlpi) )
> +        goto out_unlock;
> +
>      p = gicv3_its_get_event_pending_irq(its->d, its->doorbell_address,
>                                          devid, eventid);
> -    /* Protect against an invalid LPI number. */
> -    if ( unlikely(!p) )
> +    /* The event slot must be bound to this LPI. */
> +    if ( !p || p->irq != vlpi )
>          goto out_unlock;


its_handle_inv() has the same issue, we should add the same check there:

    /* The event slot must be bound to this LPI. */
    if ( unlikely(!p || p->irq != vlpi) )
        goto out_unlock_its;

