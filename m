Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4703A606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7cxV8TU
Received: from list by lists.xenproject.org with outflank-mailman.1530548.1713191 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdAit-0002zv-1G; Mon, 14 Dec 2026 18:24:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530548.1713191; Mon, 14 Dec 2026 18:24:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdAis-0002zo-Us; Mon, 14 Dec 2026 18:24:30 +0000
Received: by outflank-mailman (input) for mailman id 1530548;
 Mon, 14 Dec 2026 18:24:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xdAis-0002zi-6z
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:24:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdAir-00G0qM-K9
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 19:24:29 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b203440-8faa-0a2a0a5109dd-0a2a45069724-38
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 19:24:29 +0100
Received: from [209.85.218.47] (helo=mail-ej1-f47.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b20345d-195a-0a2a45060019-d155da2ff0b6-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 19:24:29 +0100
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c560b2eaa55so177472866b.2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:24:29 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797272669; cv=none;
        d=google.com; s=arc-20260327;
        b=rHgi2Gp4Ybpl2L4cwFEq3zWq32apZ3mp2Cw9n177bK9V9RnZAEMuX9hkOEENPx0kOK
         qJ0Y295C+AJdsUR9KcGysoxo3mxnMvRB9EsBeutzu+FzT4/+1TXaxn8l90SATBNydspq
         cUWBCPoJ2yd4SVWjkJ5yTt9lb5S61eKjB5WZCJtYMBQfwk1uulNULlDfisGi2LXeFk+E
         GnL0QErrMVJi9dEUTKR3HA2O1AoIaIYjzbBM1/YiS2TgfElibVdk8uqiCbsJRdHLcOl6
         jOrgxoN06wAy8hfI5qjZwEbeuSQCaRoOnFx4coipStd3X5FF8lLgoQexHnHaKFpfP1fP
         gnaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Nkly9fKlhzXiImhIOi75RypcgypBG3YDKuXhc/265JE=;
        fh=SD/Yuk3CN6CU+NpW2ABTT72zQfG2OqhZiHwV9pABnA8=;
        b=NraAcbz+XSGr6zr8/uSZTKnoM57RDouarEr1EENCUbMUJHX4UgHDUXLZmfbHqTrl5n
         gFjhoKrOnIzYuqb0A3v0+xG5VohRZOAiLZo3uQ/yu/m8vMbKbRxgsRVZDghtGNYajUxg
         6NWoApIXjyexhTnqQdblGZby8vU+uup4jRMIlQ1aJibsqRehKp91ldUrrVMA4ISUG1ON
         KCZxQbli8GpbVxeSKB57srNHlgFANRyll7YYwKoNmTQmd89+iZxS3UW9/QzXlfqZRJge
         lt8gcVJfnr5Mw0Yogh/UX4n45qSuBdkRT2drGQqi2nUsQBPwwAzB4xKjGo6K8jKMNzPT
         CSUg==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272669; x=1797877469; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nkly9fKlhzXiImhIOi75RypcgypBG3YDKuXhc/265JE=;
        b=F7cxV8TULCFda3C/ZSekaprJcEMfqF1AXHOtiDZz2+Cz5jyXZHUWdlex65WGku+McR
         ityuhkKKsnY7/w64yNpiU4h4UfoQWmPkSgt7ezXr3SOMxD8+Ilbzen2cHNO/WTVSIix7
         9Pe+DbadxyuM/3fRmTzbgbbYEl/NwtUv2HvYAfJkb2iYntBHXmRTbYQX4HbaA+pGcdPU
         oVF9OyH1p99XmiCHTK/Q7cLQtcN5Jr0QZ9XJ/5noePFhJ28KajVgxm62jbTdKer+fvVp
         FGJu6pksQL9AAomXuH9j3Co9/tsWjs5qPgqzi9KTbhwRKcm1pwSCval6DominzdT01nL
         hAIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272669; x=1797877469;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Nkly9fKlhzXiImhIOi75RypcgypBG3YDKuXhc/265JE=;
        b=XGEKSAcgyaCMKleC4sE6CzbXu45ed0RZqTFvP2sB6jbWw6P0fvhQf5KA3sfsgQYM+x
         Gg7v/0ptzmRPHUbMUrGkM/djshSbh9Rj4b6Ft/S5wTrjfbCxgM/y5u/hs/uWp5cwL+e8
         J7rYTfbM//eLOK4xR/HVzasDjI1icpmWUkmEO2oW85d0miLV2MbVlX0eEf8v9i0MYq25
         j0e0fiIm6Wj1Cr80GeP73gqTvsdqC6K7/G6SbdVqmAgsWTSp/jEO2RoyuUKLYwdJ8Ald
         QSdYyktr/TcFeEaSQm4+1CYva/g4iKqTWJFUCVohjht3Lz9rdoMu5uoexkiIMZrYSFQv
         TPSg==
X-Forwarded-Encrypted: i=1; AL+hErF5lk5eQ3hkx0zddx1edT6DcyvRNx5n4hhIBPrnv/KIHXC/EhLnEFP6flOmOH9TfAKWOKNLczDvTtM=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFYvbGX9ZniSLt/x11ykpjPioM2oChsAphVqSJfA1K9iKQIAYxv
	eOQW6FM7NBZxA8VM+Gue0QqI5rVIcUOUnVgdNDfrz7lTA4VS9ZF/1gsPWgOoZTJSCyz7oYDwLKP
	0cNWKXm1S4lzspnq4Hxhq3wx/hceJHyA=
X-Gm-Gg: AZFdTZfWtCVzNlO/fgaNYEZ+jIRmzYl5QZI1r0RpjCgvOZ3aG0lf47X868HsTMOwSCY
	9TTOJRXQoc+OZeK+eNvX8qF+ZOwVOO3e0UE8qJJSoMA5YEIIVTryWFQ4xe9XPnT9vCY8tzFI2o/
	CuhAm+z2tRX212KQbTMqn5ymM38BE7Bzw35hF/dqu4hEQQVvn6ednrOADdUGlESLbufqk3EqV7l
	m9SpWkMDZ34CxNtSSqPmvzXKxHx6jxecWxqyVpRLUvu9T5Tk2J9RrjcdE9IKp+d2KlIcgxCl84k
	YK8VrFunaZ3zvL3bByFv1W4kxYkJ7t5xFGfJusJDZ54Q+lLwilEkopqL0xw5mmM6Axdw/6QeOQV
	rpu2hRFkAVgJApzcFfXdk4FHzvLJPyjfkmQBOrg==
X-Received: by 2002:a17:907:2d29:b0:c2e:317e:d711 with SMTP id
 a640c23a62f3a-c55f3971ba4mr512550766b.27.1797272668952; Mon, 14 Dec 2026
 10:24:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
 <1797263475.8631fc262581453bbf619ec5b2062170.1a275404405000a182@vates.tech>
 <8af5df29-3b65-4d2f-9610-3fe43fe70ecb@citrix.com> <1797268589.8631fc262581453bbf619ec5b2062170.1a2758e4c9f000a182@vates.tech>
In-Reply-To: <1797268589.8631fc262581453bbf619ec5b2062170.1a2758e4c9f000a182@vates.tech>
From: =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?= <balaandeguefrancoislionnel@gmail.com>
Date: Mon, 14 Dec 2026 19:24:18 +0100
X-Gm-Features: Aa3M54rjgSwkkPyi3Qm42hB4y8NVu70ZLjuOzj5pIFo9exGG5ZDI1XI3bbqI3ls
Message-ID: <CABqoPO5vH_+iktUJKJuuNF+7zA0Lu87mogQ1Fd_PO89Vukke8w@mail.gmail.com>
Subject: Re: [PATCH 1/2] x86: Use X86_XCR0_X87 as xcr0 reset value
To: Teddy Astie <teddy.astie@vates.tech>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, xen-devel@lists.xenproject.org, 
	Jan Beulich <jbeulich@suse.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
Content-Type: text/plain; charset="UTF-8"
X-purgate-ID: tlsNG-16d1c6/1797272669-1EAC277B-8129E150/0/0
X-purgate-type: clean
X-purgate-size: 1045
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 17:20, Andrew Cooper wrote:
> To start with, where does the 3 manifest?

In a Unikraft PVH guest at boot, before any XSETBV, XGETBV(0) returned
0x3 while CPUID.(EAX=0xd,ECX=0).EBX returned 0. Unikraft sizes its
XSAVE area from that EBX, so boot stopped on an assertion. With an
XSETBV(0x3) added just before the CPUID, EBX became 576 and the guest
booted.

This was a debug build of staging from 26 November (4565af21821a),
running nested under QEMU/KVM with -cpu host on an Intel i7-7820HQ.

> Behind the scenes we need xcr0 = X87 | SSE in order to get XSAVE to
> behave the same as FXSAVE.  But, this should be expressed as xcr0 = X87,
> xcr0_accum = X87 | SSE.

From reading the series (I haven't tested it), EBX would still be 0
until the first XSETBV: guest_cpuid() computes it with
xstate_uncompressed_size(v->arch.xcr0), which returns 0 while
v->arch.xcr0 is 0. With xcr0 = X87 stored explicitly, it would report
576, as on hardware after reset.

I can test a v2 with the same guest.

Bala

