Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3214C606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 01:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwmdLQey
Received: from list by lists.xenproject.org with outflank-mailman.1529145.1712142 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcuiw-0005Ty-Uv; Mon, 14 Dec 2026 01:19:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529145.1712142; Mon, 14 Dec 2026 01:19:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcuiw-0005Tr-RT; Mon, 14 Dec 2026 01:19:30 +0000
Received: by outflank-mailman (input) for mailman id 1529145;
 Mon, 14 Dec 2026 01:19:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcuiv-0005Tl-Bm
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 01:19:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcuiu-004u0c-KB
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 02:19:28 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f43bd-e002-0a2a0a5209dd-0a2a4502df60-22
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 02:19:28 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f441e-4900-0a2a45020019-aceafc1f8bd8-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 02:19:28 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 234E940BA7;
 Mon, 14 Dec 2026 01:19:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D15EC1F01563;
 Mon, 14 Dec 2026 01:19:24 +0000 (UTC)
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
	s=k20260515; t=1797211166;
	bh=5UoNblzb2WXGsfk/Z2Q2WTxKaXQw+X/FrOjbvEitazw=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=jwmdLQeyqwQq8tVg3oQffK7rnt1/BdC3OkXNQPYQmbUElS69YDduOfSsX7hLeI82X
	 0PvIZPydLhI00jAW5NufjAykoNN5n4KQkW9esN5oF9k4gJ49Qj3zzryXzvXX5B07Fi
	 P8Jkq75JGX+PZAe8njkyh8b+sh71LmzaEeWDM0tv800TqtSDwk172hutfoAk/ynOmt
	 6g6F8WZO4SBqwrPyMs4wk2BMRsh6ZYPKTdbhMwOk7W/zEHy5TYcYVolIQoZC+Vn7E+
	 DaQ8BsEq5RwQILkSYFhTUgZYpsnBxJjYSSg78Axl9N6mAB9IE2FI3K9JweqydDcN4B
	 1Vzf8unMTblBw==
Date: Sun, 13 Dec 2026 17:19:23 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Julien Grall <julien@xen.org>
cc: Stefano Stabellini <sstabellini@kernel.org>, 
    Milan Djokic <milan_djokic@epam.com>, 
    "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v5 09/22] xen/arm: vsmmuv3: Add support for cmdqueue
 handling
In-Reply-To: <f8a39e90-797d-4d9e-a486-b66fbe0feff1@xen.org>
Message-ID: <ffc5e67f-0795-710b-e807-c4b2958411ca@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <0488c1435bfadbbf95e0f17f3a2a62ea26d1aa85.1793726692.git.milan_djokic@epam.com> <4c199306-a372-b083-c998-875f40805885@kernel.org> <f8a39e90-797d-4d9e-a486-b66fbe0feff1@xen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797211168-F972E6C6-74B18681/0/0
X-purgate-type: clean
X-purgate-size: 4177
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Julien Grall wrote:
> Hi Stefano,
> 
> On 11/12/2026 18:25, Stefano Stabellini wrote:
> > On Tue, 3 Nov 2026, Milan Djokic wrote:
> > > From: Rahul Singh <rahul.singh@arm.com>
> > > 
> > > Add support for virtual cmdqueue handling for guests
> > > 
> > > Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> > > Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> > 
> > arm_vsmmu_handle_cmds() should handle at most VSMMU_CMDQ_BUDGET (256)
> > commands per call and leaves the rest in the queue. Otherwise one write
> > to CMDQ_PROD could run up to 2^19 commands inside Xen. Reads of
> > CMDQ_CONS should call arm_vsmmu_handle_cmds() too so that the queued
> > commands still make progress. See below.
> 
> Can you explain how you came up with the budget? A lot of the commands will be
> forwarded to the physical SMMUs. From my experience, this can be quite
> expensive depending on how we emulate it (e.g. we may want to add a SYNC after
> each command). So preempting after 256 commands seems quite high to me. It
> might be better to preempt every 5 commands at most.

Yes we can change the value. While reviewing, I have been running tests
on QEMU and managed to reproduce the issue I described above. The budget
fixes the issue but I have no frame of reference on real hardware and I
think you are right that it might be expensive. I am happy to go lower,
e.g. your 5.


> Also, even if the preemption is lower, a guest could in theory call CMQD_PROD
> in a loop. So I think we need to understand whether we also need to add a
> budget per pIOMMU. I am not asking to add it now, but I feel it is a bit
> premature to remove the TODO for preemption.

Yes good idea. Milan, please keep the TODO somewhere.


> > 
> > ---
> > 
> > xen/arm: vsmmuv3: Add support for cmdqueue handling
> > 
> > From: Rahul Singh <rahul.singh@arm.com>
> > 
> > Add support for virtual cmdqueue handling for guests
> 
> This commit message is very light. It could contain some details on the
> decision taken in this patch (see below).
> 
> > 
> > Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> > Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> > [stefano: handle at most VSMMU_CMDQ_BUDGET commands per trap and
> >   continue on CMDQ_CONS reads, so a guest cannot keep a pCPU in Xen
> >   for a whole command queue]
> > Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
> > Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
> > Link:
> > https://lore.kernel.org/r/0488c1435bfadbbf95e0f17f3a2a62ea26d1aa85.1793726692.git.milan_djokic@epam.com
> > ---
> >   xen/drivers/passthrough/arm/vsmmu-v3.c | 136 +++++++++++++++++++++++++
> >   1 file changed, 136 insertions(+)
> > 
> > diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c
> > b/xen/drivers/passthrough/arm/vsmmu-v3.c
> > index e471b3c44e68..d0ad8eebc711 100644
> > --- a/xen/drivers/passthrough/arm/vsmmu-v3.c
> > +++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
> > @@ -8,6 +8,7 @@
> >    * This needs to be fully handled in the future.
> >    */
> >   +#include <xen/guest_access.h>
> >   #include <xen/param.h>
> >   #include <xen/sched.h>
> >   #include <xen/domain-layout.h>
> > @@ -57,6 +58,56 @@
> >   #define SMMU_EVTQS          19
> >   #define DWORDS_BYTES        8
> >   +/*
> > + * SMMUv3 command definitions
> > + * Some commands are fully handled by the emulation layer, while others are
> > + * currently treated as architectural no-ops because the required behavior
> > + * is either implicitly guaranteed by Xen or not yet modeled explicitly.
> > + *
> > + * Emulation handled commands:
> > + *
> > + * - CMD_CFGI_STE
> > + * - CMD_TLBI_NH_ASID
> > + * - CMD_TLBI_NSNH_ALL
> > + * - CMD_TLBI_NH_VA
> > + *> + * No-op/Implicitly handled commands:
> > + *
> > + * - CMD_SYNC
> > + * - CMD_PREFETCH_CFG
> > + * - CMD_CFGI_CD
> > + * - CMD_CFGI_CD_ALL
> > + * - CMD_CFGI_ALL
> 
> I think this would deserve a bit more explanation on why they are no-op. The
> comment could be a summary of the long version in the commit message.
> 
> Cheers,
> 
> -- 
> Julien Grall
> 

