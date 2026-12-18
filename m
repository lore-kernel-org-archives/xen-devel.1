Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C74606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQFbnUxn
Received: from list by lists.xenproject.org with outflank-mailman.1541196.1718514 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehp5-00023C-8l; Fri, 18 Dec 2026 23:57:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541196.1718514; Fri, 18 Dec 2026 23:57:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehp5-000235-4M; Fri, 18 Dec 2026 23:57:15 +0000
Received: by outflank-mailman (input) for mailman id 1541196;
 Fri, 18 Dec 2026 23:57:13 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xehp3-00022t-Fq
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:57:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xehp2-00Cb3E-3l
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:57:12 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b25c7ee-2eae-0a2a0a5409dd-0a2a450cd812-48
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:57:12 +0100
Received: from [209.85.208.174] (helo=mail-lj1-f174.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b25c857-f479-0a2a450c0019-d155d0aec440-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:57:12 +0100
Received: by mail-lj1-f174.google.com with SMTP id
 38308e7fff4ca-3bcc2169730so14817551fa.0
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:57:11 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797638231; cv=none;
        d=google.com; s=arc-20260327;
        b=EYOJT4/nhBI3leB2wr1yYey0+9QnPtvUaTndLDJpBpqpM0wBGF8v1RXr6fE0U9i84H
         KPvIwFt7CA/ed9BoDevhQYXHRjTEqifo6iu6ltxpM/bUsU5uvoC61tB3YijQpaRMeqxt
         hQJBhVJ3VJ/pTahCaV8X/nz/W1SkEyfjvzoZIptJriyaa2ziEATwVw3xpKdXP9QZsHXq
         fvEYuwTT2ZweAEjh01BwR+LNpA+Y3/vWLPIvZVuVt4C9bV9iZaz5w+9CFHFoqFGujxui
         HrmhfNfTA3pbZbVnlWouT6ybsahPHlf0aLP+aBNRVfX6B77P7SoViMdCx9KFuZHAoWe7
         TNMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z7vThe9PQ+LvT+epzuYhNGOEk8zVSl934Qxm2kpTDAc=;
        fh=xCqPAbDXnN6Goot4dLiFAPXRmDng9s1GJxrs6ce881Q=;
        b=Y5PylyPaKh+r0mBWf6IFWEZxIMMjaXBMTI1vuPUKzwmuJUwLHtDHYWprnht7iOxdMi
         bklJUxP9A+Z0kYwOXItygvt/G/zmUJYgIolY/X1y4Zm4F85MsDNGkM+K8I5AiBpawVzN
         AJLWNQ2jjLzhpe/5Us8mBpF1LbgpeMAsILB9csnMNgrIi/osJMvL1ndwT8g5jvWlgmKh
         IKokd1DiclLTSzXWKn+wZPhM/Vj8mv0vOmEawniTbucNPoCh993P4QznLNvdy4qhZllv
         hZZBwDEAbXPHrceTvU8mISWFBxHi2RXhbOLGNWGj2T3ElhTPMNIb+wCU/EM/teI3I0qg
         Nx2g==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638231; x=1798243031; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z7vThe9PQ+LvT+epzuYhNGOEk8zVSl934Qxm2kpTDAc=;
        b=tQFbnUxn838Uyyx/C8vpuoKba+MOJUo3YF+NC+pwgFuTPN4sgokXUe4hHswKKpUDu8
         RgixUZxSLZ9p3d8VjBvh1qSGqMyNkXsSUW6KL/LmSlM1MLQippMY6IR9wwOFSEaOwQB7
         kog58l56r8XhdEFu5IaI15FjuyWARvRxYRgmbBQ5tFwoeCD7mA/NVVDj9IvE8ZS/ptF/
         U5ItPuCi7Kn4lr/ZnL+jZZDLYITpgdtPlwuaw8cyi/zZyyitXGn2h9mvL6u5oXwH/3wZ
         YjGm/Q6joh8AfUE2fnngHZwonKmq74v7dXR8WiDwDudYsTkP82mHtuhlHK2vTGJ3gaSi
         y0Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638231; x=1798243031;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z7vThe9PQ+LvT+epzuYhNGOEk8zVSl934Qxm2kpTDAc=;
        b=2YWfo28POgUw7K5aOPZjqkaldCfc8nrSmYI3aAWBAW+t99aEvCdMJdsfzO0qFsCM/1
         1yPr6DRqcs6pfIhIGieqIvBtaeQ2AY9xDNCSsfSz+eb3jxBqSaO/rfJxXQYjINDuqjj3
         WpHrawCxSJyAsWVW7fBQWdYABRkGfnQgJfEvAjZooiBl5bIy7bSzlPUuNZNI10GEA+Ia
         QuzWsXiqgRENxiEu5dBgj74GQpARMhBpuYOMTUfC3hhg9csqYPb7yed2XgiwmbykG6Ut
         P3cSgPfGW/4BV8BhZZKrR5hIWPH1pLTGdAZUHplecIdWXfZPQ/JLHuPtvGpSdfZEIp63
         hEUw==
X-Forwarded-Encrypted: i=1; AL+hErGH7361QxccX1jAzjSnlxSW+gXmvFWxpus7YA0zdiWHnl3xGS2f8ZKtyZuWB2hyo8MPrhBALqsA2Zo=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEsKcY+yaQVCOeTlTyHc80sgfOiq/Hnf/6MQb4NltrAUyydc1v+
	GaxdMkcid00+Y0gLHJSaXhPzvJZb68G6Czjod89CCT0smpFVlDUxrW24HW6VSR5zqLTauxoqenr
	RX7PwRaRacTx+E+QkdAIyRpL0g0P+MKE=
X-Gm-Gg: AZFdTZdy+8cNUoHSiHq4NZ3O2AzprCeNG5MII1TGRKbpAO5vymkmDRl2YSaF5oshON2
	d6bmM9QMtl+c8fxg/WayeJmn0nmDbNvmskHXA06/YdYgioGkFsPKs1JOCq1OmA+ZUjv1ACvQq9A
	dLYcgUMO0L5caKeNNF1IxihL6hCw2G4tm2nNiMoUVUxqoRDXhWeokCVJrZpSyyp6wmfHiwkzD2L
	eIdT6q/Kkw2ZhaOx47czHq1ZBXsO8WSwLFvhfdGQyVWcPnSGNiiG+7h8y7LkGGAtwL57aMBgpQv
	YzW2fSlwu7Bz5PrPXAR72uapCJQJkrohMB4LRD3vDR4J2NEk3G/zsm/FIoJRyoo+PjOpq9wESvA
	UpayqVEiAMdg0VzrFg99P/B9P4NhjxKQmlCGAsiCzgaqo6qhwNTNA87PSsx9O8v+WUX/6At/f8x
	i/jP6Qaav6v96byV9npyA=
X-Received: by 2002:a05:6512:1081:b0:5c3:3b2f:dc6c with SMTP id
 2adb3069b0e04-5c57fcc1acbmr4907e87.16.1797638231218; Fri, 18 Dec 2026
 15:57:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120143631.145677-1-mykola_kvach@epam.com> <437e14f9-6933-e1fa-5edb-cc2bf748632b@kernel.org>
In-Reply-To: <437e14f9-6933-e1fa-5edb-cc2bf748632b@kernel.org>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Sat, 19 Dec 2026 01:56:59 +0200
X-Gm-Features: Aa3M54pZUefKzsp7nPijjkGJWcuOQXuoMnu2z2q6ElPAOEQ-Trw3_Zq2yw73F-Q
Message-ID: <CAGeoDV9y1b7eWp2cVEctcbNxLOhX5hDNRehLoK+ntkLeadCJmg@mail.gmail.com>
Subject: Re: [RFC PATCH] xen/domctl: require a completed shutdown before
 resuming a domain
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, 
	Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Jan Beulich <jan@xenproject.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d25034/1797638232-52132A5B-F348AA13/0/0
X-purgate-type: clean
X-purgate-size: 2562
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

Thanks for the review.

On Wed, Dec 16, 2026 at 3:05=E2=80=AFAM Stefano Stabellini
<sstabellini@kernel.org> wrote:
>
> On Fri, 20 Nov 2026, Mykola Kvach wrote:
> > XEN_DOMCTL_resumedomain can clear a reason set with SCHEDOP_shutdown_co=
de
> > before shutdown starts. It can also undo a shutdown while a vCPU is
> > still deferring it.
> >
> > Check for completed shutdown under shutdown_lock before changing the
> > domain state. Return -EINVAL if shutdown has not started or is still in
> > progress. A repeated resume therefore also returns -EINVAL.
> >
> > Soft reset already checks the vCPUs before resetting domain resources.
> > After a successful reset, clear the old shutdown state and release the
> > shutdown pauses without calling arch_domain_resume(). This also works
> > with on_reboot=3D"soft-reset", where the shutdown reason is reboot.
> >
> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> > ---
> > Follow-up to the v2 discussion of "xen/domain: make shutdown state expl=
icit":
> > https://lore.kernel.org/xen-devel/a0de8496-66cb-4e7f-854e-fcc0053bd666@=
suse.com/
> > ---
> >  xen/common/domain.c         | 22 +++++++++++++++++++---
> >  xen/common/domctl.c         |  2 +-
> >  xen/include/public/domctl.h |  1 +
> >  xen/include/xen/sched.h     |  2 +-
> >  4 files changed, 22 insertions(+), 5 deletions(-)
> >
> > diff --git a/xen/common/domain.c b/xen/common/domain.c
> > index f3a2634d5f985e094236f81c49acbf6f9ebc8d58..470406af22725b150a30892=
3e63a60cf26822168 100644
> > --- a/xen/common/domain.c
> > +++ b/xen/common/domain.c
> > @@ -1425,9 +1425,10 @@ int domain_shutdown(struct domain *d, u8 reason)
> >      return 0;
> >  }
> >
> > -void domain_resume(struct domain *d)
> > +static int domain_leave_shutdown_state(struct domain *d, bool resume)
>
> Since your posting, ce24d6ae8cd5 added a third caller of
> domain_resume(), in xen/arch/arm/suspend.c:system_suspend(), which
> now drops the return value. Please check the result there (at least a
> printk) and mention this caller in the commit message.

Thanks for the review. I will check the return value in system_suspend()
and mention it in the commit message.

I think BUG_ON() makes more sense here: this is the last running control
domain, so if resuming it fails, no domain is left to resume the others.

Also, does the overall approach in this RFC look good to you
(requiring a completed shutdown for XEN_DOMCTL_resumedomain and
handling soft reset separately)?

Best regards,
Mykola

