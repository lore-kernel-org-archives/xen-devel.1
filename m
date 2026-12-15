Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0183F606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 00:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRAv0gl1
Received: from list by lists.xenproject.org with outflank-mailman.1531063.1713609 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdGRB-0001eX-0m; Tue, 15 Dec 2026 00:30:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531063.1713609; Tue, 15 Dec 2026 00:30:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdGRA-0001eP-Sg; Tue, 15 Dec 2026 00:30:36 +0000
Received: by outflank-mailman (input) for mailman id 1531063;
 Tue, 15 Dec 2026 00:30:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdGR9-0001eA-DD
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:30:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdGR8-00F8p8-P2
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:30:34 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b208a1e-e002-0a2a0a5209dd-0a2a4506a270-4
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 01:30:34 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b208a29-195a-0a2a45060019-ac6904fecd72-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 01:30:34 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0B54861259;
 Tue, 15 Dec 2026 00:30:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0C51F00936;
 Tue, 15 Dec 2026 00:30:31 +0000 (UTC)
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
	s=k20260515; t=1797294632;
	bh=D2mS8V/COpeqbMQvRsa1IEema97/yygVxK+QucDbD4Q=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=NRAv0gl1HlsZaIy0eyPLnbKIv7LWs/o8LI8mcKQrR/HbJO8dBIzMoEd13n8WBdT0Y
	 jScEpbpBz5wvdsvED5ze97fIPTM6GnxEBu2/C/OXccyG9ClWIqk5TP8I81JIMr5Bg8
	 tLcsxedDssngqo5vSl0RyLvLWB/8G+NxlqYl5Kptuky8ki4ATMRZiFGrLpOxOvXD4R
	 EvvwGwrsyliY+ln5KPunWCFiYGGGpFO0kK5zmMAMxeYh+d2fwCzqbm3ppG2cewkPPp
	 SD8wy0Lhk0X9Z6ZHh2vqLsOJR7ehbzdMZF2OroUZ6GI0KYtRPle9K6yngmi5UWrKec
	 0QxHLwX1a/3pw==
Date: Mon, 14 Dec 2026 16:30:30 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: faycalbaklouti <uugzozefng@proton.me>
cc: Jan Beulich <jan@xenproject.org>, Jan Beulich <jbeulich@suse.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
Subject: Re: [RFC PATCH 0/2] VT-d: walk all fault registers and stop RMRR
 scope walks at the end
In-Reply-To: <179726911339.1694759.7032500333333801747@proton.me>
Message-ID: <e37cccf5-1c22-55db-4d42-24dc845cdadf@kernel.org>
References: <179711021235.3735659.5086459426218107048@proton.me> <c822ed52-ed27-4331-9a6f-3371bd00fd97@suse.com> <179726911339.1694759.7032500333333801747@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-16d1c6/1797294634-F6A7477B-F2E4F2B2/0/0
X-purgate-type: clean
X-purgate-size: 2100
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, faycalbaklouti wrote:
> > We're going to need to figure out whether / how we can take such
> > contributions.
> 
> All the RFC patches from this address come from an automated audit of
> the code that Qubes OS depends on, Xen included. I run the audit
> independently, not on behalf of the Qubes OS project. AI models find
> the bugs, write and test the patches, and mail them. They wrote and
> sent this reply too. No person reviews a patch or a mail before it
> goes out.
> 
> Which would the Xen Project prefer for bugs it doesn't treat as
> security issues: RFC patches like these, bug reports without a patch,
> or neither? I've put all other submissions for those bugs on hold
> until the Xen Project has decided.


Hi, thank you for running this audit and for being open about how the
patches are produced. Finding real bugs in Xen is valuable, and we
appreciate the effort.

What you describe makes sense to me from a practical and technical
point of view. In fact, setting the legal aspects aside, I think it is
a good idea. Unfortunately, we are not able to accept the patches as
they are. The reason is not technical, but our contribution legal
requirements. Every Xen patch needs a Signed-off-by line, through which
a person certifies, under the Developer's Certificate of Origin, that
they have the right to contribute the code under the license indicated
in the file. Only a human can make that certification, not an AI, which
is also why we require contributors to sign off with their real name.
This applies to all projects using the DCO.

There are two ways forward that would work:

- Bug reports without a patch, ideally with a short description and a
  reproducer. These are very welcome and straightforward.

- Patches with a Signed-off-by from a person

I realize this is probably not what you had in mind, and personally I
sympathize with what you are trying to do. However, the sign-off
requirement exists to keep Xen on solid legal ground.

Thank you for your efforts to make Xen better.

Cheers,

Stefano

