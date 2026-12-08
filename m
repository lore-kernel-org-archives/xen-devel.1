Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAB1606A33E
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=TETT5FXQ
Received: from list by lists.xenproject.org with outflank-mailman.1518548.1707289 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xawyX-0001qp-6J; Tue, 08 Dec 2026 15:19:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518548.1707289; Tue, 08 Dec 2026 15:19:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xawyX-0001qi-3K; Tue, 08 Dec 2026 15:19:29 +0000
Received: by outflank-mailman (input) for mailman id 1518548;
 Tue, 08 Dec 2026 15:19:27 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2563cf342000ad91@swg.vates.tech>)
 id 1xawyV-0001qI-AL
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:19:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xawyU-00BieM-NV
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 16:19:26 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2563cf342000ad91@swg.vates.tech>)
 id 6b181ff7-2eae-0a2a0a5409dd-0a2a450bea2e-28
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:19:26 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2563cf342000ad91@swg.vates.tech>)
 id 6b181ffe-b7e8-0a2a450b0019-b9ff1c12b393-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:19:26 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2563cf342000ad91.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 08 Dec 2026 15:19:24 +0000
Received: from l14 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id F11228317D;
 Tue,  8 Dec 2026 16:19:23 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=C7nku9Kgu+SzvIq8ja/peuaFgWFPj1L8Uq/3mu8gPpw=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=TETT5FXQ5gxMa/B6t49ADGj9wYMyYlNBGTqA0rxPkKCLBHoz4qjyMLVh9C3ofmXb8MyIqfmZm
 kGJKqQayAKiINuTsTYQrmVRzIXgTjZngDvy6yKahW7+Mf/HbOWMkw7g2iHyteEZd8nX55pAnnIi
 Krew2svJjqUkh7nLMGn8HsVIxxFPh7gTR68K/y4WkOob4WKugm7JtJx38XCPEqDSzgMgaiUSQCJ
 a/Btuklf4iY0SqPNcQ5FHQDm2f5573A5NMfswcMsL2DiWJhfVX7clQ4qd0c3TXNwdhQopO17NuW
 Fv7EwC4jDZowAsDA1MvI1vAnpFmyxfc+5dIhpibaZ61A==
X-Zone-Loop: e571e99f6e82e80bd2fb44cacb2629a6648ac9718910
x-campaign-type: default
x-transaction-id: a5f9e0a2-b53e-4c14-87d3-2da815611e25
x-swg-uid: 01-54eefa9b-8421-4a26-8e6d-c1a85446fec1
X-Mailer: Sweego
Message-ID:
 <1796743164.8631fc262581453bbf619ec5b2062170.1a2563cf342000ad91@vates.tech>
x-swg-bid: 1796743164.8631fc262581453bbf619ec5b2062170.1a2563cf342000ad91
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Tue, 8 Dec 2026 16:19:23 +0100
From: Anthony PERARD <anthony.perard@vates.tech>
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Marcus Granado <marcus.granado@citrix.com>,
	xen-devel@lists.xenproject.org,
	Roger Pau =?iso-8859-1?Q?Monn=E9?= <roger@xenproject.org>,
	Frediano Ziglio <freddy77@gmail.com>,
	Marek =?iso-8859-1?Q?Marczykowski-G=F3recki?= <marmarek@invisiblethingslab.com>,
	Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jbeulich@suse.com>
Subject: Re: [PATCH v2 1/9] tools/libs/guest: reject non-zero reserved fields
 in PAGE_DATA
References: <20261020200238.1815766-1-marcus.granado@citrix.com>
 <20261020200238.1815766-2-marcus.granado@citrix.com>
 <1796740733.8631fc262581453bbf619ec5b2062170.1a25617d917000ad91@vates.tech>
 <a2fb69da-0b8f-44cf-a9ab-1d5a2d03d56c@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <a2fb69da-0b8f-44cf-a9ab-1d5a2d03d56c@citrix.com>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.4a6.c2bb9e5ef54aebe5.1a2563cf0de.dbba88a952d9bc93=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796743164127
X-purgate-ID: tlsNG-42698a/1796743166-2C59A9EA-6716F589/0/0
X-purgate-type: clean
X-purgate-size: 4334
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.4a6.c2bb9e5ef54aebe5.1a2563cf0de.dbba88a952d9bc93=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 02:49:37PM +0000, Andrew Cooper wrote:
> On 08/12/2026 2:38 pm, Anthony PERARD wrote:
> > On Tue, Oct 20, 2026 at 09:02:29PM +0100, Marcus Granado wrote:
> >> A PAGE_DATA record has two reserved fields: the 32-bit field after
> >> count, and bits 59-52 of each pfn entry=2E  libxenguest ignores both =
on
> >> restore, as the specification's general rule for reserved fields
> >> requires, while the Python stream validator
> >> (tools/python/xen/migration/libxc=2Epy) rejects both=2E
> >>
> >> A receiver which ignores either field can silently misread a record
> >> which uses it to change how the record's contents are organised=2E
> >>
> >> Reject a PAGE_DATA record with either field non-zero=2E  Qualify the
> >> specification's general rule so that a record can override it, requir=
e
> >> rejection of both reserved fields, and bump the specification's
> >> revision=2E
> >>
> >> This deliberately tightens restore=2E  Every libxenguest since Xen 4=
=2E6,
> >> and convert-legacy-stream, writes both fields as zero, so no stream
> >> they produce is rejected=2E
> >>
> >> Backport: 4=2E17+
> >> Reported-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
> >> Assisted-by: Claude:claude-opus-5-5
> >> Signed-off-by: Marcus Granado <marcus=2Egranado@citrix=2Ecom>
> >>
> >> diff --git a/docs/specs/libxc-migration-stream=2Epandoc b/docs/specs/=
libxc-migration-stream=2Epandoc
> >> index 1319ce1f1e=2E=2Eb1c81b5d68 100644
> >> --- a/docs/specs/libxc-migration-stream=2Epandoc
> >> +++ b/docs/specs/libxc-migration-stream=2Epandoc
> >> @@ -76,7 +76,8 @@ All the fields within the headers and records have =
a fixed width=2E
> >>  Fields are always aligned to their size=2E
> >> =20
> >>  Padding and reserved fields are set to zero on save and must be
> >> -ignored during restore=2E
> >> +ignored during restore, unless the record containing them says
> >> +otherwise=2E
> >> =20
> >>  Integer (numeric) fields in the image header are always in big-endia=
n
> >>  byte order=2E
> >> @@ -298,12 +299,16 @@ Field       Description
> >>  ----------- --------------------------------------------------------
> >>  count       Number of pages described in this record=2E
> >> =20
> >> +(reserved)  Set to zero on save=2E  A restoring side must reject a
> >> +            record with this field non-zero=2E
> >> +
> >>  pfn         An array of count PFNs and their types=2E
> >> =20
> >>              Bit 63-60: XEN_DOMCTL_PFINFO_* type (from
> >>              `public/domctl=2Eh` but shifted by 32 bits)
> >> =20
> >> -            Bit 59-52: Reserved=2E
> >> +            Bit 59-52: Reserved=2E  Set to zero on save=2E  A restor=
ing
> >> +            side must reject a record with any of these bits set=2E
> >
> > I don't think it's safe enough to change the meaning of a field in a
> > record like that=2E It's not going to prevent restoring a image in a
> > previous version that didn't know that these bits now have a meaning a=
nd
> > should be checked=2E
>=20
> This was my suggestion=2E
>=20
> Yes, technically, it's not a "safe" change, but all known producers and
> consumers of this protocol are in the Xen tree=2E=C2=A0 Even if they're =
not, a
> producer would expect to write zero=2E
>=20
> It was an error (predating my work on upstreaming this, in fact) to have
> these fields as unchecked=2E=C2=A0 Especially as this field was intentio=
nally
> earmarked for compression type in the first place (yes, the compression
> plans go that far back)=2E
>=20
> We could take on yet more technical debt to work around a bad spec, or
> we could accept that it's a hypothetical corner case and do the easier f=
ix=2E

I guess we can expect current consumer that don't know about this spec
update to choke when trying to handle the record with the new format, at
least when checking the size of the record=2E

Acked-by: Anthony PERARD <anthony=2Eperard@vates=2Etech>

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.4a6.c2bb9e5ef54aebe5.1a2563cf0de.dbba88a952d9bc93=---

