Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825AB606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 20:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljmeeex2
Received: from list by lists.xenproject.org with outflank-mailman.1538446.1717603 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeIM6-0001LV-Jm; Thu, 17 Dec 2026 20:45:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538446.1717603; Thu, 17 Dec 2026 20:45:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeIM6-0001LO-Gx; Thu, 17 Dec 2026 20:45:38 +0000
Received: by outflank-mailman (input) for mailman id 1538446;
 Thu, 17 Dec 2026 20:45:37 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xeIM5-0001LF-R6
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:45:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeIM5-007b5V-85
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 21:45:37 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2449c1-bab6-0a2a0a5309dd-0a2a450cc87c-18
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 21:45:37 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2449ef-f479-0a2a450c0019-aceafc1fbf22-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 21:45:36 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A9CC0444F5;
 Thu, 17 Dec 2026 20:45:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6135A1F000D9;
 Thu, 17 Dec 2026 20:45:32 +0000 (UTC)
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
	s=k20260515; t=1797540334;
	bh=Jgc+P0qQ8xj/5a+WKEIM56YBEoXPll9MbBHn96JNZDk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ljmeeex2gkBAMTwE2REDxM93fYBUCmLM0ebWLIUnlNjnHLwCdeGVrw2cOACYwDUBj
	 PGQqDdrhBFMHC0A8t2I1tAEm9lkBcv6leZEjmAbv3hkcIeAXenbvXVzGDEELIHHLpd
	 ULWAGfR4H2k4zPQp4TO0DzmClO5DTFccJ4emCOjzeVhnau04E6LgTFRW0SBb0tvxoC
	 JqG6EGHB/akFUcCzPDXHWU29lgMyYVuxpRJ7yV/1L5ro3Cfayh/2S0uBZ4GUzZJGs4
	 BOOukDVNWGDDF3bxzccc7suzLILCOs5T0WnqFcKmEuTqJ5r8yxZHEQrMfT+NM5n+de
	 /HPylY7H3avRA==
Date: Thu, 17 Dec 2026 12:45:31 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Jan Beulich <jbeulich@aol.com>
cc: Haseeb Ashraf <haseebashraf091@gmail.com>, haseeb.ashraf@siemens.com, 
    sstabellini@kernel.org, julien@xen.org, bertrand.marquis@arm.com, 
    michal.orzel@amd.com, Volodymyr_Babchuk@epam.com, 
    andrew.cooper3@citrix.com, anthony.perard@vates.tech, jbeulich@suse.com, 
    roger@xenproject.org, oleksii.kurochko@gmail.com, 
    community.manager@xenproject.org, dpsmith@apertussolutions.com, 
    xen-devel@lists.xenproject.org
Subject: Re: [XEN][PATCH v7 1/2] xen/memory: add
 XENMEM_remove_from_physmap_batch
In-Reply-To: <e5aa0e14-bc83-4fb8-81fa-2938dcf74ea5@aol.com>
Message-ID: <3e0a4631-74ac-0dd7-4ccc-1db7588fa5a6@kernel.org>
References: <cover.1797310505.git.haseeb.ashraf@siemens.com> <97423e5278c6418e7759ddf7f111808c12db5f8c.1797310505.git.haseeb.ashraf@siemens.com> <e5aa0e14-bc83-4fb8-81fa-2938dcf74ea5@aol.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1797540337-76CDBA5B-D84D0B77/0/0
X-purgate-type: clean
X-purgate-size: 1648
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Jan Beulich wrote:
> > +static int xenmem_remove_from_physmap_batch(
> > +    struct domain *d, const struct xen_remove_from_physmap_batch *xrfpb,
> > +    unsigned int extent)
> > +{
> > +    struct page_info **pages = NULL;
> > +    xen_pfn_t *gpfns = NULL;
> > +    int *errs = NULL;
> > +    unsigned int chunk;
> > +    int rc = 0;
> > +
> > +    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*pages) > PAGE_SIZE);
> > +    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*gpfns) > PAGE_SIZE);
> > +    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*errs) > PAGE_SIZE);
> > +
> > +    if ( unlikely(xrfpb->size < extent) )
> > +        return -EILSEQ;
> > +
> > +    if ( unlikely(xrfpb->size == extent) )
> > +        return extent ? -EILSEQ : 0;
> > +
> > +    if ( !guest_handle_subrange_okay(xrfpb->gpfns, extent, xrfpb->size - 1) ||
> > +         !guest_handle_subrange_okay(xrfpb->errs, extent, xrfpb->size - 1) )
> > +        return -EFAULT;
> > +
> > +    chunk = min_t(unsigned int, xrfpb->size - extent, XENMEM_RFPB_CHUNK);
> > +
> > +    pages = xvmalloc_array(struct page_info *, chunk);
> > +    gpfns = xvmalloc_array(xen_pfn_t, chunk);
> > +    errs = xvmalloc_array(int, chunk);
> > +    if ( !pages || !gpfns || !errs )
> > +    {
> > +        rc = -ENOMEM;
> > +        goto out;
> > +    }
> 
> I'm surprised Stefano didn't comment on this: It is my understanding that for
> certification purposes a goal is to avoid such runtime allocations. Here we
> gain a whopping three.

I don't expect this hypercall to be called in the safety configuration
because no bulk unmap are needed

