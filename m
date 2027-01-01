Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF99606A31F
	for <xen-devel@archiver.kernel.org>; Fri,  1 Jan 2027 06:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x3WgtwSV
Received: from list by lists.xenproject.org with outflank-mailman.1554079.1725030 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjW0U-0002pz-Bu; Fri, 01 Jan 2027 06:20:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1554079.1725030; Fri, 01 Jan 2027 06:20:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjW0U-0002po-62; Fri, 01 Jan 2027 06:20:54 +0000
Received: by outflank-mailman (input) for mailman id 1554079;
 Fri, 01 Jan 2027 06:20:52 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <tokita.hiroshi@gmail.com>) id 1xjW0S-0002oX-25
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 06:20:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjW0Q-00BmUR-Vq
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 07:20:51 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <tokita.hiroshi@gmail.com>)
 id 6b37454f-02d0-0a2a0a5309dd-0a2a450285d0-36
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 07:20:50 +0100
Received: from [209.85.219.53] (helo=mail-qv1-f53.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <tokita.hiroshi@gmail.com>)
 id 6b3745c1-4900-0a2a45020019-d155db35b0fd-3
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 07:20:50 +0100
Received: by mail-qv1-f53.google.com with SMTP id
 6a1803df08f44-92683777baeso50146016d6.2
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 22:20:50 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1798784449; cv=none;
        d=google.com; s=arc-20260327;
        b=ekD6n5PlWydvwIxJqM5lepK8jsXGe0i+eIGUs4XjGQVmiW6JevTkUWhoJBQBPi8bjR
         XL3tOJ3kTUwM2qUw/3hebYvOweOmmawExUnySsmkcmRImkiADBIRmlQkAfr9Jcn5Alo2
         JVWq1wScfa5bhhvH0+WFUYe4NmOptrgyxcdOsWxo9IaFqTMP2qJwo1bBTvNNHECqT02O
         g1rGajPLw08c2jG+kKHALNAEvYEB+bKNoVPB4IV3MbtkYmxdTGr1qD4L7zFJBHlXtoAb
         XquxO1k+Oxfl54Y9V68dShmrJpuvrsvekfQ+26yEDePYks+7VDGpt5RkvcXOO8LSH0jL
         2NIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mNS8es1/cm0Kt5FXzSByQICCLe4GojuqCabFfE/Kff0=;
        fh=ND84e6wekBslC3Aio2Proly63tk/Oa0GS0nQ4UVD5pQ=;
        b=AJFHEVS+R1NJfd8xkD3nwzhrHqZ2z81Dde/FkNzcq1nJehK/1UNSsAFrSnUSWKZZ7w
         J9pVSondGd68kmbU3XfN+By8b1UKkqsi7VtOuESgZcEL+WG9SNbJwgQsPHiXIgwkzPKb
         LUCb2Tk4IpI/uQLIp+0gddU9aNaImcEiRC1G9uJ7czZZReyldx7zl94LzFFJYs+5M4WO
         8S151Zex1OdGUaDN9KwfcQiRaH/PubMqePLqz6zrOGdlwy9b+yFDUTf8qSX8ZefEGZfJ
         yIpfjPTtRYQGwmkewxOGFs47ZCQYlkRc/ScTfhBRnOkjSVDPGWFvmdsaoblhZR4IZBXf
         TSVg==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798784449; x=1799389249; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNS8es1/cm0Kt5FXzSByQICCLe4GojuqCabFfE/Kff0=;
        b=x3WgtwSV09JJh5VFrDZQqKI58gJBRU2pgWdtc/7O71RTgl2rcPZlgTw9nYJKIqDRsh
         8DKcNUqdkJ4ZPrS98IjCdA56TSBN1MmJ7dgU3YtptI2dA0fJWVrCnbMmnagTq43IENkk
         YQ+nes9gpiQcO3EG273H6mhc1jwK+1Yd1YF8azhvFULP6do+AZ+jUWINcK+eEJuFhdrI
         rj5njDwWieuRoz3GK0GJjscDt5DjDECgcoEMBahaUS8rIGNejoS46nt+qvj7VgMitVl+
         vZLuZj2OmgBwEEcseqpirO/N0g7k1TuY1PgY18OIkX1lO12aEonlpedIr5nM3zr0PKSx
         vePQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798784449; x=1799389249;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mNS8es1/cm0Kt5FXzSByQICCLe4GojuqCabFfE/Kff0=;
        b=sqKgygT2OFIXZLxWyvlkio8Sh4wd9ais/+gurLKvt/iqnlX3LMSwUplku8odVElNx+
         lmjkB1nhH4ZUrSGvUQBhBRIX8rio285jfvJL/OWCVkiKFc8yX6ATz5qbTT9wLQSHl20I
         oOfxon7T9y7pyxzgO6OFydWMxOlc+HHLqJCHEVyrCwo5BEKYcqWgK4RCX+aAyys7MWZ5
         pCW41GYyxxAek6Ezf+dSBHgrUhkGY6T9Yq6/2mlaE55skeuKuv5S2wBsZltR94rw19Zu
         +16NMTzFKW6pvhD4p2DdD0nAnt8UKkIWGDKDgvJ4zCCzscB8+nTnHwgwO2WKnzqXf+0U
         wKHQ==
X-Forwarded-Encrypted: i=1; AL+hErEmxK5he8dsiHbofSkaYKkIq9cp0DRSnoKf3tpw3iGNHKRW22M7WAd9MUSRToDEMmabAt1leP/6seI=@lists.xenproject.org
X-Gm-Message-State: AB4q+uE5gJbf9GX+DnL+Q9FBHKBEWFOJ6ph2vCkh5KpFHZV0YtS6NnAr
	tc0c4RtEnhbK4mhwYpGQV7cp6Zvge8dK3M/HeZDjYVJQEPVMlIX9lucouNC8w2R11VxGu4gPLRL
	dNauLAAWxzXpo+zXvu216jm1wFxg55e8=
X-Gm-Gg: AZFdTZd++a89NlgqSijD7WMo7tD9/FMg52ZRvwCYiZCE4h5x+0w7bJMtKxnAjtqzhJ8
	mrKftR7zHNtByeio9PmFykS/Tg56jtGH2EJesVvX40ucmoIOxPMLtshz6IlS/WvjB9sjDRCHg0H
	8SEx6jAkPWo/tLdmi3vqE//UM+FjE9Di2HThEQdtQq+6LRxpbDZz6LobIKR/nHMBs6AZuqSxHTN
	DCnYfClwNjvfJJ3VQAQHC82llCSKALNJIjRkaIssdghYm5fqy/Pr6mbkDBKGF0jN3AySJaC4szo
	ZX7mHsPI0wI0Xn+GlF5hQT6HvOjFR8qFosYsMk47zX/W4tf+6/3hxfr5I9QWWubzAbOCEWe3scz
	kIEQmBkZC3S6WCH1FvDR6qk3PmtNyg1hCExqy/+iBJGUfOTiFRmuHYvYGcIOf2YyXjmOkgiXdMA
	O01OE0nLB0dDVC04Z3oU1vMttTnBSNAoBnGSo0+7sJx0C9zy2m
X-Received: by 2002:a05:6214:cc1:b0:926:4a0a:95e2 with SMTP id
 6a1803df08f44-9264a0a98d9mr570898156d6.40.1798784449071; Thu, 31 Dec 2026
 22:20:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230123234.236155-1-tokita.hiroshi@gmail.com>
 <7ce633fc-9818-409d-8827-0ba7d78e2acd@aol.com> <6f3618a9-963e-4524-99cb-b64e97b2b92b@gmail.com>
 <CAGUZmkj2d3rApBDcCLin=dsJB9XvhYfBk0R2S3Oh83OLYoTHRA@mail.gmail.com>
In-Reply-To: <CAGUZmkj2d3rApBDcCLin=dsJB9XvhYfBk0R2S3Oh83OLYoTHRA@mail.gmail.com>
From: Hiroshi TOKITA <tokita.hiroshi@gmail.com>
Date: Fri, 1 Jan 2027 15:20:36 +0900
X-Gm-Features: Aa3M54pAop00AQH5YgMMgZBMdrRIYBZx0gGRudYi6XIFoe9R-qoaZjLM99HSXmw
Message-ID: <CAGUZmkjRM4d5wi0Twtv7JB-TSsv5jTZ74XT0zL1XtvjWyCuFUw@mail.gmail.com>
Subject: Re: [PATCH] xen/public: Correct the SPDX license identifier in arch-riscv.h
To: sanastasio@raptorengineering.com
Cc: Jan Beulich <jbeulich@aol.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, 
	Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org, 
	Oleksii Kurochko <oleksii.kurochko@gmail.com>
Content-Type: multipart/alternative; boundary="0000000000001d50420663fc2437"
X-purgate-ID: tlsNG-720697/1798784450-F11826C6-BF0F668C/0/0
X-purgate-type: clean
X-purgate-size: 6838
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000001d50420663fc2437
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Shawn

I have a request for you as the author of arch-ppc.h.

According to Xen's public header licensing guidelines
https://github.com/xen-project/xen/blob/master/xen/include/public/COPYING#L=
10
, public header files should be licensed under the MIT license.

So, could I ask for your permission to change the license of the file from
GPL-2.0-or-later to MIT?

Please consider this.

Thank you

2026=E5=B9=B412=E6=9C=8830=E6=97=A5(=E6=B0=B4) 23:37 Hiroshi TOKITA <tokita=
.hiroshi@gmail.com>:

> Hi Jan, Oleksii,
>
> Thanks for the review!
>
> I also noticed the same issue in arch-ppc.h and had already prepared a
> patch for it.
> I initially left it out because I hadn't confirmed the intended license
> with the original author.
>
> I'll send it as a separate patch and Cc the original author.
>
> Best regards,
> Hiroshi
>
> 2026=E5=B9=B412=E6=9C=8830=E6=97=A5(=E6=B0=B4) 23:31 Oleksii Kurochko <ol=
eksii.kurochko@gmail.com>:
>
>>
>>
>> On 12/30/26 3:27 PM, Jan Beulich wrote:
>> > On 30.12.2026 13:32, TOKITA Hiroshi wrote:
>> >> arch-riscv.h was introduced with a GPL-2.0-or-later SPDX identifier.
>> >> This conflicts with the MIT license specified in CONTRIBUTING for
>> >> Xen public headers and caused uncertainty about whether Zephyr could
>> >> reuse the header.
>> >>
>> >> The original author confirmed that the header should be licensed
>> >> under MIT. Update the SPDX identifier accordingly.
>> >>
>> >> Signed-off-by: TOKITA Hiroshi <tokita.hiroshi@gmail.com>
>> >> ---
>> >>   xen/include/public/arch-riscv.h | 2 +-
>> >>   1 file changed, 1 insertion(+), 1 deletion(-)
>> >
>> > xen/include/public/arch-ppc.h looks to have the same issue, btw.
>> >
>>
>> Likely it was copied from RISC-V.
>>
>> Do you want me to send a patch to fix that or you will do that by
>> yourself?
>>
>> ~ Oleksii
>> >
>> >> diff --git a/xen/include/public/arch-riscv.h
>> b/xen/include/public/arch-riscv.h
>> >> index 1990a1eb74..bf3594cbf5 100644
>> >> --- a/xen/include/public/arch-riscv.h
>> >> +++ b/xen/include/public/arch-riscv.h
>> >> @@ -1,4 +1,4 @@
>> >> -/* SPDX-License-Identifier: GPL-2.0-or-later */
>> >> +/* SPDX-License-Identifier: MIT */
>> >>   /*
>> >>    * Guest OS interface to RISC-V Xen.
>> >>    * Initially based on the ARM implementation.
>> >
>>
>>
>
> --
> TOKITA Hiroshi <tokita.hiroshi@gmail.com>
>


--=20
TOKITA Hiroshi <tokita.hiroshi@gmail.com>

--0000000000001d50420663fc2437
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr">Hi,=C2=A0Shawn<br><br>I =
have a request for you as the author of arch-ppc.h.<br><br>According to Xen=
&#39;s public header licensing guidelines<br><a href=3D"https://github.com/=
xen-project/xen/blob/master/xen/include/public/COPYING#L10" target=3D"_blan=
k">https://github.com/xen-project/xen/blob/master/xen/include/public/COPYIN=
G#L10</a><br>, public header files should be licensed under the MIT license=
.<br><br>So, could I ask for your permission to change the license of the f=
ile from GPL-2.0-or-later to MIT?<br><br>Please consider this.<br><br></div=
><div>Thank you</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">2026=E5=B9=B412=E6=9C=8830=E6=97=A5(=E6=B0=B4) 23:37 Hirosh=
i TOKITA &lt;<a href=3D"mailto:tokita.hiroshi@gmail.com" target=3D"_blank">=
tokita.hiroshi@gmail.com</a>&gt;:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);=
padding-left:1ex"><div dir=3D"ltr">Hi Jan, Oleksii,<br><br>Thanks for the r=
eview!<br><br>I also noticed the same issue in arch-ppc.h and had already p=
repared a patch for it.<br>I initially left it out because I hadn&#39;t con=
firmed the intended license with the original author.<br><br>I&#39;ll send =
it as a separate patch and Cc the original author.<br><br>Best regards,<br>=
Hiroshi</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail=
_attr">2026=E5=B9=B412=E6=9C=8830=E6=97=A5(=E6=B0=B4) 23:31 Oleksii Kurochk=
o &lt;<a href=3D"mailto:oleksii.kurochko@gmail.com" target=3D"_blank">oleks=
ii.kurochko@gmail.com</a>&gt;:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pad=
ding-left:1ex"><br>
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
</blockquote></div><div><br clear=3D"all"></div><br><span class=3D"gmail_si=
gnature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_signature">TO=
KITA Hiroshi &lt;<a href=3D"mailto:tokita.hiroshi@gmail.com" target=3D"_bla=
nk">tokita.hiroshi@gmail.com</a>&gt;</div></div>
</div>

--0000000000001d50420663fc2437--

