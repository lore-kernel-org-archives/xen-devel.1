Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC183606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fyej6RSd
Received: from list by lists.xenproject.org with outflank-mailman.1533526.1715406 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddO6-0005pN-Sb; Wed, 16 Dec 2026 01:00:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533526.1715406; Wed, 16 Dec 2026 01:00:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddO6-0005on-Ps; Wed, 16 Dec 2026 01:00:58 +0000
Received: by outflank-mailman (input) for mailman id 1533526;
 Wed, 16 Dec 2026 01:00:57 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xddO5-0005KQ-Pu
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 01:00:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xddO5-001RK1-6z
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 02:00:57 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21e2c8-bab6-0a2a0a5309dd-0a2a4507ec3c-2
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:00:57 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21e2c7-b4ea-0a2a45070019-aceafc1fd5d8-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:00:56 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9405F42BA3;
 Wed, 16 Dec 2026 01:00:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4721F00936;
 Wed, 16 Dec 2026 01:00:53 +0000 (UTC)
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
	s=k20260515; t=1797382854;
	bh=UlosdNDXi9lN5TorHdiGJnvWEDAAB6729pzBKQWBASo=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Fyej6RSdS4mN4a2jrd0sfWa0L8Tg1+KxhFJNIUjtQtkuOnRcvQTb5PZ2y2UJDtSsL
	 fSWYkvy6YgK4N7Mtl6AaivP6DTF7ts8Bi7JYsiT2cWGizthyORzVV+MWRzLWXk+Zsm
	 vHi+GY8p487s4mtnSenLi+2yYeu5vlWR/LFFZNviCf/avyk0sOWpkKn7Ped3pj0oJS
	 4+3pfCXfTY3hEmhApMe7C8bFs36dEHY/9addHK5xZpTLxFcw5ZVfnHwXgU9m+/8s+v
	 zEY9BqJGSquJ6IgeC2k0OkZ0fHiovX2F7/oTpLTMH8KG4H2w1sPRi3pk98ZEkz5PHv
	 GogR2F9+9IeNQ==
Date: Tue, 15 Dec 2026 17:00:52 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
    "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>
Subject: Re: [PATCH] xen/arm: vgic: fix INTID calculation in GICv2 SGIPENDR
 handlers
In-Reply-To: <877bhacaz8.fsf@epam.com>
Message-ID: <2bfad2cd-1b7c-3834-7fe8-3e8ccb8c9c38@kernel.org>
References: <20261204005128.236457-1-mykola_kvach@epam.com> <877bhacaz8.fsf@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1797382856-A54C3AE4-92077F73/0/0
X-purgate-type: clean
X-purgate-size: 3100
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Volodymyr Babchuk wrote:
> Hi Mykola,
> 
> Mykola Kvach <Mykola_Kvach@epam.com> writes:
> 
> > GICD_CPENDSGIR (0xf10) and GICD_SPENDSGIR (0xf20) are 16-byte aligned
> > regions for SGIs 0..15. However, vgic_mmio_read_sgipend(),
> > vgic_mmio_write_sgipendc(), and vgic_mmio_write_sgipends() use
> > VGIC_ADDR_TO_INTID(addr, 8), which masks addr with 0x3ff. Because addr
> > is a full guest physical address, this gives INTIDs 784..815 instead
> > of 0..15.
> >
> > As a result, any guest access hits ASSERT(intid < VGIC_NR_SGIS) in
> > debug builds, or accesses wrong or out-of-bounds entries in
> > d->arch.vgic.spis[] in release builds.
> >
> > Mask addr with 0x0fU instead (as in Linux KVM) and check
> > intid + len <= VGIC_NR_SGIS in the assertions.
> >
> > Fixes: a11452f2d330 ("ARM: new VGIC: Add SGIPENDR register handlers")
> > Assisted-by: Antigravity:gemini-4-neon

This is unnecessary, I'll remove on commit


> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> 
> Reviewed-by: Volodymyr Babchuk <volodymyr_babchuk@epam.com>
> 

acked and committed


> > ---
> >  xen/arch/arm/vgic/vgic-mmio-v2.c | 12 ++++++------
> >  1 file changed, 6 insertions(+), 6 deletions(-)
> >
> > diff --git a/xen/arch/arm/vgic/vgic-mmio-v2.c b/xen/arch/arm/vgic/vgic-mmio-v2.c
> > index fc04741ca1..c1bf7da04d 100644
> > --- a/xen/arch/arm/vgic/vgic-mmio-v2.c
> > +++ b/xen/arch/arm/vgic/vgic-mmio-v2.c
> > @@ -183,11 +183,11 @@ static void vgic_mmio_write_target(struct vcpu *vcpu,
> >  static unsigned long vgic_mmio_read_sgipend(struct vcpu *vcpu,
> >                                              paddr_t addr, unsigned int len)
> >  {
> > -    uint32_t intid = VGIC_ADDR_TO_INTID(addr, 8);
> > +    uint32_t intid = addr & 0x0fU;
> >      uint32_t val = 0;
> >      unsigned int i;
> >  
> > -    ASSERT(intid < VGIC_NR_SGIS);
> > +    ASSERT(intid + len <= VGIC_NR_SGIS);
> >  
> >      for ( i = 0; i < len; i++ )
> >      {
> > @@ -205,11 +205,11 @@ static void vgic_mmio_write_sgipendc(struct vcpu *vcpu,
> >                                       paddr_t addr, unsigned int len,
> >                                       unsigned long val)
> >  {
> > -    uint32_t intid = VGIC_ADDR_TO_INTID(addr, 8);
> > +    uint32_t intid = addr & 0x0fU;
> >      unsigned int i;
> >      unsigned long flags;
> >  
> > -    ASSERT(intid < VGIC_NR_SGIS);
> > +    ASSERT(intid + len <= VGIC_NR_SGIS);
> >  
> >      for ( i = 0; i < len; i++ )
> >      {
> > @@ -230,11 +230,11 @@ static void vgic_mmio_write_sgipends(struct vcpu *vcpu,
> >                                       paddr_t addr, unsigned int len,
> >                                       unsigned long val)
> >  {
> > -    uint32_t intid = VGIC_ADDR_TO_INTID(addr, 8);
> > +    uint32_t intid = addr & 0x0fU;
> >      unsigned int i;
> >      unsigned long flags;
> >  
> > -    ASSERT(intid < VGIC_NR_SGIS);
> > +    ASSERT(intid + len <= VGIC_NR_SGIS);
> >  
> >      for ( i = 0; i < len; i++ )
> >      {
> 
> -- 
> WBR, Volodymyr

