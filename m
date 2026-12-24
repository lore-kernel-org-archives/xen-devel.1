Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817AC606A336
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAGWcFxG
Received: from list by lists.xenproject.org with outflank-mailman.1547849.1722288 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xggNQ-0002I3-2W; Thu, 24 Dec 2026 10:48:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547849.1722288; Thu, 24 Dec 2026 10:48:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xggNP-0002Hw-W5; Thu, 24 Dec 2026 10:48:51 +0000
Received: by outflank-mailman (input) for mailman id 1547849;
 Thu, 24 Dec 2026 10:48:50 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xggNO-0002Hq-Gi
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 10:48:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xggNN-009kat-Tf
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 11:48:49 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b2cf873-e002-0a2a0a5209dd-0a2a450ab87a-22
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 11:48:49 +0100
Received: from [209.85.167.48] (helo=mail-lf1-f48.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b2cf891-f2d2-0a2a450a0019-d155a730b50f-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 11:48:49 +0100
Received: by mail-lf1-f48.google.com with SMTP id
 2adb3069b0e04-5c5aefeaecbso1534482e87.1
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 02:48:49 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1798109329; cv=none;
        d=google.com; s=arc-20260327;
        b=D6eUhB3R+slSdjrDlkYGpKIVdAjgfFpJ8bzY2GrD8vvPMBIPBT6ab3lUcMnv3Ql/R+
         WUrOgCIlhfMrQjMLRxDovpeIZyukGZYthIIoC+TaraRZshiGJyuy+Xq4mTG8Yd742wbU
         TMEHdMLgeTwRUkOGbCTeixjAwpARlu9L5GdXiAGdFiR9ddeG9FhpI/EhU3EopAfSHwBV
         ivLvwwnRQb5+mKVVcLjgIZdUBtaAbM1Noa+Agh3Sxch4FWGeFdoYUamCpXHTvhwb5bW3
         T/QvteZWrTSi/0+VxOW+ngG9Lnwj38F2kKet+LGnnRk6wnRMQKOXqzyJrCF+qPDIJ7YV
         /J9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MVTh0qqpSIRULZnqf/gjG0fXHALZTnA0JOeQmF1ni0U=;
        fh=Xb8iTWujfd+sl1WIhSSOJ3Ux55L7B220Z9JYs8uO2QM=;
        b=CNWG9fP+JjXJpSN76A8QNjjdloC7nd2pS1+hNmV79BHFp4pgsKYof1f62fom0Xxdax
         bLdVoJXKA8lO5fPCKwQfZ2G3X39HyKTinqzUMXTpBQ+hL4WO7iWngMCkk/5Lb1nuPFs/
         t3NQvTF6LKfV3xQl5Nr8nFfOJ27LcC4TAZfkUbwtEH0EIemCHgjruVq5wwwsU63S89zW
         bmuP5MWI1OeqNIHpJSan8nwLtB5/RbtFe2eRA82t4h6w/gMClQz5+VEDeSzYMgJirxC/
         uHVVwjMh7l/bYTKpqtwJIMyR+OJWxJneRH9V8uLUQuA7/jOD91fza6eZAWEswwGFsjV9
         bIxA==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109329; x=1798714129; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MVTh0qqpSIRULZnqf/gjG0fXHALZTnA0JOeQmF1ni0U=;
        b=AAGWcFxGJ056uOeXv6qVuncHYdoaWCld1bj2/qTg8KT4wJipOGQqU7xsPDDSyfNGi9
         Wfphcn/wt+RzLAw8DldUytTChSQ904ZkbWALS79VEmxvPDRBp7Rkx14g7OMbGXy6m4J7
         76fiS2Lm6YABevDeYs4wplQryMbe5ODs+WforsGZ5s4NDncy7iJm62VuCrtqY30XAwGh
         qopOhRiB9qdvahW4nLUnQfdZQzPHBXWIfYsBjwxjKQS9mKfS1e1bZqNdWfsKnPPThzZy
         bJ5rhr9qHuUJV+yklXevc8ZXDPt55RxI4Ap4IQUZGfVqAu69bjabUiEiTt/UzmIHXCQ+
         HTZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109329; x=1798714129;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MVTh0qqpSIRULZnqf/gjG0fXHALZTnA0JOeQmF1ni0U=;
        b=E/xaceYdAWB9lVJ1A4yCQMD9uwgWXeP3bUeSYjIY2Jpno0VYsM/XxiJMH2O9fMqEUb
         9qVtV93Z+B39ZYRS3KT1z5GodK42uYw7UIHWwYjgQpoDqNISnGDr/9FKeMwY8iOh5oUJ
         4gXhSb4BQNIL9v40A9AGeSYB7SOls0SvKVf0qicOB7LXpx7ecdOg8c1j0jWJMxKoMwrT
         LH3Mq6TJV7mikg+U+NvUEwUAk9Qyv1ly5szrcyszrzmdOcF9dBF777nsHovlCnZOe0h8
         mIskWSwS267OzHujvbQReawTZ7/wgLJg8egp0YpUrhfApMdilMd++lNTColxJhPeSB+C
         yJxA==
X-Forwarded-Encrypted: i=1; AL+hErGW3iN5YBYJ4Ma4xkFsfbKiaAqIfS85tji+Vd+Vwo4G+2f83NKbmTaX3H1HRpyQ1n6f1vu5hdIbiUQ=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGzQTmpm2OLIVYlwP19HhsYK6KGH/b3Qk3p7mZ3dDuIF/Q+wSps
	yo8s8C+ozOH12/i0jT8qfYGmcvUzj5E1BNjfj9GaCZ6wHTAGBYYBcvuZ+jyqkk4HEnH7c3FBdEa
	bl/Ry+8o2KW6kQqUmQ4GTrY0+bBGhtrI=
X-Gm-Gg: AZFdTZfrXGxxUC2MQr8R0EnwQ50GiWmCQgyYOJXJBq7VpF3sL6fl4uYxIjWjgZQx/mJ
	uXINCrmPacCkLDsvFVeLMB/JTKJJWtKE8hPgEOyHqqJZT4RJdPU9WDr5DFXabbuj0TFoTjfOJAd
	szXi4IKNaKtBoSc3uBrx1KCrbB8wOmV88o06Jh+IKGJta6lCj9W30vJlyAXMYPGLjAbtCpC0iMo
	mkf/YCmEVTlRR1REusjXKv70uYnzwFGpfd/Ln0mkQSGkq7JF/vI8OsSZHP0S2oi+wV0mDNqWaAw
	+Xc/xDnVl8RFhS+sIYw4XwWA6vHPW/yloIPpgA4dS1jrFJ59na62EhK45pPuZZ/X/ZDLfhoXUBM
	i6ZzI96frEjjyhTWVNm9oPKwffZp42tUtqzA+wv/TRDaMPfpa/kYvmw0VFIHDVHGSqL7IGG8eBR
	uHWgcA3MyDKss5M2OjP6I=
X-Received: by 2002:a05:6512:124a:b0:5c5:80b8:cf25 with SMTP id
 2adb3069b0e04-5c5a3d075cfmr2161225e87.32.1798109328934; Thu, 24 Dec 2026
 02:48:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223212157.957204-1-mykola_kvach@epam.com> <DNSIJSJWK2SF.363DRHRLZLPCW@gmail.com>
In-Reply-To: <DNSIJSJWK2SF.363DRHRLZLPCW@gmail.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Thu, 24 Dec 2026 12:48:37 +0200
X-Gm-Features: Aa3M54odzUEzeEuPbHmfjzz6lxksviKa0T9b-VtHOxlrmvLKcILM7SMZXfxTffY
Message-ID: <CAGeoDV_BtfxktOp8w+gKkjqOW12aXdP4ooS7z1+jMbS3gzri9w@mail.gmail.com>
Subject: Re: [PATCH] xen/arm: do not allocate affinity masks for local IRQs
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Jan Beulich <jan@xenproject.org>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-4011c0/1798109329-4BED2CFC-D45C35BF/0/0
X-purgate-type: clean
X-purgate-size: 4067
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gabriel,

Thank you for the review.

On Thu, Dec 24, 2026 at 1:50=E2=80=AFAM Gabriel Quint=C3=A1ns Souto
<gabi.qs.mail@gmail.com> wrote:
>
> Hi Mykola,
>
> On Wed Dec 23, 2026 at 10:22 PM CET, Mykola Kvach wrote:
> [...]
> > @@ -530,10 +531,8 @@ int setup_irq(unsigned int irq, unsigned int irqfl=
ags, struct irqaction *new)
> >      if ( disabled )
> >      {
> >          gic_route_irq_to_xen(desc, GIC_PRI_IRQ);
> > -        /* It's fine to use smp_processor_id() because:
> > -         * For SGI and PPI: irq_desc is banked
> > -         * For SPI: we don't care for now which CPU will receive the
> > -         * interrupt
> > +        /*
> > +         * For now, route shared interrupts to the current CPU.
> >           * TODO: Handle case where SPI is setup on different CPU than
> >           * the targeted CPU and the priority.
> >           */
>
> Nit: irq_set_affinity() is still called for every IRQ here. I would
> mention that it is a no-op for SGIs and PPIs.

The comment says what this call does for shared interrupts, so I do not
think it contradicts calling irq_set_affinity() here. The comment in
irq_set_affinity() already explains that SGIs and PPIs are skipped, so I
preferred not to repeat it in setup_irq().

>
> Maybe also add ASSERT(irq >=3D NR_LOCAL_IRQS) in balance_irq()? It's the
> only reader of desc->affinity on Arm, and it now relies on never being
> called for a local IRQ.

balance_irq() is static and has only one caller, rebalance_irqs(), right
below it, which only loops over SPIs and eSPIs. Unlike the GIC
set_affinity callbacks, local IRQs never reached balance_irq(). Since
this is a bug fix, I tried to keep the change minimal and touch only
what is needed.

>
> > diff --git a/xen/common/irq.c b/xen/common/irq.c
> > index b76bbb6143..c38789488a 100644
> > --- a/xen/common/irq.c
> > +++ b/xen/common/irq.c
> > @@ -16,32 +16,46 @@ const hw_irq_controller no_irq_type =3D {
> >  #endif
> >  };
> >
> > -int init_one_irq_desc(struct irq_desc *desc)
> > +static int init_one_irq_desc_common(struct irq_desc *desc, bool alloc_=
affinity)
> >  {
> >      int err;
> >
> >      if (irq_desc_initialized(desc))
> >          return 0;
> >
> > -    if ( !alloc_cpumask_var(&desc->affinity) )
> > -        return -ENOMEM;
> > +    if ( alloc_affinity )
> > +    {
> > +        if ( !alloc_cpumask_var(&desc->affinity) )
> > +            return -ENOMEM;
> > +        cpumask_setall(desc->affinity);
> > +    }
> >
> >      desc->status =3D IRQ_DISABLED;
> >      desc->handler =3D &no_irq_type;
> >      spin_lock_init(&desc->lock);
> > -    cpumask_setall(desc->affinity);
> >      INIT_LIST_HEAD(&desc->rl_link);
> >
> >      err =3D arch_init_one_irq_desc(desc);
> >      if ( err )
> >      {
> > -        free_cpumask_var(desc->affinity);
> > +        if ( alloc_affinity )
> > +            free_cpumask_var(desc->affinity);
> >          desc->handler =3D NULL;
> >      }
> >
> >      return err;
> >  }
> >
> > +int init_one_irq_desc(struct irq_desc *desc)
> > +{
> > +    return init_one_irq_desc_common(desc, true);
> > +}
> > +
> > +int init_one_irq_desc_no_affinity(struct irq_desc *desc)
> > +{
> > +    return init_one_irq_desc_common(desc, false);
> > +}
> > +
>
> Not a blocker, but this is only called from Arm, so it's unreachable code=
 on
> other architectures (MISRA C Rule 2.1, currently deviated). I would expos=
e
> init_one_irq_desc_common() and make both wrappers static inline in
> xen/irq.h.

I considered exposing init_one_irq_desc_common(), but kept it static on
purpose:
- it avoids exposing an internal helper with a bool flag in xen/irq.h;
- init_one_irq_desc() keeps its existing declaration unchanged;
- xen/common/irq.c already has helpers used only on one architecture
  (for example, no_action() is used only on x86), covered by the same
  Rule 2.1 deviation.

If maintainers prefer the inline wrappers in xen/irq.h, I am happy
to change it in v2.

Best regards,
Mykola

