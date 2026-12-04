Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA9C606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 02:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pIpAz9EG
Received: from list by lists.xenproject.org with outflank-mailman.1513545.1705121 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZJIT-00073l-Og; Fri, 04 Dec 2026 02:45:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513545.1705121; Fri, 04 Dec 2026 02:45:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZJIT-00073e-Lw; Fri, 04 Dec 2026 02:45:17 +0000
Received: by outflank-mailman (input) for mailman id 1513545;
 Fri, 04 Dec 2026 02:45:16 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xZJIS-00073Y-Od
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 02:45:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZJIS-000GVB-5Y
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 03:45:16 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b1228bf-e002-0a2a0a5209dd-0a2a4501e7c4-34
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 03:45:16 +0100
Received: from [209.85.128.170] (helo=mail-yw1-f170.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b12293b-5bcc-0a2a45010019-d15580aad9b1-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 03:45:16 +0100
Received: by mail-yw1-f170.google.com with SMTP id
 00721157ae682-8b595601695so4690457b3.3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 18:45:15 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796352314; cv=none;
        d=google.com; s=arc-20260327;
        b=jgG+6FogcbRvApA1rHjxP+WV7udrdD2JQ3dre5TAfUQREhF1QUASY4lADuGnCDNwWh
         YIGxTtt48a9EX4E+snPtD77m6jqiikYqbOuwXSFa3SXHCtBC3nn1ejJ/uQclXTdI/Fea
         XYPmMfHSPVhK8ckxFw2yrBuOEggk/xght987S9kOKXCCXB4s47LoDMMcd4HkYSQaf4Ry
         2z3rzLJDjs+Wr70xP3n9F8ldYLLXjiTGGL+GuwNzoXwTf+tiUsjGVP4BdnVYbkypyavL
         3wrAcuVNwun4erIo1mIc5Obtg1wOZif7vQM+xjNqg5rDZcbug3C8/ps7jrzFYhW5eKwC
         6qFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/6edtUUEX7d1h6V2UDtmzDE2fM2y1zApH61wPRQgOJw=;
        fh=s0jj9NCQJCHGxRSqYVs1l7k0YfT1hsJTj4jfEvIV2eg=;
        b=brf8WKzP00NPzv8Q+W1REeTrifctRofBHQEoyStChcg1l5Jb8YgPcScxe8wALoaKQV
         KIGNqzkZSeZMKLT3HDQ4mzonsCQxnvSaY7wR6unQN71Pxz7PihdTggEFVtymc/nqCgzg
         p8yTQHK9jITBYSBqMqZGj3i9AKqkhr5HWCfZwTRv67O4MsKWH/SU/fyaOOUOVtkavMOc
         DSZiowKhxslse3eT9YickSgAB0WLn2gclX34I1Om06Rc3GxnGAhKUuQBP4UofYODU3Mw
         DKUp/bF8k/7DgIzS76WvOxoJH/RQRD+recOmf/ZJLteigCpaM/8yE9eG8eAp1L8KeQ5/
         /8wA==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796352314; x=1796957114; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6edtUUEX7d1h6V2UDtmzDE2fM2y1zApH61wPRQgOJw=;
        b=pIpAz9EGfMk6xLNvodTj1WG33ODbS9f4tvexErtMMJVT0EA9d6qbLYSIv1shrAsFkO
         IcQ1MMvLp3nWOz2b28Y4TJ9bUGC/9Xbrho8xUHjJqfZ3G0u54E3j3GfHTs12szqeR3Pk
         szKURwNhfSoXCzTc2VZ9cIbywKFrmo8ZY/P9p7Ji6P/k1rRuWULw7z8/YSEVp1XEF3ut
         BQq7d10AKn78Boi1tw2B5luCD4XXccOOz0jhsKOMRcYbGNdDuZqwGGeXdlzFareamuW6
         lhO/O61emQDE/reEKvG1PTaMDBdKup/C4HyxX7Tcasnty8AdhcSblnQ3MHNxs2+ZQijO
         i8uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352314; x=1796957114;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/6edtUUEX7d1h6V2UDtmzDE2fM2y1zApH61wPRQgOJw=;
        b=nvqR5AHCbT6SyNJGiTI5j0CqKJkNSYO1rcX5HlGezTaKnAzOfssUtTtw7clnIIylV0
         L7yHxWicZOy8SCRIr/f3JF4ibDR6TIqFXI3NE4EHpcsQ45VgGVw6Z+gJn5Q1hFfwOMYj
         PrJjmXozaQakwGEuNf6sUYGgxdjQO+dNV4ZIv5EDv3WvSQMAewu6ym9KO+wpJan26F8M
         ySjL9SiniIp2z8fBegFTXQ1eMz8xXIkWgdB2uIrAmFAz0kPj5Azo3lm65QVhNIG5K1y/
         RGxGFJakSF03Jb7AoNd3LFAWhIQtA/2poRZvQNTBRC0Xg5d7ZVSA2r+4nGNuw5cbt1zc
         uzqg==
X-Gm-Message-State: APuU4Z/mFwoneQfdsRPxn8cSLWbo0oaeVM4uj2x5gSAu6pbQRFXoiqRU
	z9nncoHT9Ot/3Sfjb8Z+wzpbQvnco6lH7ISKSeZelv2cgQ44s82K/Q6TCUnSFmil5R1kPZxANvo
	bVaz9ZjTjWdyqH6R1MkGLfiuAamOdlPo=
X-Gm-Gg: AZFdTZezUjqQOEkvaJzLFlOg80MsW/DTDBvXWBr62mbcAp4oY4lV07mCVG5ph0rJ0/n
	4HcZM9hO7xF4QcR/4YP+S8xSNIfopYvZxhHSK6ppuRSyTjSipGkB5UoC84ldjhX6uk6IPboFT5W
	+4HD8QCsbaAzbyY7o/S8rjXDc46Dyss3B6PhONqlCewF9ccniVssf2k0kxPZrYXe1+I1zR95BF4
	Z3a2IhFpd7L2Jnkh01+CaI/J/hwHPJmdy2L6Mn5TxyJnKWAuQL+X8kelv4DWi+7XiwNOv1FQg5D
	P0zlbDvZeu/QWAOBHLO5myfVgt6jNlIloxYuuoi6KcCgdBTibiWk6+w6DbV0JncLR+P93MZK34H
	YdM+Ymz+8+0woS7bbxQW5yXAI9LH5DqFS4wfJTvJZAj0qq//3QYBfYVyX+ij8DDv4vD6e
X-Received: by 2002:a05:690c:789:b0:8b3:3965:a54a with SMTP id
 00721157ae682-8b660d5322cmr3668827b3.38.1796352314335; Thu, 03 Dec 2026
 18:45:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203035159.374049-1-deepakdas.linux@gmail.com> <fadfc9e9-5888-421c-8123-61a407d8bec1@amd.com>
In-Reply-To: <fadfc9e9-5888-421c-8123-61a407d8bec1@amd.com>
From: Deepak Das <deepakdas.linux@gmail.com>
Date: Fri, 4 Dec 2026 08:15:03 +0530
X-Gm-Features: Aa3M54qSBixVavswVgSv32A61C1ykdwdEctxgNped8hPNkaqHltvk8_c30D6pZQ
Message-ID: <CADkO9SOR0QN6tDC304NT8oCXS_HquZO_JyAT_A1qo3Brnb+_sQ@mail.gmail.com>
Subject: Re: [PATCH] xen/arm: Do not expose Cortex-A53/A72 PMU nodes to the
 hardware domain
To: "Orzel, Michal" <michal.orzel@amd.com>
Cc: xen-devel@lists.xenproject.org, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
X-purgate-ID: tlsNG-d62444/1796352316-4EB465FD-6760548D/0/0
X-purgate-type: clean
X-purgate-size: 2472
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 14:01, Orzel, Michal <michal.orzel@amd.com> wrote:
>
>
>
> On 03-Dec-26 04:51, Deepak Das wrote:
> > handle_node() already skips the "arm,cortex-a7-pmu", "arm,cortex-a15-pmu"
> > and "arm,armv8-pmuv3" nodes when building the hardware domain DT,
> > because the PMU interrupt is a PPI, which cannot be routed to a guest.
> >
> > Device trees often describe the PMU with a per-core-type compatible
> > instead. The Rockchip RK3399 has one PMU node per cluster,
> > "arm,cortex-a53-pmu" and "arm,cortex-a72-pmu", and each references a
> > GICv3 "ppi-partitions" child node. Those nodes are copied to the
> > hardware domain, and map_device_irqs_to_domain() then fails to route
> > their PPI ("IRQ can only be routed to an SPI"), which aborts domain
> > construction.
> >
> > Skip these two compatibles as well, in the same way as the existing
> > PMU entries.
> >
> > Found while bringing up Xen on a FriendlyElec NanoPC-T4 (RK3399).
> >
> > Assisted-by: Claude:claude-opus-5-5
> > Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
> > ---
> >  xen/arch/arm/domain_build.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> > index 57473507fa..45d6ad102f 100644
> > --- a/xen/arch/arm/domain_build.c
> > +++ b/xen/arch/arm/domain_build.c
> > @@ -1520,6 +1520,8 @@ static int __init handle_node(struct domain *d, struct kernel_info *kinfo,
> >          DT_MATCH_COMPATIBLE("arm,cortex-a15-pmu"),
> >          DT_MATCH_COMPATIBLE("arm,cortex-a53-edac"),
> >          DT_MATCH_COMPATIBLE("arm,armv8-pmuv3"),
> > +        DT_MATCH_COMPATIBLE("arm,cortex-a53-pmu"),
> > +        DT_MATCH_COMPATIBLE("arm,cortex-a72-pmu"),
> >          DT_MATCH_PATH("/cpus"),
> >          DT_MATCH_TYPE("memory"),
> >          /* The memory mapped timer is not supported by Xen. */
>
> I don't understand how your problem/description can lead to the failure you
> mentioned. We don't need to blacklist PMU nodes anymore because we have a check
> down below to see if the node uses PPI interrupts. It it does, we skip it
> anyway. Also, I don't understand what "ppi-partitions" has to do with all these
> given that it only impacts the number of interrupt cells and is used for PPI-CPU
> affinity.
>
Hi Michal,

Yes, I overlooked the check which prevents any device using PPI interrupts.
Please drop this patch.

Thanks,
Deepak
> ~Michal
>

