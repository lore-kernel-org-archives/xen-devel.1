Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C99606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gC09iKZG
Received: from list by lists.xenproject.org with outflank-mailman.1523003.1709954 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbo5r-0007Od-Ol; Fri, 11 Dec 2026 00:02:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523003.1709954; Fri, 11 Dec 2026 00:02:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbo5r-0007OV-LM; Fri, 11 Dec 2026 00:02:35 +0000
Received: by outflank-mailman (input) for mailman id 1523003;
 Fri, 11 Dec 2026 00:02:35 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xbo5r-0007NK-1j
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 00:02:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbo5q-007K3U-Ey
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 01:02:34 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b3d5a-e002-0a2a0a5209dd-0a2a450ca604-46
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 01:02:34 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b3d99-f479-0a2a450c0019-ac6904fede2a-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 01:02:34 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B234A60215;
 Fri, 11 Dec 2026 00:02:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EA5E1F0092B;
 Fri, 11 Dec 2026 00:02:31 +0000 (UTC)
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
	s=k20260515; t=1796947352;
	bh=zZ4i3BjGWh9H6RX5AKAGwV41syqR31ABO17UTiz3wlU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=gC09iKZGL9soDyI0Gtfu3xji5CLt6gh8t7T5BpHfGFpHgK1xjNW36eUQ6u9d7sR6y
	 ipBmdl2wFyrp0xz5c7pD74QgaS2rXU2Rxquh9BTahAkmc/vTGamr2f6xE8U29SOMGF
	 cfp7qrPJPJgbYdkWbO8G+OEOK9PLXwNuAhrUPl/F/WEkhY5vJwz6FtsX796SIqxujI
	 L9npignJcqyl5DgnpoSY45GPgjpNCWbVNj1mF262ztoHzxlo53kqKCQ86RQqdcyv9V
	 jw6MHgCGz2iueWXGiXbnbCWHqjKIulqt2+w9WVcjjdVUQ9YsCt6A3yLOOVX19r6OAW
	 lCwfeDl4VTz5w==
Date: Thu, 10 Dec 2026 16:02:30 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Haseeb Ashraf <haseebashraf091@gmail.com>
cc: xen-devel@lists.xenproject.org, Haseeb Ashraf <haseeb.ashraf@siemens.com>, 
    sstabellini@kernel.org, julien@xen.org, bertrand.marquis@arm.com, 
    michal.orzel@amd.com, Volodymyr_Babchuk@epam.com
Subject: Re: [XEN][PATCH v5 5/8] xen/arm: do not flush the TLBs when resolving
 a translation fault
In-Reply-To: <7a82afdf1e02b837a8ffc23e61dd68c5bda63265.1795336377.git.haseebashraf091@gmail.com>
Message-ID: <f86ce44e-6dab-91e3-c3ef-75789c85e281@kernel.org>
References: <cover.1795336377.git.haseebashraf091@gmail.com> <7a82afdf1e02b837a8ffc23e61dd68c5bda63265.1795336377.git.haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1796947354-50F3BA5B-1E89BF53/0/0
X-purgate-type: clean
X-purgate-size: 2625
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 22 Nov 2026, Haseeb Ashraf wrote:
> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> 
> After p2m_flush_vm() invalidates the root of the p2m, the first
> access to every table of the p2m faults. Then
> p2m_resolve_translation_fault() sets the valid bit of the entry and
> clears the valid bits of the table below it with
> p2m_invalidate_table(). That function asks for a TLB flush, so
> p2m_write_unlock() flushes all the TLBs of the domain, once for
> every table that is walked for the first time.
> 
> The flush is not needed. The entry has had its valid bit unset since
> the TLBs were flushed after the invalidation, so no walk went through
> it and nothing from the table below can be cached. This does not
> depend on what Xen runs on. Under nested virtualization, a global
> broadcast can be especially expensive and hold the p2m lock while the
> fault is being resolved. No separate measurement is available for this
> patch.
> 
> Keep the flush that was already pending, if any.
> 
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

with an in-code comment and commit message update to correct the reason:
only the root entries were flushed after their valid bits were cleared,
the tables below them are unreachable instead


> ---
> New in v5.
> 
>  xen/arch/arm/mmu/p2m.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/xen/arch/arm/mmu/p2m.c b/xen/arch/arm/mmu/p2m.c
> index 3b1b9b394c..8cbd504fdc 100644
> --- a/xen/arch/arm/mmu/p2m.c
> +++ b/xen/arch/arm/mmu/p2m.c
> @@ -1450,7 +1450,20 @@ bool p2m_resolve_translation_fault(struct domain *d, gfn_t gfn)
>       * If an entry is pointing to a block/page, no work to do for now.
>       */
>      if ( lpae_is_table(entry, level) )
> +    {
> +        /*
> +         * The table below an entry whose valid bit is unset cannot be in the
> +         * TLBs: no walk went through that entry since the TLBs were flushed
> +         * after the entry was invalidated. So clearing the valid bits of the
> +         * table does not need a flush, and p2m_invalidate_table() must not
> +         * ask for one. It would be a flush of all the TLBs of the domain at
> +         * p2m_write_unlock(), for the first access to every table.
> +         */
> +        bool need_flush = p2m->need_flush;
> +
>          p2m_invalidate_table(p2m, lpae_get_mfn(entry));
> +        p2m->need_flush = need_flush;
> +    }
>  
>      /*
>       * Now that the work on the entry is done, set the valid bit to prevent
> 

