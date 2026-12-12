Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8C7606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 19:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=lurUgMGH
Received: from list by lists.xenproject.org with outflank-mailman.1527162.1711944 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcT4h-0007QE-4b; Sat, 12 Dec 2026 19:48:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1527162.1711944; Sat, 12 Dec 2026 19:48:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcT4h-0007Q7-1O; Sat, 12 Dec 2026 19:48:07 +0000
Received: by outflank-mailman (input) for mailman id 1527162;
 Sat, 12 Dec 2026 19:48:05 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a26bcc4c690008387@swg.vates.tech>)
 id 1xcT4f-0007Q0-Gv
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 19:48:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcT4e-009d29-Mg
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 20:48:04 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a26bcc4c690008387@swg.vates.tech>)
 id 6b1da4f4-bab6-0a2a0a5309dd-0a2a450abd40-0
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 20:48:04 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a26bcc4c690008387@swg.vates.tech>)
 id 6b1da4f4-f2d2-0a2a450a0019-b9ff1c2390e1-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 20:48:04 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a26bcc4c690008387.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 12 Dec 2026 19:48:00 +0000
Received: from [192.168.1.61] (142.220.66.37.rev.sfr.net [37.66.220.142])
 (Authenticated sender: ngoc-tu.dinh@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 7F3A981EBD;
 Sat, 12 Dec 2026 20:47:59 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=qd1wtie0yXDIFadAvF4WCsVJDY4AVxc+dTdeqe4YWXs=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=lurUgMGH1w4q4UjbzsB/70gUHciMslnkprwkBdNt2sgrmi8ooHt1z8tCKDuvP40sWU7ey0mYo
 ObPnicW+WjJSBfOkKpTDBpf+qC/kP9JDPAaTuX73Ns8cyJraaKoWvG2v6/7OpLa0VXD5E9bnFsM
 bDviq9V8Z8UcEnk4qd/tNG3QE7KfZnQdG9S/DIM+AeWaSgw9XtfIAgwAjTEWnv+l8qW1lc+OfPu
 L9NN8TdK9Smp1ceP0rTVkiIDk8GcraO0ls5+fQsADntzu2zt9s1Y3nYvSDqcFIdGR12SJYreSSq
 3nwrAYVoJwsHLnPblUUqpTbQmP9vAm4Oa1RjZyXnDTCg==
X-Zone-Loop: e944a9711d30e0c8bc366724daf8a979522d3b1a4108
x-campaign-type: default
x-transaction-id: 4dda4985-549e-4af4-b789-8a7e62f50250
x-swg-uid: 01-a5b2c97a-fe14-4ccd-b21c-09166c8ba21a
X-Mailer: Sweego
Message-ID:
 <1797104880.8631fc262581453bbf619ec5b2062170.1a26bcc4c690008387@vates.tech>
x-swg-bid: 1797104880.8631fc262581453bbf619ec5b2062170.1a26bcc4c690008387
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Sat, 12 Dec 2026 20:47:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/2] libxenguest: Add support for Invariant TSC
 migration
Content-Language: en-US
To: David Woodhouse <dwmw2@infradead.org>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>,
 Juergen Gross <jgross@suse.com>,
 =?UTF-8?Q?Marek_Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>
References: <1796910455.8631fc262581453bbf619ec5b2062170.1a2603599cc0002bdb@vates.tech>
 <cabe627f10ce62bbbb820f88a0ea5980e7203442.camel@infradead.org>
 <1797086482.8631fc262581453bbf619ec5b2062170.1a26ab38e8b0008387@vates.tech>
 <094df71ac9f45babbdb4b1993c5001127d8a7869.camel@infradead.org>
From: Tu Dinh <ngoc-tu.dinh@vates.tech>
In-Reply-To: <094df71ac9f45babbdb4b1993c5001127d8a7869.camel@infradead.org>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.5d7.c68ad8937a51e6ee.1a26bcc4858.bc16c6573a78e19e=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797104879708
X-purgate-ID: tlsNG-4011c0/1797104884-583CCCFC-40D5A8A4/0/0
X-purgate-type: clean
X-purgate-size: 3559
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.5d7.c68ad8937a51e6ee.1a26bcc4858.bc16c6573a78e19e=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 12/12/2026 17:35, David Woodhouse wrote:
> On Sat, 2026-12-12 at 15:41 +0100, Teddy Astie wrote:
>>
>> It can be interesting, but with this proposal, we're trying to ensure
>> that TSC is (hopefully) "always" invariant (including frequency doesn't
>> change)=2E In both vPTP and ITSC cases, the guest readings is going to =
be
>> offset by both hosts divergence on idea of time (either through TSC gap
>> or PTP time gap)=2E The best we can do with vPTP is to tell the guest t=
hat
>> there may be a time problem=2E Although one case I think it can be usef=
ul
>> is calibrating the time for guests running on a single host; or as a
>> improved "pvclock" in the case we don't want to provide ITSC=2E
>=20
> Clocks *do* always change on live migration, even when migrating
> between ostensibly identical hosts=2E That nominal =C2=B150PPM tolerance=
 on
> the frequency is what NTP (or PTP/1PPS/whatever) is there to discipline
> away, and it could be -50PPM on one host, and +50PPM on the next=2E
>=20
> You don't want to try to use frequency scaling to magic that away=2E Wit=
h
> VMClock you can tell the guests, *and* give them that notification that
> they should throw away any finer-grained calibration that they've done=
=2E
>=20
>=20
>> On Xen, migrations being cooperative means that the guest knows when a
>> migration occurs=2E So we can patch the guest to "do something with tim=
e"
>> when it happens=2E
>=20
> Don't rely on that=2E Assume that Guest Transparent Live Migration *will=
*
> get merged at some point before the eventual heat death of the
> universe=2E It's required for live update=C2=B9, and *surely* someone st=
ill
> cares about that?
>=20
>=20
>=20
> =C2=B9 in all sane words that I even want to contemplate

Thanks for the very insightful comment=2E IMO, Xen is currently running=20
into timekeeping limitations that I imagine Linux/KVM has already gone=20
through=2E I do have a few questions for the timekeeping experts:

1=2E I agree with your judgement that clock changes are inevitable during=
=20
live migration and similar disruption events, so is it the case that=20
"invariance across all running states" is not really possible/desirable=20
to promise in a VM context?
2=2E I noticed that the pvclock offers a GUEST_STOPPED bit which in my=20
understanding is supposed to be equivalent to vmclock's disruption=20
marker=2E But it seems like the GUEST_STOPPED bit is not integrated to the=
=20
same level to the latter=2E Is there a reason behind it or was it merely=
=20
because of lack of attention to the pvclock implementation?
3=2E I see that vmclock provides to guest a precise true TAI + dispersion=
=20
information (like what NTP would provide), but at the same time NTP is=20
still supposed to be used=2E Is there a reason why a pure hypervisor-only=
=20
integrated timekeeping + time sync is not preferable given that vmclock=20
is less fragile than guest-driven NTP? If not, that'd be a good reason=20
for Xen to start keeping track of and providing true TAI (it currently=20
provides to guests an offsetted UTC driven by occasional reports without=
=20
any slewing, dispersion or leap indicator)


-- 
Ngoc Tu Dinh | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates =
solutions

web: https://vates=2Etech
---=Part.5d7.c68ad8937a51e6ee.1a26bcc4858.bc16c6573a78e19e=---

