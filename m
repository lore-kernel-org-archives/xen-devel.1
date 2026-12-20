Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0FC4606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 21:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tPTOuz2C
Received: from list by lists.xenproject.org with outflank-mailman.1543371.1718797 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfONU-0004WX-BW; Sun, 20 Dec 2026 21:23:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543371.1718797; Sun, 20 Dec 2026 21:23:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfONU-0004WQ-91; Sun, 20 Dec 2026 21:23:36 +0000
Received: by outflank-mailman (input) for mailman id 1543371;
 Sun, 20 Dec 2026 21:23:35 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xfONS-0004WK-Uc
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 21:23:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfONR-001OvT-3J
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 22:23:33 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b284728-bab6-0a2a0a5309dd-0a2a450bbf4c-14
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 22:23:33 +0100
Received: from [209.85.167.50] (helo=mail-lf1-f50.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b284754-b7e8-0a2a450b0019-d155a732ac92-3
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 22:23:32 +0100
Received: by mail-lf1-f50.google.com with SMTP id
 2adb3069b0e04-5c3a13bd8d7so2404275e87.0
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 13:23:32 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797801812; cv=none;
        d=google.com; s=arc-20260327;
        b=pnufRoEZ3Vl6qxCsndZ+TnMeWYobGg+cy/ceWtVZQZO3fp//4I4iOcjHbG7TG+OW6x
         eDeh23ZDEqlB4dg2vG1NcdsFLvl4AFW3bJRgdAKihVqhh/AHytEA7ixJXqDil5w3gnMS
         fdppXlEFK/DJyWapexKcQhRSwdtriiH9dgn0rim+QGwjjvFIw6GFZn7yNvbwCMuqZHss
         R0vI30gw0JQ+bLauO5Mf9owZLXuh4T74uUOUErXV7jfcW25S8WXffI9aJENF0OJIvukr
         8qr4bf1PYt2/thYl32uKIS/DPE3xhg3f1e+Rz2+5QFJV3GgSfevO77mCmy/1xqyd0Sze
         EQuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QN/PDHjyzss0B4EwRO5VU7/tV6Afo0XZcekZQwOQ6Xs=;
        fh=JR5xPOqkMwZF3YVNt3vYBWI3fLV/L7JzotXJD5icq4E=;
        b=COJqP8VAUwE42CT025ZKi0cKXqdkN/rVQUVagaTzpumSBEuSx6DRWBWK1SLuwehEY5
         27LBajgzRXJMWZGVC+CZlZ3myHdbWvK2TzG6Yty1atmPLZxV9fHA8NoyMuV7IVVS4YUP
         IkdAZv+1yrMSmgLq6Cikz07QPL1Vguk9dQiiXYCd2gtYZJUQzdruDJ9nQqjC4oxcHiPa
         aGiwPaXsKjw5va8pgW4wZv2EypyHjBWZUO6c2Li5uapp9nwsnQMHYd+HhMH/SxKenzd4
         24WUb1HF0j6WP846h8zWR0GYGNEXrwlXfHwgRcB7JEQZy32JubVwIYVftWxL+dexaYd2
         Rb7g==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797801812; x=1798406612; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QN/PDHjyzss0B4EwRO5VU7/tV6Afo0XZcekZQwOQ6Xs=;
        b=tPTOuz2CUQ3V4jQVKwffnDa0s/tKHWIR+H+H2iJHW9BNRcGJjHzB+pP6mPkhLEOO+y
         hCh9GMNKEWLD079L6ccdkOExfyDiCB7rikUozXu8AfFHZ8Nwp5E5iHOkkUEzZ4A+TOFG
         brZHvlwTBTo4CRPai6Lv1k+yPYGhAjg3V1TazKDFejaVsK3cfOhcs5mcfoUf5tvMr/f6
         e399Bq0AA2xEFaw4sEfM/GkLe9hGU64gJWVNAPzROY0BiFR3QDkSQzbZbUQ3HoUOL/Mz
         eCfh4KuRwqLpkrmx3HntQUdA4H4NEOmwUPIfyDEt78dAWQMtgy5EbzqkF40K2xKnP4sa
         hvFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801812; x=1798406612;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QN/PDHjyzss0B4EwRO5VU7/tV6Afo0XZcekZQwOQ6Xs=;
        b=NwxS3FfWXsg1e3x0Q6ly9JgukLQNo142Q8v7izi2auNnETChS+hSCGPygtzMVS531n
         kOL9ytDxKu4d6sG12yEwhO5p1F3mMMsRa+9w4uoaObAXe4UKLCZCERUO3QYGgGm/HzdQ
         T7JbA60Xco4+cNzJSKxM0z33/WBjHukJYjInbD/C6i53fsqO4Ln6BCbA3UPv0kbFgAW9
         mNdsy/thGFQ1K7VVgvSviYuctqh02UaepvCF73KFpNZk1VafkY2PH5ybTQV23Bcr2Ast
         wziMnBb7DXKe3zY46Znf0RhXsIj/id1FTm6KxrDXRjLfLxpgiKgw8uZQvDRJxOzNSTQh
         X8/Q==
X-Forwarded-Encrypted: i=1; AL+hErFt+pqDJftA2MHt4rJYBxqjpVcfrQcUI3n9GuqliF8D50kxrn2xjIZyoPzmaYjqazdlHbWDVIcl3wA=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEJim9QaIuWEFafW09UN48IZujKhhU8+FG6dRAgxYGUv9MIZ9Mq
	xJzhXioR3srpfIDwVstF72KiA03GcMdd8zjrwTW5j9CgPuH1sOjJPDT0c/k/MV/Hkoqgf9ZmTMy
	/ZnULLXJeF0v3TGbprnWquGs2IYcVqjs=
X-Gm-Gg: AZFdTZcBjZkwU51vqEca2qwH1vGiYZw4c1Pg312CIY7piCMgeuOKg/l1OG0bCn07WN1
	4nkhNLaFRYG2LJliNSpVdzAAXlK3F/akRAi9IVkZXDVDd0JbYYO0zpQ2L+278zyBwq/f7fSrk1b
	W6o7vSNLSaCFEsAdNf5y6xihhX/15f2aP2PF9QG+6/1sqDe4sRhs9yPHhkkOvCCXGj75DpDhAoU
	ah740q9ZeTpNDojDOonBTRJlUYKUHGtM8tm9zJ70rgVkOR/fa5icB5lzXwqlYEiBMJZWhJweUGY
	lpEiy99u7fC4Lypv9UZeKin+jk94b524FiKKbZBtmiNgozsqu7CVeIdojJasv6/SQPk6prVXzB5
	EwRpjBcsRktOXgIyap50UG4moryOnarc+0dd2XgRd+jSRBskcEmnAWcf23GeOORb6LYlxjRLFEO
	K8Ty7kvFSGiUgoxWD7Zj4=
X-Received: by 2002:a05:6512:401f:b0:5c3:35fb:5679 with SMTP id
 2adb3069b0e04-5c580a33b90mr1038460e87.37.1797801812021; Sun, 20 Dec 2026
 13:23:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210184733.329038-1-mykola_kvach@epam.com>
 <255dfc0e-fd1b-48f0-9545-9af46a1cfa95@xen.org> <CAGeoDV-RYW==FkWoCX3HiPKHMrxYNNA0_7ecQue8YezWJk6fFg@mail.gmail.com>
In-Reply-To: <CAGeoDV-RYW==FkWoCX3HiPKHMrxYNNA0_7ecQue8YezWJk6fFg@mail.gmail.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Sun, 20 Dec 2026 23:23:21 +0200
X-Gm-Features: Aa3M54qddkmnPdT2wjUZj2-5j9HI5RERPT4T59oe3G2hxU9mtq9HxUQf1A9xRrs
Message-ID: <CAGeoDV-wv90=GcauPRHzso_kKmx3YgnF231WZ3gHB9Y66HO6qg@mail.gmail.com>
Subject: Re: [PATCH] xen/arm: vgic-v3: report sufficient INTID bits for
 extended SPIs
To: Julien Grall <julien@xen.org>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	"michal.orzel | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-42698a/1797801813-1BED69EA-FE56B65D/0/0
X-purgate-type: clean
X-purgate-size: 3173
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

Just a quick follow-up on my previous message.

On Mon, Dec 14, 2026 at 11:55=E2=80=AFPM Mykola Kvach <xakep.amatop@gmail.c=
om> wrote:
>
> Hi Julien,
>
> Thank you for the review.
>
> On Fri, Dec 11, 2026 at 5:07=E2=80=AFAM Julien Grall <julien@xen.org> wro=
te:
> >
> > Hi Mykola,
> >
> > On 10/12/2026 10:47, Mykola Kvach wrote:
> > > A virtual-layout domain with extended SPIs advertises the ESPI range
> > > in GICD_TYPER but still reports a 10-bit interrupt identifier.
> > > Extended SPIs require at least 13 bits (Arm IHI 0069H.b section 2.2).
> > >
> > > Select the width according to whether the first extended SPI exists
> > > in the domain. Ordinary SPI domains continue to advertise 10 bits and
> > > domains using the host layout retain the hardware value.
> > >
> > > Fixes: 93eecb2c4b88 ("xen/arm: vgic-v3: add emulation of GICv3.1 eSPI=
 registers")
> > > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> > > ---
> > >   xen/arch/arm/vgic-v3.c | 11 +++++------
> > >   1 file changed, 5 insertions(+), 6 deletions(-)
> > >
> > > diff --git a/xen/arch/arm/vgic-v3.c b/xen/arch/arm/vgic-v3.c
> > > index 16e9d0cbad..eed6d43505 100644
> > > --- a/xen/arch/arm/vgic-v3.c
> > > +++ b/xen/arch/arm/vgic-v3.c
> > > @@ -1851,13 +1851,12 @@ static int vgic_v3_domain_init(struct domain =
*d)
> > >           d->arch.vgic.rdist_regions[0].first_cpu =3D 0;
> > >
> > >           /*
> > > -         * TODO: only SPIs for now, adjust this when guests need LPI=
s.
> > > -         * Please note that this value just describes the bits requi=
red
> > > -         * in the stream interface, which is of no real concern for =
our
> > > -         * emulation. So we just go with "10" here to cover all even=
tual
> > > -         * SPIs (even if the guest implements less).
> > > +         * Normal SPIs need 10 INTID bits, extended SPIs need 13.
> > > +         * If domains using the virtual layout gain LPI support, adv=
ertise
> > > +         * at least 14 INTID bits here.
> >
> > I am fine with the new wording. However, we will eventually want to
> > expose an ITS to guest with PCI passthrough. So I would prefer if we
> > keep "TODO" in front. This is easier to grep.
>
> Sure, I will restore the TODO.
>
> >
> > >            */
> > > -        d->arch.vgic.intid_bits =3D 10;
> > > +        d->arch.vgic.intid_bits =3D
> > > +            vgic_is_valid_line(d, ESPI_BASE_INTID) ? 13 : 10;
> >
> > I think the check would be a bit more obvious if we directly check
> > d->arch.vgic.nr_espis.
>
> I used vgic_is_valid_line() to avoid an extra #ifdef, as nr_espis
> is only available with CONFIG_GICV3_ESPI. Would you still prefer
> the direct check?

Another option is to add a small helper (for example, vgic_num_espis(d)
in asm/vgic.h) that returns 0 when CONFIG_GICV3_ESPI is disabled. That
avoids an extra #ifdef in vgic_v3_domain_init(), and it can also be
used in a few other places in vgic-v3.c and vgic.c.

Which option do you prefer for v2: keeping vgic_is_valid_line(), using
#ifdef CONFIG_GICV3_ESPI with nr_espis, or adding a helper?

Best regards,
Mykola

