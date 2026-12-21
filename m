Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647D1606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzB4mS2q
Received: from list by lists.xenproject.org with outflank-mailman.1544602.1719793 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfmcp-0002EP-SI; Mon, 21 Dec 2026 23:17:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544602.1719793; Mon, 21 Dec 2026 23:17:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfmcp-0002EI-Pi; Mon, 21 Dec 2026 23:17:03 +0000
Received: by outflank-mailman (input) for mailman id 1544602;
 Mon, 21 Dec 2026 23:17:03 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xfmco-0002EC-Vs
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 23:17:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfmco-000pze-7g
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 00:17:02 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29b357-8faa-0a2a0a5109dd-0a2a450193d4-16
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 00:17:02 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29b36c-5bcc-0a2a45010019-aceafc1faa26-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 00:17:01 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DB762413C9;
 Mon, 21 Dec 2026 23:16:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C1F71F000E8;
 Mon, 21 Dec 2026 23:16:58 +0000 (UTC)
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
	s=k20260515; t=1797895019;
	bh=XSm6W48NMDgD6v5sN+mdrPcXFKCBLzqCx/ZYe7QmvmQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=JzB4mS2qD4oWROWw/FdwivqxndZs59Zpn7ljvZfaeyUMBnZbJqkN+Z0u7oaLAxnZ8
	 O7Vc1f1Um+Zx14Zqda7BYVOnmE6gojxSPMRr9tdHfyKXmtctdEAfIBNZ2U5cRd5CVa
	 9d77emGt79gHGVOBI4doKe7j8l6JVg0/NDJJtyDEsyi4TQCeB0QMlqxT91knHSLaik
	 P7HVwUAB9m3XJkQBlBL2DGF4ZayI4Ui0eWmYvHuYTYcSXAQTxEL74QitFm/uyBXiM8
	 dvRayttrdkmsVKJrzsPaVr4wEUgFPxujbpHsjUPzLLRP+LFWgsUh2n7gt8uml+evac
	 NAZyRCD6io1mw==
Date: Mon, 21 Dec 2026 15:16:52 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
cc: Jan Beulich <jbeulich@aol.com>, alejandro.garciavallejo@amd.com, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    xen-devel@lists.xenproject.org
Subject: Re: [PATCH v3 1/3] xen/rcu: introduce the concept of RCU epoch
In-Reply-To: <aykKXhjL5TLMCH6p@Mac.lan>
Message-ID: <e7ef6910-e3ad-d654-5d43-e0758539faa0@kernel.org>
References: <cover.1797620983.git.roger.pau@amd.com> <f7a050b98cc52699b77d3c4a89fd7f8ecc85c4a6.1797620983.git.roger.pau@amd.com> <392db27e-c24f-4717-a1c1-f4593eaabfbf@aol.com> <aykKXhjL5TLMCH6p@Mac.lan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-102112309-1797895019=:287239"
X-purgate-ID: tlsNG-d62444/1797895022-4D75C5FD-A80DCBA4/0/0
X-purgate-type: clean
X-purgate-size: 3630
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-102112309-1797895019=:287239
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Mon, 21 Dec 2026, Roger Pau Monné wrote:
> On Mon, Dec 21, 2026 at 11:28:46AM +0100, Jan Beulich wrote:
> > On 18.12.2026 21:31, Roger Pau Monne wrote:
> > > An RCU epoch signals the lifetime of RCU references.  Each CPU records the
> > > epoch in force when it enters an RCU critical section.  When a callback is
> > > queued the current epoch is stored in the callback and the global epoch is
> > > then bumped, as a way to know when all CPUs have moved past a specific
> > > epoch.  At that point there can be no remaining references to objects
> > > fetched during the callback's epoch.
> > > 
> > > The compiler barrier is switched to a full memory barrier, as future uses
> > > of rcu_lock_cnt must ensure the count is increased before taking a
> > > reference to any RCU protected object.
> > > 
> > > Access rcu_lock_cnt, rcu_lock_epoch and rcu_epoch through ACCESS_ONCE()
> > > to stop the compiler shattering the loads and stores.
> > 
> > Didn't we say several times though that such shattering is guaranteed to
> > not happen with the compilers we use, even if this isn't clearly written
> > down anywhere?
> 
> I think we do, but I couldn't find any reference.  I also recalled
> that at some point we said ACCESS_ONCE() was assumed to provide such
> non-shattered access guarantees.  I'm happy to switch to plain
> accesses plus barriers for ordering when needed.  I just want to
> avoid this becoming another discussion about ACCESS_ONCE() vs
> {read,write}_atomic() vs plain accesses.
> 
> > (As long as the datum is no wider than a machine word and
> > properly aligned, that is.) As I think I indicated earlier, especially
> > ACCESS_ONCE() in read-modify-write operations look suspicious to me, at
> > least at the first and second glance.
> 
> OK, let me switch to plain accesses then and note in the commit
> message that supported compilers guarantee those to be non-shattered.
> There's one barrier() needed then, to guarantee the ordering.

It came up in 2020 on "x86: restore pv_rtc_handler() invocation": Andrew
argued that ACCESS_ONCE() guarantees a single access for natural integer
sizes, pointing at Linux's memory-barriers.txt, while Jan argued that
volatile only guarantees the number of accesses, not that one isn't
split into several instructions. Then again on "evtchn: convert vIRQ
lock to an r/w one", where Julien asked for it for virq_to_evtchn[],
which ended up as 8be06d7055dc.

In theory, ACCESS_ONCE() is needed: the C standard gives no guarantee,
and the cases where compilers do split accesses are on non-x86
architectures. The example in memory-barriers.txt is a 32-bit constant
stored as two 16-bit store-immediates, which GCC really does on
architectures that have such instructions. On x86 there is little reason
for a compiler to ever do it, which is why the plain accesses have never
bitten us there.

That said, we have never been consistent about it in Xen. Some places
use ACCESS_ONCE(), others {read,write}_atomic(), and many more rely on
plain accesses, including the RCU code Roger is replacing.

So I would have preferred to keep ACCESS_ONCE() for the variables that
have remote readers (rcu_lock_cnt, rcu_lock_epoch, rcu_epoch), but
given the state of the rest of the code base I won't insist.
--8323329-102112309-1797895019=:287239--

