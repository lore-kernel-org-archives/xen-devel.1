Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34EA606A32C
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuRSiYSS
Received: from list by lists.xenproject.org with outflank-mailman.1511197.1703618 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYtk7-0004jW-R1; Wed, 02 Dec 2026 23:28:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511197.1703618; Wed, 02 Dec 2026 23:28:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYtk7-0004jP-Ne; Wed, 02 Dec 2026 23:28:07 +0000
Received: by outflank-mailman (input) for mailman id 1511197;
 Wed, 02 Dec 2026 23:28:05 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYtk5-0004jJ-Oj
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 23:28:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYtk4-00Ct7F-FZ
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 00:28:04 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10a97d-bab6-0a2a0a5309dd-0a2a4507aea8-4
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 00:28:04 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10a982-b4ea-0a2a45070019-aceafc1fbcb6-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 00:28:04 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D9E164497A;
 Wed,  2 Dec 2026 23:28:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908151F00919;
 Wed,  2 Dec 2026 23:28:00 +0000 (UTC)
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
	s=k20260515; t=1796254081;
	bh=c1dXOB6GZkoEBXj56POcB3dfihx/lR5SDtMSHr9hRXU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ZuRSiYSSwN6e6B9I6mP3U7YKjMOUHIAeNh85go8VzOzailU0op4R8I+5s+C2jvsFV
	 pp1qWyJ5d0EiMOptZU220kgYWKSzPTck9GgAq+Ima4kDtX68hOhGdbTpp2ysJRgEdz
	 K4aqc6QBSD/TZLvsihd21IzNdVBZzVyHQ1uHMPSY7tFRbtbJRo9Rj9u6AG994UQ7yc
	 ByF3d/XK9uHFg8VOVJ8Xriowh/D9t23Zd8EokB7nFzPcWaM6k8TA2cnLZT1H00PUxk
	 XjsmG6E1ctB6k4n6CCithG/VS5AOS801CHTtCgj6AGEY+GfBcei+22fZNM9wrFdKiY
	 5DnVjJaDpIJfA==
Date: Wed, 2 Dec 2026 15:27:59 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
cc: Stefano Stabellini <sstabellini@kernel.org>, 
    Thomas Huth <thuth@redhat.com>, QEMU Developers <qemu-devel@nongnu.org>, 
    "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
    Anthony PERARD <anthony@xenproject.org>, xen-devel@lists.xenproject.org
Subject: Re: Can xenfv-4.2 be removed nowadays?
In-Reply-To: <aw6UY3GpayzOM8CQ@redhat.com>
Message-ID: <f6f8c821-5c8f-fa39-08cb-d6abfef4c5b7@kernel.org>
References: <7b691889-f9a9-48bd-b671-af3f44cb97a7@redhat.com> <9649c8f9-0eec-a812-85d6-f858f5ac11b8@kernel.org> <aw6UY3GpayzOM8CQ@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1809879970-1796254081=:1012590"
X-purgate-ID: tlsNG-ef75cf/1796254084-A4CCFAE4-8374D557/0/0
X-purgate-type: clean
X-purgate-size: 4903
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1809879970-1796254081=:1012590
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Tue, 1 Dec 2026, Daniel P. Berrangé wrote:
> On Mon, Nov 30, 2026 at 04:28:12PM -0800, Stefano Stabellini wrote:
> > +xen-devel
> > 
> > On Fri, 27 Nov 2026, Thomas Huth wrote:
> > >  Hi!
> > > 
> > > As you might know, since a couple of releases, QEMU has the policy to treat
> > > all versioned machine types older than 6 years as obsolete and disables them
> > > automatically. The code then can be removed.
> > > 
> > > This week, I started looking into removing the code of the old pc-q35-4.2 and
> > > pc-i440fx-4.2 machine types - but I got stuck with the "xenfv-4.2" machine
> > > since this is still calling the pc_i440fx_machine_4_2_options() function.
> > > 
> > > Being a Xen ignorant, this was quite confusing for me: Why is there this old
> > > "xenfv-4.2" machine, but not a newer one? Is it still used, or could it be
> > > removed nowadays, too? Or if it could not get removed completely, could it get
> > > replaced by a newer variant or non-versioned machine type instead?
> > 
> > Upstream Xen (libxl) does not use versioned machine types: it always
> > passes "-machine xenfv". From that point of view, xenfv-4.2 as such
> > could be removed.
> > 
> > However, since the removal of xenfv-3.1, "xenfv" is an alias of
> > xenfv-4.2 (see 6ccf1e73fc). If we remove xenfv-4.2, "xenfv" goes away
> > with it and HVM guests started by libxl fail with:
> > 
> >   qemu-system-i386: unsupported machine type: "xenfv"
> > 
> > So xenfv-4.2 cannot simply be dropped, but we could turn it into a
> > non-versioned machine type. It would need to keep the current 4.2
> > properties so that live migration and save/restore of existing guests
> > keep working.
> 
> If it needs to keep ABI compat with 4.2, then that is defacto
> a versioned machine type, whether it is used via the alias or
> not. Effectively Xen has been relying on the fact that no one
> would add a 'xenfv-11.2' and change 'xenfv' alias to point
> to that.

Yes, I think that is a fair point
 
 
> What was the criteria for deciding to switch from xenfv-3.1 to
> xenfv-4.2, and can be it repeated to get onto something less
> ancient ?

Honestly even I don't remember how it happened back then. But yes I
think we could upgrade to something less ancient.


> Outside this xenfv machine, every versioned machine gets a new
> version added in every release.
> 
> Each version, gets a 6 year lifetime before it is automatically
> deleted. We decided 6 years was sufficiently long for live
> migration compatibility between platform upgrades, without an
> intervening cold reboot of a VM.

Seems reasonable

 
> QEMU only wants to promise ABI compatibility for versioned
> machines that are following this scheme, but we've unfortunately
> overlooked xenfv-4.2 which wasn't using any of our macros for
> defining versions, as it was just hardcoded at a fixed version.
> 
> Being able to purge old versions is important for QEMU's ability
> to drop historical technical debt, so we really don't want to get
> fixated on an ancient version that can never be changed forever.
> For every other versioned machine our current oldest version is
> already raised to 6.0.

I see your point


 
> More generally though, I'm wondering if the 'xenfv' machine type
> really needs to exist though ?
> 
> Compared to the regular i440fx machine type the only differences
> appear to be
> 
>     m->max_cpus = HVM_MAX_VCPUS;
>     m->default_machine_opts = "accel=xen,suppress-vmdesc=on";
> 
> The default_machine_opts are just syntax sugar, iow, from an machine
> ABI point of view
> 
>    -M xenfv-4.2
> 
> would be functionally identical to
> 
>    -M pc-i440fx-4.2,suppress-vmdesc=on  -accel xen
> 
> The 'max_cpus' field is used to provide error checking on the -smp
> value, and I would have thought the Xen mgmt tools would already
> sanity check the CPU count before launching QEMU.
> 
> Unless I'm missing something else that's significant about 'xenfv',
> it feels like it is redundant and the Xen tools could be updated
> to use the standard pc-i440fx machine types, allowing us to phase
> out 'xenfv', after a suitable time has passed to allow updated
> Xen tools to deploy across the ecosystem.

Yes it looks that way to me as well


> With regards,
> Daniel
> -- 
> |: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
> |: https://libvirt.org          ~~          https://entangle-photo.org :|
> |: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|
> 
--8323329-1809879970-1796254081=:1012590--

