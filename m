Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18AC606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aE2oZ/Ag
Received: from list by lists.xenproject.org with outflank-mailman.1520896.1708432 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZGL-0002d7-M6; Thu, 10 Dec 2026 08:12:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520896.1708432; Thu, 10 Dec 2026 08:12:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZGL-0002d0-JR; Thu, 10 Dec 2026 08:12:25 +0000
Received: by outflank-mailman (input) for mailman id 1520896;
 Thu, 10 Dec 2026 08:12:25 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbZGL-0002bc-15
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:12:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbZGK-00C5C5-DT
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:12:24 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a5ee4-e002-0a2a0a5209dd-0a2a450589da-22
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:12:24 +0100
Received: from [209.85.128.49] (helo=mail-wm1-f49.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a5ee7-4cb1-0a2a45050019-d1558031e864-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:12:24 +0100
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so2435815e9.2
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 00:12:24 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1a12c1f6sm47265855e9.0.2026.12.10.00.12.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 00:12:23 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796890343; x=1797495143; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V6PtJKi+kU/aiziXQ6RC7mDjYbqu5ASGe2tktBQRHC0=;
        b=aE2oZ/AgMCZ/nOm0zaqmqJPWTKtvU8UEYc7sB6Ho+s+n4rtz8TQX3lts3FCAGftXT5
         DzeFNVcTQg9vuVo+od7HVC+ZrKr4h0EnHPMIPuPXOpLPaFNMmZJ4wGKL+m8vch/R6RTw
         IcXQGOH90eeKZDFCU1E1GgU8wpeDxSKAsJSFZgsKTRXY4Wp1UYpEwRKpN+DbYAtkt4Wr
         J03ZmiG89pzf4y+FPYq21zNxXCitDQT5bY7042AirR456Nj0WqQ3iyOk413vzFkGL9w3
         nfBfD6O3Iehflx0Prxcz6OBoqXTk6E0LYaxuJpOjBqQ8nhNuHE9mAl3hbh08p0R8pG6d
         ox8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890343; x=1797495143;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V6PtJKi+kU/aiziXQ6RC7mDjYbqu5ASGe2tktBQRHC0=;
        b=y2qQE/thoNkgcWKgeucpx+kpugxbp+kxhKyz/UXyR+jWWVXj3afxjowHXR8/iAZwwy
         sDuaS91hPc4NftHKYNuYmgfm6T4sLLDlCrs1v8Ccn13REvWD77DS/vmTwPKtS4Xy4XBH
         /sKZwtpXy0kvsr0Yr5Y0UfsTbylbrjDapK0wl//+f6bcse95Y2uH3arR47zk4w9TMXE8
         zbMHS6tT3uO7Z7fnUyIyBMrQor4b8gGlv9GTNRnQyWzz9dvF5bxh/xHyoR6Cvk2FG1+h
         V91+TxsJOke0jJMIPOUiKTGskhPKN6aZVPuS+aW3NgLtws/kzuQ4ouwKHg8XF//h3U31
         qbyw==
X-Forwarded-Encrypted: i=1; AL+hErEOpOzdGZfk1f9WYd4CNaOruBOPCCcb0LUyE+rWwZN8SyViGFPmg/rdfasYU/ZGed6T9quQFcHt72A=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+KGA29B4+vOJ86sxUCpmm+Wak1+IynFSu4XfGpD33PkOe3uTRo
	NqSSml+Sr7wNXD63GNrJ+ep+b6OCVtc+/H1a7IjCZf9czPAkpPe3qCKi7Ca70wEJ9w==
X-Gm-Gg: AZFdTZfv8kvpMni7hReon/9yD77/R3iA353DQd6lwArwAh4HdEvf30mUgDODco78pm9
	uBAP3wN8VQDPoIXB3/DVnKknOs3Y+9Pc23QK6Ol6CEm4uSuYFl6YTt5qzHlrpquQ7YpXBf3EMMY
	Q4iKaP1z0+BmdPsfcqoJlW0JpD8h8aQE4Ppfw3sIolR2fe69O6MZQ8F9tWKYQw2UsZwZTw1REfC
	RztB0uVtGEjXXn0EbqXjfixVbXK9do3wP/MC+TK35kR7SseJomtpkr7T+2XeGDWFgo1ZqOuU5FM
	/qsYiI6dTrYG9T7UXZisblyS+M5QJHJI6Z2hNoeXjIe2FKVRoRkkFvWGxym5ZC36QO2LMe49mGt
	NBMWFroXQOEp+a+RdfUcq80yVSNllRrgOirPy1rnoXIXXJAizLWa6fVXWSAW9m3DsjlTVS97Fm3
	jtyjZYg1QL3Mm/stfitodyxcochv5RmgPqhDLAjtQ2CQU8GizUOA3iMitF/ooFDuVs3XwUy7P+z
	WYkPw3zheQuGQqCPr57vHrBENgOwu7Ya/vtv3Di6DqUGt+0AzAjP76uPApoEWfVaFLLs9HkCqBz
	edLIBMgqgphfK2lpgIou3cMUkUxgEKVprLx6cpZIg/NYR6iYdQb8H5ro1xfvJPcHzzbDTPviI+n
	eB1euegAJARQjb9zNPg==
X-Received: by 2002:a05:600c:3e16:b0:4bc:200a:b664 with SMTP id 5b1f17b1804b1-4bc200ab73emr9977835e9.2.1796890343538;
        Thu, 10 Dec 2026 00:12:23 -0800 (PST)
Message-ID: <bbbc0155-d113-4e7a-86e1-aa024bf95404@suse.com>
Date: Thu, 10 Dec 2026 09:12:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] xen/efi: Handle efi_memmap with Xen relocating itself
To: Jason Andryuk <jason.andryuk@amd.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
 <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 "Daniel P. Smith" <dpsmith@apertussolutions.com>,
 =?UTF-8?Q?Marek_Marczykowski-G=C3=B3recki?=
 <marmarek@invisiblethingslab.com>, Andrew Cooper
 <andrew.cooper3@citrix.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>,
 xen-devel@lists.xenproject.org
References: <20261209195509.25125-1-jason.andryuk@amd.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@suse.com>
Autocrypt: addr=jbeulich@suse.com; keydata=
 xsDiBFk3nEQRBADAEaSw6zC/EJkiwGPXbWtPxl2xCdSoeepS07jW8UgcHNurfHvUzogEq5xk
 hu507c3BarVjyWCJOylMNR98Yd8VqD9UfmX0Hb8/BrA+Hl6/DB/eqGptrf4BSRwcZQM32aZK
 7Pj2XbGWIUrZrd70x1eAP9QE3P79Y2oLrsCgbZJfEwCgvz9JjGmQqQkRiTVzlZVCJYcyGGsD
 /0tbFCzD2h20ahe8rC1gbb3K3qk+LpBtvjBu1RY9drYk0NymiGbJWZgab6t1jM7sk2vuf0Py
 O9Hf9XBmK0uE9IgMaiCpc32XV9oASz6UJebwkX+zF2jG5I1BfnO9g7KlotcA/v5ClMjgo6Gl
 MDY4HxoSRu3i1cqqSDtVlt+AOVBJBACrZcnHAUSuCXBPy0jOlBhxPqRWv6ND4c9PH1xjQ3NP
 nxJuMBS8rnNg22uyfAgmBKNLpLgAGVRMZGaGoJObGf72s6TeIqKJo/LtggAS9qAUiuKVnygo
 3wjfkS9A3DRO+SpU7JqWdsveeIQyeyEJ/8PTowmSQLakF+3fote9ybzd880fSmFuIEJldWxp
 Y2ggPGpiZXVsaWNoQHN1c2UuY29tPsJgBBMRAgAgBQJZN5xEAhsDBgsJCAcDAgQVAggDBBYC
 AwECHgECF4AACgkQoDSui/t3IH4J+wCfQ5jHdEjCRHj23O/5ttg9r9OIruwAn3103WUITZee
 e7Sbg12UgcQ5lv7SzsFNBFk3nEQQCACCuTjCjFOUdi5Nm244F+78kLghRcin/awv+IrTcIWF
 hUpSs1Y91iQQ7KItirz5uwCPlwejSJDQJLIS+QtJHaXDXeV6NI0Uef1hP20+y8qydDiVkv6l
 IreXjTb7DvksRgJNvCkWtYnlS3mYvQ9NzS9PhyALWbXnH6sIJd2O9lKS1Mrfq+y0IXCP10eS
 FFGg+Av3IQeFatkJAyju0PPthyTqxSI4lZYuJVPknzgaeuJv/2NccrPvmeDg6Coe7ZIeQ8Yj
 t0ARxu2xytAkkLCel1Lz1WLmwLstV30g80nkgZf/wr+/BXJW/oIvRlonUkxv+IbBM3dX2OV8
 AmRv1ySWPTP7AAMFB/9PQK/VtlNUJvg8GXj9ootzrteGfVZVVT4XBJkfwBcpC/XcPzldjv+3
 HYudvpdNK3lLujXeA5fLOH+Z/G9WBc5pFVSMocI71I8bT8lIAzreg0WvkWg5V2WZsUMlnDL9
 mpwIGFhlbM3gfDMs7MPMu8YQRFVdUvtSpaAs8OFfGQ0ia3LGZcjA6Ik2+xcqscEJzNH+qh8V
 m5jjp28yZgaqTaRbg3M/+MTbMpicpZuqF4rnB0AQD12/3BNWDR6bmh+EkYSMcEIpQmBM51qM
 EKYTQGybRCjpnKHGOxG0rfFY1085mBDZCH5Kx0cl0HVJuQKC+dV2ZY5AqjcKwAxpE75MLFkr
 wkkEGBECAAkFAlk3nEQCGwwACgkQoDSui/t3IH7nnwCfcJWUDUFKdCsBH/E5d+0ZnMQi+G0A
 nAuWpQkjM1ASeQwSHEeAWPgskBQL
In-Reply-To: <20261209195509.25125-1-jason.andryuk@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c201ff/1796890344-716AD2A1-49C435E3/0/0
X-purgate-type: clean
X-purgate-size: 2584
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09.12.2026 20:55, Jason Andryuk wrote:
> With Xen booting via Multiboot2/GRUB on an EFI platform, and modified to
> use MULTIBOOT2_LOAD_PREFERENCE_LOW, Xen relocates itself with
> move_xen().
> 
> However a PVH dom0 shows:
> kernel: Failed to lookup header 0x77ffd000 in Xen memory map: error -3
> kernel: ACPI=0x77ffd000
> 
> ... for all the Xen efi memory map lookups.  Dumping the memory map at
> runtime showed it was scrubbed.  Because Xen relocated itself, the
> original physical address referenced through a directmap address goes
> stale.
> 
> Add efi_arch_mmap_buffer_virt() to convert from the initial value to an
> appropriate runtime value.  ARM uses Boot Services AllocatePool(), so it
> must continue to use DIRECTMAP_VIRT_START.
> 
> For x86, we use an offset into the loaded Xen binary at the time of the
> call and add the to XEN_VIRT_START.  ebmalloc() allocates from the Xen
> image memory, so it moves during relocation.  xen_phys_start is set for
> xen.efi in efi_exit_boot(), but not for xen.gz, so it cannot be used.
> 
> Add a generic helper to convert the 1:1 physical mapping to a Xen
> virtual addresss.  It relies on Xen compiling with -fpic so variables
> like _start and _end are rip-relative.  The offset from the runtime
> _start is the same offset in the Xen virtual address space from
> XEN_VIRT_START + XEN_IMG_OFFSET.  The ASSERT()s ensure conversion is
> only performed within Xen's image.  Use the generic helper to implement
> efi_arch_mmap_buffer_virt().
> 
> Fixes: c5b9805bc1f7 ("efi: create new early memory allocator")
> Signed-off-by: Jason Andryuk <jason.andryuk@amd.com>

I'm okay with this patch as a first step (will need maintainer approval,
though). However, ...

> --- a/xen/common/efi/boot.c
> +++ b/xen/common/efi/boot.c
> @@ -1436,8 +1436,8 @@ static void __init efi_exit_boot(EFI_HANDLE ImageHandle, EFI_SYSTEM_TABLE *Syste
>      /* Adjust pointers into EFI. */
>      efi_ct = (const void *)efi_ct + DIRECTMAP_VIRT_START;
>      efi_rs = (const void *)efi_rs + DIRECTMAP_VIRT_START;
> -    efi_memmap = (void *)efi_memmap + DIRECTMAP_VIRT_START;
>      efi_fw_vendor = (const void *)efi_fw_vendor + DIRECTMAP_VIRT_START;
> +    efi_memmap = efi_arch_mmap_buffer_virt(efi_memmap);
>  }

... down the road the (renamed) function may want using for all these
assignments, i.e. x86'es one would then need to cope with pointers
outside of the Xen image. Or else things may want separating here: The
comment saying "into EFI" may be viewed as ambiguous for efi_memmap.

Jan

