Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4FE606A32D
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 00:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fieeDJab
Received: from list by lists.xenproject.org with outflank-mailman.1541266.1718575 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeinC-0002BP-VY; Sat, 19 Dec 2026 00:59:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541266.1718575; Sat, 19 Dec 2026 00:59:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeinC-0002BH-Sn; Sat, 19 Dec 2026 00:59:22 +0000
Received: by outflank-mailman (input) for mailman id 1541266;
 Sat, 19 Dec 2026 00:59:21 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xeinB-0002BB-Sl
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:59:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeinA-001tnp-LJ
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 01:59:20 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25d681-e002-0a2a0a5209dd-0a2a45098302-40
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 01:59:20 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25d6e7-be1a-0a2a45090019-ac6904fea6da-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 01:59:20 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 244C2600F2;
 Sat, 19 Dec 2026 00:59:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68C161F000D9;
 Sat, 19 Dec 2026 00:59:17 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797641958;
	bh=oxW3jXQu6+5JWznfYzKhc0S/LOIbAj/qQaZTwndmQt4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=fieeDJabVCkbcf3zjCd17uk+3j/aTVWEaZwUIkK4v9Wx2K68yO9vkHRdHv/z7XZi0
	 13176dBDa74ckaNQMNkCo5egPvzeq7EOjjCeZX7uefUsLodTloNDdSCFwj+2QS/XLv
	 PMMm+9JLVqFPUkQeSHXZafd3s63OeXAx3XOucHhMFVU84FKEjxOlTxkn/e7o5qgnCz
	 Sh1gPYFeQgR+VQAHLlKYDAcCohhx3MTOGhh4m8ItWT84VciqW3ItQmMXbOkAsb7GK0
	 h+Ns5s7WWUcKcdoRbfD6ct01QDzJWxOAJDU4vyNAsL/mmYPYCPStZzsY5rupLd8M6p
	 uwT7BhbQB8auw==
Date: Fri, 18 Dec 2026 16:59:16 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <xakep.amatop@gmail.com>
cc: Stefano Stabellini <sstabellini@kernel.org>, 
    Mykola Kvach <Mykola_Kvach@epam.com>, 
    "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Jan Beulich <jan@xenproject.org>
Subject: Re: [RFC PATCH] xen/domctl: require a completed shutdown before
 resuming a domain
In-Reply-To: <CAGeoDV9y1b7eWp2cVEctcbNxLOhX5hDNRehLoK+ntkLeadCJmg@mail.gmail.com>
Message-ID: <84194624-eb2a-c6f2-4490-61ae987dc81c@kernel.org>
References: <20261120143631.145677-1-mykola_kvach@epam.com> <437e14f9-6933-e1fa-5edb-cc2bf748632b@kernel.org> <CAGeoDV9y1b7eWp2cVEctcbNxLOhX5hDNRehLoK+ntkLeadCJmg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1981250575-1797641958=:4015846"
X-purgate-ID: tlsNG-bad1c0/1797641960-BE4DB034-74B26255/0/0
X-purgate-type: clean
X-purgate-size: 3025
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1981250575-1797641958=:4015846
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Sat, 19 Dec 2026, Mykola Kvach wrote:
> Hi Stefano,
> 
> Thanks for the review.
> 
> On Wed, Dec 16, 2026 at 3:05 AM Stefano Stabellini
> <sstabellini@kernel.org> wrote:
> >
> > On Fri, 20 Nov 2026, Mykola Kvach wrote:
> > > XEN_DOMCTL_resumedomain can clear a reason set with SCHEDOP_shutdown_code
> > > before shutdown starts. It can also undo a shutdown while a vCPU is
> > > still deferring it.
> > >
> > > Check for completed shutdown under shutdown_lock before changing the
> > > domain state. Return -EINVAL if shutdown has not started or is still in
> > > progress. A repeated resume therefore also returns -EINVAL.
> > >
> > > Soft reset already checks the vCPUs before resetting domain resources.
> > > After a successful reset, clear the old shutdown state and release the
> > > shutdown pauses without calling arch_domain_resume(). This also works
> > > with on_reboot="soft-reset", where the shutdown reason is reboot.
> > >
> > > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> > > ---
> > > Follow-up to the v2 discussion of "xen/domain: make shutdown state explicit":
> > > https://lore.kernel.org/xen-devel/a0de8496-66cb-4e7f-854e-fcc0053bd666@suse.com/
> > > ---
> > >  xen/common/domain.c         | 22 +++++++++++++++++++---
> > >  xen/common/domctl.c         |  2 +-
> > >  xen/include/public/domctl.h |  1 +
> > >  xen/include/xen/sched.h     |  2 +-
> > >  4 files changed, 22 insertions(+), 5 deletions(-)
> > >
> > > diff --git a/xen/common/domain.c b/xen/common/domain.c
> > > index f3a2634d5f985e094236f81c49acbf6f9ebc8d58..470406af22725b150a308923e63a60cf26822168 100644
> > > --- a/xen/common/domain.c
> > > +++ b/xen/common/domain.c
> > > @@ -1425,9 +1425,10 @@ int domain_shutdown(struct domain *d, u8 reason)
> > >      return 0;
> > >  }
> > >
> > > -void domain_resume(struct domain *d)
> > > +static int domain_leave_shutdown_state(struct domain *d, bool resume)
> >
> > Since your posting, ce24d6ae8cd5 added a third caller of
> > domain_resume(), in xen/arch/arm/suspend.c:system_suspend(), which
> > now drops the return value. Please check the result there (at least a
> > printk) and mention this caller in the commit message.
> 
> Thanks for the review. I will check the return value in system_suspend()
> and mention it in the commit message.
> 
> I think BUG_ON() makes more sense here: this is the last running control
> domain, so if resuming it fails, no domain is left to resume the others.

Yes OK


> Also, does the overall approach in this RFC look good to you
> (requiring a completed shutdown for XEN_DOMCTL_resumedomain and
> handling soft reset separately)?

Yes, I think it is OK
--8323329-1981250575-1797641958=:4015846--

