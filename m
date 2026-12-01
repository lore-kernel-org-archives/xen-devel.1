Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B853606A32D
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAyXa+V5
Received: from list by lists.xenproject.org with outflank-mailman.1508379.1701291 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYK76-00086V-Go; Tue, 01 Dec 2026 09:25:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508379.1701291; Tue, 01 Dec 2026 09:25:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYK76-00086O-E1; Tue, 01 Dec 2026 09:25:28 +0000
Received: by outflank-mailman (input) for mailman id 1508379;
 Tue, 01 Dec 2026 09:25:26 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xYK74-00086I-FR
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 09:25:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYK73-00DS3k-Rt
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 10:25:25 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b0e9282-e002-0a2a0a5209dd-0a2a4507af2e-20
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:25:25 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b0e9284-b4ea-0a2a45070019-d1558030b513-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:25:24 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso55706225e9.1
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 01:25:24 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8526cbd0sm1341272315e9.0.2026.12.01.01.25.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 01:25:23 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117124; x=1796721924; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MmbLGhDcMskQwCoxICrNOF8FFb55WjfadzwnFuKiYlA=;
        b=wAyXa+V5pIP6sSPv9jUr9Gi7+2G98MbwrP6PX45XWXCsP58l5eseQC4pBV52v4qaQt
         ZDiN4gMdr7VK6W3kCLDEo3lZVSHWizDznd70xpfUdt6C+N1Ebzl1rNGBrANX5qK55nTu
         h69EZlLa52vJ+PggS94rjwrXM19UdPl2nUAY9cnUfddWcFz9CbaX6VmjrqlAAQ3V1pDm
         PrJj7/TU2kEEoP8U2QGAbmXvXOpDGgiBZxsIYL+OBS1oreW7n2xZFKgd2a2R1D6RvNBk
         V6fq0wMRdTk+06wWzd1cEqlKV2GOTIOFRVPg/ow0f2NBRpxSwY53oOLmUTGCDowv+DYj
         RtVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117124; x=1796721924;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MmbLGhDcMskQwCoxICrNOF8FFb55WjfadzwnFuKiYlA=;
        b=bTR4ijJ9/Yv+B3ckngMpcjWlvoO1qwV6H2StUL8ZQAanvVLQ0jGe76o/v1jBHARLFb
         dvScLEro0ZX3t6EzQ6DiM4qvRsagSzvC/VdhsTs53LLVoGhhA3levYNlSq/zOMyNpw2L
         rgXkJ4otfvZ2LjIVVRR7JyYDDwv4649vP4hfl1twrLuRFhIggXZ96q6uNJExC0eWHPqx
         0k/Pr2RdgoQ8tnVMB7x8OYXFyxAqVlpUUIcWhmzvtrRudk5HLTRSb/ySZnNEzs22HbLW
         jdSQFoUKC0cmrsDmdlvImsYv5/HgCbuaC3XBvzTfnY/aTxbuk62TVFDfm5obTQU1rMxH
         xWMg==
X-Forwarded-Encrypted: i=1; AL+hErEYyHKDBL01rnEd4pd1eBPEpt9703/nzYQWnsxCbc3x+7+jiBPKNO55VcoRxLXq4CSe5NH5/rNPMwM=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/l8s4kQnyi93tFQ44j4ptz4kJ/sL/fydTbLTVMOJphi2cniie1
	quIQLnpXcKV9tsKQ+WwWWnRndCxOHn4fp0/LCEVgrRZL5ZuAqgREONDx
X-Gm-Gg: AZFdTZfhCq3ccexVzPeKajAkPnViYK02hzFVtGsoygFey1u+kp2m+cJjDgOI/V0S0WF
	wXrIB4oIZgPButJQZvVF4C+DeqPzQSTvew1i2SZFAOtnciCX5rMcupJ7riFR6MkOILvsB5hmKAS
	Mw05q1TgtNi+uK+4Jt363cgk4l+9lp5r+vLn1mFQr3aD9RdhbeWJlZESthAMYDrQhihgQEXsKdJ
	PzJzNABIvrs5DuURmfEnzG5XbBVveSYrtwYb/oB0jI61buqHJi+wBXy5nmvcl9XR/bMdx6nd1D2
	cQk1MPPl+9rcZ7ciRNyiHwclDH0oANYoY+og0n54gb5ak4mr/SXrSBYDgSVQrjcdshl4GSlkyll
	LTOVoanfKs9UbwPBVM/ZU4DIicf6Aoj39rQ39NMJA2ZeoSX8JmjxZ18JlVMGCHsqi2xHrFlPpC6
	VWtKLJUXgO7QVWePOyhBwp+XBftI/t2uuvcXlQAbxQKpA1uaV1UT+I37fx/ilJYJ6sVsD0yJMVD
	LUsPqLD3idjPJ9FRYwp3TLcPQ9NtBlIiuIxM3VCoc8DleRKpb/lzUKCjkpw1m3y2QDb/tyhOUs7
	qHr38ydXJXj63HTgZk8V7f5cYyDccQu7EmTSLcy0jBJHRYomTqnJB7w8L2wGcFsvnrGeTQqJvr4
	95M7bqbZUVzxi/dco4kp5Og==
X-Received: by 2002:a05:600c:3547:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bb88809795mr747501125e9.16.1796117124020;
        Tue, 01 Dec 2026 01:25:24 -0800 (PST)
Message-ID: <b2e61558-ba8e-4f19-b6c6-61d7250bc5bd@gmail.com>
Date: Tue, 1 Dec 2026 10:25:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] memory: check incoming GFNs
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Community Manager
 <community.manager@xenproject.org>, George Dunlap <gwd@xenproject.org>
References: <b159ce46-34a0-4d92-a629-1f35572cfb19@suse.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <b159ce46-34a0-4d92-a629-1f35572cfb19@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1796117124-A58C1AE4-079B080C/10/73395122804
X-purgate-type: spam
X-purgate-size: 6968
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/26 8:32 AM, Jan Beulich wrote:
> P2M handling (for translated domains) is at best undefined when passing in
> GFNs which aren't aligned according to the requested order: Commentary in
> the public header says extents ought to be aligned to their size (which is
> expressed as a page order), yet this alignment requirement was never
> checked. The lack of such checking has, for example, led to XSA-388.
> 
> While for non-translated domains the same is stated for the interface, the
> effects aren't quite as bad, as PFN space there is purely a software
> construct. Domains are possibly able to utilize present behavior; in fact
> XENMEM_exchange is (was? [1] addressed at least one such case) known to be
> used in such ways (e.g. by Linux, at least up to a certain point).
> 
> Thus check that for
> - XENMEM_populate_physmap incoming GPFN ranges are suitably aligned,
> - XENMEM_exchange against translated domains incoming GPFN ranges are
>    suitably aligned,
> - XENMEM_decrease_reservation and XENMEM_exchange incoming GMFN ranges are
>    suitably aligned,
> - XENMEM_populate_physmap and XENMEM_exchange against non-translated
>    domains incoming GPFN ranges pass VALID_M2P_RANGE().
> 
> In memory_exchange() go farther than merely adding checks: Restrict the
> scopes of the two variables such that it becomes more clear across which
> range of code the validity checks actually apply. Also don't limit
> checking there to non-translated domains (as of now steal_page() would
> prevent things from working on translated ones), to avoid giving bad
> examples or leaving latent traps.
> 
> Furthermore, covering translated domains in memory_exchange() is forward-
> looking: Right now steal_page() prevents (successful) use of that sub-op
> by such domains, but there are intentions to relax that.
> 
> The one in-tree caller affected (by the populate_physmap() change) is the
> PV domain builder with vNUMA. It asks for 2M extents from each node's
> start, so a node that doesn't start on a 2M boundary is now populated with
> 4k extents. Such guests will nevertheless build successfully.
> 
> [1] 9074c79b62b6 ("swiotlb-xen: ensure to issue well-formed XENMEM_exchange requests")
> 
> Fixes: e4dfe0cdba5e ("Replace dom_mem_op hypercall with memory_op hypercall with")
> Fixes: 6f8668f57256 ("New memory hypercall 'populate_physmap'")
> Fixes: 516250dac6a8 ("New memory_op XENMEM_exchange")
> Signed-off-by: Jan Beulich<jbeulich@suse.com>
> ---
> I'm not sure at all whether for the direct-mapped case the checking in
> populate_physmap() is appropriate.
> ---
> v3: Refine description and ChangeLog entry. Introduce VALID_M2P_RANGE().
> v2: Drop the paging_mode_translate() part from the two GMFN checks.
>      Tighten the GPFN check in populate_physmap(). Add ChangeLog entry.
> 
> --- unstable.orig/CHANGELOG.md	2026-12-01 08:26:28.804131096 +0100
> +++ unstable/CHANGELOG.md	2026-11-17 13:45:56.000000000 +0100
> @@ -10,6 +10,9 @@ The format is based on [Keep a Changelog
>    - XEN_DOMCTL_DEV_DT's, FLASK_[GS]ETBOOL's, FLASK_CONTEXT_TO_SID's, and
>      FLASK_DEVICETREE_LABEL's input string sizes need to include the nul
>      terminator.
> + - XENMEM_populate_physmap, XENMEM_decrease_reservation, and XENMEM_exchange
> +   now check input frame numbers more strictly (the former two in particular
> +   for alignment according to the indicated order).

XENMEM_exchange now also checks alignment (input GMFNs always, output
GPFNs for translated domains), so "the former two" reads a little
inaccurate to me. Maybe something like:

  - XENMEM_populate_physmap, XENMEM_decrease_reservation, and 
XENMEM_exchange now check input frame numbers more strictly, in 
particular for alignment according to the indicated order (for 
XENMEM_exchange's output frames only when the target domain is translated).



>    - On x86:
>      - XEN_DOMCTL_ioport_mapping no longer implicitly grants or revokes
>        permissions for the port range in question.
> --- unstable.orig/xen/common/memory.c	2026-12-01 08:26:28.804131096 +0100
> +++ unstable/xen/common/memory.c	2026-11-23 10:57:30.000000000 +0100
> @@ -41,6 +41,18 @@
>   #include <asm/guest.h>
>   #endif
>   
> +/*
> + * Note: Only evaluated for non-translated domains, i.e. the fallback only
> + * needs to compile okay - except for x86 all ports only support translated
> + * domains.
> + */
> +#ifdef VALID_M2P
> +# define VALID_M2P_RANGE(gpfn, order) \
> +         (VALID_M2P(gpfn) && VALID_M2P((gpfn) + (1UL << order) - 1))

Nit: (1UL << (order)).

> +#else
> +# define VALID_M2P_RANGE(gpfn, order) ((gpfn) != INVALID_M2P_ENTRY)
> +#endif
> +

[...]

> @@ -853,6 +880,8 @@ static long memory_exchange(XEN_GUEST_HA
>           /* Assign each output page to the domain. */
>           for ( j = 0; (page = page_list_remove_head(&out_chunk_list)); ++j )
>           {
> +            xen_pfn_t gpfn;
> +
>               if ( assign_page(page, exch.out.extent_order, d,
>                                MEMF_no_refcount) )
>               {
> @@ -889,6 +918,18 @@ static long memory_exchange(XEN_GUEST_HA
>                   continue;
>               }
>   
> +            /*
> +             * PV domains are known to pass arbitrary PFNs into this hypercall.
> +             * Therefore we cannot apply the alignment check there.
> +             */
> +            if ( paging_mode_translate(d)
> +                 ? !IS_ALIGNED(gpfn, 1UL << exch.out.extent_order)
> +                 : !VALID_M2P_RANGE(gpfn, exch.out.extent_order) )
> +            {
> +                rc = -EDOM;
> +                continue;
> +            }
> +

I'm a little concerned about where this check is placed. By the time we
get here, the input pages of the chunk have already been freed and the
output page has already been assign_page()-d to the domain. Taking the
"continue" path then leaves that page owned by the domain but neither
entered in its P2M nor (for PV) reported back to the guest, while the
chunk as a whole is reported as not exchanged even though its input
GFNs are gone already.

I realize this only hurts the misbehaving guest itself, and that the
existing -EFAULT / guest_physmap_add_page() failure paths end up in the
same state. Still, for a plain invalid argument it would seem nicer to
fail cleanly. Would it be an option to also validate the chunk's output
GPFNs before the point of no return (i.e. read them once there purely
for checking; by 'the point of no return' I meant "* Success! Beyond 
this point we cannot fail for this chunk." in this function), keeping 
the check here only to cope with the guest changing the values in between?

>               mfn = page_to_mfn(page);
>               rc = guest_physmap_add_page(d, _gfn(gpfn), mfn,
>                                           exch.out.extent_order) ?: rc;

~ Oleksii

