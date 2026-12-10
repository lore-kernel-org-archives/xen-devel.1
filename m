Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB50B606A696
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dd/iOin+
Received: from list by lists.xenproject.org with outflank-mailman.1520658.1708323 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbUAD-00074g-RA; Thu, 10 Dec 2026 02:45:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520658.1708323; Thu, 10 Dec 2026 02:45:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbUAD-00074Z-O1; Thu, 10 Dec 2026 02:45:45 +0000
Received: by outflank-mailman (input) for mailman id 1520658;
 Thu, 10 Dec 2026 02:45:44 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xbUAB-00074T-Uu
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 02:45:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbUAB-001R76-2r
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 03:45:43 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1a1236-8faa-0a2a0a5109dd-0a2a450a982e-26
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 03:45:42 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1a1255-f2d2-0a2a450a0019-aceafc1fd51c-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 03:45:42 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AEFA84445E;
 Thu, 10 Dec 2026 02:45:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17DD1F00A07;
 Thu, 10 Dec 2026 02:45:39 +0000 (UTC)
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
	s=k20260515; t=1796870740;
	bh=GolDy6uuiUY17lJJ/7a/ONxqWw3aNFoXZ4gBNoi/B6w=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=dd/iOin+ATcN4WCB9d4FKmWJwd2eVscNeekKrqX5zadf4T6gxZ983eLABG9jvBpC6
	 rg0AJ/OxedKOOTdr6IyW6LSSGaf1fNzKHu6F6IXycHRO4B0VYSP0DKg5uOme+t+JrD
	 uafTUJcbnLToOWrih9PtrkdB/8awdDbvtKolFhYKjUqNnLfTx+soT0qghJlWdbrS37
	 3tadowqUmtZ13lX4DaIIGwTBXVrDZjxk6rDL2EDzq9F6NIdyMD9ecrr/1lMxAoqvGu
	 fv9Gj94T0N3NjEzYt5y1vVcID/5d5b/yJjS9n3hmi4l5EUUG9D4b/9WugoYR/0eoqg
	 XeUosFw+oZbvA==
Date: Wed, 9 Dec 2026 18:45:38 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Jan Beulich <jbeulich@suse.com>
cc: Stefano Stabellini <stefano.stabellini@amd.com>, andrew.cooper3@citrix.com, 
    roger@xenproject.org, jason.andryuk@amd.com, teddy.astie@vates.tech, 
    xen-devel@lists.xenproject.org
Subject: Re: [PATCH v3] xen/amd/iommu: record the IOMMU and device flags for
 alias DeviceIDs
In-Reply-To: <62c63672-91e6-46b5-923a-01fdb404f6d6@suse.com>
Message-ID: <b9f066f7-b317-2dfa-582c-75604aa6d643@kernel.org>
References: <20261026235926.2105578-1-stefano.stabellini@amd.com> <20261027201425.2405102-1-stefano.stabellini@amd.com> <62c63672-91e6-46b5-923a-01fdb404f6d6@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-4011c0/1796870742-4B4D7CFC-9B147FC9/0/0
X-purgate-type: clean
X-purgate-size: 2925
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026, Jan Beulich wrote:
> On 27.10.2026 21:14, Stefano Stabellini wrote:
> > add_ivrs_mapping_entry() marks an alias DeviceID valid and may give it
> > an interrupt remapping table, but records the IOMMU and the IVHD device
> > flags only for the device using the alias.  If no IVHD entry names the
> > alias DeviceID itself, amd_iommu_setup_device_table() passes a NULL
> > IOMMU to amd_iommu_set_intremap_table(), which dereferences it at boot,
> > and the alias's DTE, the one applying to requests using the alias, is
> > set up without the device's pass-through and SysMgt settings.
> > 
> > Give the alias the IOMMU and the device flags too, as was done before
> > the interrupt remapping rework, and as Linux does.
> > 
> > Fixes: a3713b97e8e1 ("AMD IOMMU: Rework of interrupt remapping")
> > Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
> > ---
> > On v2, Jan asked about:
> > 
> > - amd_iommu_alloc_intremap_table(): not reached for the alias, which
> >   already has a table when interrupt remapping is on.  When it's off,
> >   amd_iommu_set_intremap_table() doesn't use the IOMMU.
> > 
> > - find_iommu_for_device(): before, an unnamed alias crashed at boot
> >   with interrupt remapping on.  With it off, a device at the alias
> >   failed to be added (-ENODEV), or got function 0's entry copied over
> >   the alias's, losing its unity maps.  It now returns the alias's
> >   IOMMU, and an IVMD naming the alias is applied instead of ignored.
> > 
> > - amd_iommu_get_reserved_device_memory(): the alias is no longer
> >   skipped.  For XENMEM_RDM_ALL its ranges are reported once under it,
> >   not once per device using it.
> > 
> > - Earlier vs later entries: later entries still win, so an alias entry
> >   can now override the device flags of an earlier entry for the alias
> >   itself.  The alias's IOMMU is asserted to match, as suggested.
> > 
> > - Other fields: device_flags is now set for the alias.  The rest are
> >   either the alias's own or already recorded for it; block_ats is
> >   never set by alias entries, so using the alias's is OK.
> 
> I don't understand this last part: I think it is a problem that block_ats
> is never set for aliases. Taking amd_iommu_setup_domain_device() as
> example, its (2nd) use of get_dma_requestor_id() may yield the alias ID.
> Then the subsequent use_ats() may return true when the real BDF entry
> hase .block_ats set.

I don't think that can happen.  block_ats is only ever set from
ext_flags in add_ivrs_mapping_entry(), and only the two extended-entry
parsers pass a non-zero ext_flags - both with alias_id == bdf, so the
same call also marks ivrs_mappings[bdf] valid.  get_dma_requestor_id()
returns bdf when bdf and its requestor ID are both valid, so for it to
return the alias ID instead, no extended entry can have named bdf, and
.block_ats is false there.

