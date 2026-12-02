Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6459606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:06:33 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1509783.1702403 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhEC-0006sw-ST; Wed, 02 Dec 2026 10:06:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509783.1702403; Wed, 02 Dec 2026 10:06:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhEC-0006sp-PQ; Wed, 02 Dec 2026 10:06:20 +0000
Received: by outflank-mailman (input) for mailman id 1509783;
 Wed, 02 Dec 2026 10:06:19 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien.grall.oss@gmail.com>) id 1xYhEB-0006s6-8F
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:06:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYhEA-00HDMs-Ku
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:06:18 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <julien.grall.oss@gmail.com>)
 id 6b0fed94-2eae-0a2a0a5409dd-0a2a45099030-14
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:06:18 +0100
Received: from [209.85.128.44] (helo=mail-wm1-f44.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <julien.grall.oss@gmail.com>)
 id 6b0fed9a-be1a-0a2a45090019-d155802cc1e1-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:06:18 +0100
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bb606491faso66031075e9.3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 02:06:18 -0800 (PST)
Received: from ?IPV6:2a02:8012:3a1:0:992f:cc37:b753:e118?
 ([2a02:8012:3a1:0:992f:cc37:b753:e118])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9846sm1254879505e9.11.2026.12.02.02.06.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 02:06:17 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205978; x=1796810778;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMis/cdXA4HnJAblb3RC7IFVoVliW422v9QTdF3y99A=;
        b=ENBnTMD0wFp6ZeD2b0ZrDD/E+BebgSEKKReqWFDjeI/SyqmRKYV83XIA+nd8c3gOUj
         qcsOYXFOkGOs+bEaWLTSNZQm479qhG7JXIAt/DDqRAQX7f7WykDtS2dapkoAqxqnxual
         pcJj9Y0IC8evS8MwRMrGsZPLqzHOewplbTBngC/EOm7TzF9W/OQeol5an9W58MbB82OE
         74eeYN15s4pin3JY1+N1IJfAgLBuq9PsX2UYUj8bKy1TPeA9yUbRDuOFX1FRZ4scdKKK
         hvXgD9LPsF50EpeG7w30HUxYMXeE6rGyWSwmhEk/Ehvh+1oo1GYuQ9MfQDzE79g99SSE
         iA/A==
X-Forwarded-Encrypted: i=1; AL+hErELykmur7igzA/1DvXNw4oe7nsM4rZqXs6oByUqqNX60wpH9Ua9hvtYZ134B2xzq0jddtEcdrGQIW4=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+Ud4FtwyS3QG7bUsPhed85dg7HXL0ZBFB4sC++2IX/qM9ucgIk
	fIqXCZKBUeFRNk+Lpu0DOwA++gTLjCXRDupaxq1820NV0nnvTcGBYEMo
X-Gm-Gg: AZFdTZckE/gILtbSJP+/reYkIALrzkK7n0+ifT53qrla3Int1odrh7gQgBfEIFMDMSN
	YZ08mCn6G7n37GjE2QXSDqcs5vcAxyQQ4/pLiv11IOOC84US9pHu2l2Y/g0eSgjYZBCixV4EdeM
	gydXWAJ3z6IPnRBmsmuE1mBm+3SGu6Kwtn7A+shIRPMCq1HJOCOvD6Y95GVjYGvn1sY8NlDF//M
	4Gq3xaJQzG72VrMtTCB1BtuIk43kPbIbKF25ExS5kOZ+kW7T4h+J9XJM4R4On/ZGeYvRI+Wk3aL
	YLTCeA+PghBakwkHTbTuw0GexzqIqTHWwSdSZ9MzDfhPcH20eAxmMDtoN5aJQOBzSoLSdw4beC5
	qRDT5OGJgI0jqgZCLu5/xkXkrHoUUjj3ymHOsSFfalYowx9USCK1JunlKM1c8S3EHWrEpzqFuaY
	rRZjSdyceGMflvI7/hvzL/pM2IYngOa5ZdYnLcX3/o9GiimV3QSyQQSDLyjygB+c4VvOr+OFWyP
	YGO15+KALFQybDBh3VoCUc3u1YpBFZerMjUPkdgi8MGgjBv2vHfNevGrJ3qRYBBVCPnTp+z9pW7
	q4rlbol03LpBSwaiGfj9bJyDOfr/rp6DXErWrQk42rggLK2gydZhWOnl65PW1wj+JmKvGu7ahKG
	/xoNcXw==
X-Received: by 2002:a05:600c:4e0d:b0:4a5:e6fd:65e5 with SMTP id 5b1f17b1804b1-4bb88922a67mr749848805e9.31.1796205977851;
        Wed, 02 Dec 2026 02:06:17 -0800 (PST)
Message-ID: <4f2643a0-4f1e-430e-8a95-384d540eec84@xen.org>
Date: Wed, 2 Dec 2026 10:06:17 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] xen/arm: p2m: split level 1 foreign superpages for
 preemption
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>,
 xen-devel@lists.xenproject.org
Cc: Luca Fancellu <luca.fancellu@arm.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261130164324.47726-1-gabi.qs.mail@gmail.com>
 <20261130164324.47726-3-gabi.qs.mail@gmail.com>
Content-Language: en-GB
From: "Grall, Julien" <julien@xen.org>
In-Reply-To: <20261130164324.47726-3-gabi.qs.mail@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1796205978-FC212034-BDB1BD18/0/0
X-purgate-type: clean
X-purgate-size: 2866
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gabriel,

Thank you for the series.

On 30/11/2026 16:43, Gabriel Quintáns Souto wrote:
> Static shared memory can create 1GB foreign mappings, as
> p2m_set_entry() picks the mapping size based only on alignment.
> p2m_put_page() doesn't have a put for level 1, so the references of
> such a mapping are never dropped, the pages are never freed and
> destroying the owner never completes.
> 
> Putting the references of a 1GB block at once would take too long
> without being able to preempt, since relinquish_p2m_mapping() can only
> be preempted between entries. By changing the order to 2MB,
> __p2m_set_entry() can split the superpage and therefore put 2MB
> blocks, allowing the preemption check in relinquish_p2m_mapping() to
> work properly. For that, the check also needs ">=" instead of ">".
> 
> Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
> ---
>   xen/arch/arm/mmu/p2m.c | 19 ++++++++++++++++++-
>   1 file changed, 18 insertions(+), 1 deletion(-)
> 
> diff --git a/xen/arch/arm/mmu/p2m.c b/xen/arch/arm/mmu/p2m.c
> index bc6d196..e7a27db 100644
> --- a/xen/arch/arm/mmu/p2m.c
> +++ b/xen/arch/arm/mmu/p2m.c
> @@ -1595,6 +1595,13 @@ int relinquish_p2m_mapping(struct domain *d)
>             start = gfn_next_boundary(start, order) )
>       {
>           mfn_t mfn = p2m_get_entry(p2m, start, &t, NULL, &order, NULL);
> +        bool split = false;
> +
> +        if ( p2m_is_foreign(t) && order == XEN_PT_LEVEL_ORDER(1) )
> +        {
> +            order = XEN_PT_LEVEL_ORDER(2);
> +            split = true;
> +        }
>   
>           count++;
>           /*
> @@ -1602,7 +1609,7 @@ int relinquish_p2m_mapping(struct domain *d)
>            * foreign mapping.
>            */
>           if ( (!(count % 512) ||
> -              (p2m_is_foreign(t) && (order > XEN_PT_LEVEL_ORDER(2)))) &&
> +              (p2m_is_foreign(t) && (order >= XEN_PT_LEVEL_ORDER(2)))) &&
>                hypercall_preempt_check() )
>           {
>               rc = -ERESTART;
> @@ -1621,6 +1628,16 @@ int relinquish_p2m_mapping(struct domain *d)
>                */
>               rc = __p2m_set_entry(p2m, start, order, INVALID_MFN,
>                                    p2m_invalid, p2m_access_rwx);
> +            if ( unlikely(rc == -ENOMEM && split) )
> +            {
> +                /*
> +                 * Shattering the foreign superpage needs a page from the P2M
> +                 * pool. If none is left, remove the whole superpage at once.
> +                 */

Wouldn't this re-introduce the long running operation you were trying to 
prevent?

But I think it is not great to require memory when tearing down the 
domain. I would prefer if we consider dropping support for 1GiB foreign 
and always force mapping with 2MiB.

Cheers,
-- 
Julien Grall


