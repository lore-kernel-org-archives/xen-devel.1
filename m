Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF89606A320
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=lmuHtkcw
Received: from list by lists.xenproject.org with outflank-mailman.1534395.1715808 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpXZ-0006uI-NE; Wed, 16 Dec 2026 13:59:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534395.1715808; Wed, 16 Dec 2026 13:59:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpXZ-0006so-Jg; Wed, 16 Dec 2026 13:59:33 +0000
Received: by outflank-mailman (input) for mailman id 1534395;
 Wed, 16 Dec 2026 13:59:32 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269f1a00072f0@swg.vates.tech>)
 id 1xdpXY-0006Rk-NF
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 13:59:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdpXY-002q1d-3n
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 14:59:32 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269f1a00072f0@swg.vates.tech>)
 id 6b22993b-e002-0a2a0a5209dd-0a2a450bb322-48
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:59:32 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269f1a00072f0@swg.vates.tech>)
 id 6b229940-b7e8-0a2a450b0019-b9ff1c23816d-4
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:59:32 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27f269f1a00072f0.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 13:59:27 +0000
Received: from localhost.localdomain
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id AAC9592022D;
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
 q=dns/txt; s=selector1; bh=P4RN/fPR7K8k0wRBrAqdcZJgVkLChtYtD/zNQsU0RY4=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=lmuHtkcwe+ya5Vz4pGKOSH/RrjVlExgD692edpX38Ekj+0MqWrTXN1FsuVAbOOXY0/LyhuGOy
 7LrTbD09yXWpctg7/Zbp9/s8YWUFihyeGDEnygv5jZLWto4vgZafalZ+pyODwTm/L4giskgCicI
 SyBea/0e6Y//Rv9zDc+Jez2OWPeqDpc7cbG5wCEDDR3/N32aKCuE1IHLS7rojImMzcI1Xjdh12F
 5KHaHIFL8EpTaUfUf6aX/Qw/5nwKGHlND1k+RrSt4LF9LkSp2lm9eDhWtgGWu2SE0kMAvfTzeBi
 eMzROs3Sik+b5Tfy0qrBHLmQXvjTWmKKYY2IUDVlysHQ==
X-Zone-Loop: 496bca721d91ba71442b6f78de98fbf830f23d6eb93d
x-campaign-type: default
x-transaction-id: 9f0f780b-0af4-4191-8277-a0db8042e14c
x-swg-uid: 01-2b8edac0-3a70-44a3-9ccc-2cc6fe8dcab9
X-Mailer: Sweego
Message-ID:
 <1797429567.8631fc262581453bbf619ec5b2062170.1a27f269f1a00072f0@vates.tech>
x-swg-bid: 1797429567.8631fc262581453bbf619ec5b2062170.1a27f269f1a00072f0
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2 7/9] tools/libxl,xl: add a --compress option to xl
 migrate
From: Anthony PERARD <anthony.perard@vates.tech>
To: Marcus Granado <marcus.granado@citrix.com>
Cc: xen-devel@lists.xenproject.org, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Frediano Ziglio <freddy77@gmail.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 =?utf-8?q?Marek_Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Community Manager <community.manager@xenproject.org>, 
 Teddy Astie <teddy.astie@vates.tech>
In-Reply-To: <20261020200238.1815766-8-marcus.granado@citrix.com>
References: <20261020200238.1815766-1-marcus.granado@citrix.com>
 <20261020200238.1815766-8-marcus.granado@citrix.com>
Date: Wed, 16 Dec 2026 14:59:18 +0100
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.91.189cc89a6ff77282.1a27f269d87.d82d307d24a2fbfb=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797429566856
X-purgate-ID: tlsNG-42698a/1797429572-18AC89EA-B03F0D3B/0/0
X-purgate-type: clean
X-purgate-size: 6991
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.91.189cc89a6ff77282.1a27f269d87.d82d307d24a2fbfb=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Marcus,

> diff --git a/docs/man/xl=2E1=2Epod=2Ein b/docs/man/xl=2E1=2Epod=2Ein
> index 51405f4e3341=2E=2Eb0439231e229 100644
> --- a/docs/man/xl=2E1=2Epod=2Ein
> +++ b/docs/man/xl=2E1=2Epod=2Ein
> @@ -488,6 +488,14 @@ domain=2E
> =20
>  Display huge (!) amount of debug information during the migration proce=
ss=2E
> =20
> +=3Ditem B<--compress>
> +
> +Compress the memory stream using LZ4 inside libxenguest before sending =
it

Why is libxenguest mention in this man page?

> +to the destination host=2E This can significantly reduce migration time=
 on
> +slow transports, and reduce dom0 CPU pressure during host evacuations w=
hen

What is "host evacuation"? Such thing doesn't exist=2E

> +the migration data is subsequently encrypted or copied through pipes=2E

How is --compress enabling encryptions? Why do you explain how migration
works?

Also, the migration stream is always encrypted with xl, this might read
as it isn't the case=2E

> +Requires liblz4 support in libxenguest on both hosts=2E

This makes me realise that we might want a new =2E/configure option to
ensure support for compression in libxenguest is enabled at build time=2E
Otherwise, it isn't possible to know while building a package for
example=2E
> +
>  =3Ditem B<-p>
> =20
>  Leave the domain on the receive side paused after migration=2E
> diff --git a/tools/include/libxl=2Eh b/tools/include/libxl=2Eh
> index d294fb36bdb0=2E=2E1114c8f8d1ab 100644
> --- a/tools/include/libxl=2Eh
> +++ b/tools/include/libxl=2Eh
> @@ -1922,6 +1922,7 @@ int libxl_domain_suspend(libxl_ctx *ctx, uint32_t =
domid, int fd,
>                           LIBXL_EXTERNAL_CALLERS_ONLY;
>  #define LIBXL_SUSPEND_DEBUG 1
>  #define LIBXL_SUSPEND_LIVE 2
> +#define LIBXL_SUSPEND_COMPRESS_LZ4 4
> =20
>  /*
>   * Only suspend domain, do not save its state to file, do not destroy i=
t=2E
> diff --git a/tools/libs/light/libxl_dom_save=2Ec b/tools/libs/light/libx=
l_dom_save=2Ec
> index d64fd64f2eff=2E=2E16b882ecf037 100644
> --- a/tools/libs/light/libxl_dom_save=2Ec
> +++ b/tools/libs/light/libxl_dom_save=2Ec
> @@ -245,6 +245,7 @@ void libxl__domain_save(libxl__egc *egc, libxl__doma=
in_save_state *dss)
>      const libxl_domain_type type =3D dss->type;
>      const int live =3D dss->live;
>      const int debug =3D dss->debug;
> +    const int compress_lz4 =3D dss->compress_lz4;

This alias might not be needed, you could just check the value directly
when needed, as `compress_lz4` is only used once=2E

>      const libxl_domain_remus_info *const r_info =3D dss->remus;
>      libxl__srm_save_autogen_callbacks *const callbacks =3D
>          &dss->sws=2Eshs=2Ecallbacks=2Esave=2Ea;
> @@ -269,7 +270,8 @@ void libxl__domain_save(libxl__egc *egc, libxl__doma=
in_save_state *dss)
>      if (rc) goto out;
> =20
>      dss->xcflags =3D (live ? XCFLAGS_LIVE : 0)
> -          | (debug ? XCFLAGS_DEBUG : 0);
> +          | (debug ? XCFLAGS_DEBUG : 0)
> +          | (compress_lz4 ? XCFLAGS_COMPRESS_LZ4 : 0);
> =20
>      /* Disallow saving a guest with vNUMA configured because migration
>       * stream does not preserve node information=2E
> diff --git a/tools/libs/light/libxl_domain=2Ec b/tools/libs/light/libxl_=
domain=2Ec
> index 37fcd92871c5=2E=2E86458a69c07c 100644
> --- a/tools/libs/light/libxl_domain=2Ec
> +++ b/tools/libs/light/libxl_domain=2Ec
> @@ -527,6 +527,7 @@ int libxl_domain_suspend(libxl_ctx *ctx, uint32_t do=
mid, int fd, int flags,
>      dss->type =3D type;
>      dss->live =3D flags & LIBXL_SUSPEND_LIVE;
>      dss->debug =3D flags & LIBXL_SUSPEND_DEBUG;
> +    dss->compress_lz4 =3D flags & LIBXL_SUSPEND_COMPRESS_LZ4;
>      dss->checkpointed_stream =3D LIBXL_CHECKPOINTED_STREAM_NONE;
> =20
>      rc =3D libxl__fd_flags_modify_save(gc, dss->fd,
> diff --git a/tools/libs/light/libxl_internal=2Eh b/tools/libs/light/libx=
l_internal=2Eh
> index b65e0064b9f7=2E=2Eff7a334501a6 100644
> --- a/tools/libs/light/libxl_internal=2Eh
> +++ b/tools/libs/light/libxl_internal=2Eh
> @@ -3598,6 +3598,7 @@ struct libxl__domain_save_state {
>      libxl_domain_type type;
>      int live;
>      int debug;
> +    int compress_lz4;

This should be a bool=2E

>      int checkpointed_stream;
>      const libxl_domain_remus_info *remus;
>      /* private */
> diff --git a/tools/xl/xl_cmdtable=2Ec b/tools/xl/xl_cmdtable=2Ec
> index e48d5c5edc43=2E=2Eaadca23a774d 100644
> --- a/tools/xl/xl_cmdtable=2Ec
> +++ b/tools/xl/xl_cmdtable=2Ec
> @@ -174,6 +174,8 @@ const struct cmd_spec cmd_table[] =3D {
>        "-e              Do not wait in the background (on <host>) for th=
e death\n"
>        "                of the domain=2E\n"
>        "--debug         Print huge (!) amount of debug during the migrat=
ion process=2E\n"
> +      "--compress      Compress the memory stream using LZ4 in libxengu=
est=2E\n"

Again, don't care what lib is doing compression=2E

> +      "                Requires liblz4 support in libxenguest on both h=
osts=2E\n"
>        "-p              Do not unpause domain after migrating it=2E\n"
>        "-D              Preserve the domain id"
>      },
> diff --git a/tools/xl/xl_migrate=2Ec b/tools/xl/xl_migrate=2Ec
> index 4b4a379aa16f=2E=2E31a8cb4f32c8 100644
> --- a/tools/xl/xl_migrate=2Ec
> +++ b/tools/xl/xl_migrate=2Ec
> @@ -177,7 +177,7 @@ static void migrate_do_preamble(int send_fd, int rec=
v_fd, pid_t child,
>  }
> =20
>  static void migrate_domain(uint32_t domid, int preserve_domid,
> -                           const char *rune, int debug,
> +                           const char *rune, int debug, int compress_lz=
4,

First, you should use `bool` if the new option is on/off=2E Second, do we
need to mentin lz4?

>                             const char *override_config_file)
>  {
>      pid_t child =3D -1;
> @@ -206,6 +206,8 @@ static void migrate_domain(uint32_t domid, int prese=
rve_domid,
> =20
>      if (debug)
>          flags |=3D LIBXL_SUSPEND_DEBUG;
> +    if (compress_lz4)
> +        flags |=3D LIBXL_SUSPEND_COMPRESS_LZ4;
>      rc =3D libxl_domain_suspend(ctx, domid, send_fd, flags, NULL);
>      if (rc) {
>          fprintf(stderr, "migration sender: libxl_domain_suspend failed"
> @@ -538,10 +540,11 @@ int main_migrate(int argc, char **argv)
>      char *rune =3D NULL;
>      char *host;
>      int opt, daemonize =3D 1, monitor =3D 1, debug =3D 0, pause_after_m=
igration =3D 0;
> -    int preserve_domid =3D 0;
> +    int preserve_domid =3D 0, compress_lz4 =3D 0;

compress_lz4 could be a `bool`=2E

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.91.189cc89a6ff77282.1a27f269d87.d82d307d24a2fbfb=---

