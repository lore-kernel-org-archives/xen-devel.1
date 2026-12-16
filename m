Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D99606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=T8IeD7ZV
Received: from list by lists.xenproject.org with outflank-mailman.1534393.1715783 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpXY-0006FL-22; Wed, 16 Dec 2026 13:59:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534393.1715783; Wed, 16 Dec 2026 13:59:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpXX-0006Eh-Sd; Wed, 16 Dec 2026 13:59:31 +0000
Received: by outflank-mailman (input) for mailman id 1534393;
 Wed, 16 Dec 2026 13:59:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269cd700072f0@swg.vates.tech>)
 id 1xdpXW-00067x-IL
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 13:59:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdpXV-00598l-VF
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 14:59:29 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269cd700072f0@swg.vates.tech>)
 id 6b229936-2eae-0a2a0a5409dd-0a2a4503ab14-46
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:59:29 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269cd700072f0@swg.vates.tech>)
 id 6b229941-fae8-0a2a45030019-b9ff1c228773-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:59:29 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27f269cd700072f0.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 13:59:26 +0000
Received: from localhost.localdomain
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id 1AFF79202BA;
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
 q=dns/txt; s=selector1; bh=B+PXiFwirjuRx8F3YwrTl25ERV+HsFe/JKgd1M5p1hM=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=T8IeD7ZVEDIultGpNX05ictIxOgA4709RufJ4KU9eZYSwpjDQ3Zbrh5egPfOWAqJjlD2KBlTb
 CB9WdW0ELFz+vWFkQkhTIRhD7FcE/7WaAI2bmH0mx8Tp18z1ZALrFyLlCeymtGd0LnL3vFtyPYt
 RBYE9PuQqfiBqpv3veT6uNCzrz8C+Nqs2eaKz6pHtT1mae76WwKO9SDOQFMrTHSFkTaP4F+z1cl
 7Dx8xMs1t+KRRgGebgVDSe1Qb7ugEigqOxDteIGc0xibd4nnThzEa5nValLoVzuea10DFY3ywLe
 Rs3ySqi0Gi0R2TghyAb//hYyaaMhJmGJBTL2nmisMG6w==
X-Zone-Loop: 8d0601dc5d17a87a6c60f665e359224ad65878d274a9
x-campaign-type: default
x-transaction-id: 6c53c79e-c95c-419c-add9-8032f8beb8ee
x-swg-uid: 01-48629b18-31c8-4f97-9d75-4736110e6da7
X-Mailer: Sweego
Message-ID:
 <1797429566.8631fc262581453bbf619ec5b2062170.1a27f269cd700072f0@vates.tech>
x-swg-bid: 1797429566.8631fc262581453bbf619ec5b2062170.1a27f269cd700072f0
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2 4/9] tools/libs/guest: compress PAGE_DATA records
 with LZ4 on save
From: Anthony PERARD <anthony.perard@vates.tech>
To: Marcus Granado <marcus.granado@citrix.com>
Cc: xen-devel@lists.xenproject.org, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Frediano Ziglio <freddy77@gmail.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 =?utf-8?q?Marek_Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>, 
 Teddy Astie <teddy.astie@vates.tech>
In-Reply-To: <20261020200238.1815766-5-marcus.granado@citrix.com>
References: <20261020200238.1815766-1-marcus.granado@citrix.com>
 <20261020200238.1815766-5-marcus.granado@citrix.com>
Date: Wed, 16 Dec 2026 14:59:18 +0100
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.8f.8eb99243f5987438.1a27f269b1b.4078e20e6eabf81c=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797429566235
X-purgate-ID: tlsNG-33051d/1797429569-76AF94E9-B1489B50/0/0
X-purgate-type: clean
X-purgate-size: 9625
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.8f.8eb99243f5987438.1a27f269b1b.4078e20e6eabf81c=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Marcus,

> write_batch() sends the pages of each batch uncompressed, writing
> iovecs which point into the foreign mapping straight to the stream=2E
> Restore decodes PAGE_DATA algorithm 0x01, LZ4, but nothing emits it, so
> memory which compresses well still crosses the link at full size=2E

Really =2E=2E=2E=2E what a discovery ! Did the one who implemented restore=
d of
compressed data forgot to implement something that actually compress
pages????? Sorry, I guess this would describe the current state of the
repo if previous patches where applied=2E But often patch in a patch
series aren't committed in the same order, so I don't know if this
paragraph is useful or potentially wrong=2E

> When ctx->save=2Ecompression selects LZ4, copy the batch's page data int=
o
> a staging buffer, compress it into one LZ4 frame with block checksums,
> and send the frame, zero-padded to REC_ALIGN, in place of the pages=2E
> Send the batch uncompressed unless the frame is strictly shorter than
> the page data, as the stream specification requires of a saver=2E
>=20
> The copy is required: LZ4 may encode a page P by reference to an
> earlier page Q, checked against Q's current bytes but rebuilt from Q as
> encoded earlier in the frame=2E  A guest write to Q in between corrupts =
P
> undetected, as the block checksums cover the compressed data, and P is
> not re-sent unless the guest writes it again=2E
>=20
> Stage from the iov rather than the mapping, as only the iov describes
> the record: PV pagetables are normalised into separately allocated
> pages, and a page deferred on EAGAIN stays in the mapping but has no
> data in the record=2E
>=20
> The batch is staged whole and compressed as one block of up to 4MB;
> copying in smaller chunks interleaved with compression was slower in
> most configurations measured=2E
>=20
> The two buffers, about 8MB together, are allocated on first use=2E  If
> allocation or compression fails, compression is switched off for the
> rest of the save rather than failing it=2E  The encoder is guarded by
> XG_SR_LZ4, as the decoder is=2E
>=20
> Nothing sets ctx->save=2Ecompression yet, so behaviour is unchanged=2E
>=20
> Suggested-by: Frediano Ziglio <freddy77@gmail=2Ecom>
> Suggested-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Marcus Granado <marcus=2Egranado@citrix=2Ecom>
> ---
> diff --git a/tools/libs/guest/xg_sr_save=2Ec b/tools/libs/guest/xg_sr_sa=
ve=2Ec
> index 6a77e33a47dc=2E=2E33954a70236a 100644
> --- a/tools/libs/guest/xg_sr_save=2Ec
> +++ b/tools/libs/guest/xg_sr_save=2Ec
> @@ -73,6 +73,118 @@ static int write_checkpoint_record(struct xc_sr_cont=
ext *ctx)
>      return write_record(ctx, &checkpoint);
>  }
> =20
> +static void cleanup_compression(struct xc_sr_context *ctx)
> +{
> +    free(ctx->save=2Elz4_staging_buf);
> +    free(ctx->save=2Elz4_compress_buf);
> +    ctx->save=2Elz4_staging_buf =3D NULL;
> +    ctx->save=2Elz4_compress_buf =3D NULL;
> +    ctx->save=2Elz4_compress_buf_size =3D 0;
> +}
> +
> +#if defined(XG_SR_LZ4)
> +/*
> + * One block per 4MB batch: smaller blocks can be 2x slower to decode=
=2E
> + * liblz4 allows 64KB, 256KB, 1MB and 4MB=2E
> + */
> +#define XC_SR_COMPRESS_BLOCK_SIZE LZ4F_max4MB
> +
> +/*
> + * Compress the page data in iov[2=2E=2Eiovcnt) into an LZ4 frame, and =
replace
> + * those entries with one describing it, padded to the record alignment=
=2E
> + * Returns the new iovcnt, the original one with iov untouched if the b=
atch
> + * should be sent uncompressed, or -1 if the batch itself is malformed=
=2E
> + */
> +static int lz4_compress_batch(struct xc_sr_context *ctx, struct iovec *=
iov,
> +                              int iovcnt, unsigned int nr_pages,
> +                              uint32_t *flags, uint32_t *length)
> +{
> +    static const LZ4F_preferences_t prefs =3D {
> +        =2EframeInfo =3D {
> +            =2EblockSizeID =3D XC_SR_COMPRESS_BLOCK_SIZE,
> +            =2EblockChecksumFlag =3D LZ4F_blockChecksumEnabled,
> +        },
> +    };
> +    xc_interface *xch =3D ctx->xch;
> +    size_t raw =3D (size_t)nr_pages * PAGE_SIZE, clen, staged;
> +    uint8_t *dst;
> +    int i;
> +
> +    if ( nr_pages =3D=3D 0 )
> +        return iovcnt;
> +
> +    if ( !ctx->save=2Elz4_staging_buf )
> +    {
> +        size_t bound =3D LZ4F_compressFrameBound(MAX_BATCH_SIZE * PAGE_=
SIZE,
> +                                               &prefs);
> +
> +        ctx->save=2Elz4_staging_buf =3D malloc(MAX_BATCH_SIZE * PAGE_SI=
ZE);
> +        ctx->save=2Elz4_compress_buf =3D malloc(bound);
> +        ctx->save=2Elz4_compress_buf_size =3D bound;
> +
> +        if ( !ctx->save=2Elz4_staging_buf || !ctx->save=2Elz4_compress_=
buf )
> +        {
> +            IPRINTF("Unable to allocate LZ4 buffers, sending uncompress=
ed");
> +            cleanup_compression(ctx);
> +            ctx->save=2Ecompression =3D XC_SR_COMPRESS_NONE;
> +            return iovcnt;

Sometime, `cleanup_compression() is called on exit path, sometime it is
not=2E If we call cleanup on exit, why is the compression context in `ctx`=
?


> +        }
> +    }
> +
> +    /* The iov must match nr_pages, or stale bytes would be compressed=
=2E */
> +    for ( i =3D 2, staged =3D 0; i < iovcnt; ++i )
> +        staged +=3D iov[i]=2Eiov_len;
> +    if ( staged !=3D raw )
> +    {
> +        ERROR("Staged %zu bytes for a batch of %u pages", staged, nr_pa=
ges);
> +        return -1;
> +    }
> +
> +    /* LZ4 must not read live guest memory: the frame could decode wron=
g=2E */
> +    for ( i =3D 2, dst =3D ctx->save=2Elz4_staging_buf; i < iovcnt; ++i=
 )
> +    {
> +        memcpy(dst, iov[i]=2Eiov_base, iov[i]=2Eiov_len);
> +        dst +=3D iov[i]=2Eiov_len;
> +    }
> +
> +    clen =3D LZ4F_compressFrame(ctx->save=2Elz4_compress_buf,
> +                              ctx->save=2Elz4_compress_buf_size,
> +                              ctx->save=2Elz4_staging_buf, raw, &prefs)=
;

`raw` doesn't mean much to me, could you rename to something like
`src_len` or src_size?

Also, there's many way to describe a lenght or size, could you be more
consistent? We have `staged` `raw` `*_size` `clen` `*_len` `lenght`
`bound`=2E There should only be two kind of scheme, one to describe the
size of a content, and an other to described the size of a container
(buffer), so I guess having all written as *_len and *_size could be
enough=2E

> +
> +    if ( LZ4F_isError(clen) )
> +    {
> +        IPRINTF("LZ4 compression failed: %s, sending uncompressed",
> +                LZ4F_getErrorName(clen));
> +        cleanup_compression(ctx);

It doesn't looks like LZ4F_compressFrame() cares about the status of the
source buffer and the destination buffer beyond it's current call=2E Why
do we free both buffer on error, but not on success?

> +        ctx->save=2Ecompression =3D XC_SR_COMPRESS_NONE;
> +        return iovcnt;
> +    }
> +
> +    /* The stream format allows LZ4 only when strictly shorter=2E */
> +    if ( clen >=3D raw )
> +    {
> +        DBGPRINTF("LZ4: %zu -> %zu bytes, sending uncompressed", raw, c=
len);
> +        return iovcnt;
> +    }
> +
> +    DBGPRINTF("LZ4: %zu -> %zu bytes (%zu=2E%zu%% ratio)", raw, clen,
> +              (clen * 1000 / raw) / 10, (clen * 1000 / raw) % 10);
> +
> +    /* Pad in place: raw is a multiple of REC_ALIGN and > clen, so it f=
its=2E */
> +    memset((uint8_t *)ctx->save=2Elz4_compress_buf + clen, 0,
> +           ROUNDUP(clen, REC_ALIGN) - clen);
> +
> +    iov[2]=2Eiov_base =3D ctx->save=2Elz4_compress_buf;
> +    iov[2]=2Eiov_len =3D ROUNDUP(clen, REC_ALIGN);
> +
> +    *flags |=3D PAGE_DATA_ALGO_LZ4;
> +    *length -=3D raw - clen;
> +
> +    /* iov[0] headers, iov[1] pfns, iov[2] page data frame=2E */
> +    return 3;
> +}
> +#endif /* XG_SR_LZ4 */
> +
>  /*
>   * Writes a batch of memory as a PAGE_DATA record into the stream=2E  T=
he batch
>   * is constructed in ctx->save=2Ebuffers->batch_pfns=2E
> @@ -228,6 +340,26 @@ static int write_batch(struct xc_sr_context *ctx)
>      for ( i =3D 0; i < nr_pfns; ++i )
>          rec_pfns[i] =3D ((uint64_t)(types[i]) << 32) | batch_pfns[i];
> =20
> +    switch ( ctx->save=2Ecompression )
> +    {
> +    case XC_SR_COMPRESS_NONE:
> +        break;
> +
> +    case XC_SR_COMPRESS_LZ4:
> +#if defined(XG_SR_LZ4)
> +        iovcnt =3D lz4_compress_batch(ctx, iov, iovcnt, nr_pages,
> +                                    &hdrs=2Epage_data=2Eflags, &hdrs=2E=
rec=2Elength);
> +        /*
> +         * -1: iov[2=2E=2E] is not nr_pages pages=2E  Compressed: stale=
 bytes for
> +         * missing pages, or extra pages dropped, unseen by the checksu=
ms=2E
> +         * Uncompressed: rec=2Elength would not match the bytes writev(=
) writes=2E

I think this comment is wrong=2E None of it is relevant at this point=2E
None of the extra information is been used in the error path=2E The only
relevant information isn't even in the comment, that is a negativ value
mean there's been an error when trying to compress the page=2E

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.8f.8eb99243f5987438.1a27f269b1b.4078e20e6eabf81c=---

