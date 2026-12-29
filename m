Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B79C606A335
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=dfENIixk
Received: from list by lists.xenproject.org with outflank-mailman.1552175.1723854 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiYXH-0008Ec-31; Tue, 29 Dec 2026 14:50:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552175.1723854; Tue, 29 Dec 2026 14:50:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiYXH-0008EV-02; Tue, 29 Dec 2026 14:50:47 +0000
Received: by outflank-mailman (input) for mailman id 1552175;
 Tue, 29 Dec 2026 14:50:46 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xiYXG-0008EP-Ht
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 14:50:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiYXF-000sGO-Mn
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 15:50:45 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b33c8c0-2eae-0a2a0a5409dd-0a2a4501a128-12
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 15:50:45 +0100
Received: from [74.6.135.41] (helo=sonic302-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b33c8c4-5bcc-0a2a45010019-4a068729a2db-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 15:50:45 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic302.consmr.mail.bf2.yahoo.com with HTTP; Tue, 29 Dec 2026 14:50:44 +0000
Received: by hermes--production-ir2-7c4859dc89-8drgr (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID bc10043cdbdcf36f9599926a2aa05743; 
 Tue, 29 Dec 2026 14:50:40 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1798555844; bh=sqhiMyoMqy+u8YIfBWodGKnort14LJKudCWvqhg2UeI=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=dfENIixkE1kDHTdEkMOMJMwIJKTKC+cTW/QAeLterFVfHsJsNxDaFqlKyHbwaWiB03c37hdu967
 0unNqKkGUAo1y5/2NsHGEcnx/C9GZaVWOfq3O2sdhg2RQRXCqralUeeUQudFHAxHlC832ye1uVO9Y
 kxOWjbA6Wf5jl1btNNv8ovqMwWmH2Tqvp0+W+HV5Pkk/x/Dk2QwPwOixeUKFpaSth+uD677zr41si
 M3sd3/MWoTAEre9PFvBlrynryzkRpoHb8ees3nzvznoFdOljXJwDHqRCA1pOhD2mQmwdrjNpJ6LHX
 K1WFIWNwnwd5f9V6i5GvbXGwvSPhRSulXeRg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798555844; bh=eQOAW/2fpoxcP2Uh5wednjD04CXbrgqPsuRD5iP56VY=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=nPh9fda3PJ7RB1d0YhkeWaqKz9p
 iIh9SPQkZ5yX12Di1da8i36/iMy4Q1MPIQX1VzTz1zesFCV9VAced9SwZCziTuM90mHVZVOLoikXR
 IbprE5jvSCk8aKR1JZbpidgk47y2HUho8Tfjq5o1AeQ7XJgAdx4oqDuWlS3fIBn5FXAoBWb+ke2VA
 zwXg2WQ7VLPKM87GUPvY1JOelMGUUFAWeNnqxfx1YnsFXX6/Q77/jBOzdgynVFUL52v0lEXlIWxEU
 CzYudhxLeXmhKZU2aiFdOeM75jYUKy2eEbQIsN8TKJvHQbOldiw/hitnR5ocJInzw6XK1Ol3TC7eM
 EkK0tzw==
X-YMail-OSG: 8WekMqsVM1kEukHw46UaFRit3JNxjrCruXXVFLVBGDFEHX.sFPFGPo6a.dlnia_
 ofiUix2F_KszW7cfxX0CnW.2Itm_HGfIXjNFIC1TmxQ5HeZhHJREqKAOX8JTrd7lXXLOwunxDuKK
 nc8u1sxy5TesZRrJT9174m_dbzR4kcOgHlXo99ZYf.CMP9ejTTXRN0a2IfbkTNPundk3py4Yzf4w
 dtX3nFMdihz55Wx2h2_YIXOKMgkFuK3hltRN.w_AAAxkU0UBJ39VjyvVnHD8kA_OzSU7spaj9nZr
 Jy8QW278HrWb3P4_MjOKjczVlELQ5S.DjV28brrftAPC322XY_winyLhbZjcXExbFaTzCixYjmul
 2hId3VNrsDsrjAHBZS4yw4awKiY7ltC2waQ7ilmGMc.cQr62818EPeuyxTZKvdqRSIub2DJQ_Ees
 PfcEaKXg4XFVb9PdmPz2U_zrDWJcL13spiDIhdPbO91wE75pGXh.ciaQJFFCoNlxPGHU13e5pn0g
 FZJEHODOtbHrahqOLHcItxZGg.dJhbT3IIufK.h79YhUqSNdJVPYiA.x.V1iOKHqV5T62b3COTV5
 WPGFn1JNJd84YH0eQEMp3zuMa7vzoBoKNZJOXu8scL9_nQ_D3uK95wQJLG16sK.GqdX9VkgNmESr
 gE9HypNc_808hQXplx3dlCgj1dFv7AUAcWj9wDqENzOnrhZT1BgTWWBOH4dcD2rUFW8m8NWMGUOQ
 bM5I0TGnXaKr2PeKKxC6HehaniXSQ8LF1sMFL3Tw5xu7KJL2ua4MO3bBny47FReiyi6cCbmGPm_1
 fkSNr6WLSaBjQMEoUZNolLFHWygJ_R5wtWB_j8G4T8Yqi3bTT_udKxR8kyGjTlXaezcWxlwitcyB
 Lq_jAtxF6yk5dHxLWLuPH6KPykFaCuHQCe44nF_jtGN9Hl4MMLUev0OrI88OS1VMeJRpZ4Upvax1
 1YIk5Uilf0pKP7DN55YdNtkO3.SfxsOp7YbxSggI3OGHdFUGVVhQE46T4PT0uTes8bmk6p8G4u7R
 sEYmVbIUrp4BNt973OQdAmgmDlqW7JRvl3mfHYoUPd_VZpemKESof7yVmagy.GSyzi15uKxgSFd_
 hfF_X6in86LTpIRZg5ebsGb_K3WLzMTH2rQ9TGYRHRsTBV3L.YnwIJoj4nUoQf2NE9dd4pwg17z1
 YQSI2dX19FM6UfmVrnEktP5RKJ6z.twm5juID1nMMgMB9RWN9kkx_8yhjSVv0syGT7yOsClt8Rdh
 l5R83SRUU4ZP4gVD0WGCjfL5ufa7mvlIZGO9ZjBqOhZidQkYz9mKXYH5XPG9mB5R1HOTBM92BDRW
 ur0XvszDyvDc_57PJwkIq8P.3AWV6vWMRE9q59nNk4OVGnOiNpAoGwxmz_bPsoehvD4mXDbDQZ1B
 a87hG715qOQzcMKHP5c5D2a1lMM6XLaceURv1A.JVqiM3lT4misdXO4m2f22u_ZwQEtmfuJGgweW
 lIuJKocg2VWMbKB3mH1JvldYz8kz0W7yLvn56FfeBpgsAW.iR0jH3TXXKhK0jm62cRF2WdVNxujS
 d4UDgczhmWvxW297eeQJJP1tUDj2wsbqwR7v8FPvTFRKzrjmd1eqYBeYHHgYJ3P4DKSRpwcVhYqI
 YwKsy.rzORzXqqESjd6Ov.c7XMfv_Mt1ftmoR3UL7cvZsEcB0xZwqbHt3LjuR2gJ8nbWGL99lGBh
 bYCxogrXQ38pjpf8Vd38xefkvjSa.ewh9J3X4c0alBiC9ooNQ_OijGGO2sKonepet7CaW3BGkbzu
 2ZoVM_wQ_FHSe02..pR09JddgvI644iqv3Dy_ENpzTZub7Ml1STqS0EbreZhOSLQDUfsFZ22co4i
 yPMRwUgkkF8cbpwq2IGsomIaEbGmuqcwXZ6kRHgD95lSd2Wl53TAN1NFNIMQyVBj4kExF.9xXxvh
 o.xUQ179H0uyQRdKaFX11VfqM3HCQyn8IgGKjtRZZ1wLG82IhpbfK1xrX44.bFXylGSsoDe_DYSu
 rsanqxNCEF__FqyENUY9Xr.6H9_072gBzg2888USDH6_Xc.bm6jb3tCQFe5Rt0UvxpguZHIlar5s
 _zAak88vN2LrAXfkSEmFsBxBSNaeHwCnUw7x2sAeIOwXjMvsKGDFH8YJ9uv1mJdFkiukfWDdrGRA
 Hg_Z1XIEpRoMdk_biviGNbACnzsMhColweFTKn5HdIdU.QkbyJJAZejV.khr7Cg094I_rqhdLQfK
 Y.EwTB97i3dSpCEBbVuk87utT.n9af0eRyPWT9Pw2UKC.I_X5SL43JDIlq6_PcA--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 8ef62c36-f46e-4c20-8f45-7a91bf2da0e0
Message-ID: <3554810f-cf61-4529-89e7-a78814855b95@aol.com>
Date: Tue, 29 Dec 2026 15:50:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/11] x86/boot: Prevent some possible firmware
 misbehaviour
To: Frediano Ziglio <freddy77@gmail.com>
Cc: Jan Beulich <jbeulich@suse.com>, Andrew Cooper
 <andrew.cooper3@citrix.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>,
 xen-devel@lists.xenproject.org
References: <20261204205045.596093-1-freddy77@gmail.com>
 <20261204205045.596093-2-freddy77@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261204205045.596093-2-freddy77@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d62444/1798555845-4CD515FD-ACC26EEC/0/0
X-purgate-type: clean
X-purgate-size: 492
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04.12.2026 21:50, Frediano Ziglio wrote:
> Check the option ROM has a valid header before calling it.
> Reset flags after calling the option ROM.
> 
> These changes were made after talking with AI about 0xc000:3 address.

A little more detail would help, though. Why is the signature at the start
relevant to check, but not the checksum? What, if any, flags are of concern?
If it's only IF and/or DF, why not use CLI and/or CLD, like is done at the
start of the function?

Jan

