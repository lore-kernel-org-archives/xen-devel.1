Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F28D606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=T+/VpQxW
Received: from list by lists.xenproject.org with outflank-mailman.1534392.1715776 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpXX-0006Aa-Nu; Wed, 16 Dec 2026 13:59:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534392.1715776; Wed, 16 Dec 2026 13:59:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpXX-0006AP-Kg; Wed, 16 Dec 2026 13:59:31 +0000
Received: by outflank-mailman (input) for mailman id 1534392;
 Wed, 16 Dec 2026 13:59:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269ba500072f0@swg.vates.tech>)
 id 1xdpXW-00067w-7C
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 13:59:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdpXV-00AMne-KR
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 14:59:29 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269ba500072f0@swg.vates.tech>)
 id 6b22993b-bab6-0a2a0a5309dd-0a2a4501c7b8-12
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:59:29 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269ba500072f0@swg.vates.tech>)
 id 6b229941-5bcc-0a2a45010019-b9ff1c12a021-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:59:29 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27f269ba500072f0.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 13:59:26 +0000
Received: from localhost.localdomain
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id CCF5592022D;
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
 q=dns/txt; s=selector1; bh=Cnq6P5T6aJ27ehjheThKXOO6kwFxXoSEm5i4Cm3Oh/w=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=T+/VpQxWFtKkUVlJ7DoNDV/qikoPvn4XHaxSncEtoMD2g2Vedar38w1csWOuDnO8aJmoLAyi3
 cNswXJlp/+cnFbg/Coyq1KhlKJ34SbqAWsPEbOkdXYFHGK/pOcKUyGIJTU+S4AvOE25ug1wIfx3
 Zrn708/Jf9qhThzNk9djyAINB89Ho2gw3PJNQaAZj2LeXy4Wn1N7lALK+o39v42X079g1ZRBqV3
 uEFd2bhbGZYzDnj5TogZILxYk+nCvw5BW1hkh4OrOe4DHMFBlgALk9gU8GcUPW9RSUtnX2Qo1hU
 GRGEZdCfFYoCCx43091tz3qXKFS4Ea1v2Pk6YosimqiQ==
X-Zone-Loop: c4fb9cf035222e08d159abdce68eb2d06315c55ae2f5
x-campaign-type: default
x-transaction-id: 553677e0-9d3d-428c-bd0a-7f9949c1e15e
x-swg-uid: 01-6abaae57-636e-45a0-a90e-9373576b5b77
X-Mailer: Sweego
Message-ID:
 <1797429566.8631fc262581453bbf619ec5b2062170.1a27f269ba500072f0@vates.tech>
x-swg-bid: 1797429566.8631fc262581453bbf619ec5b2062170.1a27f269ba500072f0
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2 3/9] tools/libs/guest: decompress LZ4 PAGE_DATA
 records on restore
From: Anthony PERARD <anthony.perard@vates.tech>
To: Marcus Granado <marcus.granado@citrix.com>
Cc: xen-devel@lists.xenproject.org, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Frediano Ziglio <freddy77@gmail.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 =?utf-8?q?Marek_Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>, 
 Teddy Astie <teddy.astie@vates.tech>
In-Reply-To: <20261020200238.1815766-4-marcus.granado@citrix.com>
References: <20261020200238.1815766-1-marcus.granado@citrix.com>
 <20261020200238.1815766-4-marcus.granado@citrix.com>
Date: Wed, 16 Dec 2026 14:59:18 +0100
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.8e.97e3ec3ec758f84a.1a27f269a18.5fb8e6f3670c44db=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797429565977
X-purgate-ID: tlsNG-d62444/1797429569-BC8E15FD-E93EBFBA/0/0
X-purgate-type: clean
X-purgate-size: 17778
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.8e.97e3ec3ec758f84a.1a27f269a18.5fb8e6f3670c44db=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Marcus,

> diff --git a/docs/specs/libxc-migration-stream=2Epandoc b/docs/specs/lib=
xc-migration-stream=2Epandoc
> index fd44dd6e0a79=2E=2E2d25e70e131c 100644
> --- a/docs/specs/libxc-migration-stream=2Epandoc
> +++ b/docs/specs/libxc-migration-stream=2Epandoc
> @@ -305,7 +303,24 @@ flags       Bit 7-0:  Algorithm used to encode page=
_data=2E
>                        0x00: None=2E  page_data is page_size octets of
>                              uncompressed contents per present page=2E
> =20
> -                      0x01 - 0xFF: Unassigned=2E
> +                      0x01: LZ4=2E  page_data is a single LZ4 frame, as

In path "compress the PAGE_DATA pfn array too", you introduce a new
table for the layout of PAGE_DATA, but when selecting LZ4 the layout is
already different=2E So the introduction of a new layout should already
happen in the current patch=2E Could you rework the spec? As the layout
currently described is only valid when sending plain pages=2E

> +                            defined by the LZ4 Frame Format specificati=
on[^1],
> +                            whose decompressed content is page_size oct=
ets
> +                            for each present page=2E  A restoring side =
must
> +                            reject a frame which does not decode to exa=
ctly
> +                            that many octets, or which does not end whe=
re
> +                            page_data ends=2E

The spec doesn't describe where "page_data" is supposed to end, so the
wording is wrong=2E We only know the size of the body of a record=2E

> +
> +                            The frame must set the block-checksum flag =
in
> +                            its frame descriptor, and a restoring side =
must
> +                            reject one which does not=2E

That's likely could be resume as "block-checksum must be enabled"=2E

> +
> +                            A saving side may only use this value when =
the
> +                            frame is strictly shorter than the uncompre=
ssed
> +                            page_data it replaces; otherwise it must se=
nd the
> +                            record with algorithm 0x00=2E

"with algo 0x00" :-) such a weird way to say uncompressed, and the
sentence talked about uncompressed earlier=2E

I don't think we need to say "saving side", it should be obvious=2E
Something like: the lz4 frame must be strictly shorter than the
uncompressed memory content; otherwise sent content uncompressed=2E


Throughout the whole spec addition, there's talked about "page_data",
but this term is confusing=2E According to the layout "page_data" is a
single memory page, and they can be several=2E



> +                      0x02 - 0xFF: Unassigned=2E
> =20
>                        A restoring side must fail on an algorithm value =
it
>                        does not implement, rather than attempting to
> @@ -371,6 +386,9 @@ guest's P2M table during a live migration[^2]=2E
> =20
>  Restoring an image with unrecognised page types shall fail=2E
> =20
> +[^1]: LZ4 Frame Format Description, version 1=2E6=2E4:
> +<https://github=2Ecom/lz4/lz4/blob/v1=2E10=2E0/doc/lz4_Frame_format=2Em=
d>
> +
>  [^2]: In the legacy format, this is the list of unmapped PFNs in the
>  tail=2E
> =20
> diff --git a/tools/libs/guest/xg_sr_common=2Eh b/tools/libs/guest/xg_sr_=
common=2Eh
> index c07c6db59e28=2E=2E53647caa30a3 100644
> --- a/tools/libs/guest/xg_sr_common=2Eh
> +++ b/tools/libs/guest/xg_sr_common=2Eh
> @@ -3,6 +3,18 @@
> =20
>  #include <stdbool=2Eh>
> =20
> +#if defined(HAVE_LZ4)
> +#include <lz4=2Eh>
> +/*
> + * 1=2E8=2E1 fixed a memcpy() from NULL in LZ4F_decompress()=2E
> + * 1=2E9=2E0's decoder reads past its input (fixed in 1=2E9=2E1)=2E
> + */
> +#if LZ4_VERSION_NUMBER >=3D 10801 && LZ4_VERSION_NUMBER !=3D 10900

LLM told me that those build time check don't hold at runtime, that the
lib version used at runtime could be one of the problematic version=2E Do
we also need a runtime check? Especially if there's potential security
issues=2E
> +#include <lz4frame=2Eh>
> +#define XG_SR_LZ4
> +#endif
> +#endif
> +

> From: Teddy Astie <teddy=2Eastie@vates=2Etech>:
>
> I think it would be preferable to warn the user that we rejected the lz4=
=20
> support here rather than silently disabling it=2E Perhaps with something=
 like
>
> #pragma GCC warning "Disabled LZ4 restore support due to library bugs"

Such a warning would be lost in the build logs=2E Instead, we could do
some check in =2E/configure to ensure xenguest is built with lz4 support
instead of leaving it to chances=2E

>  #include "xg_private=2Eh"
>  #include "xg_save_restore=2Eh"
>  #include "xg_sr_stream_format=2Eh"
> @@ -277,6 +289,10 @@ struct xc_sr_context
>              /* Whether a STATIC_DATA_END record has been seen/inferred=
=2E */
>              bool seen_static_data_end;
> =20
> +            /* LZ4 decoder buffer and context, allocated on first use=
=2E */

"allocated on first use", what do you mean? I can't figure out how it
is a useful comment here=2E

> +            void *lz4_decomp_buf;
> +            void *lz4_dctx;

This could have the real type, that is "LZ4F_dctx*", instead of just "void=
*"=2E

> diff --git a/tools/libs/guest/xg_sr_restore=2Ec b/tools/libs/guest/xg_sr=
_restore=2Ec
> index 93b020b55f94=2E=2E29a3b132538b 100644
> --- a/tools/libs/guest/xg_sr_restore=2Ec
> +++ b/tools/libs/guest/xg_sr_restore=2Ec
> @@ -354,6 +354,120 @@ static int process_page_data(struct xc_sr_context =
*ctx, unsigned int count,
>      return rc;
>  }
> =20
> +#if defined(XG_SR_LZ4)
> +/*
> + * Decode the LZ4 frame at src into ctx->restore=2Elz4_decomp_buf=2E  T=
he
> + * decoded size comes from the pfn array=2E
> + */
> +static void *decompress_page_data(struct xc_sr_context *ctx, const void=
 *src,
> +                                  size_t src_len, unsigned int nr_pages=
)
> +{
> +    xc_interface *xch =3D ctx->xch;
> +    LZ4F_frameInfo_t info;
> +    size_t expected =3D (size_t)nr_pages * PAGE_SIZE;
> +    size_t out_len =3D expected, hdr_len =3D src_len, rest_len, in_len,=
 ret;

There's too many variable declared on a single line, with some been
initialise and other are not=2E Please put at least the variable that have
an initial value on their own line, to ease reading the code=2E

> +
> +    /* The buffer is a fixed MAX_BATCH_SIZE pages=2E */

That's not a good reason to reject an incoming stream=2E If the buffer is
too small, increase the size of the buffer =2E=2E=2E

The condition might be correct, but the comment is not=2E

> +    if ( nr_pages > MAX_BATCH_SIZE )
> +    {
> +        ERROR("Compressed PAGE_DATA record with %u pages exceeds MAX_BA=
TCH_SIZE %u",
> +              nr_pages, MAX_BATCH_SIZE);
> +        return NULL;
> +    }
> +
> +    /* The format requires the frame to be strictly shorter than the pa=
ges=2E */

"format"? You mean spec?

> +    if ( src_len >=3D expected )
> +    {
> +        ERROR("LZ4 frame in PAGE_DATA record (%zu bytes) is not shorter=
 than its page data (%zu bytes)",
> +              src_len, expected);
> +        return NULL;
> +    }
> +
> +    if ( !ctx->restore=2Elz4_dctx )
> +    {
> +        LZ4F_dctx *dctx =3D NULL;
> +
> +        ret =3D LZ4F_createDecompressionContext(&dctx, LZ4F_VERSION);
> +        if ( LZ4F_isError(ret) )
> +        {
> +            ERROR("Unable to create LZ4 decompression context");

It is worth displaying the error message associated with ret? It seems LZ4=
F_getErrorName()
exist=2E

> +            return NULL;
> +        }
> +        ctx->restore=2Elz4_dctx =3D dctx;
> +    }
> +
> +    /* Start each frame at its header (restore stops at any error)=2E *=
/
> +    LZ4F_resetDecompressionContext(ctx->restore=2Elz4_dctx);
> +
> +    ret =3D LZ4F_getFrameInfo(ctx->restore=2Elz4_dctx, &info, src, &hdr=
_len);
> +    if ( LZ4F_isError(ret) )
> +    {
> +        ERROR("LZ4 frame in PAGE_DATA record has a bad header: %s",
> +              LZ4F_getErrorName(ret));
> +        return NULL;
> +    }
> +
> +    /* liblz4 accepts frames without the block checksums required here=
=2E */
> +    if ( info=2EblockChecksumFlag !=3D LZ4F_blockChecksumEnabled )
> +    {
> +        ERROR("LZ4 frame in PAGE_DATA record has no block checksums");
> +        return NULL;
> +    }
> +
> +    if ( !ctx->restore=2Elz4_decomp_buf )
> +    {
> +        ctx->restore=2Elz4_decomp_buf =3D malloc(MAX_BATCH_SIZE * PAGE_=
SIZE);
> +        if ( !ctx->restore=2Elz4_decomp_buf )
> +        {
> +            ERROR("Unable to allocate %lu bytes for decompression",
> +                  (unsigned long)MAX_BATCH_SIZE * PAGE_SIZE);
> +            return NULL;
> +        }
> +    }
> +
> +    /* LZ4F_getFrameInfo() read the header; decode the rest of the fram=
e=2E */

"read the header", that isn't an explanation about why we want to calculat=
e
`rest_len`=2E A function can read something without needing the move the
the read pointer=2E "consume" would be a better word=2E

> +    rest_len =3D src_len - hdr_len;
> +    in_len =3D rest_len;
> +
> +    /* NULL options: checksums are verified; liblz4 keeps its own buffe=
rs=2E */

I don't understand what the comment "liblz4 keeps its own buffers" is
about, why do we care?

"NULL options", you mean "default options", right?

> +    ret =3D LZ4F_decompress(ctx->restore=2Elz4_dctx, ctx->restore=2Elz4=
_decomp_buf,
> +                          &out_len, (const uint8_t *)src + hdr_len, &in=
_len,
> +                          NULL);
> +
> +    if ( LZ4F_isError(ret) )
> +    {
> +        ERROR("Failed to decompress PAGE_DATA record: %s",
> +              LZ4F_getErrorName(ret));
> +        return NULL;
> +    }
> +
> +    /* Not an error, but the frame did not end: input or output ran out=
=2E */

"output ran out" is a weird way to say that the output buffer was too
small=2E But I can find a clue in the doc of the function that a return
value > 0 might mean that the output buffer was too small=2E The only
meaning I find is as a hint of how many bytes would be useful to
continue the decoding=2E

How is it "not an error" when we return an error?
> +    if ( ret !=3D 0 )
> +    {
> +        ERROR("LZ4 frame in PAGE_DATA record is truncated or decodes to=
 over %zu bytes",
> +              expected);
> +        return NULL;
> +    }
> +
> +    /* in_len and out_len now hold the bytes consumed and produced=2E *=
/

The comment is misplaced=2E I expect the comment to be about the condition
on the following line, nothing else=2E `in_len` isn't used in the
condition=2E To be honest, the comment is a bit useless, the error message
should be useful enough on it's own about what we are checking=2E

> +    if ( out_len !=3D expected )
> +    {
> +        ERROR("LZ4 frame in PAGE_DATA record produced %zu bytes, expect=
ed %zu",
> +              out_len, expected);
> +        return NULL;
> +    }
> +
> +    if ( in_len !=3D rest_len )
> +    {
> +        ERROR("LZ4 frame in PAGE_DATA record followed by %zu unconsumed=
 bytes",
> +              rest_len - in_len);
> +        return NULL;
> +    }
> +
> +    return ctx->restore=2Elz4_decomp_buf;
> +}
> +#endif /* XG_SR_LZ4 */
> +
>  /*
>   * Validate a PAGE_DATA record from the stream, and pass the results to
>   * process_page_data() to actually perform the legwork=2E
> @@ -363,6 +477,7 @@ static int handle_page_data(struct xc_sr_context *ct=
x, struct xc_sr_record *rec)
>      xc_interface *xch =3D ctx->xch;
>      struct xc_sr_rec_page_data_header *pages =3D rec->data;
>      unsigned int i, pages_of_data =3D 0;
> +    void *page_data;
>      int rc =3D -1;
> =20
>      xen_pfn_t *pfns =3D NULL, pfn;
> @@ -463,6 +578,8 @@ static int handle_page_data(struct xc_sr_context *ct=
x, struct xc_sr_record *rec)
>          types[i] =3D type;
>      }
> =20
> +    page_data =3D &pages->pfn[pages->count];

Should this be moved to the aglo_none case? So page_data actually
contains plain pages, and not something else=2E

And that `pfn[pages->count]` feels like an access that goes beyond the
end of the array=2E I don't think using the index [] is the right way to
get a pointer to the data=2E I know that is just moving the existing code,
but still=2E

> +
>      switch ( pages->flags & PAGE_DATA_ALGO_MASK )
>      {
>      case PAGE_DATA_ALGO_NONE:
> @@ -478,14 +595,29 @@ static int handle_page_data(struct xc_sr_context *=
ctx, struct xc_sr_record *rec)
>          }
>          break;
> =20
> +    case PAGE_DATA_ALGO_LZ4:
> +#if defined(XG_SR_LZ4)
> +    {
> +        size_t hdrsz =3D sizeof(*pages) + (sizeof(uint64_t) * pages->co=
unt);
> +
> +        page_data =3D decompress_page_data(ctx, page_data,
> +                                         rec->length - hdrsz, pages_of_=
data);
> +        if ( !page_data )
> +            goto err;
> +        break;
> +    }
> +#else
> +        ERROR("LZ4 compressed PAGE_DATA record but LZ4 support not comp=
iled in");
> +        goto err;
> +#endif
> +
>      default:
>          ERROR("Unsupported algorithm %u in PAGE_DATA record",
>                (unsigned int)(pages->flags & PAGE_DATA_ALGO_MASK));
>          goto err;
>      }
> =20
> -    rc =3D process_page_data(ctx, pages->count, pfns, types,
> -                           &pages->pfn[pages->count]);
> +    rc =3D process_page_data(ctx, pages->count, pfns, types, page_data)=
;
>   err:
>      free(types);
>      free(pfns);
> @@ -822,6 +954,11 @@ static void cleanup(struct xc_sr_context *ctx)
> =20
>      free(ctx->restore=2Ebuffered_records);
>      free(ctx->restore=2Epopulated_pfns);
> +    free(ctx->restore=2Elz4_decomp_buf);
> +#if defined(XG_SR_LZ4)
> +    if ( ctx->restore=2Elz4_dctx )
> +        LZ4F_freeDecompressionContext(ctx->restore=2Elz4_dctx);

For these two new field, could you set them to NULL after trying to free
them? I know the other field aren't reset, but they are also different=2E
The new lz4_* fields aren't set in setup()=2E

> +#endif
> =20
>      if ( ctx->restore=2Eops=2Ecleanup(ctx) )
>          PERROR("Failed to clean up");
> diff --git a/tools/libs/guest/xg_sr_stream_format=2Eh b/tools/libs/guest=
/xg_sr_stream_format=2Eh
> index f839d874c8dc=2E=2Eaf695ae7711b 100644
> --- a/tools/libs/guest/xg_sr_stream_format=2Eh
> +++ b/tools/libs/guest/xg_sr_stream_format=2Eh
> @@ -92,6 +92,7 @@ struct xc_sr_rec_page_data_header
>  #define PAGE_DATA_FLAGS_RESZ_MASK 0xffffff00U
> =20
>  #define PAGE_DATA_ALGO_NONE       0x00000000U
> +#define PAGE_DATA_ALGO_LZ4        0x00000001U
> =20
>  #define PAGE_DATA_PFN_MASK      0x000fffffffffffffULL
>  #define PAGE_DATA_PFN_RESZ_MASK 0x0ff0000000000000ULL
> diff --git a/tools/python/xen/migration/libxc=2Epy b/tools/python/xen/mi=
gration/libxc=2Epy
> index 2906b78d3678=2E=2E10e163e272df 100644
> --- a/tools/python/xen/migration/libxc=2Epy
> +++ b/tools/python/xen/migration/libxc=2Epy
> @@ -90,6 +90,11 @@ PAGE_DATA_PFN_RESZ_MASK      =3D ((1 << 60) - 1) & ~(=
(1 << 52) - 1)
>  PAGE_DATA_ALGO_MASK          =3D 0x000000ff
>  PAGE_DATA_FLAGS_RESZ_MASK    =3D 0xffffff00
>  PAGE_DATA_ALGO_NONE          =3D 0x00
> +PAGE_DATA_ALGO_LZ4           =3D 0x01
> +
> +# LZ4 frame: at least magic, FLG, BD and HC; FLG bit 4 is B=2EChecksum
> +PAGE_DATA_LZ4_FRAME_MIN      =3D 7

Can an LZ4 frame have only the header? (magic plus smallest frame
description) Isn't EndMark always part of a frame? Why describe
partially an LZ4 frame header? A simpler comment would do, something
"Minimal size of an LZ4 frame"

What "FLG bit 4 is B=2EChecksum" has to do with the minimal size of a
frame? It's looks like a comment about the next line=2E

> +PAGE_DATA_LZ4_FLG_BLOCKSUM   =3D 0x10
> =20
>  # flags from xen/public/domctl=2Eh: XEN_DOMCTL_PFINFO_* shifted by 32 b=
its
>  PAGE_DATA_TYPE_SHIFT         =3D 60
> @@ -305,6 +310,24 @@ class VerifyLibxc(VerifyBase):
>                  raise RecordError("Expected %u + %u + %u, got %u" %
>                                    (minsz, pfnsz, pagesz, len(content)))
> =20
> +        elif algo =3D=3D PAGE_DATA_ALGO_LZ4:
> +
> +            # Without decompressing, check the saver's length rule=2E

The comment is wrong=2E The "saver" as no say in the rule, it's the spec
that requires it=2E A comment here isn't useful, the error message is
likely enough=2E

> +            if datasz >=3D pagesz:
> +                raise RecordError(
> +                    "LZ4 frame in PAGE_DATA record (%u bytes) is not sh=
orter than its page data (%u bytes)"
> +                    % (datasz, pagesz))
> +
> +            frame =3D content[minsz + pfnsz:]
> +            if len(frame) < PAGE_DATA_LZ4_FRAME_MIN:
> +                raise RecordError(
> +                    "LZ4 frame in PAGE_DATA record too short: %u bytes"
> +                    % (len(frame), ))
> +
> +            if not ord(frame[4:5]) & PAGE_DATA_LZ4_FLG_BLOCKSUM:
> +                raise RecordError(
> +                    "LZ4 frame in PAGE_DATA record has no block checksu=
ms")
> +

How about also checking the LZ4 magic number?

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.8e.97e3ec3ec758f84a.1a27f269a18.5fb8e6f3670c44db=---

