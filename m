Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05C0606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=MfdSXW6w
Received: from list by lists.xenproject.org with outflank-mailman.1534391.1715773 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpXX-00068R-HL; Wed, 16 Dec 2026 13:59:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534391.1715773; Wed, 16 Dec 2026 13:59:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpXX-00068J-E2; Wed, 16 Dec 2026 13:59:31 +0000
Received: by outflank-mailman (input) for mailman id 1534391;
 Wed, 16 Dec 2026 13:59:30 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269ab000072f0@swg.vates.tech>)
 id 1xdpXV-00067v-UG
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 13:59:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdpXV-002q1d-An
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 14:59:29 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269ab000072f0@swg.vates.tech>)
 id 6b22993b-e002-0a2a0a5209dd-0a2a450bb322-30
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:59:29 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269ab000072f0@swg.vates.tech>)
 id 6b229940-b7e8-0a2a450b0019-b9ff1c23816d-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:59:29 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27f269ab000072f0.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 13:59:26 +0000
Received: from localhost.localdomain
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id 3D3169201DA;
 Wed, 16 Dec 2026 13:59:25 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=7Y1VPjuuCXbb/p9WGWPjk7GUs4Drjlm64MroTqijUmE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=MfdSXW6wDqBCkpccxg6wl0qyRcTy73mlLDkdF2vX1OXw2KQpujr8mz868QvsopJnYOcLNlwQE
 GiGDnhL4iRsEEx+5UpMnBN6kMG+ghCdHn/kMTj6dbnceIuY5ArKe1GiyP8/mVcaneLmjtOgoMIS
 gBIn3lbUp2TN+soRMq4HK1CP/3JbhYntLbYuTstWqcIzYIJtdaDEkn7m57CKSTTzG1Td6PPEuHD
 cK0stBthxHxTFeWa7oVrQ70RrpEdMKEJxrap3sqK+MJjtheNbmd5ZCTiI6KzIY14m3xYlDd6XJC
 Yg5wffDK4CQhk1R7TbhD94aIPN9a0JciQLjhaf9vt7qw==
X-Zone-Loop: af511e88af2ab8d06aa22cb78fe0110d52640f0cad6a
x-campaign-type: default
x-transaction-id: 8550c414-6e79-47e5-ab74-b8dbe49b2d8f
x-swg-uid: 01-6a2e9f62-f001-42f6-8116-6990db212344
X-Mailer: Sweego
Message-ID:
 <1797429566.8631fc262581453bbf619ec5b2062170.1a27f269ab000072f0@vates.tech>
x-swg-bid: 1797429566.8631fc262581453bbf619ec5b2062170.1a27f269ab000072f0
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2 2/9] docs/specs, tools: define the PAGE_DATA flags
 field
From: Anthony PERARD <anthony.perard@vates.tech>
To: Marcus Granado <marcus.granado@citrix.com>
Cc: xen-devel@lists.xenproject.org, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Frediano Ziglio <freddy77@gmail.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 =?utf-8?q?Marek_Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>, 
 Teddy Astie <teddy.astie@vates.tech>
In-Reply-To: <20261020200238.1815766-3-marcus.granado@citrix.com>
References: <20261020200238.1815766-1-marcus.granado@citrix.com>
 <20261020200238.1815766-3-marcus.granado@citrix.com>
Date: Wed, 16 Dec 2026 14:59:18 +0100
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.8d.6ef9e95dd928f9e7.1a27f2697e3.1a1e50bde0e8b08b=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797429565423
X-purgate-ID: tlsNG-42698a/1797429569-AA6DA9EA-E616807C/0/0
X-purgate-type: clean
X-purgate-size: 8881
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.8d.6ef9e95dd928f9e7.1a27f2697e3.1a1e50bde0e8b08b=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Marcus,

> diff --git a/docs/specs/libxc-migration-stream=2Epandoc b/docs/specs/lib=
xc-migration-stream=2Epandoc
> index b1c81b5d68f2=2E=2Efd44dd6e0a79 100644
> --- a/docs/specs/libxc-migration-stream=2Epandoc
> +++ b/docs/specs/libxc-migration-stream=2Epandoc
> @@ -3,7 +3,8 @@
>    Andrew Cooper <<andrew=2Ecooper3@citrix=2Ecom>>
>    Wen Congyang <<wency@cn=2Efujitsu=2Ecom>>
>    Yang Hongyang <<hongyang=2Eyang@easystack=2Ecn>>
> -% Revision 4
> +  Marcus Granado <<marcus=2Egranado@citrix=2Ecom>>
> +% Revision 5
> =20
>  Introduction
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> @@ -279,7 +280,7 @@ memory contents=2E
> =20
>       0     1     2     3     4     5     6     7 octet
>      +-----------------------+-------------------------+
> -    | count (C)             | (reserved)              |
> +    | count (C)             | flags                   |
>      +-----------------------+-------------------------+
>      | pfn[0]                                          |
>      +-------------------------------------------------+
> @@ -299,8 +300,19 @@ Field       Description
>  ----------- --------------------------------------------------------
>  count       Number of pages described in this record=2E
> =20
> -(reserved)  Set to zero on save=2E  A restoring side must reject a
> -            record with this field non-zero=2E
> +flags       Bit 7-0:  Algorithm used to encode page_data=2E
> +
> +                      0x00: None=2E  page_data is page_size octets of
> +                            uncompressed contents per present page=2E
> +
> +                      0x01 - 0xFF: Unassigned=2E
> +
> +                      A restoring side must fail on an algorithm value =
it
> +                      does not implement, rather than attempting to
> +                      interpret the page_data=2E

Like for `pfn`, the list of algo could go below, and the values could be
called "Reserved" and not "Unassigned"=2E

Also, it's likely toooo many words about unknown/unimplemented
compression algorithm=2E For unknown page types, the workind is simpler
and shorter, we could take it as example:

    Restoring an image with unrecognised page types shall fail=2E


> +            Bit 31-8: Reserved=2E  Set to zero on save=2E  A restoring =
side
> +                      must reject a record with any of these bits set=
=2E

"Must be zero" could be enough=2E

> =20
>  pfn         An array of count PFNs and their types=2E
> =20
> @@ -312,8 +324,8 @@ pfn         An array of count PFNs and their types=
=2E
> =20
>              Bit 51-0: PFN=2E
> =20
> -page_data   page_size octets of uncompressed page contents for each
> -            page set as present in the pfn array=2E
> +page_data   Contents of each page set as present in the pfn array,
> +            encoded with the algorithm in flags bits 7-0=2E
>  --------------------------------------------------------------------
> =20
>  Note: Count is strictly > 0=2E  N is strictly <=3D C and it is possible=
 for there
> @@ -802,7 +814,9 @@ The format may be extended by adding additional reco=
rd types=2E
> =20
>  Extending an existing record type must be done by adding a new record
>  type=2E  This allows old images with the old record to still be
> -restored=2E
> +restored=2E  An existing record type may instead be extended in place i=
f
> +a receiver which predates the extension is guaranteed to reject the
> +extended record rather than misread it=2E

This addition likely want to go in the previous patch, since this isn't
specific to the PAGE_DATA record=2E

>  The image header may only be extended by _appending_ additional
>  fields=2E  In particular, the `marker`, `id` and `version` fields must
> diff --git a/tools/libs/guest/xg_sr_restore=2Ec b/tools/libs/guest/xg_sr=
_restore=2Ec
> index eae5a8e82834=2E=2E93b020b55f94 100644
> --- a/tools/libs/guest/xg_sr_restore=2Ec
> +++ b/tools/libs/guest/xg_sr_restore=2Ec
> @@ -401,10 +401,10 @@ static int handle_page_data(struct xc_sr_context *=
ctx, struct xc_sr_record *rec)
>      }
> =20
>      /* Reject rather than ignore: a future use may change the layout=2E=
 */
> -    if ( pages->_res1 !=3D 0 )
> +    if ( pages->flags & PAGE_DATA_FLAGS_RESZ_MASK )
>      {
> -        ERROR("Reserved field set in PAGE_DATA record: %#x",
> -              (unsigned int)pages->_res1);
> +        ERROR("Reserved bits set in PAGE_DATA record: %#x",
> +              (unsigned int)(pages->flags & PAGE_DATA_FLAGS_RESZ_MASK))=
;
>          goto err;
>      }
> =20
> @@ -463,13 +463,24 @@ static int handle_page_data(struct xc_sr_context *=
ctx, struct xc_sr_record *rec)
>          types[i] =3D type;
>      }
> =20
> -    if ( rec->length !=3D (sizeof(*pages) +
> -                         (sizeof(uint64_t) * pages->count) +
> -                         (PAGE_SIZE * pages_of_data)) )
> +    switch ( pages->flags & PAGE_DATA_ALGO_MASK )
>      {
> -        ERROR("PAGE_DATA record wrong size: length %u, expected "
> -              "%zu + %zu + %lu", rec->length, sizeof(*pages),
> -              (sizeof(uint64_t) * pages->count), (PAGE_SIZE * pages_of_=
data));
> +    case PAGE_DATA_ALGO_NONE:
> +        if ( rec->length !=3D (sizeof(*pages) +
> +                             (sizeof(uint64_t) * pages->count) +
> +                             (PAGE_SIZE * pages_of_data)) )
> +        {
> +            ERROR("PAGE_DATA record wrong size: length %u, expected "
> +                  "%zu + %zu + %lu", rec->length, sizeof(*pages),
> +                  (sizeof(uint64_t) * pages->count),
> +                  (PAGE_SIZE * pages_of_data));
> +            goto err;
> +        }
> +        break;
> +
> +    default:
> +        ERROR("Unsupported algorithm %u in PAGE_DATA record",
> +              (unsigned int)(pages->flags & PAGE_DATA_ALGO_MASK));

Why cast the value when we can use things like PRIu32? I'm only
commenting on this one because it's a new error message=2E

>          goto err;
>      }
> =20
> diff --git a/tools/python/xen/migration/libxc=2Epy b/tools/python/xen/mi=
gration/libxc=2Epy
> index e52e632cb106=2E=2E2906b78d3678 100644
> --- a/tools/python/xen/migration/libxc=2Epy
> +++ b/tools/python/xen/migration/libxc=2Epy
> @@ -86,6 +86,11 @@ PAGE_DATA_FORMAT             =3D "II"
>  PAGE_DATA_PFN_MASK           =3D (1 << 52) - 1
>  PAGE_DATA_PFN_RESZ_MASK      =3D ((1 << 60) - 1) & ~((1 << 52) - 1)
> =20
> +# page_data flags: bits 7-0 algorithm, bits 31-8 reserved (must reject)

"must reject" you likely mean "must be zero"

Although, that comment isn't useful, it duplicates information from the
spec=2E Just saying "page_data flags" is ok and enough I think=2E

> +PAGE_DATA_ALGO_MASK          =3D 0x000000ff
> +PAGE_DATA_FLAGS_RESZ_MASK    =3D 0xffffff00
> +PAGE_DATA_ALGO_NONE          =3D 0x00
> +
>  # flags from xen/public/domctl=2Eh: XEN_DOMCTL_PFINFO_* shifted by 32 b=
its
>  PAGE_DATA_TYPE_SHIFT         =3D 60
>  PAGE_DATA_TYPE_LTABTYPE_MASK =3D (0x7 << PAGE_DATA_TYPE_SHIFT)
> @@ -259,11 +264,14 @@ class VerifyLibxc(VerifyBase):
>              raise RecordError(
>                  "PAGE_DATA record must be at least %d bytes long" % (mi=
nsz, ))
> =20
> -        count, res1 =3D unpack(PAGE_DATA_FORMAT, content[:minsz])
> +        count, flags =3D unpack(PAGE_DATA_FORMAT, content[:minsz])
> =20
> -        if res1 !=3D 0:
> +        if flags & PAGE_DATA_FLAGS_RESZ_MASK:
>              raise StreamError(
> -                "Reserved bits set in PAGE_DATA record 0x%04x" % (res1,=
 ))
> +                "Reserved bits set in PAGE_DATA record 0x%08x"
> +                % (flags & PAGE_DATA_FLAGS_RESZ_MASK, ))

Can you store that value in a variable instead of repeating the same
thing twice?

> +
> +        algo =3D flags & PAGE_DATA_ALGO_MASK
> =20
>          pfnsz =3D count * 8
>          if (len(content) - minsz) < pfnsz:
> @@ -289,9 +297,17 @@ class VerifyLibxc(VerifyBase):
>                  nr_pages +=3D 1
> =20
>          pagesz =3D nr_pages * 4096
> -        if len(content) !=3D minsz + pfnsz + pagesz:
> -            raise RecordError("Expected %u + %u + %u, got %u" %
> -                              (minsz, pfnsz, pagesz, len(content)))
> +        datasz =3D len(content) - minsz - pfnsz
> +
> +        if algo =3D=3D PAGE_DATA_ALGO_NONE:
> +
> +            if datasz !=3D pagesz:

Why did you change the condition?

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.8d.6ef9e95dd928f9e7.1a27f2697e3.1a1e50bde0e8b08b=---

