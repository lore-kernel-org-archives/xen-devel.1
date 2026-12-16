Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BEF606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=E0Lv9bok
Received: from list by lists.xenproject.org with outflank-mailman.1533931.1715535 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdkPg-0001a5-1k; Wed, 16 Dec 2026 08:31:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533931.1715535; Wed, 16 Dec 2026 08:31:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdkPf-0001Zy-VI; Wed, 16 Dec 2026 08:31:03 +0000
Received: by outflank-mailman (input) for mailman id 1533931;
 Wed, 16 Dec 2026 08:31:03 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xdkPf-0001Zs-3n
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 08:31:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdkPd-000JM2-MQ
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 09:31:01 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b224c45-bab6-0a2a0a5309dd-0a2a4501b50a-2
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 09:31:01 +0100
Received: from [74.6.129.41] (helo=sonic301-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b224c44-5bcc-0a2a45010019-4a068129b2c9-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 09:31:01 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic301.consmr.mail.bf2.yahoo.com with HTTP; Wed, 16 Dec 2026 08:30:59 +0000
Received: by hermes--production-ir2-7c4859dc89-w8xzb (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID fd1f1a10c608c2d279acc2df3e3de624; 
 Wed, 16 Dec 2026 08:30:54 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1797409859; bh=6G5AdgEPD3ULxqgUraW0D+3cjHqJ1bjHLpBYE/HiMuo=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=E0Lv9bokd30UgP5rX4YdypxkODD5c6A6uFZRJA7hMJU+GF+KepZu4zhYKVgax8Fe0UlqnkwTJHl
 1fxf7qYMfTccVtJDjZYnOrG/Z8jbckpHRnv++DrAIXpAgs+NORYLihj64YAffgoVgipOgO2QKkjPw
 5z2ESGbNgor7+1aQ6yfLrEjHZO4ePpHuL6CPQx8OrXFUf/HMJo8ZLfDKKcdxA1WKXu0AM6EatTdL8
 kEXc9TdWFyNYpBWRp7ivxfNMwKkWgYWarK/AEp58fDqz8nIykJWmX0Zg+tn9i8RSLcV4TNcyGaFBz
 PgkMw98t/bxd7XdmahS20G+6mgVGBIUF/BPw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797409859; bh=yzDXsXc9LvnfLhaFonWUy0uUg173VmaZcjn1vbWN0nk=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=JvxtuMdKmVDYtH5Y9ixrSXEXRjm
 aa8QCQFjpEp3EldYcJr5WdLjV7Jy5rrpbD8di4A67tRZNedfNBldaHSE1ersBfoGrLe53PUZurj5v
 3r0xO2hfEsojEBVNcQSCffpWEa908FJ3SwPNpHTXoD0E+9rY+GkI/F9m6D2VTnolcfOoeIhsZGx9N
 mDB7KaAQdKMWNYuXD2HCipGwsXm1omJ6wCdvUa86D9zXnVjifmDHKJbToWsKVWDXrFxKD3bCwmNL9
 U3cabj81jiXPy13E/EEkRp+XB+jJr6leHSINI2IrwgS4GakGG8msbbwLKyzP4DRT4nVWeEFJVuKGb
 vW1tqrQ==
X-YMail-OSG: NZomngwVM1nEbZ2nEpA8GXUgPflH0ERr0nKLKZQ1AF__hl_Rw5kBgDoPQ8wy5dn
 4k2neCn.w2qFv1liHdminINJHU0e0.xUz_4FmoZ4TkzEQJJIa.05jih3cD6FzAcvcMR7EbkS2_c.
 DOez2F2XmAyWcjS57OY11mv1KEw_lMx83XgqczmC13W9OgWttKNRRlx4bravP9021mAThYI16oz2
 IjXsOgkhhX5enFW_X2s21Z.ArRW1o2O3nMEy3OdFH.uWR173Y6UTS8fMQGeTKbkClahnc98NG.cX
 EYFUPr5Ow94GAdK7MAcMWurs6.NrjUzoIr6HMmIp3qyHQrtV2eO5Uo4K0BIllP9mCg2K5_A38Zm1
 tUmaQrrqkf.TdL3Tw9yAlTn.F9Pq3bYte_4Ter85OW836KFfdjmTWUOfKeDf4CLtY8v8qANh4YDT
 KCRPRKrOQTjcu.3Vy8UNo4x_GiOzl2ZWbWwo5QXYiUtcnJxfvuEerktd6R8NqUARdBZtr0XOeAht
 IcUBy3LoqrO46NBMzQRnxUv99qbmOLPo1tYmTC7m5O9..tWNLEggjwoZUln62jiN_2argsWyXJVF
 fBw6X1zjeb1JKu_l7plxTrP6Z1qAlyKgGXCBflxcZLH.SD1oWuVNkOMvGYJqxRAhMJnnIWPCFXpe
 w3JF1EJ2_4pLdq7OZdltVJJbibsrGVD._SQUm87Uv5O.gzos8MI_CCZbNXEBwMXbGtEPMSv9oT5F
 qjvtifoLPUZBTfIV_Aj3wDLLJjVYgE9VnAWCkOG2wYmHMQs3juBMHd.B97NqDfa5VnaQXqGPuikd
 ifqQ_EQz5Vogq9JBjkqjVsuNXdeT7Cim8ZqDqjErHIljOv4z49ANpPS1w1zy3wIU5TQ3mU.rLqnR
 P5YdFdC8BJyrxbFW01Z8tQwI0WhqfZy0G8THqfRhx.MX9jP.uzNRA9bECETslnAPFsvRwT0qJYL8
 98hS1By1vwcgcCTlQt.5igA.bDMJR5FvXHCQZVn.hUSDmXpR2Nwcb2DoXLNpylthKWksiT9Qxe46
 Jo_w4Qcmqx3_6Pqge2mc6b69_XmpglxGoRN20zPEF_JkgS6sTWWJAAAspRq9Sy5mFJ9dUfkaFcNb
 5iObnTe5tSoXJRCeRImsYFCNK_c.bELK5VrnWqrd4HnrfJu.I7w1_tdSkPNlEstfqqIkj0C0BuV9
 0mNqXw9VbjXnznI5G.bSZ_TEd.JL_zfiEF4VAtNPyeqcps4aEvP_NllKwO9PUSTxDcW.nG1xR2z3
 HJTwimv65T36b6jGlCVMbTBD9gLisoeuPaOkmNV1MY39Unkafr1f2CzEXCi_swYxF.QLzkPYU9QE
 WQsl2M6vPfxTrLbxfbOq5rSbhdTZiMEx.IcJ7V1MPHRlh2tuVf2Nj4zduNut.CGDqmMCtJQYbujZ
 uWT9YTv4xkjJgZLI6pQ.6HNGAjZW4_fqbl0pT06gff1cZprr5av9wapNYR3jUQ118q5s3RuAQSEA
 X2m._6mpcUo.uINiSvf1XORoGDIB3ng6lXqg4HUOgrk.Jm.EZg5MhPESdgd4Bvq.MgjYUhgGGE67
 9iMHKb6nCyTmtbw4jICB19wnSorB7_FLAqVgFEyNRqXFzcvc.youzA_aQmP2iBDMbKjp_Fp2IH37
 fE906.1AD_MZLwToMihPaB3WKKzQbL_Nqf1IyT0oaQeNpk1a_E.W4m_BJUeGmyCubPj2wdCHuFU5
 tCI9jahHzmiStNEA2K_SQ_qtIGdvGvxVy.nTFw5cNVIxm_HlZONw9kfL_wdy7zSCdOMWTrwHj.Um
 i2Rg2Oug57vt3yiMxU8S37SrldI4OyyryPGA67byzvRsnJfzpuu5kEufvHSJSUZ56wtdWr2xS_vn
 XxldetpQqX2xiCWEeZw1PDjA9hHzP8z0S.Zm4aeqg8oybhV1XeMEbAPv4fIgHxh6n8kqS_uvqpEJ
 ICovOnv8xtAsvgr5GhH1xUFmUgkU.6Ssho_b3reDLX0WlPBNDBuMMbJHEhS0oqybNydp8JhUwO3d
 xL1K0IW19qmE.Cysqkt2OX0uTjXZLSNxy9LeirPJ5kRqjT74Hh35JFdRDe1Aymdz1dKcPNS68LqF
 ApQYHhI_9TTkaYubzXATfxaMo9eHXsBF58YRp5d87RXDh89mHU7ossXnjmEJeAe1.O9wQlP4beM8
 jqA65xIoHGaOqmDjcIR70OwJBhZ6NR4ay4WYe7U_ibS2kfo1gPh.06LpCAd8E3YT1vxEf2GfdP8C
 48XsLPmJBGWDcalhqN5vvUxRugv67qo2EozpuDrVPibpoZ5tEmraoNnZf9Rg-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 511a58f1-87df-4055-ae06-f38bd7248ee7
Message-ID: <881549fb-002b-4b7d-8394-654538bd0e7d@aol.com>
Date: Wed, 16 Dec 2026 09:30:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XEN][PATCH v7 2/2] xen/memory: bulk-copy add_to_physmap batch
 entries
To: Haseeb Ashraf <haseebashraf091@gmail.com>
Cc: haseeb.ashraf@siemens.com, andrew.cooper3@citrix.com,
 anthony.perard@vates.tech, michal.orzel@amd.com, jbeulich@suse.com,
 julien@xen.org, roger@xenproject.org, sstabellini@kernel.org,
 bertrand.marquis@arm.com, Volodymyr_Babchuk@epam.com,
 xen-devel@lists.xenproject.org
References: <cover.1797310505.git.haseeb.ashraf@siemens.com>
 <107114242af652f11d9f6f3d23a6e4b91a140eaa.1797310505.git.haseeb.ashraf@siemens.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <107114242af652f11d9f6f3d23a6e4b91a140eaa.1797310505.git.haseeb.ashraf@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d62444/1797409861-BD0ED5FD-06262208/0/0
X-purgate-type: clean
X-purgate-size: 3599
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15.12.2026 13:11, Haseeb Ashraf wrote:
> --- a/xen/common/Kconfig
> +++ b/xen/common/Kconfig
> @@ -29,6 +29,19 @@ config DOM0LESS_BOOT
>  config DOMAIN_BUILD_HELPERS
>  	bool
>  
> +config XENMEM_ATPB_CHUNK
> +	int "Add-to-physmap batch copy chunk size" if EXPERT
> +	range 1 128
> +	default 128 if ARM
> +	default 1

Why would the default here be arch-specific? The aim is to help nested cases,
so even on Arm the common case may better avoid batching. The more that (as
you explain in the description) corner case behavior differs between the
batched and non-batched variants.

> --- a/xen/common/memory.c
> +++ b/xen/common/memory.c
> @@ -1133,27 +1133,52 @@ static int xenmem_add_to_physmap_batch(struct domain *d,
>  
>      while ( xatpb->size > extent )
>      {
> -        xen_ulong_t idx;
> -        xen_pfn_t gpfn;
> -        int rc;
> -
> -        if ( unlikely(__copy_from_guest_offset(&idx, xatpb->idxs,
> -                                               extent, 1)) ||
> -             unlikely(__copy_from_guest_offset(&gpfn, xatpb->gpfns,
> -                                               extent, 1)) )
> +        xen_ulong_t idxs[CONFIG_XENMEM_ATPB_CHUNK];
> +        xen_pfn_t gpfns[CONFIG_XENMEM_ATPB_CHUNK];
> +        int errs[CONFIG_XENMEM_ATPB_CHUNK];

These three arrays aren't used all at the same time. Stack usage can be
reduced by making errs[] a union with either of the other two.

> +        unsigned int n = min_t(unsigned int, xatpb->size - extent,
> +                               CONFIG_XENMEM_ATPB_CHUNK);
> +        unsigned int i;
> +        bool preempt = false;
> +        int rc = 0;
> +
> +        if ( unlikely(__copy_from_guest_offset(idxs, xatpb->idxs,
> +                                               extent, n)) ||
> +             unlikely(__copy_from_guest_offset(gpfns, xatpb->gpfns,
> +                                               extent, n)) )
>              return -EFAULT;
>  
> -        if ( gfn_eq(_gfn(gpfn), INVALID_GFN) )
> -            return -EINVAL;
> +        for ( i = 0; i < n; i++ )
> +        {
> +            if ( gfn_eq(_gfn(gpfns[i]), INVALID_GFN) )

While I realize you only retain what was there before: INVALID_GFN is
a Xen-internal construct. Guests can't know the specific value (which
we also want to be able to change without altering guest-visible
behavior), and the check is (afaict) meaningless when invoked through
the compat layer. Question is what the goal of this check is, as ...

> +            {
> +                rc = -EINVAL;
> +                break;
> +            }
> +
> +            errs[i] = xenmem_add_to_physmap_one(d, xatpb->space, extra,
> +                                                idxs[i], _gfn(gpfns[i]));

... this ought to return -EINVAL for this case anyway (without then
terminating the batch prematurely).

Imo the check wants pruning in a prereq patch.

> -        rc = xenmem_add_to_physmap_one(d, xatpb->space, extra,
> -                                       idx, _gfn(gpfn));
> +            if ( i + 1 < n && hypercall_preempt_check() )
> +            {
> +                preempt = true;
> +                i++;
> +                break;
> +            }
> +        }

You have a total of three increments of i in the loop. Imo it would help
if it was just one.

> -        if ( unlikely(__copy_to_guest_offset(xatpb->errs, extent, &rc, 1)) )
> +        /* i entries have a result. */
> +        if ( (i != 0U) &&

I don't think a U suffix is needed in cases like this one.

Jan

