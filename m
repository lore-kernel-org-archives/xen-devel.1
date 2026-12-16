Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08087606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGQ2Vnjb
Received: from list by lists.xenproject.org with outflank-mailman.1533592.1715464 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddi1-0000lm-OY; Wed, 16 Dec 2026 01:21:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533592.1715464; Wed, 16 Dec 2026 01:21:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddi1-0000lf-Lm; Wed, 16 Dec 2026 01:21:33 +0000
Received: by outflank-mailman (input) for mailman id 1533592;
 Wed, 16 Dec 2026 01:21:32 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xddi0-0000lZ-6C
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 01:21:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xddhz-001TZM-Bw
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 02:21:31 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21e762-e002-0a2a0a5209dd-0a2a4502c126-40
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:21:31 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21e79a-4900-0a2a45020019-ac6904fee92a-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:21:31 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 475C160D86;
 Wed, 16 Dec 2026 01:21:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97FB1F00936;
 Wed, 16 Dec 2026 01:21:27 +0000 (UTC)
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
	s=k20260515; t=1797384089;
	bh=zD+ubuWBa5aJpLaom8wuFymoLUPkuWEE7t8CDVikOUE=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=cGQ2VnjbGb+PISnslB/lKwGPeHEOgCDXW1QALfzQxKJn/cugPQbBevYWXnGA/b8CX
	 /O2PdUobES3OIb2KP3AFvZn5mujBEx/M3YCU25foSRoAU8zh3qzCQkj5Xr6zg69RuZ
	 EKe9ImvWRcbhT6Vws9ianXymFYPrITcFY7cY1eGWeLmD9Sqqsm6pFUCqgRXYurbn6K
	 0TbQT4GyKM8bS+/a0vpilqdxjWLBJjDbjxTi5d57eVTZs2A3emlxakJMvQRdzt0k8l
	 4cfmDflRzojKbzeFnZe5hXN9FzH8hrB4DscEf37wWHCpNfGevkFQq19A/sWzhWDOsX
	 yNDcO0mSiA7fw==
Date: Tue, 15 Dec 2026 17:21:26 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Pierre Gondois <pierre.gondois@arm.com>
cc: Julian Vetter <julian.vetter@vates.tech>, xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Anthony PERARD <anthony.perard@vates.tech>
Subject: Re: [PATCH] xen/arm: efi: reset bootinfo banks before retrying
 ExitBootServices()
In-Reply-To: <ab3426fd-ea6a-452f-bcf3-1cd9a72d0de8@arm.com>
Message-ID: <298de51d-2ff9-ddfc-04e5-2c3ab4a7dad7@kernel.org>
References: <3d783a50-06bc-4c6b-815e-bd42ce5e54d1@arm.com> <1795596084.8631fc262581453bbf619ec5b2062170.1a211dde4c80000fa0@vates.tech> <ab3426fd-ea6a-452f-bcf3-1cd9a72d0de8@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797384091-F218A6C6-EFF82654/0/0
X-purgate-type: clean
X-purgate-size: 3066
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026, Pierre Gondois wrote:
> Thanks for the patch Julian.
> 
> To the maintainers/reviewers in CC, does this patch need additional approval ?
> 
> Regards,
> Pierre
> 
> On 11/25/26 09:41, Julian Vetter wrote:
> > efi_exit_boot() retries ExitBootServices() once if the first call fail.
> > But each pass calls efi_arch_process_memory_map(), which on Arm appends
> > the memory regions to bootinfo_get_mem() (and bootinfo_get_acpi() with
> > CONFIG_ACPI) without clearing what the previous pass added.
> > 
> > After a retry every RAM bank is therefore registered twice, and
> > populate_boot_allocator() hits a BUG in bootmem_region_add() on the
> > overlapping ranges:
> > 
> >    (XEN) RAM: 0000000040000000 - 000000004668ffff
> >    (XEN) RAM: 0000000040000000 - 000000004668ffff
> >    ...
> >    (XEN) Xen BUG at common/page_alloc.c:308
> >    (XEN)    [<...>] page_alloc.c#bootmem_region_add+0xd8/0xec (PC)
> >    (XEN)    [<...>] init_boot_pages+0x44/0x1b0
> >    (XEN)    [<...>] bootinfo.c#dt_unreserved_regions+0x70/0xac
> >    (XEN)    [<...>] populate_boot_allocator+0x124/0x1c8
> >    (XEN)    [<...>] setup_mm+0x60/0x84
> >    (XEN)    [<...>] start_xen+0x118/0x988
> > 
> > This is hit with edk2 since commit 12c5ded287 ("FatPkg: Clean any volume
> > caches during exit boot services"), which flushes FAT volumes from an
> > EFI_EVENT_GROUP_BEFORE_EXIT_BOOT_SERVICES handler and can change the
> > memory map during the first ExitBootServices() call. It reproduces on
> > QEMU virt with a Debian qemu-efi-aarch64 2026.08 package when xen.efi is
> > started directly from the ESP.
> > 
> > Reset the bank counters at the start of each pass so the bootinfo view
> > is rebuilt from the current memory map. x86 already does the equivalent
> > by resetting e820_raw.nr_map in efi_arch_process_memory_map().
> > 
> > Reported-by: Pierre Gondois <pierre.gondois@arm.com>
> > Suggested-by: Pierre Gondois <pierre.gondois@arm.com>
> > Signed-off-by: Julian Vetter <julian.vetter@vates.tech>

and committed

> > ---
> >   xen/arch/arm/efi/efi-boot.h | 10 ++++++++++
> >   1 file changed, 10 insertions(+)
> > 
> > diff --git a/xen/arch/arm/efi/efi-boot.h b/xen/arch/arm/efi/efi-boot.h
> > index 069cc68b0a..44ebc9fbba 100644
> > --- a/xen/arch/arm/efi/efi-boot.h
> > +++ b/xen/arch/arm/efi/efi-boot.h
> > @@ -197,6 +197,16 @@ static EFI_STATUS __init
> > efi_process_memory_map_bootinfo(void *map,
> >   {
> >       int Index;
> >   +    /*
> > +     * efi_exit_boot() may retry after EFI_INVALID_PARAMETER from
> > +     * ExitBootServices(). Rebuild the bootinfo view from scratch on each
> > +     * pass so later boot allocator population doesn't see duplicate banks.
> > +     */
> > +    bootinfo_get_mem()->nr_banks = 0;
> > +#ifdef CONFIG_ACPI
> > +    bootinfo_get_acpi()->nr_banks = 0;
> > +#endif
> > +
> >       for ( Index = 0; Index < (mmap_size / desc_size); Index++ )
> >       {
> >           EFI_MEMORY_DESCRIPTOR *desc_ptr = map + desc_size * Index;
> 

