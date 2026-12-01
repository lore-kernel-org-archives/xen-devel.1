Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31299606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 21:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=JtvlCqCI
Received: from list by lists.xenproject.org with outflank-mailman.1509134.1701885 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYVsi-0003fQ-Ck; Tue, 01 Dec 2026 21:59:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509134.1701885; Tue, 01 Dec 2026 21:59:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYVsi-0003fJ-7h; Tue, 01 Dec 2026 21:59:24 +0000
Received: by outflank-mailman (input) for mailman id 1509134;
 Tue, 01 Dec 2026 21:59:23 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <cody.zuschlag@xenproject.org>) id 1xYVsh-0003fD-Oo
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 21:59:23 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <cody.zuschlag@xenproject.org>)
 id 1xYVsh-000000055cW-14cy for xen-devel@lists.xenproject.org;
 Tue, 01 Dec 2026 21:59:23 +0000
Received: from mail-lj1-f171.google.com ([209.85.208.171])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <cody.zuschlag@xenproject.org>)
 id 1xYVsg-00000003zTr-47ks for xen-devel@lists.xenproject.org;
 Tue, 01 Dec 2026 21:59:23 +0000
Received: by mail-lj1-f171.google.com with SMTP id
 38308e7fff4ca-3adf87fc0c6so106403531fa.0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 13:59:23 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=Content-Type:To:Subject:Message-ID:Date:
	From:MIME-Version; bh=79z/96c3wuVGuywzPkO7I0+OpHIC9GZs6jZJ+jxoKRA=; b=JtvlCqC
	ITJ/1xftAzoUW/aID6TxsSKp2um3o0idF3Z3YRebnNZRKMwFX5flDhwq3PrR3Bd75XA4b2Epjwjvz
	ZEcUuG2QHKifD9WeA+2byDH2cVWvdp16+xymkrO2ybouFgcbY6BdiGTZl0b5NF4KHcmYcr5RV23jh
	Ap/Rawt3Lg=;
X-Gm-Message-State: APuU4Z9DLKNe7/Rry0BsFCBm6iMJoNsX3GPFsFSEGBNvZCRsF61SiQBi
	Lms9xHr5eqIguSFjRjXVKI6gOE8h6EszB3UqEKAMbdy5Zm8hpsdH0+7EKdbcnxibt6K69zCfOnJ
	KGwhwFiuivIvHHu6/nCxvTkGUynIfuKE=
X-Received: by 2002:a05:651c:c01a:20b0:3ae:7fc2:aab7 with SMTP id
 38308e7fff4ca-3ae7fc2ab71mr93558901fa.2.1796162362058; Tue, 01 Dec 2026
 13:59:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Cody Zuschlag <cody.zuschlag@xenproject.org>
Date: Tue, 1 Dec 2026 22:59:08 +0100
X-Gmail-Original-Message-ID: <CAJbE=KxFg_0Zo+MeoQkfOZGJ52FghREibc1XK96rX50r4GoHqQ@mail.gmail.com>
X-Gm-Features: Aa3M54ofsl9G5Z_HRccyHyqbU5BAs6i8rgq_gfICVYtAj0OdZ73KaOTXQRN5C20
Message-ID: <CAJbE=KxFg_0Zo+MeoQkfOZGJ52FghREibc1XK96rX50r4GoHqQ@mail.gmail.com>
Subject: [ANNOUNCE] Xen Community Call - Thursday, 3 December at 16:00 UTC
To: xen-devel@lists.xenproject.org
Content-Type: multipart/alternative; boundary="0000000000008cadd5066199a3e7"
X-Spam-Status: No, score=1.1 required=3.0 tests=BAYES_20,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HTML_IMAGE_ONLY_16,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000008cadd5066199a3e7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi everyone,

It=E2=80=99s time for the December Xen Project Community Call on *Thursday,=
 3
December 2026 at 16:00 UTC* (16:00 UK / 17:00 CET). Whether you have an
update to share or just want to listen in, we=E2=80=99d love to have you jo=
in!

=F0=9F=91=89 Please open the agenda
<https://cryptpad.fr/pad/#/2/pad/edit/NfI-zMN5YXeHhsxJ6Wyes31P/> and add
any topics you=E2=80=99d like to discuss.

Join on Jitsi <https://meet.jit.si/XenProjectCommunityCall> =C2=B7 Find you=
r
local time
<https://www.worldtimebuddy.com/?qm=3D1&lid=3D5368361,2988507,5128581,26437=
43,100,1850147,6&h=3D2988507&date=3D2026-12-3&sln=3D17-18&hf=3Dundefined&c=
=3D1064>

To get future call announcements, add or remove yourself on the sign-up
sheet <https://cryptpad.fr/pad/#/2/pad/edit/D9vGzihPxxAOe6RFPz0sRCf+/>.

Thanks, everyone!

Cody Zuschlag
Xen Project - Community Manager

--0000000000008cadd5066199a3e7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div><div><div dir=3D"ltr"><p>Hi everyone,</p>
<p>It=E2=80=99s time for the December Xen Project Community Call on <strong=
>Thursday, 3 December 2026 at 16:00 UTC</strong> (16:00 UK / 17:00 CET). Wh=
ether you have an update to share or just want to listen in, we=E2=80=99d l=
ove to have you join!</p>
<p>=F0=9F=91=89 Please <a href=3D"https://cryptpad.fr/pad/#/2/pad/edit/NfI-=
zMN5YXeHhsxJ6Wyes31P/" target=3D"_blank">open the agenda</a> and add any to=
pics you=E2=80=99d like to discuss.</p>
<p><a href=3D"https://meet.jit.si/XenProjectCommunityCall" target=3D"_blank=
">Join on Jitsi</a> =C2=B7 <a href=3D"https://www.worldtimebuddy.com/?qm=3D=
1&amp;lid=3D5368361,2988507,5128581,2643743,100,1850147,6&amp;h=3D2988507&a=
mp;date=3D2026-12-3&amp;sln=3D17-18&amp;hf=3Dundefined&amp;c=3D1064" target=
=3D"_blank">Find your local time</a></p>
<p>To get future call announcements, <a href=3D"https://cryptpad.fr/pad/#/2=
/pad/edit/D9vGzihPxxAOe6RFPz0sRCf+/" target=3D"_blank">add or remove yourse=
lf on the sign-up sheet</a>.</p>
<p>Thanks, everyone!</p><div><div dir=3D"ltr" class=3D"gmail_signature" dat=
a-smartmail=3D"gmail_signature"><div dir=3D"ltr"><img src=3D"https://ci3.go=
ogleusercontent.com/mail-sig/AIorK4x5nkRDCOFJDJAv9aMXdZ0mghItsp3D36JrwBCQti=
tBSW_0NeDS6mBmJ2F4vZVE2oBOqnY6IaJUrl12"></div></div></div></div></div></div=
><div><div><br><div>Cody Zuschlag</div><div>Xen Project - Community Manager=
</div></div><div>
</div>
</div>

--0000000000008cadd5066199a3e7--

