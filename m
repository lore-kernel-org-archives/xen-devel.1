Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F306B606A32F
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BG8YP0Eg
Received: from list by lists.xenproject.org with outflank-mailman.1534055.1715616 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdlp3-0004hL-U9; Wed, 16 Dec 2026 10:01:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534055.1715616; Wed, 16 Dec 2026 10:01:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdlp3-0004hE-RJ; Wed, 16 Dec 2026 10:01:21 +0000
Received: by outflank-mailman (input) for mailman id 1534055;
 Wed, 16 Dec 2026 10:01:21 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xdlp3-0004h8-At
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 10:01:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdlp2-004blq-Nb
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 11:01:20 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b226166-8faa-0a2a0a5109dd-0a2a45058cb6-44
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 11:01:20 +0100
Received: from [209.85.208.171] (helo=mail-lj1-f171.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b226170-4cb1-0a2a45050019-d155d0aba458-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 11:01:20 +0100
Received: by mail-lj1-f171.google.com with SMTP id
 38308e7fff4ca-3b0323f5ac2so18304161fa.0
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:01:20 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797415280; cv=none;
        d=google.com; s=arc-20260327;
        b=iRIgvkuo7jMDU+0o6CYFo8TWebjBoEFjt4uv8dXvTQk7PK1f4woEB//QhTPEQge6kp
         ckgzfa+DGU5dvScyuWPXQQAUIu8Yv2BBUNxHbcHnC3urcoaNDEb4S7MhllpA6NbOtXzz
         8Q6lz+p9peSd/+I3R86a8ux35PBr7Yg7i5xo95s1+91FHoI8uU9rbf5b7QUMfyhwH4KZ
         wWlUR38jE2TfbOK4OnErPuLXGxIJsID/6Y9/56ALW+sZ2W7Q0pYS5Qk4XmTBhB2n9yoL
         MjaI1mnJCR335r0R/x749OXR7icuD8Fdp77bRDGymQdq7nyPo4AQHb8024Dnnd84AzH1
         J+Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r0x+hVYAbaNzu43GS9CHy0K4jv02BpRyWajx/Ok0nG4=;
        fh=F3RNbjY7HGhv1K80flmiFZpRiz/hLFdWKtGPVcWuod8=;
        b=Ned/3cnN3ugGlnnzOTJLghwWmT73OMXxwuXpT4EY7h1HX+/TNTU7vJFhrWzemqgIqR
         GxArofEvTdZopwBMmWg7Wl6B3Y3iDrWUuyGxzEvlRQz+rtMy1CRRKsotFfZ7NuVbkkzY
         UuCPRc2Xq2cRsOJBhPq5Kh79uU4b2iSmV90ZQfgxfypI4z8qDuZl6yhNsw/E9IoYPHBe
         s6mbYxGU2TGUeJD93Dbo28Ns7ZWlGaapbBnEwXWM7W7WsOg7wHq2fRb4PgbWCh4giKM5
         lgcmn7p/Q21CUgu82ezld8vUyfgYxus2/+CDritxc84AH19poxP9N1OWtjdfxkbyz+tV
         GDcw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797415280; x=1798020080; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r0x+hVYAbaNzu43GS9CHy0K4jv02BpRyWajx/Ok0nG4=;
        b=BG8YP0EguPfAnASDzL0m2MEAO3izGA+WIdoHLZMSmVSuxcqi/IPx+e6oxKfOWNHxXP
         C9p8O2X3ZTdaLCMq7IAV9eyq2Izx3dqxSCCz2nXNWTxuB1PPUy5Cjy8x32A9z2+yt+xv
         WtBO9vUgwxjST3Cx5wgHTKlOm40bukN5nQjIN60CdfNLwnvaClI+1OaFxIN6cwSydutx
         hCB1Wz4iJnM/jfHtEoL20ryOR5Reyj6YxxL6N7BOCLVm+dCVd0KNpoZWDNaBf6JnroPo
         /iue3NL4VTisTezF8O/Fr029qVU6ICw3Wx3pgBki62T5GgvC8LrHw7Lwkgm5LmeooFs5
         qRpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415280; x=1798020080;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r0x+hVYAbaNzu43GS9CHy0K4jv02BpRyWajx/Ok0nG4=;
        b=mTmPUG+iEQuaeVuKGTKO9HyiCv00q0d/U8sl9hbD+qO1k1/bUfY3F/JS1P7+lhgNIH
         rdI2IXfFw/SWNQojWR3LKWyScYk5pxH+VOQ4uEmSawKXWCNwvUmIm6PeQo2pxjBJWVwb
         XZEC3tOCqcDRAhf7r+Ph7jYxYSlnh8LGxH24B3rTPxl/yQsvxZoveLtXNlKY++XIaxDh
         l3K/iawLWT+VwqXsUbpYD/f+ndxq+DVHIjCrN8f64IGdwYwjGo2KxK76AhjztTK4uaLE
         zoECGDvRmTTJZzr3sl4zA3J7Ec893jDjJMtG4r6M79iAe1ELka+vilxN3HsM4lmdtzBj
         Pv9g==
X-Gm-Message-State: AB4q+uEkIYRJzb6H2KhgTRhGcQySnOvGmv/l6WjIFs5s4KhEnkzHENlO
	5QmPJMB4vbBYmbGoKkWi0Wr88Q3aonpiMgGC3x4/QSLS4lmtgweXC1ARqy0KHk2C+Jmajw0jFAU
	EWesqvGBBu3x22kCy7okiTfiVZjIec2s=
X-Gm-Gg: AZFdTZf3RAL6pzlGkh0i3swW4VEjDpBUtrdcKf0rGuzxs2W1IwWPRW1xKDY7sfySn1K
	IosogvDFuTEGsoVysW0ez/b9ooaN8ov5K0ymYlSadJ7qq2ZWE4IzB+WucvBIK6o+Br2sjSu7/LJ
	qYaCj+UIctgfajOmNa+cveA9X+qtX0A65jl2vKLe5sBTpf7s/LlgrnO/xRxIA3BcYoQ/l93LCnT
	AZCyAPfS8l0Pz3SMqASe0Qo9CR3VVXY8IZXkK9pF4B4GsN8F/L+46bJwHwBR/pmrJaWWipWJcJV
	QmXOjCUHbnwgx4VuIKaMrciotAkcZfW24CfwY3IjHjQ9rThuHRddPLxTkgMb5XhTOJcXY4Yh2e8
	kVfM0I02lwSleiSvXNVeyjqzI4y3MI0vgCIdbN8BzQrQUedzB0XJs87jifo4aag/3918Wq7R+21
	/qR7pelIyzXZ+9L/X5jg==
X-Received: by 2002:a05:651c:b26:b0:3b5:24b7:28ec with SMTP id
 38308e7fff4ca-3ba09c3fcf1mr3911841fa.1.1797415279573; Wed, 16 Dec 2026
 02:01:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1788268510.git.bertrand.marquis@arm.com>
 <5c332672f58b0f2280d28a1682d53e91f576df17.1788268510.git.bertrand.marquis@arm.com>
 <CAGeoDV-roYcPDvMsgjc+zq1aY_OzAWOk+G8poB2gT52mnqWPGA@mail.gmail.com>
In-Reply-To: <CAGeoDV-roYcPDvMsgjc+zq1aY_OzAWOk+G8poB2gT52mnqWPGA@mail.gmail.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Wed, 16 Dec 2026 12:01:08 +0200
X-Gm-Features: Aa3M54oVpyCtv85ikiaWbu-EihfJmm6nHIZJuaBFS4nL7G8ImWMRmiQBe_WKQV8
Message-ID: <CAGeoDV_=KZ_nTbeVBDx2MEC1u-hDQBYH_e4bmzVeh=12fAAdfw@mail.gmail.com>
Subject: Re: [PATCH v3 1/6] xen/arm: ffa: Fix NPI injection when vcpu0 is offline
To: Bertrand Marquis <bertrand.marquis@arm.com>
Cc: xen-devel@lists.xenproject.org, 
	Volodymyr Babchuk <volodymyr_babchuk@epam.com>, Jens Wiklander <jenswi@kernel.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Michal Orzel <michal.orzel@amd.com>, Jens Wiklander <jens.wiklander@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c201ff/1797415280-73CB82A1-EA8C6F68/0/0
X-purgate-type: clean
X-purgate-size: 1479
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 1:40=E2=80=AFAM Mykola Kvach <xakep.amatop@gmail.co=
m> wrote:
>
> Hi Bertrand,
>
> Thank you for the patch.
>
> On Thu, Sep 3, 2026 at 5:43=E2=80=AFPM Bertrand Marquis
> <bertrand.marquis@arm.com> wrote:
> >
> > RX-buffer-full notifications currently inject the notification pending
> > interrupt through vcpu0 only. Secure notification delivery already walk=
s
> > the domain's online vCPUs, but the RX-buffer-full path does not. When
> > vcpu0 is offline, the notification remains pending and the guest never
> > receives it.
> >
> > Extract the common notification injection path and reuse it from
> > ffa_raise_rx_buffer_full(). The shared helper delivers the global
> > notification to the first online vCPU and keeps the existing ratelimite=
d
> > debug message when none are online.
> >
> > Functional impact: RX-buffer-full notifications are delivered even when
> > vcpu0 is offline.
> >
> > Fixes: 3935c705688e ("xen/arm: ffa: Add buffer full notification suppor=
t")
> >
> > Signed-off-by: Bertrand Marquis <bertrand.marquis@arm.com>
> > Reviewed-by: Jens Wiklander <jens.wiklander@linaro.org>
>
> Acked-by: Mykola Kvach <mykola_kvach@epam.com>

I used the wrong tag by mistake.

Could whoever commits this series please replace my Acked-by
with the following tag on the patches where I provided it?

Reviewed-by: Mykola Kvach <mykola_kvach@epam.com>

Sorry for the confusion.

Best regards,
Mykola

