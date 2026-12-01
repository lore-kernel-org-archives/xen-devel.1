Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5A2606A32E
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIke/yeA
Received: from list by lists.xenproject.org with outflank-mailman.1509101.1701866 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYUU7-0007Pw-UO; Tue, 01 Dec 2026 20:29:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509101.1701866; Tue, 01 Dec 2026 20:29:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYUU7-0007Pp-RT; Tue, 01 Dec 2026 20:29:55 +0000
Received: by outflank-mailman (input) for mailman id 1509101;
 Tue, 01 Dec 2026 20:29:54 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xYUU5-0007Pg-Sn
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 20:29:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYUU4-007kFX-I0
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 21:29:52 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0f2e25-e002-0a2a0a5209dd-0a2a450c8a84-10
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 21:29:52 +0100
Received: from [209.85.208.181] (helo=mail-lj1-f181.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0f2e40-f479-0a2a450c0019-d155d0b5c1b9-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 21:29:52 +0100
Received: by mail-lj1-f181.google.com with SMTP id
 38308e7fff4ca-3adfcafaabbso120585021fa.3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 12:29:52 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796156992; cv=none;
        d=google.com; s=arc-20260327;
        b=GjjOoApChUU1GY0KcConmVATW5aah4CZmZlkHO5zrR/kEjuR6Cp41NV/rbX3lEFKPg
         NbzgtuqISPn/CmWW/EjxmP+5DXOlnm5GPasmfBziL9MAS/6/G6ZWqQJpWj4HEPxoNc7U
         fUgFyl3xjmLVyNvcDPnddUhS9xvoljySn7/9mWgtzM8SwL9fUBOIwdpYcQ3H5aWqNoUQ
         JFgfSf62PC0RL11kJoKyN8z7XzNoW71rJsOTwWUEsJXwzz0nluT+c0jVNl+cRtt2KUtt
         Mx92MVy61P1C0eGvHIMkZeGrtE0cMLsx7w5udcZgghkPvYEZVxFxtuYS5hRDB7EA2MNW
         xD9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rn2oh9LHxhtylT3ZXmZszSlbB2i7cs1oYkwUDecokZU=;
        fh=JXmkpeuFqxUkLDSfbDrKWwpz31VCSShFQqreBLRAtoY=;
        b=gEq9s+dmOsB/z1x7vCGSce8iVYMOeGtc22Hs5OQwpZ6vuprMGRnBB0pYWgv0tii2ni
         OKvlu0+lRome0wLf9QH7vDCwMjkkBU4cXPL8cO3baMtAZx174cAkE7VnK2w1QPi0tDdV
         tTzb4d+NgfNCPwLMLP5ydvZ0kaKlp9Iq7GMnPCBt3/CeZTvJdPAd8HHBO8uqghnHACqa
         xV5P9Z59yGq/FkoI3zDj+7XPl2i1zMK0Nwq5JtPgYpsTE226Lg/eopTZ3lgncNrpNex0
         xxzWO0HfbJkiZJtVS/r8CKPD9qG8JxCNcsKD6+SpT+K0QBZbbBVGT+jnzv1Jn98tyqX/
         jK4w==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156992; x=1796761792; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rn2oh9LHxhtylT3ZXmZszSlbB2i7cs1oYkwUDecokZU=;
        b=FIke/yeAYWQWcgvVRbzr4/vsPO3nlK0dXZF7QWzPqhjXVAuuY3RphUHm7TCaP/EGng
         XIBKYuQGEFc8lfHdltQPm7Vz9Qm3ARJMxAcVYs2fTd57Ur51T1xaf7b+rTron4xCM5Xs
         lUMa4Spa4Dr3nDp8YYiWgw4bjSc3Wz4MDjH1SZr/xmTA6LyTBkirIZxKpeVCVMY0lmxe
         P5g82JAKkoGc65061/NtsReTBATrVo9PpGGq3UH4fzIw54vT5v6v5F6DFW/h0RMIjlLb
         2gJoddbsTc+lbzsNdAbp1WwegAX/L2GCE/KHy74Ct0OcvMQfXzqYO5vMJMsekJdln/Y0
         geRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156992; x=1796761792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rn2oh9LHxhtylT3ZXmZszSlbB2i7cs1oYkwUDecokZU=;
        b=yXammFCvCMTXRCoktC/QtT6OzO5WpiBKic0FKE0Ux9YnTBK2V690UJXg41A0HKVdbO
         PYRK8lkb8rbF262jOYceheeMdu61+yt3C9ZoROnamPohwdPFpV/iRUNE7SqoWOxBsJT5
         1eNIDjwKMlaAlCU+JGa9BUfIpLOUwY5AJBvhpOZU6CETMTXUJDfkvz2s35spyX74RLr2
         iHF7jj+ms6dohwiiNAHu/6IOSsUWzzq1CPBZjxdaAnmdK6LHjCWyKlAG739L41PI6HVU
         Pxdra087HU+ksNGWI8P+K+W4dlvT8GbT8qM5M2/ZRFEZSQ7PfmH0ue1ROkiKnUTA6TS2
         Rkuw==
X-Forwarded-Encrypted: i=1; AL+hErGLx7gQ0j1zMCJnpKg6kh2QWIG8+y1s/LE69dWvF94X/8Fts2SUxATaERZYC5Sf7jc03Dp8ckwRmrE=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/rQ6MAnfTnaRCI/wYcjJoY1+8ZmZ2d1pO9xBxNZNEQoA0BFwRy
	6ygCVND+9i4zTWeQW6XdkUp144Fs20BeHMhpPAWHamJaTsdyfUOISetCYSEitHO9kPagJQRlA4k
	H4t52TJVsQZtOBgrvoXHnMCz+pPB4Z6Y=
X-Gm-Gg: AZFdTZdhX8o8XdW+kA8P24OvwIYNt7McztMt3YzBn/P8Z6llu6Y1Ao4OvV1kRT2a7if
	pvGsoPq3gwgnl9rR4m3bd9kKmr3tq/DKLJm80/kHZ3DUs2Cp4U4buSs6wXC6juvh3atQJnxfBFR
	rWnHgzJrERu84v4C43DWYka4Xuof8wLFLFe2arUNfX3B6BY/5dAeGcD6qqOtQBxF4XgyQgVnMCR
	LByGAkX8/Ga+Fb5SLENxe0MO/S7EUoFV27cQTf4xEutXfUrv6etxSw16I77NfNEZUZaJCR7BEsv
	gofDnSLWRb3imy2ASXY9FTme+hVEbEm/QigAeoj9o5D3tNrE7PojF5pDezkzCbgE23nCL5rawOC
	q45I/4qjXdC+tu0CS5WB5+i+YgYTrwHIXFQ==
X-Received: by 2002:a2e:be25:0:b0:3ac:45df:83e0 with SMTP id
 38308e7fff4ca-3ae7f9f6478mr114125031fa.17.1796156991697; Tue, 01 Dec 2026
 12:29:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1794852738.git.mykola_kvach@epam.com> <af6fb26652a3b9f51e5be5bb09b26f5a9d1bbccb.1794852738.git.mykola_kvach@epam.com>
 <42c39b85-42ab-4fec-8210-028ac3adf3c3@suse.com>
In-Reply-To: <42c39b85-42ab-4fec-8210-028ac3adf3c3@suse.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Tue, 1 Dec 2026 22:29:39 +0200
X-Gm-Features: Aa3M54o-FRo4_8HNoV1A1g_J20axMugXAf0MktjUyjNa4ug3QSM6svPMvpkmqy8
Message-ID: <CAGeoDV9LwAjKTGDPtTnbTBkwknWwKrP5YWYRweHkSz5y8EA+oA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] tools/symbols: skip names exceeding the runtime limit
To: Jan Beulich <jbeulich@suse.com>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, 
	Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d25034/1796156992-778D5A5B-6F4525ED/0/0
X-purgate-type: clean
X-purgate-size: 2178
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jan,

On Tue, Dec 1, 2026 at 5:41=E2=80=AFPM Jan Beulich <jbeulich@suse.com> wrot=
e:
>
> On 16.11.2026 20:24, Mykola Kvach wrote:
> > The runtime lookup buffers hold KSYM_NAME_LEN bytes (128), but the
> > generator accepts longer names. SYSV input prefixes local symbols
> > with their filename, so an absolute assembly source path can make a
> > name too long even when the symbol itself is short.
> >
> > On an Orange Pi 5 debug build this crashed Xen at boot: during the
> > test_symbols() constructor, symbols_lookup_by_name() expanded the
> > 145-byte name ending in mmu/head.S#identity_mapping_removed into a
> > 128-byte buffer, overwriting the saved frame pointer and return address=
.
> >
> > Report and skip names of KSYM_NAME_LEN bytes or more, as Linux does.
> > Check the complete name in read_symbol(), after adding the filename
> > prefix. Keep --xensyms maps complete: they are not loaded into Xen.
> >
> > Fixes: d37d63d4b548 ("symbols: prefix static symbols with their source =
file names")
> > Assisted-by: Codex:GPT-6.1
> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
>
> Reviewed-by: Jan Beulich <jbeulich@suse.com>
> with ...
>
> > --- a/xen/tools/symbols.c
> > +++ b/xen/tools/symbols.c
> > @@ -178,6 +178,14 @@ static int read_symbol(FILE *in, struct sym_entry =
*s)
> >               *sym++ =3D '#';
> >       }
> >       strcpy(sym, str);
> > +     /* Only the table loaded into Xen is limited, not --xensyms maps.=
 */
> > +     if (!map_only && s->len - 1 >=3D KSYM_NAME_LEN) {
> > +             fprintf(stderr,
> > +                     "Ignoring symbol '%s': too long (%u bytes, maximu=
m %u)\n",
> > +                     SYMBOL_NAME(s), s->len - 1, KSYM_NAME_LEN - 1);
> > +             free(s->sym);
> > +             goto skip_tail;
> > +     }
> >       if (sort_by_name || map_only)
> >               s->orig_symbol =3D strdup(SYMBOL_NAME(s));
> >       s->type =3D stype; /* As s->sym[0] may end up mangled. */
>
> ... blank lines added before and after the code you add. Happy to do so
> while committing.

Thanks for the review. Sounds good to me.

Best regards,
Mykola

