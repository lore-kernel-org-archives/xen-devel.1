Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA28606A320
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=g6JsKrj1
Received: from list by lists.xenproject.org with outflank-mailman.1534396.1715812 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpXZ-0006y8-VV; Wed, 16 Dec 2026 13:59:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534396.1715812; Wed, 16 Dec 2026 13:59:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpXZ-0006ww-R9; Wed, 16 Dec 2026 13:59:33 +0000
Received: by outflank-mailman (input) for mailman id 1534396;
 Wed, 16 Dec 2026 13:59:33 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f26a03200072f0@swg.vates.tech>)
 id 1xdpXZ-0006bc-0w
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 13:59:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdpXY-00AMne-Dm
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 14:59:32 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f26a03200072f0@swg.vates.tech>)
 id 6b22993b-bab6-0a2a0a5309dd-0a2a4501c7b8-22
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:59:32 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f26a03200072f0@swg.vates.tech>)
 id 6b229941-5bcc-0a2a45010019-b9ff1c12a021-5
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:59:32 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27f26a03200072f0.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 13:59:27 +0000
Received: from localhost.localdomain
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id F13BE9202BA;
 Wed, 16 Dec 2026 13:59:26 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=Vt97qDpPJ2A6wLO+3dLnmullzM7RSgS9l99qh/nngCM=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=g6JsKrj189YwtCwmFkqkTflKVHZvNZGRrbBnraL98IvGiM7JzWEsa1h3YU39y549PqJOkQ6sS
 +leFhnVJEXrBnnqBLBYJZT+D5BhFokEFtfcaabKXzaLaCYiXbDCMGZi+NIQqiaRtu0SPL2XiV6l
 jsvz02iLJPdM+YC35LHhajEDWXsUtqwEMZbvWAKfnRKGqybhRSw2uXPEkFTFBarwmoboS5ZkD35
 VVUYWTnEhbmy/yUrytj6AOuiIRpEWTObGgCrWR3XKX2ExlVNDW8p0ZApOE+411dxQkhyHTG7qk3
 RCdFMLXdxAQjGpIwMlutYrYKyNuZ42gCL9vwAmRGU9RQ==
X-Zone-Loop: fc9344841e2ad7110f542a1178a9d60ddc53df3230f8
x-campaign-type: default
x-transaction-id: 8408f0fb-461a-4ade-8a0e-245c1dcd97cf
x-swg-uid: 01-50458294-f689-4af5-b167-9b8dfb5d6c4a
X-Mailer: Sweego
Message-ID:
 <1797429567.8631fc262581453bbf619ec5b2062170.1a27f26a03200072f0@vates.tech>
x-swg-bid: 1797429567.8631fc262581453bbf619ec5b2062170.1a27f26a03200072f0
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2 9/9] tools/libs/guest: compress the PAGE_DATA pfn
 array too
From: Anthony PERARD <anthony.perard@vates.tech>
To: Marcus Granado <marcus.granado@citrix.com>
Cc: xen-devel@lists.xenproject.org, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Frediano Ziglio <freddy77@gmail.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 =?utf-8?q?Marek_Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>, 
 Teddy Astie <teddy.astie@vates.tech>
In-Reply-To: <20261020200238.1815766-10-marcus.granado@citrix.com>
References: <20261020200238.1815766-1-marcus.granado@citrix.com>
 <20261020200238.1815766-10-marcus.granado@citrix.com>
Date: Wed, 16 Dec 2026 14:59:18 +0100
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.92.7840f7f9fe2311f.1a27f269e8a.2b2a3bdb8baf7f46=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797429567114
X-purgate-ID: tlsNG-d62444/1797429572-BEAD05FD-AA634D49/0/0
X-purgate-type: clean
X-purgate-size: 5628
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.92.7840f7f9fe2311f.1a27f269e8a.2b2a3bdb8baf7f46=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Marcus,

> diff --git a/docs/specs/libxc-migration-stream=2Epandoc b/docs/specs/lib=
xc-migration-stream=2Epandoc
> index 2d25e70e131c=2E=2E86028c7d205e 100644
> --- a/docs/specs/libxc-migration-stream=2Epandoc
> +++ b/docs/specs/libxc-migration-stream=2Epandoc
> @@ -326,7 +326,47 @@ flags       Bit 7-0:  Algorithm used to encode page=
_data=2E
>                        does not implement, rather than attempting to
>                        interpret the page_data=2E
> =20
> -            Bit 31-8: Reserved=2E  Set to zero on save=2E  A restoring =
side
> +            Bit 8:    Compressed pfn array=2E  The pfn array is
> +                      compressed too, with the algorithm in bits 7-0=2E
> +                      May only be set when bits 7-0 are not 0x00; a
> +                      restoring side must reject the record otherwise=
=2E
> +
> +                      When set, the pfn array is not present in
> +                      plaintext=2E  The flags field is instead followed
> +                      by pfn_frame, whose decompressed content is the
> +                      count pfn entries (count * 8 octets, encoded as
> +                      for pfn below), then page_data_frame, whose
> +                      decompressed content is page_size octets for each
> +                      page set as present in that pfn array=2E  They ar=
e
> +                      back to back, with no separator, length field or
> +                      padding between them=2E

This is describing the layout in prose, please don't do that=2E

> +                      The length of pfn_frame is not recorded; a
> +                      restoring side finds its end by decoding it, so
> +                      an algorithm can only be used with bit 8 if its
> +                      encoding marks its own end=2E  count is never
> +                      compressed, so that a restoring side can bound

`count` isn't compress? Why is this even written? It feels like every
sentence have a justification about why it is thus=2E The kind of thing
that could be written in a commit message=2E I feel like the spec should
be more to the point and explain the format, not why thing have been
chosen to be this way=2E

> +                      its buffers before decompressing anything=2E
> +
> +                      For algorithm 0x01, both are complete LZ4 frames=
=2E

both?

> +                      Both must set the block-checksum flag, and a

This is partially repeating something already written=2E

> +                      restoring side must reject one which does not=2E
> +                      page_data_frame is subject to the rules for
> +                      algorithm 0x01, and a restoring side must reject
> +                      a pfn_frame which does not decode to exactly
> +                      count * 8 octets=2E
> +
> +                      A saving side must send the record with bit 8
> +                      clear instead, the pfn array in plaintext and

"instead" seems to refer to the previous paragraph, this feels wrong in
this spec=2E

> +                      page_data_frame as page_data, when the two frames
> +                      together, L octets, satisfy L >=3D count * 8 and
> +                      (L - count * 8) is a multiple of page_size=2E  Th=
is
> +                      ensures that a restoring side which ignores this
> +                      field, as revisions 1 to 3 of this specification
> +                      required, and so judges the record by its length
> +                      alone, rejects it rather than misreading it=2E
> +
> +            Bit 31-9: Reserved=2E  Set to zero on save=2E  A restoring =
side
>                        must reject a record with any of these bits set=
=2E
> =20
>  pfn         An array of count PFNs and their types=2E
> @@ -346,6 +386,19 @@ page_data   Contents of each page set as present in=
 the pfn array,
>  Note: Count is strictly > 0=2E  N is strictly <=3D C and it is possible=
 for there
>  to be no page_data in the record if all pfns are of invalid types=2E
> =20
> +When flags bit 8 is set, the record is instead laid out as follows:

I think we want to change how the layout is presented for this record=2E
We need to say upfront that the layout can change, and which part don't
change=2E

> +
> +     0     1     2     3     4     5     6     7 octet
> +    +-----------------------+-------------------------+
> +    | count (C)             | flags                   |
> +    +-----------------------+-------------------------+
> +    | pfn_frame=2E=2E=2E                                    |
> +    =2E=2E=2E
> +    +-------------------------------------------------+
> +    | page_data_frame=2E=2E=2E                              |
> +    =2E=2E=2E
> +    +-------------------------------------------------+
> +
>  --------------------------------------------------------------------
>  PFINFO type    Value      Description
>  -------------  ---------  ------------------------------------------


FYI, I didn't look at the code in this patch, I've got many comments on
previous patches, some which might apply to the addition here as well=2E

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.92.7840f7f9fe2311f.1a27f269e8a.2b2a3bdb8baf7f46=---

