Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D82606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=YskzD71B
Received: from list by lists.xenproject.org with outflank-mailman.1518492.1707232 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xawLK-0002FW-7w; Tue, 08 Dec 2026 14:38:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518492.1707232; Tue, 08 Dec 2026 14:38:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xawLK-0002FP-3M; Tue, 08 Dec 2026 14:38:58 +0000
Received: by outflank-mailman (input) for mailman id 1518492;
 Tue, 08 Dec 2026 14:38:57 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25617d917000ad91@swg.vates.tech>)
 id 1xawLJ-0002FJ-8H
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 14:38:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xawLI-00E7OW-75
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:38:56 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25617d917000ad91@swg.vates.tech>)
 id 6b18166c-bab6-0a2a0a5309dd-0a2a450998e8-22
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 15:38:55 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25617d917000ad91@swg.vates.tech>)
 id 6b18167f-be1a-0a2a45090019-b9ff1c239a25-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 15:38:55 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a25617d917000ad91.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 08 Dec 2026 14:38:53 +0000
Received: from l14 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id 6E2818355A;
 Tue,  8 Dec 2026 15:38:52 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=VEu+xDaj0LP+tGiDZDWjo8SjkGteIAry8TjxJybqWvU=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=YskzD71B1+6jRrkm509gHtwKE3UpsDWQnOZxEOIuVO0P8S9JlgjLFycFTEyUwTx2og+HJE+e/
 1pYsxLCX3L1i44R+Tmi7voG3CvslB6vRkMxsYIxMv6N/hVIBnqZrBV5WlxdtD5Scc7JtWo5voWK
 ZnF7llM+D5YXDbB3oKe369wimd/SaWxbCDyBwCTVWxKTjs56AQbZMIRO3EVpKeOG8HxX5UrA9Ex
 w9ERL7Bjo9kMg005xcxNk8kwesUJllK0dEqQSL9O4xid5lUguiftT5v/v5081n1dBZQ/s/0C5kh
 dmQf2hST5DWsnKTQUR4uWH5+I7YBcBMJxpg5WXXOl0xg==
X-Zone-Loop: 70f0d160179d8f0d7e3d0593ff9a7b8e0308ce7d55e3
x-campaign-type: default
x-transaction-id: dd706fbe-dd5b-4ebb-81a6-ccf11d1a0826
x-swg-uid: 01-0e1d9550-f376-48a4-8f2e-b45740d883e8
X-Mailer: Sweego
Message-ID:
 <1796740733.8631fc262581453bbf619ec5b2062170.1a25617d917000ad91@vates.tech>
x-swg-bid: 1796740733.8631fc262581453bbf619ec5b2062170.1a25617d917000ad91
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Tue, 8 Dec 2026 15:38:52 +0100
From: Anthony PERARD <anthony.perard@vates.tech>
To: Marcus Granado <marcus.granado@citrix.com>
Cc: xen-devel@lists.xenproject.org,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Roger Pau =?iso-8859-1?Q?Monn=E9?= <roger@xenproject.org>,
	Frediano Ziglio <freddy77@gmail.com>,
	Marek =?iso-8859-1?Q?Marczykowski-G=F3recki?= <marmarek@invisiblethingslab.com>,
	Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jbeulich@suse.com>
Subject: Re: [PATCH v2 1/9] tools/libs/guest: reject non-zero reserved fields
 in PAGE_DATA
References: <20261020200238.1815766-1-marcus.granado@citrix.com>
 <20261020200238.1815766-2-marcus.granado@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261020200238.1815766-2-marcus.granado@citrix.com>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.49e.97accb2e8ef3eb6f.1a25617d6aa.bd9fb9a9066f94d7=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796740732587
X-purgate-ID: tlsNG-bad1c0/1796740735-BE6DA034-F0925B7B/0/0
X-purgate-type: clean
X-purgate-size: 4297
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.49e.97accb2e8ef3eb6f.1a25617d6aa.bd9fb9a9066f94d7=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tue, Oct 20, 2026 at 09:02:29PM +0100, Marcus Granado wrote:
> A PAGE_DATA record has two reserved fields: the 32-bit field after
> count, and bits 59-52 of each pfn entry=2E  libxenguest ignores both on
> restore, as the specification's general rule for reserved fields
> requires, while the Python stream validator
> (tools/python/xen/migration/libxc=2Epy) rejects both=2E
>=20
> A receiver which ignores either field can silently misread a record
> which uses it to change how the record's contents are organised=2E
>=20
> Reject a PAGE_DATA record with either field non-zero=2E  Qualify the
> specification's general rule so that a record can override it, require
> rejection of both reserved fields, and bump the specification's
> revision=2E
>=20
> This deliberately tightens restore=2E  Every libxenguest since Xen 4=2E6=
,
> and convert-legacy-stream, writes both fields as zero, so no stream
> they produce is rejected=2E
>=20
> Backport: 4=2E17+
> Reported-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Marcus Granado <marcus=2Egranado@citrix=2Ecom>
>=20
> diff --git a/docs/specs/libxc-migration-stream=2Epandoc b/docs/specs/lib=
xc-migration-stream=2Epandoc
> index 1319ce1f1e=2E=2Eb1c81b5d68 100644
> --- a/docs/specs/libxc-migration-stream=2Epandoc
> +++ b/docs/specs/libxc-migration-stream=2Epandoc
> @@ -76,7 +76,8 @@ All the fields within the headers and records have a f=
ixed width=2E
>  Fields are always aligned to their size=2E
> =20
>  Padding and reserved fields are set to zero on save and must be
> -ignored during restore=2E
> +ignored during restore, unless the record containing them says
> +otherwise=2E
> =20
>  Integer (numeric) fields in the image header are always in big-endian
>  byte order=2E
> @@ -298,12 +299,16 @@ Field       Description
>  ----------- --------------------------------------------------------
>  count       Number of pages described in this record=2E
> =20
> +(reserved)  Set to zero on save=2E  A restoring side must reject a
> +            record with this field non-zero=2E
> +
>  pfn         An array of count PFNs and their types=2E
> =20
>              Bit 63-60: XEN_DOMCTL_PFINFO_* type (from
>              `public/domctl=2Eh` but shifted by 32 bits)
> =20
> -            Bit 59-52: Reserved=2E
> +            Bit 59-52: Reserved=2E  Set to zero on save=2E  A restoring
> +            side must reject a record with any of these bits set=2E


I don't think it's safe enough to change the meaning of a field in a
record like that=2E It's not going to prevent restoring a image in a
previous version that didn't know that these bits now have a meaning and
should be checked=2E

If I follow the current spec, there seems to be only two ways to
introduce compressed pages=2E First one is by using a new "pfinfo type" in
the existing PAGE_DATA record type, because we have:
   =20
    Restoring an image with unrecognised page types shall fail=2E

The second option is by introducing a new record type (like it was done
on the previous version of the patch series) which can have the new
rules of "reserved fields must be 0 even on restore", as described in
"Future Extensions":

    Extending an existing record type must be done by adding a new record
    type=2E  This allows old images with the old record to still be
    restored=2E

The new sentence added to this paragraph in this patch doesn't matter
because existing version will misread the proposed extension in the
next patch=2E=20

Note on this patch and following one: There's many sentence saying
"Reserved=2E Set to zero on save=2E A restoring side must reject a record
with any of these bits set=2E", we can probably replace these long
sentences by "Reserved, must be zero=2E" with a paragraph explaining what
"must be zero", that is "check on restore, reject if not 0"=2E

Cheers,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.49e.97accb2e8ef3eb6f.1a25617d6aa.bd9fb9a9066f94d7=---

