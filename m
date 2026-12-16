Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2842B606A321
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/OXcOG6
Received: from list by lists.xenproject.org with outflank-mailman.1534343.1715759 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdos1-0005qA-Fg; Wed, 16 Dec 2026 13:16:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534343.1715759; Wed, 16 Dec 2026 13:16:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdos1-0005q3-D0; Wed, 16 Dec 2026 13:16:37 +0000
Received: by outflank-mailman (input) for mailman id 1534343;
 Wed, 16 Dec 2026 13:16:36 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ludloff@gmail.com>) id 1xdos0-0005px-M5
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 13:16:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdorz-007N7m-RO
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 14:16:35 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ludloff@gmail.com>)
 id 6b228f21-bab6-0a2a0a5309dd-0a2a450cb02a-28
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:16:35 +0100
Received: from [209.85.218.53] (helo=mail-ej1-f53.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ludloff@gmail.com>)
 id 6b228f33-f479-0a2a450c0019-d155da35e901-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:16:35 +0100
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c55e81a5ecbso357062166b.3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 05:16:35 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:To:Subject:Message-ID:Date:From:Reply-To:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797426995; cv=none;
        d=google.com; s=arc-20260327;
        b=rEfAjhURGFIJuznSeOaHrZzLg7d8zvBI1Kt5tpy91wzJdkvqKkIXzQOBW2fh7tjgN0
         7+afrfC+fD11SUIQ5bK2L/HLVnoo4tf3YpusCbf964rwRcEX2VCJ7/HXF6Ooz2Bchn5V
         39r0yW0t5W0rQyXGhdKcnkoorrjQFxrGmly3lp12hJsQaPXSnkLGJgr5wrloNP3r5VQk
         t2dQMSF8WSD4Ub/0mrqaFZzfLh88c74GbrmD/N/ogbYWa7kKA9yKVTWWI/WYIUsUu5e3
         nmXNDtAE6dxYCyYZcIRFXJiHhs3g9EFcdyjFaqvQ7lhZN0QmjrI10ZbA07oMm2mj8PYi
         oArg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:reply-to:mime-version
         :dkim-signature;
        bh=T9HIMUloYgOQiRG2pI01dyovCkiWll3jMdki4HCfquc=;
        fh=quJY5mN2l4ZorNvEoO9ngNXalhEvTdq/+W8CvHWhECs=;
        b=P16XB4syOG0WOfh/UZ4ELGnSgxXvoIx/wvxg7Ypo7okpXT9sy6lXTqG1zzM2eeU/w0
         S0TfFGa9J4QtvXeF9VIJmm9B2rWMFJzzhAe1C3v7wuf0OZGVlOBe++ovdRyHKm/9Zu0Z
         8YCgk1NlZOzUm8mVCaRapmrIdpA0s8EkXEgYew6oASpWxNV4EXI3ckCQM4L4fCwmX+Rk
         xRPH8SNQGt3kd1xJcKS0qPqz0V1OhtZNqYYFrZ1i4hN86qrY1ajjk1NZhMOBivr22t6+
         8ZlQSHxDdUyAhICKmsvlPUEnl83ekCIgnvfP5AYUEc+pd6RWym2rjja2cG/8hK22fPHL
         14nQ==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797426995; x=1798031795; darn=lists.xenproject.org;
        h=content-type:to:subject:message-id:date:from:reply-to:mime-version
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T9HIMUloYgOQiRG2pI01dyovCkiWll3jMdki4HCfquc=;
        b=V/OXcOG6YjJDLeiEfGgCgV5nNWzrSQ5TPGyjCEC+OhKStTvj5/ifeX8x6Rshs/ukHC
         S72M5g0oDN3PlXxHor46lfRM/qAJpFizMLtkPPP0yxW14EJWkFBnx9Igb8w2BzFCruw4
         2N3aI6L7kgZPelpAashQq9UvvvfwsEW1/5LhN3vaeTuLFTGwH73in26yQUhz9/3VyJZ7
         nrMBvUjAffwtVL5pF9PDWAhoKIHFRAYhiljGmdALqrsuJVrGPrX6/l8UWN2xa0Z8A8XE
         wzIrNMBP4xSY+fyTHMlPqt8K/LRXgqmx4TYal/td3FMWbSRlW1d+k3MHvy88Y5Jchfgc
         wqfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426995; x=1798031795;
        h=content-type:to:subject:message-id:date:from:reply-to:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T9HIMUloYgOQiRG2pI01dyovCkiWll3jMdki4HCfquc=;
        b=utWTGQ3AauTmQjg2rkezykxwlETPY4/4xjDHTl15SrO87NMvaZz4saC9DROgAHFRK+
         dBHnIqvqZj9C37zpWQ+Xt9KF76VtegIdQr9cCBNSYo7QjAKFj+bo6Fj91cZicznlE5NG
         DvK0UmWRV5pKmhJCVpMIKDZiOFXC3Xx0/p34qmoO1d1qtmUO10HTLFq0OOVOlPKCfx+f
         RJYSE4ZJ5MgNZPhaOOed4J/ldi+Cb05pv8nDCI+gRuAKkqZ8w7aGdsz2chswNUCGgDZJ
         v1WIB1xlUniysvPLVPXvNS4csTYJ97afeHKvu6Ec/2jd8vheHRrGcwv1C7gXWndZ/LV8
         k9yw==
X-Gm-Message-State: AB4q+uFEz6upcWQRK50kcNLKHgftrrIYqO0hB1MOsLsTAqWli+ntE+8Z
	nnuqB8PF3r4z+jQRD7aWfIQbGpbLcUmk5brHtOaGTja0u/ULD+j1ZIVKrqARi/YVFuVq21WGYm1
	pvj8vLqbJq8K1En5Z0DpX3Pf1XikVj7+4nT1W
X-Gm-Gg: AZFdTZfccBybBfh+BDUmG+Z4fQIrgbQ4eKUwhADO71IlQZr6adxUsEbkyllD24msXpt
	Z57h8rLsRc6QcE9Rim6L9BbMNWcFDW3gvFAc9KuCoqZOt4O79o1gm/XZAeLMdMEHmV4MuDsaXjA
	aR47lNq0jG+sIEW2kAj7mYu9Rijj09+CgGyeVIP7dZYApWaVQMUsjzyp0HwTUEhEfru5Nv9J3Qf
	FNaMjV/KXguZi3ogd/YCPe8DD/kKx8oXTg6u/ZDaBM88lucGHp2cwITHLu4Fc5hE65URPaRKNGR
	leM4mADQXLPYdPaOxFyVxHeDLkytK7/ECBX6Inie1nljeyc/XLuOWg+vPqktAODeIvAbFZeWIP5
	We8wNPwODCe8jwARo7AkQIft/7PifkXSBdHElBGHRshGllJhW6u3YfVw3XcUilNOakmR1w6ZOiV
	tHYIkeG0kivQaAmwMAqHaXY0Gi9b+Jrbj1+rDJ/rvjHjjpGgWqZN7D0m7/ZdwW0z/yRI93ePP0a
	2lL
X-Received: by 2002:a17:907:7b8c:b0:c50:8ff9:4f40 with SMTP id
 a640c23a62f3a-c5675031547mr186310666b.11.1797426995168; Wed, 16 Dec 2026
 05:16:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Reply-To: ludloff@gmail.com
From: Christian Ludloff <ludloff@gmail.com>
Date: Wed, 16 Dec 2026 05:16:22 -0800
X-Gm-Features: Aa3M54o3M-1RmXPn89uwuQ6XwHUTMzn2GeD0o_Li6gldXLdUc0ATJv9QLzeiTP4
Message-ID: <CAKSQd8WMuw-MLyh2NG=x6sANdN+VnuO7AyRgHd3A6V8ZX_mesQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/6] x86/svm: TPR bugfixes
To: xen-devel@lists.xenproject.org
Content-Type: text/plain; charset="UTF-8"
X-purgate-ID: tlsNG-d25034/1797426995-51D34A5B-A372DB24/0/0
X-purgate-type: clean
X-purgate-size: 789
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> I tested the series with an XTF test on a real AMD machine. Apart from
> Andrew's suggestion on 1/6, the patches look good to me overall. I added
> two small comments on 3/6 and 5/6.

You may want to test a *variety* of AMD implementations.

In particular, the "only do a TPR update if CR8 changes",
the "a TPR write updates CR8", and the "APIC HW on/off
does not reset it" behavior may or may not hold for each.

Also look for "a CR8 write may, after writing TPR, read it
back" as well as "INIT behavior of CR8 tracks TPR [gets
cleared, as stated in the APM] vs. gets cleared [as it was
stated in non-public versions of the original x86-64 spec,
which were circulated with early adopters in 2000/2001]".

Perhaps AMD can be persuaded to clean up this area...

--
C.

