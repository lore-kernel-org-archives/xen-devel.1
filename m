Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABC2606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brBs7tVN
Received: from list by lists.xenproject.org with outflank-mailman.1531545.1714008 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOLj-00058m-Gn; Tue, 15 Dec 2026 08:57:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531545.1714008; Tue, 15 Dec 2026 08:57:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOLj-00058f-DI; Tue, 15 Dec 2026 08:57:31 +0000
Received: by outflank-mailman (input) for mailman id 1531545;
 Tue, 15 Dec 2026 08:57:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xdOLi-00058Z-0j
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:57:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdOLh-005Rrx-Dl
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:57:29 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b2100ef-2eae-0a2a0a5409dd-0a2a4505bdd2-18
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:57:29 +0100
Received: from [209.85.208.180] (helo=mail-lj1-f180.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b2100f9-4cb1-0a2a45050019-d155d0b4c1c4-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:57:29 +0100
Received: by mail-lj1-f180.google.com with SMTP id
 38308e7fff4ca-3b0399a8e99so5051521fa.3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:57:29 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797325049; cv=none;
        d=google.com; s=arc-20260327;
        b=on+TbLguPCLg/nB+s0gqzObAstvDEKEX2MQqYaZqJbGsVjxsTTENZj3HN9hdvbqHCW
         aheVpkIu+UQZoO2t9jzvUjmbIFsLDq4xpG7QfA3Wo8P9OKGT4hxnmPgeAZo6tiqzPmtn
         2rp5nl2o/+lgSk0iuZhjmZN2Pd1Sg7rTQPXvSUeRDWLL4nChvaeF3kczmD5VjceaBGpz
         osgcvx0xzxEfrvgoTurBqPp6YArkLNj0s9YQrlzQMgUZnSZEgApKsG1C6gexs8NF/djr
         gdErNmXiV8v1sS/kDSUZYD1bF6wEQVDWK2CcBQGT4PTW3UwD5319YERbIL4xKpTDe2iT
         N6Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vw3PM1qusBby8AgaLW2v63Rtn/IkMd2MaCMJNJhw4Ns=;
        fh=RrI9oxzleEzgkRau8+dtKWa6MwfmxNItUkR9DZ7/YzU=;
        b=TFj/5XcTPbxZTxLefCRQ/7rA9bZzDxUOp/bA8RKwK6W/rTb9v7CRTsrznJUOrvnTS6
         h3q5U+e55rxDMTfPhwUt3D1lz97J9rH8EXS4inUkmeVxgn3Rw94YAWG3QcCpeaULjSWg
         i8qKJosiX/8bPg2w90lPv6k6U2OySUrkRUXlAgJv0eOsP90AWwj4bJ+5lt6qCQ1Hf2tQ
         awtnSHBwaV9CVckEWcbVid8nvnU73tsmm1TePLliipamsB4DdiCbMtx6B7kyErZEBOes
         DCKGiApERs5P4s5DvNcHn3l9NTcJLTFsFQYxgAwOxsL6u/VfQwOuUUAli3x1acrAmlsf
         e+3g==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325049; x=1797929849; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vw3PM1qusBby8AgaLW2v63Rtn/IkMd2MaCMJNJhw4Ns=;
        b=brBs7tVNrFhgib7sveUSED15jaxhxo4cFztLBP4/dkQnJ1xyQ7eFWfXraHkbQWhvvN
         sD9+NxL9moXhcId2Jy6VJmuGiAXYz2yQb9jldvb33O5UbXvNLMMts7nvyC7Rmx3nQ2aL
         5CqDPW845AITv4dJmoyFXkaPz70XF5XhB7EEud/vGVP52t1+avVOQ7GpzvuDETndR8lw
         MKyyY1avdRU8OXybi/B5SecPwoUqxqGTCUqvDGnWGR3OeAkucWryFLLda55DQxUy6xEg
         9jo9+M+Mhx+50bD/TAolKkeiUBg4vhk4xKHJ7yBamS0VewIWkBhwH7GA0zsaXBdxijOk
         h2JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325049; x=1797929849;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vw3PM1qusBby8AgaLW2v63Rtn/IkMd2MaCMJNJhw4Ns=;
        b=XJhwLwWU/cL7/+ex3BpmBrX+aJLeBoacHHNSzZGYsgebSxB2lTl0OGJ3iccLdf+ns2
         TGakJ0Q/pAl9+Eo0YMyBgWTXlchm9Hi+t76zZsl32CTB9sPW6m7D7ZCnnpayWjM7yYDp
         Bnq82GVJvpOcTT4F4w9s1AL/Cr4dPx9WyNasRtkNInDOeTNmCnnB3ay7CZK4lTRJt32O
         nriRVuRXofktIPgsFXLcRYy8al/M/uFeu3ez6tgllpT7d6VLpidxWrLmYGi9XTe42PMP
         xqWbgwZ26EVE4TWMTh36sClom+VQWU2Io+Y/lylQXdx7On7f2BvFqdIkhiyjBL7G95wT
         QM8g==
X-Gm-Message-State: AB4q+uFF6Y4Ky8KjXUef1klaZG0Sz5Htr8OTwHQGHComq96e1DdW0+zo
	RzT3TGbJAk2jdjo96g4nF/3pfKwNYO/qSFw/9CIfij4uMQsBa8AKa2OKXpVb5FQ3TtEX1y4kiFl
	yYaidY7OzPvHGTJMoqyXRc76g5Nm9hp0=
X-Gm-Gg: AZFdTZc2LnxWXYmrrzX9WCYQLbGy5BOkB4PE/NFg7YxysKNwpRNV9DT6WShUYQMfn6V
	fPmDI9ZmEJOGsk/nXOym1P9YisB5ByWE3apRV3vjg0o7MQQvxWaITdhPxgbGouvMkZu5k0It6Nq
	Yp6+rDNJ5IjkoE3JrNcIyKRFXQYdFalATQHCTYwNczjObmQHxG5gTQUL5/iMXqrOEVgNahR11NC
	htx2Cb2IwbYlxxQy7/WvLLfYdmuaTtRaTyUqASgSnMgxgcQGvglmJ4gSn+e+wsCdPzhfWByuAU9
	nyUeSKzQ/UXmi3ebFsP8dwj7J8h1AspIKD2eDwYy+iE2+S7AtyDE6id/qtpPl2mwUhSn8MX4qUN
	kI6hYmeIuuxe+cNFuCz9ywq8p0Z0RDTa2rg0LCQ0SbRN7KlSG8w3Okh6P5n9OcO0epAFnI+WKmG
	k=
X-Received: by 2002:a05:6512:318d:b0:5c0:b5c:4052 with SMTP id
 2adb3069b0e04-5c53e8f3bddmr509068e87.2.1797325048548; Tue, 15 Dec 2026
 00:57:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120143631.145677-1-mykola_kvach@epam.com>
In-Reply-To: <20261120143631.145677-1-mykola_kvach@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Tue, 15 Dec 2026 10:57:17 +0200
X-Gm-Features: Aa3M54q3jeVeiBzm0OGFCy74ljHkZHaJHAd5J1Hks1DAFOZypY2Al37hykPAAOM
Message-ID: <CAGeoDV_fd+FpY7c+cjwLg-AZpBe0a9eD7b5hjyM8+c8iE6cjGQ@mail.gmail.com>
Subject: Re: [RFC PATCH] xen/domctl: require a completed shutdown before
 resuming a domain
To: Mykola Kvach <Mykola_Kvach@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>, 
	Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c201ff/1797325049-F50A22A1-22244E18/0/0
X-purgate-type: clean
X-purgate-size: 4959
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Gentle ping.
Any feedback on the proposed approach would be appreciated.

Best regards,
Mykola



On Fri, Nov 20, 2026 at 4:37=E2=80=AFPM Mykola Kvach <Mykola_Kvach@epam.com=
> wrote:
>
> XEN_DOMCTL_resumedomain can clear a reason set with SCHEDOP_shutdown_code
> before shutdown starts. It can also undo a shutdown while a vCPU is
> still deferring it.
>
> Check for completed shutdown under shutdown_lock before changing the
> domain state. Return -EINVAL if shutdown has not started or is still in
> progress. A repeated resume therefore also returns -EINVAL.
>
> Soft reset already checks the vCPUs before resetting domain resources.
> After a successful reset, clear the old shutdown state and release the
> shutdown pauses without calling arch_domain_resume(). This also works
> with on_reboot=3D"soft-reset", where the shutdown reason is reboot.
>
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
> Follow-up to the v2 discussion of "xen/domain: make shutdown state explic=
it":
> https://lore.kernel.org/xen-devel/a0de8496-66cb-4e7f-854e-fcc0053bd666@su=
se.com/
> ---
>  xen/common/domain.c         | 22 +++++++++++++++++++---
>  xen/common/domctl.c         |  2 +-
>  xen/include/public/domctl.h |  1 +
>  xen/include/xen/sched.h     |  2 +-
>  4 files changed, 22 insertions(+), 5 deletions(-)
>
> diff --git a/xen/common/domain.c b/xen/common/domain.c
> index f3a2634d5f985e094236f81c49acbf6f9ebc8d58..470406af22725b150a308923e=
63a60cf26822168 100644
> --- a/xen/common/domain.c
> +++ b/xen/common/domain.c
> @@ -1425,9 +1425,10 @@ int domain_shutdown(struct domain *d, u8 reason)
>      return 0;
>  }
>
> -void domain_resume(struct domain *d)
> +static int domain_leave_shutdown_state(struct domain *d, bool resume)
>  {
>      struct vcpu *v;
> +    int rc =3D 0;
>
>      /*
>       * Some code paths assume that shutdown status does not get reset un=
der
> @@ -1437,9 +1438,16 @@ void domain_resume(struct domain *d)
>
>      spin_lock(&d->shutdown_lock);
>
> +    if ( resume && !domain_shutdown_completed(d) )
> +    {
> +        rc =3D -EINVAL;
> +        goto out_unlock;
> +    }
> +
>      d->shutdown_state =3D DOMSHUTDOWN_none;
>
> -    arch_domain_resume(d);
> +    if ( resume )
> +        arch_domain_resume(d);
>
>      d->shutdown_code =3D SHUTDOWN_CODE_INVALID;
>
> @@ -1450,9 +1458,17 @@ void domain_resume(struct domain *d)
>          v->paused_for_shutdown =3D 0;
>      }
>
> + out_unlock:
>      spin_unlock(&d->shutdown_lock);
>
>      domain_unpause(d);
> +
> +    return rc;
> +}
> +
> +int domain_resume(struct domain *d)
> +{
> +    return domain_leave_shutdown_state(d, true);
>  }
>
>  int vcpu_start_shutdown_deferral(struct vcpu *v)
> @@ -1804,7 +1820,7 @@ int domain_soft_reset(struct domain *d, bool resumi=
ng)
>
>      rc =3D arch_domain_soft_reset(d);
>      if ( !rc )
> -        domain_resume(d);
> +        rc =3D domain_leave_shutdown_state(d, false);
>      else
>          domain_crash(d);
>
> diff --git a/xen/common/domctl.c b/xen/common/domctl.c
> index 83405a766a54cc45d34cd1f5797778d7e20c3528..2420ad17213ce05e2a78f99b9=
e386e944661e1cd 100644
> --- a/xen/common/domctl.c
> +++ b/xen/common/domctl.c
> @@ -672,7 +672,7 @@ long do_domctl(XEN_GUEST_HANDLE_PARAM(xen_domctl_t) u=
_domctl)
>          if ( d =3D=3D current->domain ) /* no domain_pause() */
>              ret =3D -EINVAL;
>          else
> -            domain_resume(d);
> +            ret =3D domain_resume(d);
>          break;
>
>      case XEN_DOMCTL_createdomain:
> diff --git a/xen/include/public/domctl.h b/xen/include/public/domctl.h
> index 4ca8a2d7ca65e21c3c1020d9428d6f180f7fe783..974c9327e74d2288e582708e2=
eb6b62d9cc3cbac 100644
> --- a/xen/include/public/domctl.h
> +++ b/xen/include/public/domctl.h
> @@ -1311,6 +1311,7 @@ struct xen_domctl {
>  #define XEN_DOMCTL_settimeoffset                 24
>  #define XEN_DOMCTL_getvcpuaffinity               25
>  #define XEN_DOMCTL_real_mode_area                26 /* Obsolete PPC only=
 */
> +/* Return -EINVAL unless the domain has completed shutdown. */
>  #define XEN_DOMCTL_resumedomain                  27
>  #define XEN_DOMCTL_sendtrigger                   28
>  #define XEN_DOMCTL_subscribe                     29
> diff --git a/xen/include/xen/sched.h b/xen/include/xen/sched.h
> index ce1fa636db368d0e5c65fac1b13f9f6d908216d9..fd19bd075eb3af6e0ed67b9e7=
6f9f28d5cb3ec69 100644
> --- a/xen/include/xen/sched.h
> +++ b/xen/include/xen/sched.h
> @@ -849,7 +849,7 @@ static inline void put_pg_owner(struct domain *pg_own=
er)
>  void domain_destroy(struct domain *d);
>  int domain_kill(struct domain *d);
>  int domain_shutdown(struct domain *d, u8 reason);
> -void domain_resume(struct domain *d);
> +int domain_resume(struct domain *d);
>
>  int domain_soft_reset(struct domain *d, bool resuming);
>

