Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725D5606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IwfQYpcs
Received: from list by lists.xenproject.org with outflank-mailman.1508768.1701632 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQGN-0006pF-J2; Tue, 01 Dec 2026 15:59:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508768.1701632; Tue, 01 Dec 2026 15:59:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQGN-0006p8-GG; Tue, 01 Dec 2026 15:59:27 +0000
Received: by outflank-mailman (input) for mailman id 1508768;
 Tue, 01 Dec 2026 15:59:25 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYQGL-0006ow-Mh
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 15:59:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYQGK-005Qss-VT
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:59:24 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0eeec0-e002-0a2a0a5209dd-0a2a4501ccd0-36
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:59:24 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0eeeda-5bcc-0a2a45010019-d155802fb54c-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:59:22 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso59724025e9.1
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 07:59:22 -0800 (PST)
Received: from ?IPV6:2003:ca:b72b:fefe:7cae:2734:b624:931a?
 (p200300cab72bfefe7cae2734b624931a.dip0.t-ipconnect.de.
 [2003:ca:b72b:fefe:7cae:2734:b624:931a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b2437sm1381136435e9.13.2026.12.01.07.59.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 07:59:21 -0800 (PST)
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
        d=suse.com; s=google; t=1796140762; x=1796745562; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLGbVOB/T1hp9rbSkt4eRhkGrnx8WFxoD2Wd7j9Z7HY=;
        b=IwfQYpcsom0nMmhOi+4fIJfZRVYjohKmxU4KbesuhUppL1DQPfzjSAlzaOZQgXio0a
         hDwQd2eipteJgg9psbwv8I2dyrf0C5IIe4QgfieVqyg9BIcMLKYS72aW0+uNwj9Wt19Q
         /X/P/GvCfDWAEfywqzPulqzbcAyi9kFZKU3SN11wYlaaUGbKboargarOzQK/DFF7RuVQ
         Kk5G0HwhqXMhxS+epWuRkUaPeGn9uE3WHfY1KaCAqbKYNb1plfe900P2VcJOcp0QjRe+
         HMB7itE9vXADs0JAWDXgjrnu4eul00bCca61HSgCHL1p7p00byEUV3oTn4ZtN2M39Uln
         A8Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140762; x=1796745562;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JLGbVOB/T1hp9rbSkt4eRhkGrnx8WFxoD2Wd7j9Z7HY=;
        b=y8azDC/ryWYWJxJTZjS1phI/fAEHM1u5KJp7JUaGoB9XwGJwjeKpTLR0qBz86NuoIy
         pZ6YGUuY4iwrCaG35a3/lQqKEan8EMyqB5UhWaA2A6JR1yGEkAaU3QOd2jpfY51gKf3N
         +xUAXevviNwz6NiEEa2X33KHIUlC0AEKteZUXmZX+hPv1B75cw6WPxblBxrI7gU9cfgb
         WFmDUXqLb3MQMK5E9OYYCYsp+ROM8S4fNITlUsz1VYdpSei/o3AUXg2CYlYb6qCsKqVr
         D0hgJZaq4Po+A5v0kKR6WmTUDbLeKuaV0GRPXJTkTd1TK8i2lbKc6/SESrxEN268U+nS
         0Q+Q==
X-Forwarded-Encrypted: i=1; AL+hErE/XpqbZ3bY+BFu5YIO1PKUoEwFzMKtV5lb+22M1nDBOgPI7lXEQAw8oAMIV8zCQxD+EoyopocJ4ds=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8q5JNhBzfz7FvcpfL/5oZV4DV1cxERzDsazgw/HJv2dmhHgYKR
	QTRXTtJ872z9wBjIA662uqu8HQdzG3Evx9Oot/rp+qnK5b8oP+rcn184GohjpLI9Cw==
X-Gm-Gg: AZFdTZdTDOBeQk7Ed3HcpciSUlEraBpyB4clxNJnhoaAlaaPsRYq3eEneDg7SY4Jv8P
	ZzNK2Lnw/kxAyO4/dDbj668MHARbqLqfr9pGtboPif9o0vOsyrjqeUqkOboi6idSeJABCl7CP4o
	ULY4V4q/aWfE5R8ZDQvgTHYwKrc9bO7kRJbhbmXohaJzpjZnSHcWY/hpPd2UARjC7OyeuWfdm3G
	Sz3tga4lGtr+S6uCTW4UFywxA7dtSRWBs0zWP1nPm/KbWZQtMKqCxz8fCqfRo98DQrjZO/4dYE7
	qtHlSd1zmZvjw0HcKTkslnjxBq9rUtBYmwlhwOpIaaf+cKaP5zW2izJJ+CgeeJK+uiPmlvtBpz6
	uT94hDib668Sp7AoUbw1PMn4OGa3ZyKWa/n02rfsVwWfJY3kjQtP4esx9rsxKAZOzYk5jh2mXpk
	bUDtu8VpA0lymgnztE+5r+omH6dWzOPBks8KMxTurYx3ZULxfIu2Q6bIVmLeOuqBkeiQ4AFytlB
	HB0JfB5BO56N8EB4AYTptL0aURwVxOVdbe4KBbM6O8712zMriWjZgXFzl66J0CkrKxNlvXwmnck
	IAsYUWTdTIAosNU1ibot5iOb2Z3d1a9NFvYnm/OMZCncZnYEVrn97zozCrGZ6AL4UJj4QAlo5iA
	oBQy0qtbaHGgBTh9roGXdkoxpSvfCNFDMUon+hjxLf+7a1G7oSJidZ7VW1zIp
X-Received: by 2002:a05:600c:3547:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bb88809795mr773993015e9.16.1796140761840;
        Tue, 01 Dec 2026 07:59:21 -0800 (PST)
Message-ID: <4347d1a9-f2cd-4812-b301-63464f41a94f@suse.com>
Date: Tue, 1 Dec 2026 16:59:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XEN][PATCH v5 7/8] xen/memory: add
 XENMEM_remove_from_physmap_batch
To: Haseeb Ashraf <haseebashraf091@gmail.com>
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>, oleksii.kurochko@gmail.com,
 community.manager@xenproject.org, andrew.cooper3@citrix.com,
 anthony.perard@vates.tech, michal.orzel@amd.com, julien@xen.org,
 roger@xenproject.org, sstabellini@kernel.org, dpsmith@apertussolutions.com,
 xen-devel@lists.xenproject.org
References: <cover.1795336377.git.haseebashraf091@gmail.com>
 <2edf2a0cf5b1b8c29648f47331ea7bac9aee0600.1795336377.git.haseebashraf091@gmail.com>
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
In-Reply-To: <2edf2a0cf5b1b8c29648f47331ea7bac9aee0600.1795336377.git.haseebashraf091@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1796140762-4C9575FD-FAECDD9F/0/0
X-purgate-type: clean
X-purgate-size: 9895
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22.11.2026 10:54, Haseeb Ashraf wrote:
> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> 
> Add a batched hypercall to remove pages from a domain's physical address
> space, like XENMEM_add_to_physmap_batch does for adding. Each entry gets
> the result of XENMEM_remove_from_physmap. The p2m helper invalidates
> contiguous runs once per chunk of 256 entries, using the TLBI method
> supported by the CPU and range size.
> 
> Stage guest handles into per-hypercall buffers because they cannot be
> accessed while holding the p2m lock and the target may be the caller.
> Take a reference on each page before removal so it remains allocated
> until TLB invalidation completes. Copy each chunk's results back, and
> allow the hypercall to be preempted between chunks.
> 
> The staging buffers are allocated and not placed on the stack: 256
> entries need 28 bytes each (7 KiB), a large part of the 32 KiB Arm
> stack. Each buffer stays within PAGE_SIZE, so xvmalloc_array() uses the
> xmalloc pool. A vmalloc area would be unmapped when it is freed, which
> flushes Xen's own TLB. The chunk also bounds the p2m lock hold time and
> the invalidation work between preemption points. This is a resource
> bound, not a measured throughput threshold.
> 
> Only architectures that select HAS_PHYSMAP_REMOVE_BATCH implement this
> hypercall; other architectures return -ENOSYS and callers can fall back
> to XENMEM_remove_from_physmap.

Just that -ENOSYS isn't quite right then. It would better be -EOPNOTSUPP.

> --- a/xen/common/memory.c
> +++ b/xen/common/memory.c
> @@ -1147,6 +1147,117 @@ static int xenmem_add_to_physmap_batch(struct domain *d,
>      return 0;
>  }
>  
> +#ifdef CONFIG_HAS_PHYSMAP_REMOVE_BATCH
> +/*
> + * Number of entries removed under one p2m write lock and TLB invalidation.
> + * Entries are staged in per hypercall buffers because the guest handles
> + * cannot be accessed with the p2m lock held: the target may be the caller.
> + * The buffers stay below PAGE_SIZE so that they come from the xmalloc pool,
> + * a vmalloc area is unmapped, and flushed from the TLBs, when it is freed.
> + */
> +#define XENMEM_RFPB_CHUNK 256U
> +
> +static int xenmem_remove_from_physmap_batch(
> +    struct domain *d, struct xen_remove_from_physmap_batch *xrfpb,

As I can't spot any write through xrfpb - pointer-to-const?

> +    unsigned int extent)
> +{
> +    struct page_info **pages = NULL;
> +    xen_pfn_t *gpfns = NULL;
> +    mfn_t *mfns = NULL;
> +    int *errs = NULL;
> +    unsigned int chunk, i;
> +    int rc = 0;
> +
> +    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*pages) > PAGE_SIZE);
> +    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*gpfns) > PAGE_SIZE);
> +    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*mfns) > PAGE_SIZE);
> +
> +    if ( unlikely(xrfpb->size < extent) )
> +        return -EILSEQ;
> +
> +    if ( unlikely(xrfpb->size == extent) )
> +        return extent ? -EILSEQ : 0;
> +
> +    if ( !guest_handle_subrange_okay(xrfpb->gpfns, extent, xrfpb->size - 1) ||
> +         !guest_handle_subrange_okay(xrfpb->errs, extent, xrfpb->size - 1) )
> +        return -EFAULT;
> +
> +    chunk = min_t(unsigned int, xrfpb->size - extent, XENMEM_RFPB_CHUNK);
> +
> +    pages = xvmalloc_array(struct page_info *, chunk);
> +    gpfns = xvmalloc_array(xen_pfn_t, chunk);
> +    mfns = xvmalloc_array(mfn_t, chunk);
> +    errs = xvmalloc_array(int, chunk);
> +    if ( !pages || !gpfns || !mfns || !errs )
> +    {
> +        rc = -ENOMEM;
> +        goto out;
> +    }
> +
> +    while ( xrfpb->size > extent )
> +    {
> +        unsigned int n = min_t(unsigned int, xrfpb->size - extent, chunk);
> +
> +        if ( __copy_from_guest_offset(gpfns, xrfpb->gpfns, extent, n) )
> +        {
> +            rc = -EFAULT;
> +            goto out;
> +        }
> +
> +        /*
> +         * Take a reference on each page first: this needs the p2m read
> +         * lock, which the removal below holds for writing.

You touch on locking, yet then the code still doesn't look quite right:
Without continuously holding the lock (at least for reading), how do
you ensure ...

> The references
> +         * also keep the pages from being freed before the TLBs are flushed.
> +         * A frame without a page is reported as XENMEM_remove_from_physmap
> +         * does.
> +         */
> +        for ( i = 0; i < n; i++ )
> +        {
> +            pages[i] = get_page_from_gfn(d, gpfns[i], NULL, P2M_ALLOC);
> +            if ( pages[i] != NULL )
> +            {
> +                mfns[i] = page_to_mfn(pages[i]);
> +                errs[i] = 0;
> +            }
> +            else
> +            {
> +                mfns[i] = INVALID_MFN;
> +                errs[i] = -ENOENT;
> +            }
> +        }
> +
> +        guest_physmap_remove_page_batch(d, gpfns, mfns, errs, n);

... this operates on what you did obtain references for? Other changes
could have occurred while e.g. the loop above is still running. Or is
guest_physmap_remove_page_batch() supposed to be checking that? Yet
even then this doesn't feel quite right: With multiple operations
having gone on in between, such a check may succeed but you may still
not remove exactly what the caller intended.

> +        for ( i = 0; i < n; i++ )
> +            if ( pages[i] != NULL )

Nit (also further up): We prefer to omit such " != NULL".

> +                put_page(pages[i]);
> +
> +        if ( __copy_to_guest_offset(xrfpb->errs, extent, errs, n) )
> +        {
> +            rc = -EFAULT;
> +            goto out;
> +        }
> +
> +        extent += n;
> +
> +        /* Ask for a continuation if there is more work to do. */
> +        if ( xrfpb->size > extent && hypercall_preempt_check() )
> +        {
> +            rc = extent;
> +            goto out;
> +        }
> +    }
> +
> + out:
> +    XVFREE(errs);
> +    XVFREE(mfns);
> +    XVFREE(gpfns);
> +    XVFREE(pages);

All four variables are about to go out of scope, hence the simpler
xvfree() will do here-

> @@ -1787,6 +1898,47 @@ long do_memory_op(unsigned long cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
>          break;
>      }
>  
> +#ifdef CONFIG_HAS_PHYSMAP_REMOVE_BATCH
> +    case XENMEM_remove_from_physmap_batch:
> +    {
> +        struct xen_remove_from_physmap_batch xrfpb;
> +
> +        BUILD_BUG_ON((typeof(xrfpb.size))-1 >
> +                     (UINT_MAX >> MEMOP_EXTENT_SHIFT));
> +
> +        /* Check for malicious or buggy input. */
> +        if ( start_extent != (typeof(xrfpb.size))start_extent )
> +            return -EDOM;
> +
> +        if ( copy_from_guest(&xrfpb, arg, 1) )
> +            return -EFAULT;
> +
> +        d = rcu_lock_domain_by_any_id(xrfpb.domid);
> +        if ( d == NULL )
> +            return -ESRCH;
> +
> +        rc = paging_mode_translate(d)
> +             ? xsm_remove_from_physmap(XSM_TARGET, curr_d, d)
> +             : -EACCES;
> +        if ( rc != 0 )
> +        {
> +            rcu_unlock_domain(d);
> +            return rc;
> +        }

To avoid the separate return and cleanup, maybe better ...

> +        rc = xenmem_remove_from_physmap_batch(d, &xrfpb, start_extent);

        if ( !rc )
            rc = xenmem_remove_from_physmap_batch(d, &xrfpb, start_extent);

? (Possibly with ASSERT(rc < 0) in an else.)

> +        rcu_unlock_domain(d);
> +
> +        if ( rc > 0 )
> +            rc = hypercall_create_continuation(
> +                    __HYPERVISOR_memory_op, "lh",
> +                    op | (rc << MEMOP_EXTENT_SHIFT), arg);
> +
> +        return rc;
> +    }
> +#endif /* CONFIG_HAS_PHYSMAP_REMOVE_BATCH */
> +
>      case XENMEM_access_op:
>          rc = mem_access_memop(cmd, guest_handle_cast(arg, xen_mem_access_op_t));
>          break;
> --- a/xen/include/public/memory.h
> +++ b/xen/include/public/memory.h
> @@ -302,6 +302,41 @@ struct xen_remove_from_physmap {
>  typedef struct xen_remove_from_physmap xen_remove_from_physmap_t;
>  DEFINE_XEN_GUEST_HANDLE(xen_remove_from_physmap_t);
>  
> +/*
> + * A batched version of XENMEM_remove_from_physmap: remove several pages from
> + * the guest physical address space of a domain with a single hypercall.
> + * Each entry gets the result XENMEM_remove_from_physmap would have returned.
> + * The TLBs are invalidated once per run of consecutive pages in a chunk of
> + * entries the hypervisor processes at a time, so this is much cheaper than
> + * one XENMEM_remove_from_physmap per page, especially for a contiguous range.

How does contiguous or not matter here?

Jan

> + * The return value is 0 if the list was processed, and then errs[] holds the
> + * per entry results, or a negative error. The hypercall returns -ENOSYS where
> + * it is not implemented, callers must fall back to XENMEM_remove_from_physmap.
> + * Processing is not transactional: a negative return may follow completed
> + * removals, including a chunk whose result copy failed.
> + *
> + * arg == addr of xen_remove_from_physmap_batch_t.
> + */
> +#define XENMEM_remove_from_physmap_batch 29
> +struct xen_remove_from_physmap_batch {
> +    /* IN */
> +    /* Which domain to change the mapping for. */
> +    domid_t domid;
> +
> +    /* Number of pages to unmap. */
> +    uint16_t size;
> +
> +    /* GPFNs of the current mappings of the pages. */
> +    XEN_GUEST_HANDLE(xen_pfn_t) gpfns;
> +
> +    /* OUT */
> +    /* Per entry error code, 0 on success. */
> +    XEN_GUEST_HANDLE(int) errs;
> +};
> +typedef struct xen_remove_from_physmap_batch xen_remove_from_physmap_batch_t;
> +DEFINE_XEN_GUEST_HANDLE(xen_remove_from_physmap_batch_t);
> +
>  /*** REMOVED ***/
>  /*#define XENMEM_translate_gpfn_list  8*/
>  


