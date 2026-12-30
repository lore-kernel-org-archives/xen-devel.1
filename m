Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D8D606A690
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMVaT+Av
Received: from list by lists.xenproject.org with outflank-mailman.1552663.1724272 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizMe-0007SW-8C; Wed, 30 Dec 2026 19:29:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552663.1724272; Wed, 30 Dec 2026 19:29:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizMe-0007S3-4S; Wed, 30 Dec 2026 19:29:36 +0000
Received: by outflank-mailman (input) for mailman id 1552663;
 Wed, 30 Dec 2026 14:37:23 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <tokita.hiroshi@gmail.com>) id 1xiunq-0004oR-Sm
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 14:37:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiunq-007Per-23
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 15:37:22 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <tokita.hiroshi@gmail.com>)
 id 6b351707-02d0-0a2a0a5309dd-0a2a4509a03c-22
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:37:22 +0100
Received: from [209.85.219.46] (helo=mail-qv1-f46.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <tokita.hiroshi@gmail.com>)
 id 6b351720-be1a-0a2a45090019-d155db2ea822-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:37:21 +0100
Received: by mail-qv1-f46.google.com with SMTP id
 6a1803df08f44-924824cbf5eso78521906d6.0
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 06:37:21 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1798641440; cv=none;
        d=google.com; s=arc-20260327;
        b=aKs4ZiWEHGvoCIeo1nTpVY5o5yWkZrBiy1w0x6JOvD7gBdCruHtk9exAL8npdC1N2N
         eATn6+Td7h5i5Umln4/r0B8OohzKyx1O1q6MltpPyu7Xk93HLCNTTeYDF2uF+GMe2z1l
         jSSAbZjnECFS8xf+NYzWd+0heH85uahxnAbWUQeheue26xh4C1dIg2dKBLbqo/0YXyYa
         K4R0GE3ItYdTa3tJXmJxby4UOwgVal/ppXnT3TTwfDdXK9sfgwuNd8mAgJKIofVVuKjC
         6DAE97D2deduvui1yaVBSsZk5QwNUFloftDyHU08pDRuZ052N88pr/J3LpDckPj4a/ZD
         wyrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GCFv1xlfhniDKO8K/CAaV/q11BtpkbEddFreEn0jFSc=;
        fh=BRTyW8a4wx41f5+NWAUFddmxrNXE6V7jCg5fj8e3Lx8=;
        b=jn3p/PaSA2X2la8pXlxvYDRfTYjDjC4I3W2ue0zxov77Cq9fF1wLTCFOUilBq99F2N
         02Re1tNUlUrHPGZhM1WkbMOuSKy3IkZ1/wGzrX2sA75b9H1N2Wlj9tJE0H6cNDM+qhNp
         B6Yw5DkTQqkFiOi8iO3YoGzIOldlz21YG5JAo8PF1eJCnKqNKJu20NuePUiKi6V0CMmC
         cfuM+X6bvz507TVgdXm6aJYYkU34cZv/1WFhPvoH5MjdjFXCZlLxIVawV0+zMs7ttBr5
         bYtbY+8zZ5rVKlUYo2gJLmveOKa3MGzOxN494xu8sjVoyqjWxiI7AaZnjTHhl40kmdSC
         Hulg==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798641440; x=1799246240; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCFv1xlfhniDKO8K/CAaV/q11BtpkbEddFreEn0jFSc=;
        b=aMVaT+AvT1WGEV5Kw1tSBBkvuK5Rve3CvG1dTyoCtLpQfpOnU3sPWunCW5fNN5tDsM
         mEMb89UxUokizE8vuSNr/llH2Nx7c1zNx1ZvNF89jKfct2mbInWv6QuNaKFM3+wkmsbj
         s4FbfJKyI9LyQZZWM7klQdTdZcXSVzGE4rDcwY2ntcgVXZjPTxnk7chigH4PPQDscNPU
         MtLRUuNbAuh19vlf6YA0ejx/0I7mRxBcZngHEfiKbgIEoiypK//i6KL4DK4K+AXsAwO7
         cy9j8wtY941vpSFyyscrJ6pFJ/3R8w5pH4Ix8zvDkbXtlzh7fCHrPE/KtguTSiAxCVMf
         AYIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641440; x=1799246240;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GCFv1xlfhniDKO8K/CAaV/q11BtpkbEddFreEn0jFSc=;
        b=vfl7INjvBnrSxgJh9RAceiFElGvge4cjo16NdH0EigJO40IeWu23K7z8N83Pb8Keio
         TOn/O2QV13lMACkcBomf/uZkLbI2yyqIjQ+gMX+qOkAKDCjpWP1nfl2zoQ6cg/Dc1I3v
         MPVq1TsysaMUYsn/oebixd2bFEZYMo9KBWdWWs4S+1djcsCc1SyB4b2G+ID0S/WNoIft
         BNdXgfGL6abZrPnpiPmBEPFBLyEWLSNq5j/WLrMEffV0kZ/PFOcsinj27M6AZOtZORBi
         DoQNc/LGbmiEs14P8woCYUKVsDFNXRl+YRqgpJaaGkhrUYEDyhVuwlT+aUt+0g6HYi4P
         x9EQ==
X-Forwarded-Encrypted: i=1; AL+hErHQlFuJxNpYG8hTvJNTMlhai0NjIg8QiHSZ8vXt1gOK3ou+sFpUJr8SfY3lOCZPTH+Lp8rpy75r0k8=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFkJ7bbGYtthY2//w7hO/9XC/9/8WSDZOOu1wEIlVeK+svHig/f
	c7h84p0gnB2+LTmNYn/CCoDkJ+u4FRPCxGIM99wN2gZ+geo/QxY6+CbYY4PfLHl+tJGNPlIGh63
	grrle0Xg5O9IegjRXfoYYJ9g85w6RKyk=
X-Gm-Gg: AZFdTZd+vmGYqudXlBlHGbJ9fNXD5LSxZid36cg4V6g68dJ8OzPES9/vNsOKgH8EMKq
	jWijRrsHBkITHl7ESaM+qCu+ZRI8GTqYJtniRwauywAUrsCtjve666A9IpiZE3JEwfIym66qCy5
	h441wfzJZLOgkz3GkkyOD9yA6+3v1V5OvbpXocOMQBfsfFsnBKusEdgS3sU7SAvK9aEZsBfDvrt
	q2tMvTuQWlARx/fa52lJWxx0LEq83Un/KfdC2oTzl6FsRMev+4Aj79C5cXGS8FLL9yZK/nW3Plt
	M4HcAAQFX85fTCo7a+/0dh3lvo+agwtpfATKeZ5gwcaKtIWLs92V1cGwb84/mSLoLBukpDGshV9
	uWiin9qoFUj+68lTFP0yYl3mJpPvQhlfQ/R7Y/PAk4juEV6Q/KYdXBhodvpO2tlP0nnKi+M3oRT
	IeB3OXtVLd6UkMFPPj8Jk7gi1p25tHGP6X4j99gqHVSHhnMzjTCIL5nMqm7ajg8w7tjq4n4sdZ/
	f752FmA
X-Received: by 2002:a05:6214:62f:b0:924:8825:abc2 with SMTP id
 6a1803df08f44-9249fe2b322mr437281766d6.26.1798641440433; Wed, 30 Dec 2026
 06:37:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230123234.236155-1-tokita.hiroshi@gmail.com>
 <7ce633fc-9818-409d-8827-0ba7d78e2acd@aol.com> <6f3618a9-963e-4524-99cb-b64e97b2b92b@gmail.com>
In-Reply-To: <6f3618a9-963e-4524-99cb-b64e97b2b92b@gmail.com>
From: Hiroshi TOKITA <tokita.hiroshi@gmail.com>
Date: Wed, 30 Dec 2026 23:37:07 +0900
X-Gm-Features: Aa3M54qCQrUQNSW92gxhgZQzx_5MrEk92DsWWrQ-2nyFR7scnfssV4MVNQxAwuA
Message-ID: <CAGUZmkj2d3rApBDcCLin=dsJB9XvhYfBk0R2S3Oh83OLYoTHRA@mail.gmail.com>
Subject: Re: [PATCH] xen/public: Correct the SPDX license identifier in arch-riscv.h
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Jan Beulich <jbeulich@aol.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, 
	Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
Content-Type: multipart/alternative; boundary="00000000000022b3d30663dad847"
X-purgate-ID: tlsNG-bad1c0/1798641442-BFAD0034-CAC2BABE/0/0
X-purgate-type: clean
X-purgate-size: 4875
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000022b3d30663dad847
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jan, Oleksii,

Thanks for the review!

I also noticed the same issue in arch-ppc.h and had already prepared a
patch for it.
I initially left it out because I hadn't confirmed the intended license
with the original author.

I'll send it as a separate patch and Cc the original author.

Best regards,
Hiroshi

2026=E5=B9=B412=E6=9C=8830=E6=97=A5(=E6=B0=B4) 23:31 Oleksii Kurochko <olek=
sii.kurochko@gmail.com>:

>
>
> On 12/30/26 3:27 PM, Jan Beulich wrote:
> > On 30.12.2026 13:32, TOKITA Hiroshi wrote:
> >> arch-riscv.h was introduced with a GPL-2.0-or-later SPDX identifier.
> >> This conflicts with the MIT license specified in CONTRIBUTING for
> >> Xen public headers and caused uncertainty about whether Zephyr could
> >> reuse the header.
> >>
> >> The original author confirmed that the header should be licensed
> >> under MIT. Update the SPDX identifier accordingly.
> >>
> >> Signed-off-by: TOKITA Hiroshi <tokita.hiroshi@gmail.com>
> >> ---
> >>   xen/include/public/arch-riscv.h | 2 +-
> >>   1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > xen/include/public/arch-ppc.h looks to have the same issue, btw.
> >
>
> Likely it was copied from RISC-V.
>
> Do you want me to send a patch to fix that or you will do that by yoursel=
f?
>
> ~ Oleksii
> >
> >> diff --git a/xen/include/public/arch-riscv.h
> b/xen/include/public/arch-riscv.h
> >> index 1990a1eb74..bf3594cbf5 100644
> >> --- a/xen/include/public/arch-riscv.h
> >> +++ b/xen/include/public/arch-riscv.h
> >> @@ -1,4 +1,4 @@
> >> -/* SPDX-License-Identifier: GPL-2.0-or-later */
> >> +/* SPDX-License-Identifier: MIT */
> >>   /*
> >>    * Guest OS interface to RISC-V Xen.
> >>    * Initially based on the ARM implementation.
> >
>
>

--=20
TOKITA Hiroshi <tokita.hiroshi@gmail.com>

--00000000000022b3d30663dad847
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Jan, Oleksii,<br><br>Thanks for the review!<br><br>I al=
so noticed the same issue in arch-ppc.h and had already prepared a patch fo=
r it.<br>I initially left it out because I hadn&#39;t confirmed the intende=
d license with the original author.<br><br>I&#39;ll send it as a separate p=
atch and Cc the original author.<br><br>Best regards,<br>Hiroshi</div><br><=
div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"g=
mail_attr">2026=E5=B9=B412=E6=9C=8830=E6=97=A5(=E6=B0=B4) 23:31 Oleksii Kur=
ochko &lt;<a href=3D"mailto:oleksii.kurochko@gmail.com">oleksii.kurochko@gm=
ail.com</a>&gt;:<br></div><blockquote class=3D"gmail_quote" style=3D"margin=
:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"=
><br>
<br>
On 12/30/26 3:27 PM, Jan Beulich wrote:<br>
&gt; On 30.12.2026 13:32, TOKITA Hiroshi wrote:<br>
&gt;&gt; arch-riscv.h was introduced with a GPL-2.0-or-later SPDX identifie=
r.<br>
&gt;&gt; This conflicts with the MIT license specified in CONTRIBUTING for<=
br>
&gt;&gt; Xen public headers and caused uncertainty about whether Zephyr cou=
ld<br>
&gt;&gt; reuse the header.<br>
&gt;&gt;<br>
&gt;&gt; The original author confirmed that the header should be licensed<b=
r>
&gt;&gt; under MIT. Update the SPDX identifier accordingly.<br>
&gt;&gt;<br>
&gt;&gt; Signed-off-by: TOKITA Hiroshi &lt;<a href=3D"mailto:tokita.hiroshi=
@gmail.com" target=3D"_blank">tokita.hiroshi@gmail.com</a>&gt;<br>
&gt;&gt; ---<br>
&gt;&gt;=C2=A0 =C2=A0xen/include/public/arch-riscv.h | 2 +-<br>
&gt;&gt;=C2=A0 =C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
&gt; <br>
&gt; xen/include/public/arch-ppc.h looks to have the same issue, btw.<br>
&gt; <br>
<br>
Likely it was copied from RISC-V.<br>
<br>
Do you want me to send a patch to fix that or you will do that by yourself?=
<br>
<br>
~ Oleksii<br>
&gt; <br>
&gt;&gt; diff --git a/xen/include/public/arch-riscv.h b/xen/include/public/=
arch-riscv.h<br>
&gt;&gt; index 1990a1eb74..bf3594cbf5 100644<br>
&gt;&gt; --- a/xen/include/public/arch-riscv.h<br>
&gt;&gt; +++ b/xen/include/public/arch-riscv.h<br>
&gt;&gt; @@ -1,4 +1,4 @@<br>
&gt;&gt; -/* SPDX-License-Identifier: GPL-2.0-or-later */<br>
&gt;&gt; +/* SPDX-License-Identifier: MIT */<br>
&gt;&gt;=C2=A0 =C2=A0/*<br>
&gt;&gt;=C2=A0 =C2=A0 * Guest OS interface to RISC-V Xen.<br>
&gt;&gt;=C2=A0 =C2=A0 * Initially based on the ARM implementation.<br>
&gt; <br>
<br>
</blockquote></div><div><br clear=3D"all"></div><br><span class=3D"gmail_si=
gnature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_signature">TO=
KITA Hiroshi &lt;<a href=3D"mailto:tokita.hiroshi@gmail.com" target=3D"_bla=
nk">tokita.hiroshi@gmail.com</a>&gt;</div>

--00000000000022b3d30663dad847--

