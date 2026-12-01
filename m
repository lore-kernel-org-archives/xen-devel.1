Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28133606A320
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RghqHdDS
Received: from list by lists.xenproject.org with outflank-mailman.1509085.1701847 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYUM9-0006Dr-Sa; Tue, 01 Dec 2026 20:21:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509085.1701847; Tue, 01 Dec 2026 20:21:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYUM9-0006Dk-Pf; Tue, 01 Dec 2026 20:21:41 +0000
Received: by outflank-mailman (input) for mailman id 1509085;
 Tue, 01 Dec 2026 20:21:41 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xYUM8-0006De-P4
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 20:21:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYUM7-00ALVO-Nl
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 21:21:39 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0f2c53-8faa-0a2a0a5109dd-0a2a4502d01c-0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 21:21:39 +0100
Received: from [209.85.208.177] (helo=mail-lj1-f177.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0f2c53-4900-0a2a45020019-d155d0b1e0b4-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 21:21:39 +0100
Received: by mail-lj1-f177.google.com with SMTP id
 38308e7fff4ca-3ae25c846edso82954971fa.2
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 12:21:39 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796156499; cv=none;
        d=google.com; s=arc-20260327;
        b=JJaIrSpn+njRFajuLPby87JkHOldmaBkDSqzIFhfkncBGZfhpaDYMqn7YdlD1SDdEe
         TYmcoMgnRj3HnrJgERy4VCxqqochUkmn6fW8+UTS/haB3SeIyHMrgKyG5GvC2tTvF1QY
         BUcCwg+QyRA4/PR0gNuXbM6qyfzWplk0beI9BHBkAXlEB2bFM+xDaTFG5IXixMgT6jUq
         eLdwLkdgMhcpjNvNr8A5WOh4YkuGEs4VZXSicQCQNuMhFk7wpWgoH/2Ylz55X2ZlGarh
         4k/QK/+xQ62+rVG8lx7e3KHNKAL8ZyKb2mQCXSATf8H6SrCVY8iKByetk8uReVz8u6fE
         KS0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4rDdBJgA03YkruEo8mDOdb+16/TbF+zZ/OBQ/3GdAMs=;
        fh=Ai+dBH31GAV4UGnaH59O+lvSNgFAGw7BBNAmYGv65dQ=;
        b=p5aZBZ9fM7o8p+rzg9mOHi83ASNM4m9LNHoHZA2UaV3xAfP9I7Vg0JVjTPZxM9lXsJ
         2hf+IJyBhUMp4WrM0kmWYHGym6gcl1cX47j4BbsD3zE/Eq3Ai29lDi3krStEEInqPMQp
         BBQrLFwq2yghGTyr8FKL6KrdwxbwyNVQpdjrgKmapzN4U1I2YqAuKPx/Qb4PwAcKTX3k
         OX54Eak0wGXWjfNNlbGME8l70Jmby+WUSWsoaJrTDZA4C2xh3+xIBonAI2y5C/V+nIWA
         UNQJAowX5XD3TKqYlMAOhyvEa1TARprKqxmz44jn+10dyFXLPLPKRsBgibzVYNxvAXyk
         XdmQ==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156499; x=1796761299; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4rDdBJgA03YkruEo8mDOdb+16/TbF+zZ/OBQ/3GdAMs=;
        b=RghqHdDSqC4xkxorRJ8/+/P2dXuM2ijk2i69f+dlLIHHBvGbyQ99NnNe2nQoudLb00
         ulteGs55UoEn3mjHSC6/eZskjzdBUk0uoqM1p5x9zd21dQ3qNrLUxrfLh97TSwEGtDhg
         xlbjwCj4AAWnir/513h9Pf44MhzX6LJxzokdbsZNr/X95Z0G24a8xkQkAiQluE8H+OU7
         5mGmdXGZUjjR4RofjRqK3vroLe6EqvQoe4SLC3WweT0TaQMysfhVyXIICQRL1CH1Q79s
         kvIVGPEf88+EHB3B0+83pDZm7GPW4pDs4eLSP0CUECBbCW1ljBP4NSXaQm6IpjaYy4oP
         GN3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156499; x=1796761299;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4rDdBJgA03YkruEo8mDOdb+16/TbF+zZ/OBQ/3GdAMs=;
        b=I4nEBtpzbwPL8GJuPt4Hsf1L/wi8sjAFqEwrSDn+G3RXBKKQnslgf6JRmE+L5I30Mf
         Ut5/PnE95+dmhs6WIfjzg2SbeI02ctxL4lYq9UDe8eCofAUiQmgRWIw3fhuV9pQ8UctZ
         k/I4jWiWf6GrTRutE00M1i3Pue3kW/E8YnL8inSmlMI7S+6x23XYb9sa9anX5SgVYJAk
         K8AHmvQgPIA0AxkHM0axUdJNw6+u/8/2feTeyakrRM6jkzzMWx2pI/MMPwNIYINSYYqc
         Y6N5wq3kSqmRXLiCSYf1ckiIlyWsoXjDPMxM3kaKrNCo8RbF464yKdpN5lSG650LDZOF
         hjTA==
X-Forwarded-Encrypted: i=1; AL+hErHNkL2WSvEGwXJ7DZugSSHXGj2cOx0gmRzW+ZEZFE0bmKNlPG6NA+xYs/KshnJo1EG3dd2l2TV5BJg=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8HzYyh/RT0QsvBr0wYeTUsy90hwUr80WNF4K7LXSMDeHy1WKrf
	X6TV9Gsk0TxMH/wPy21a1GLUF8Z5xhicBMCXwyJPVem2ZCR6TgD7owCcGZmwbynEqRKIjMYcZKW
	UCXm01PPkUKom5cLWX2wMLEwMimOAj+A=
X-Gm-Gg: AZFdTZeG8MFDxvbtsXB+bwFQxFfC9umhkZxwVfUPJLdFSEJolatcCEuKNGIgc76YXzd
	qyMoPTPElq1aAzSNRLOVskeSbncg1btCwsdGmUQZ86QfYEg9Np47L2C6FnGi+jDkwmpMISHfrCL
	zSZdLzmYduQTXBQLo+U0F9kdY7USwLBD1D4p2rREbCF8wtk9OYSRpJnWG+8/OfgB1JkcjVOTEiq
	1IZioxZpSHtzrn1Cw3Kv6IL1FlgOts9rloKl89kwK1Z6yBwu6Suq4gE5Th7CNYCjoNNE1wOlihI
	BgcUMpwa89AmdjcLkb37YosVWItnJo4R6sHqZP015uUcoXbVI2SZOaloh94cVnbZ+xQhsZA8Ldt
	fo2OWSfQ2otxhGPpKhy09s706wSXRVwxDFw==
X-Received: by 2002:a05:651c:542:b0:3ab:690f:82ab with SMTP id
 38308e7fff4ca-3ae7fac1f92mr112498201fa.28.1796156498750; Tue, 01 Dec 2026
 12:21:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120160804.230032-1-mykola_kvach@epam.com> <23166d22-4d96-41c0-8da5-789fdc8b3cd7@suse.com>
In-Reply-To: <23166d22-4d96-41c0-8da5-789fdc8b3cd7@suse.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Tue, 1 Dec 2026 22:21:27 +0200
X-Gm-Features: Aa3M54ohJMmCklcwVn70AhwjJcwT3IZxgFbz-TRtXye9dKPnJV3C6CSjeIhMyjw
Message-ID: <CAGeoDV9wpYtgQJvL_ajGT8eZCzCt_BVm+niCXkps2WtdqoaCaw@mail.gmail.com>
Subject: Re: [PATCH v2] xen: handle domain_shutdown() return values
To: Jan Beulich <jbeulich@suse.com>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, Stefano Stabellini <sstabellini@kernel.org>, 
	Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	Michal Orzel <michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Teddy Astie <teddy.astie@vates.tech>, Dario Faggioli <dfaggioli@suse.com>, 
	Juergen Gross <jgross@suse.com>, George Dunlap <gwd@xenproject.org>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-720697/1796156499-F379D6C6-1758D16F/0/0
X-purgate-type: clean
X-purgate-size: 3470
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jan,

Thank you for the review.

On Mon, Nov 23, 2026 at 10:19=E2=80=AFAM Jan Beulich <jbeulich@suse.com> wr=
ote:
>
> On 20.11.2026 17:08, Mykola Kvach wrote:
> > --- a/xen/arch/x86/compat.c
> > +++ b/xen/arch/x86/compat.c
> > @@ -39,14 +39,11 @@ long do_sched_op_compat(int cmd, unsigned long arg)
> >      case SCHEDOP_shutdown:
> >          TRACE_TIME(TRC_SCHED_SHUTDOWN,
> >                     current->domain->domain_id, current->vcpu_id, arg);
> > -        domain_shutdown(current->domain, (u8)arg);
> > -        break;
> > +        return domain_shutdown(current->domain, (u8)arg);
> >
> >      default:
> >          return -ENOSYS;
> >      }
> > -
> > -    return 0;
> >  }
>
> I'm not quite sure whether we ought to alter the behavior of this (very)
> legacy hypercall. The case you mention in the description (shim) post-
> dates this hypercall's replacement by many years.

I tested a cancelled suspend through the legacy hypercall with PV32
and PV64 test guests. Without the shim, both saw 1. With the shim,
they saw 0 before v2 and 1 with v2. I haven't found a released guest
that relies on this, so the change is only for consistency: the newer
sched_op already returns this value in shim mode.

If you prefer, I can drop this hunk, or limit it to passing through
the result for SHUTDOWN_suspend.

>
> > @@ -1750,12 +1754,16 @@ void hvm_triple_fault(void)
> >      struct vcpu *v =3D current;
> >      struct domain *d =3D v->domain;
> >      u8 reason =3D d->arch.hvm.params[HVM_PARAM_TRIPLE_FAULT_REASON];
> > +    int rc;
> >
> >      gprintk(XENLOG_ERR,
> >              "Triple fault - invoking HVM shutdown action %d\n",
> >              reason);
> >      vcpu_show_execution_state(v);
> > -    domain_shutdown(d, reason);
> > +    rc =3D domain_shutdown(d, reason);
> > +    if ( unlikely(rc < 0) )
> > +        gprintk(XENLOG_ERR, "Failed to shut down after triple fault: %=
d\n",
> > +                rc);
> >  }
>
> Here and ...
>
> > --- a/xen/common/sched/core.c
> > +++ b/xen/common/sched/core.c
> > @@ -1588,6 +1588,7 @@ static void cf_check domain_watchdog_timeout(void=
 *data)
> >       */
> >      struct domain *d =3D _p((unsigned long)data & PAGE_MASK);
> >      unsigned int id =3D (unsigned long)data & ~PAGE_MASK;
> > +    int rc;
> >
> >      BUILD_BUG_ON(alignof(*d) < PAGE_SIZE);
> >
> > @@ -1595,7 +1596,10 @@ static void cf_check domain_watchdog_timeout(voi=
d *data)
> >          return;
> >
> >      printk("Watchdog timer %u fired for %pd\n", id, d);
> > -    domain_shutdown(d, SHUTDOWN_watchdog);
> > +    rc =3D domain_shutdown(d, SHUTDOWN_watchdog);
> > +    if ( unlikely(rc) )
> > +        printk(XENLOG_G_ERR "Watchdog timer %u failed to shut down %pd=
: %d\n",
> > +               id, d, rc);
> >  }
>
> ... here I wonder whether we shouldn't go farther than merely logging a
> message. If the domain can't be "shut down", maybe it should be crashed?

domain_shutdown() can only fail in PV shim mode, where it forwards the
request to L0. domain_crash() calls domain_shutdown() with
SHUTDOWN_crash, which uses the same forwarding. So it would be a retry,
not a separate fallback.

For the watchdog, I agree that a failed shutdown can leave the guest
running. But a crash would make xl use on_crash instead of
on_watchdog.

So I'd keep the log. If you still prefer a crash here, I'll add it.

Best regards,
Mykola

