Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B44606A325
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=lGiI1tsC
Received: from list by lists.xenproject.org with outflank-mailman.1508758.1701623 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQAx-0005yO-Sy; Tue, 01 Dec 2026 15:53:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508758.1701623; Tue, 01 Dec 2026 15:53:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQAx-0005yF-Q0; Tue, 01 Dec 2026 15:53:51 +0000
Received: by outflank-mailman (input) for mailman id 1508758;
 Tue, 01 Dec 2026 15:53:51 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <luca@edera.dev>) id 1xYQAx-0005y7-0E
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 15:53:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYQAw-00Es6c-Cb
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:53:50 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <luca@edera.dev>)
 id 6b0eed77-8faa-0a2a0a5109dd-0a2a4507c786-46
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:53:50 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <luca@edera.dev>)
 id 6b0eed8e-b4ea-0a2a45070019-d1558030d8e9-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:53:50 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so58455015e9.2
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 07:53:50 -0800 (PST)
Received: from framework13.tail696c1.ts.net
 ([2a01:e11:3:1ff0:831:b00b:e409:f875])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884865b1sm1043191765e9.5.2026.12.01.07.53.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:53:49 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=edera.dev header.i="@edera.dev" header.h="In-Reply-To:Content-Disposition:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1796140430; x=1796745230; darn=lists.xenproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QS+dRDODIN6N3tytA31efW6d9PHvuPVUgwg0JfnjSu0=;
        b=lGiI1tsCDawczXTqQXvGfoQIjBYcdRYMFV8Kgklfr7OuUFflo1N2s9YFpCJB4lMW6n
         kgt59urCXqCAZkv5s0qVJJKmxB0AihrdfrudgtCMYXo5rcgbWcs6M57k2QJi8RRyQJTZ
         TcevdjMs1P0DRGRqrOlYHcAf2vG6UgWymbHkTsIsCojPXhYV8foDMgw1GWu6LZ3IT6Ja
         QjmotYK7uRY3vufm3IDSyBI4KPB8P4mrLBBRDbFUZnje3Az58btvATrZNc2F7a3k4rwF
         gck4C5JAEwlN+QEA3spRBTiPP9dTCMhUoD4draIRgXYo/fHyLazjXsy4Pe8Bso1aYG4r
         elOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140430; x=1796745230;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QS+dRDODIN6N3tytA31efW6d9PHvuPVUgwg0JfnjSu0=;
        b=2Cb04A8nGD5PhjsRyUvY0zAmwclYyt4u/FrWcxZ5FEKfdJHXU1cQ9IThFmxyM4/eP7
         D8p+WLJnNTLeA95cF/14NNOvKAVx29pZgYxK3X0XsggcaOHJyB/wxkYP93nhVbNAOKd+
         jL7i0Fqqs8d7PKvz58v/20PPk9iOVz34O/jlztmVXxsRs8uBO0NxMbJV72DdDTxsSYkk
         AtyjKBlmU1ZkSRx6k5v0gtVjdypHDvFhMpuaRqisvShFsTQ9yIEEelVaZ7Kw+zflz42e
         oINiKwnz7+6OeR5R0+mRqLhL+npKgQrRW6LdU7n8+uX34pLOU4gARpo6uB6NiZSmmXjq
         MUjg==
X-Forwarded-Encrypted: i=1; AL+hErGR8k8v8NnQxc2UJzGleYTeyIQ3kuxMzqNSBfwdq6GU9aHQzWVJggyD11ST7m+KGs6qjSq59WshEjE=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8PZPJmAHU/s6XCyg7wiNuOx3oCl/acw08YfIVfqkEIpKAAPKuY
	6Ax+BqzUZU1iWltD1qTTUcE6/VPKLGtkllugzAW9sBHLD5klTnNslkeRMF/svJI8CdY=
X-Gm-Gg: AZFdTZfypYk90KG14k/E3703YqsF92ymy5gWyukpCkmu+j4UFGDWmtzBAgWP7tqubhB
	C62qpDM8A0SYP4K9dkzRqeM0FMcscwS7EKhz0X0PJNZK1C0m/xr/94fgtrf7r3xjwrq21w13lKr
	HRIzIW2S/KTMEoZtBDz1Dy4t2qvibSDMF3E4H2x9/tjI9mFu2VRiKty/y9Ru/jrhOTqsx1QRzxA
	5MZEBhoFO8LwFD94JBfP5JPVkVtH3VEsWAvURiFZEzChMWJUf5T1OqeX4SO2vTCsvyIzWT6Ank6
	UNWwoH5SBMZEyPFzelh3e7b4jjTwtwdYJtWx/OJlvaNMvAiEypSR1PXQF5qBBTTBwffJgodlauI
	tt+3tCbEmOs9ImPo+zSrdZ7rpRGafg+PD5yLHXVAiYIUmHmzTDBbK3drPQRv3OCvV2SwtYhLmSj
	Q11OMrV36cr+9b5gGQDtmIFlB1GIjc0Rvs9oVDthSFcYUqMSyAKE6ilUDm2CDoG0hZaBmEy0kOq
	3yzGWAkINqhl+sFINzU4scs2RriTZjcN6Oz/6goQ1Rp9CdgQBAbGpdct5sDjvV9I6BIeFLlrEzK
	ANau3KYJhI8gySFHq3rxbWnHs5X1/5eWcJu3ZN47
X-Received: by 2002:a05:600c:64c8:b0:4a0:1c0e:b057 with SMTP id 5b1f17b1804b1-4bb887e2380mr679339755e9.4.1796140429528;
        Tue, 01 Dec 2026 07:53:49 -0800 (PST)
Date: Tue, 1 Dec 2026 16:53:47 +0100
From: Luca Di Maio <luca@edera.dev>
To: Jan Beulich <jbeulich@suse.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>, 
	Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	Michal Orzel <michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH 1/5] xen/arm64: detect the LSE atomic instructions
Message-ID: <aw7sOItN98l1Q7PZ@framework13.tail696c1.ts.net>
References: <20261125175555.2110163-1-luca@edera.dev>
 <20261125175555.2110163-2-luca@edera.dev>
 <92037524-9d94-447a-8066-8c4e9f496124@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <92037524-9d94-447a-8066-8c4e9f496124@suse.com>
X-purgate-ID: tlsNG-ef75cf/1796140430-A6EDEAE4-092AC97C/0/0
X-purgate-type: clean
X-purgate-size: 1592
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 08:58:21AM +0100, Jan Beulich wrote:
> On 25.11.2026 18:55, Luca Di Maio wrote:
> > Load/store exclusive loops give no forward-progress guarantee, so many
> > CPUs contending on one cache line can livelock. Add the
> > ARM64_HAS_LSE_ATOMICS capability and system_uses_lse_atomics(), patched
> > at boot like Linux's alternative_has_cap_likely(), for the next patches.
> > Assemblers older than binutils 2.26 lack .arch_extension, so Xen built
> > with one keeps the exclusive loops.
> > 
> > Assisted-by: Claude:claude-opus-5-5
> > Signed-off-by: Luca Di Maio <luca@edera.dev>
> > ---
> >  xen/arch/arm/arch.mk                  |  3 +++
> >  xen/arch/arm/cpufeature.c             | 10 +++++++++
> >  xen/arch/arm/include/asm/arm64/lse.h  | 31 +++++++++++++++++++++++++++
> >  xen/arch/arm/include/asm/cpufeature.h |  3 ++-
> >  4 files changed, 46 insertions(+), 1 deletion(-)
> >  create mode 100644 xen/arch/arm/include/asm/arm64/lse.h
> > 
> > diff --git a/xen/arch/arm/arch.mk b/xen/arch/arm/arch.mk
> > index dea8dbd18a..fe8e02229f 100644
> > --- a/xen/arch/arm/arch.mk
> > +++ b/xen/arch/arm/arch.mk
> > @@ -19,6 +19,9 @@ endif
> >  CFLAGS-$(CONFIG_ARM_64) += -mgeneral-regs-only # No fp registers etc
> >  $(call cc-option-add,CFLAGS-$(CONFIG_ARM_64),CC,-mno-outline-atomics)
> >  
> > +# Binutils >= 2.26
> > +$(call as-option-add,CFLAGS-$(CONFIG_ARM_64),CC,".arch_extension lse",-DHAVE_AS_LSE)
> 
> Wouldn't this better be done in Kconfig nowadays?
> 
> Jan

Hi Jan, thanks for the review.
I'll do that in V2

thanks
L.

