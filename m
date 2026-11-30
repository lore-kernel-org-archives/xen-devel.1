Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F732606A325
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ufzJWt9l
Received: from list by lists.xenproject.org with outflank-mailman.1507647.1700692 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY1GB-0001Vl-53; Mon, 30 Nov 2026 13:17:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507647.1700692; Mon, 30 Nov 2026 13:17:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY1GB-0001Ve-26; Mon, 30 Nov 2026 13:17:35 +0000
Received: by outflank-mailman (input) for mailman id 1507647;
 Mon, 30 Nov 2026 13:17:33 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <alex.bennee@linaro.org>) id 1xY1G9-0001VF-JA
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 13:17:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY1G8-00AeSo-VE
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 14:17:32 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <alex.bennee@linaro.org>)
 id 6b0d7764-2eae-0a2a0a5409dd-0a2a450bddcc-22
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 14:17:32 +0100
Received: from [209.85.221.41] (helo=mail-wr1-f41.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <alex.bennee@linaro.org>)
 id 6b0d776c-b7e8-0a2a450b0019-d155dd29d58e-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 14:17:32 +0100
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-48e47347279so6372991f8f.1
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 05:17:32 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b1ed8b6a05sm41031678f8f.43.2026.11.30.05.17.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:17:31 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 865E45F88E;
 Mon, 30 Nov 2026 13:17:30 +0000 (GMT)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=linaro.org header.i="@linaro.org" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:User-Agent:References:In-Reply-To:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796044652; x=1796649452; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2+fttonPBQr6IirPDLGjAGTFMFZrI1L3EIYCnGBQngk=;
        b=ufzJWt9lEFcUsInmdQ20+6e+k6IoK4X4Qwtl6BOKZzQ0asUutyNreR6IC3aV4YXDP0
         NaPrEUwzyC10pIyHFkl07LFPJxTv3GvcssiSpKQygNJnQAv7yiuOHOgzreE+Ar9FOzH6
         kxqlXVdf10NV+EJT/JGgLeII9KjF5vEp1ym2jYTcoMtvLcDB8r0MCbHb8pXEvenPJ5rW
         RdnOSiYWtx10WcsP+bTsT19btpPeNK+BWZ+Gm1uCGrSPfiEhW3ZZAQtjhOUL3/tvIKMc
         tjHJb1lrbM2i1sh52J8mz2IxHHv/YHGpZizGKANGEMBSd45ABcQYV4A1L1rcyC3LbEEv
         Tfjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044652; x=1796649452;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2+fttonPBQr6IirPDLGjAGTFMFZrI1L3EIYCnGBQngk=;
        b=1nFF0qTuVRvbhfXnkv+lyxiV04zANHSc0He/QxcUjAbTUObxq3vGaguexDwPjNs91T
         Lix6YONNZi30Sp0ZW7HhqRkLDPPInBSshRusZ/EQ7uX1orxNhvPk+ClAqunFn5idgoxp
         HhcrUCQyJeRMxexX9Dq5tPUhGWjVhjkZQOVf7QLEnXj+kwFVpfEuscBfW170PUByO3J3
         6QPUCFBekzvsc+hMBhPoApFVTmCPQ5VQ1+036ww8XGJEp78IPcveDoqCB17pyuA53sBP
         54wM/vHho8SuIXVyt1Ar7/OAdY+GCAows5jPVgWejtDeqAs26S3SNYfRszzZWG8G86+T
         SmTg==
X-Forwarded-Encrypted: i=1; AL+hErEQWC3wO1cLiVs5Vn+qMUWIXeO6F6LfsA6C2b78MSi/339ieTnJ4531BbNK59DYY9xDTPQMr/JZ07w=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+unIaeGI0y5sfR73rkLVd5wcPYO6ZqV77Nycg0fZjQJ4ioX35J
	c0/7PhijoMcEBxwo+4Xc6e7TafpAyt2XMY0BmVnqvEvyBUllbVHtFGqYMexxzjkEy0M=
X-Gm-Gg: AZFdTZdMnsdwFl/bFrZUduw33fv7UMSTQmlmTmXczHWT2wqwpxVRMZL3ikZK0N1Zmgi
	+TZ/oHAFsUUCDE82BaL0Tq6cBnnLgujtG7VdM3oy/RqaSdyO9lbnDw3UxhQYDu8/njawY8l7qSQ
	pa+Cr6PWTfblEhFx2tP64DDCp8GqJtjEb3rSIAbkZ34veV2/gAehqoxF2m9yVzr7bYzfVp+yktN
	9h+VxWkFRf6JyDudSpj6BIWDs8R9cPnWXpWav9A7cdmtjKxIy6m+2G9/0mno2w8wnVTtPEpyMxF
	kcvLDn87qneri1nC6OX9OnX38DVFAJD9qR5UumJuEKvbT+9I2DyhZZ9g1Y/CK071Jc7T/bjV1/c
	p2HNvBmVRtvQKOqC3+yDLI/nwhV/3FhhAt1pObEBRImwY1INvTJp7j0WcEW3CrzkQtXx4/oQGQS
	YXM/S+jLdH+ciQfk6Z3kzY+IODZa7BJPh6qwTQbMl+KY2kAYJLbWcXieE+D5hc56M2Zfz7P09zK
	7/O0bODhbWcwgTYfLtruq7TdE92swvLr2AphfDsLJtA56kKUvozJHC4ybBVFGi7IqqkIsogGsYC
	GnBWeF0cBLNjT6C4Zb19BlrLDK5f6Q==
X-Received: by 2002:a05:6000:2dc6:b0:4b4:55f3:a7d2 with SMTP id ffacd0b85a97d-4b455f3ae70mr58829135f8f.54.1796044652331;
        Mon, 30 Nov 2026 05:17:32 -0800 (PST)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: David Woodhouse <dwmw2@infradead.org>
Cc: qemu-devel@nongnu.org,  xen-devel@lists.xenproject.org,
  kvm@vger.kernel.org,  Paolo Bonzini <pbonzini@redhat.com>,  Peter Maydell
 <peter.maydell@linaro.org>,  Paul Durrant <paul@xen.org>,  Stefano
 Stabellini <sstabellini@kernel.org>,  Anthony PERARD
 <anthony@xenproject.org>,  "Edgar E . Iglesias"
 <edgar.iglesias@gmail.com>,  "Michael S . Tsirkin" <mst@redhat.com>,
  Richard Henderson <richard.henderson@linaro.org>,  Marcelo Tosatti
 <mtosatti@redhat.com>,  =?utf-8?Q?Marc-Andr=C3=A9?= Lureau
 <marcandre.lureau@redhat.com>,
  Jason Wang <jasowangio@gmail.com>,  Hui Peng <benquike@gmail.com>,  Mark
 Syms <mark.syms@citrix.com>,  Feifan Qian <bea1e@proton.me>,  David
 Woodhouse <dwmw@amazon.co.uk>
Subject: Re: [PATCH v1 05/21] hw/i386/kvm/xen_gnttab: Fix error handling in
 xen_be_gnttab_map_refs()
In-Reply-To: <20261124232247.23169-6-dwmw2@infradead.org> (David Woodhouse's
	message of "Tue, 24 Nov 2026 23:22:31 +0000")
References: <20261124232247.23169-1-dwmw2@infradead.org>
	<20261124232247.23169-6-dwmw2@infradead.org>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 30 Nov 2026 13:17:30 +0000
Message-ID: <87bj765uhh.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-42698a/1796044652-AACDF9EA-25DB4757/0/0
X-purgate-type: clean
X-purgate-size: 2984
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

David Woodhouse <dwmw2@infradead.org> writes:

> From: David Woodhouse <dwmw@amazon.co.uk>
>
> When the grant's target page cannot be mapped, the failure path calls
> gnt_unref(), which asserts that the map_track[] refcount is non-zero =E2=
=80=94
> but the refcount was only incremented after a successful mapping. Take
> the reference as soon as gnt_ref() succeeds, so the failure path stays
> balanced.
>
> Refuse writable mappings, including a write upgrade of an existing
> mapping, when the underlying memory region is read-only, and set errno
> when the upgrade fails.
>
> Fixes: b08d88e30f06 ("hw/xen: Add emulated implementation of grant table =
operations")
> Reported-by: Hui Peng <benquike@gmail.com>
> Closes: https://gitlab.com/qemu-project/qemu/-/work_items/4525

Again Resolves:

> Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> ---
>  hw/i386/kvm/xen_gnttab.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
>
> diff --git a/hw/i386/kvm/xen_gnttab.c b/hw/i386/kvm/xen_gnttab.c
> index 85b324e62d0..26d1febac4d 100644
> --- a/hw/i386/kvm/xen_gnttab.c
> +++ b/hw/i386/kvm/xen_gnttab.c
> @@ -363,7 +363,9 @@ static void *xen_be_gnttab_map_refs(struct xengntdev_=
handle *xgt,
>      act =3D g_hash_table_lookup(xgt->active_maps, GINT_TO_POINTER(refs[0=
]));
>      if (act) {
>          if ((prot & PROT_WRITE) && !(act->prot & PROT_WRITE)) {
> -            if (gnt_ref(s, refs[0], prot) =3D=3D INVALID_GPA) {
> +            if (act->mrs.readonly ||
> +                gnt_ref(s, refs[0], prot) =3D=3D INVALID_GPA) {
> +                errno =3D EINVAL;
>                  return NULL;
>              }
>              act->prot |=3D PROT_WRITE;
> @@ -376,12 +378,19 @@ static void *xen_be_gnttab_map_refs(struct xengntde=
v_handle *xgt,
>              return NULL;
>          }
>=20=20
> +        /*
> +         * Keep the map_track[] count balanced with the gnt_unref() in t=
he
> +         * failure path below, which asserts that it never underflows.
> +         */
> +        s->map_track[refs[0]]++;
> +
>          act =3D g_new0(struct active_ref, 1);
>          act->prot =3D prot;
>          act->refcnt =3D 1;
>          act->mrs =3D memory_region_find(get_system_memory(), gpa, XEN_PA=
GE_SIZE);
>=20=20
>          if (act->mrs.mr &&
> +            !(act->mrs.readonly && (prot & PROT_WRITE)) &&
>              !int128_lt(act->mrs.size, int128_make64(XEN_PAGE_SIZE)) &&
>              memory_region_get_ram_addr(act->mrs.mr) !=3D RAM_ADDR_INVALI=
D) {
>              act->virtaddr =3D qemu_map_ram_ptr(act->mrs.mr->ram_block,
> @@ -394,7 +403,6 @@ static void *xen_be_gnttab_map_refs(struct xengntdev_=
handle *xgt,
>              return NULL;
>          }
>=20=20
> -        s->map_track[refs[0]]++;
>          g_hash_table_insert(xgt->active_maps, GINT_TO_POINTER(refs[0]), =
act);
>      }

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

