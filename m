Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B01606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TOnSA3kT
Received: from list by lists.xenproject.org with outflank-mailman.1546954.1722063 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgRXE-000210-Fd; Wed, 23 Dec 2026 18:58:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546954.1722063; Wed, 23 Dec 2026 18:58:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgRXE-00020t-D1; Wed, 23 Dec 2026 18:58:00 +0000
Received: by outflank-mailman (input) for mailman id 1546954;
 Wed, 23 Dec 2026 18:57:59 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xgRXD-00020n-EZ
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 18:57:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgRXC-00BswZ-GD
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 19:57:58 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b2c19a4-bab6-0a2a0a5309dd-0a2a450ad80c-16
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 19:57:58 +0100
Received: from [209.85.218.50] (helo=mail-ej1-f50.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b2c19b6-f2d2-0a2a450a0019-d155da32ddfa-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 19:57:58 +0100
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c598afac7ebso310806666b.1
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:57:58 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1?
 (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de.
 [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a632746sm348463066b.49.2026.12.23.10.57.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 10:57:57 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Type:In-Reply-To:Autocrypt:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798052278; x=1798657078; darn=lists.xenproject.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EPD1ZLMaosWxE98C/b3I3b9gAGzsqZbQOu5M59T0Hfs=;
        b=TOnSA3kTAixqpKz/LGSKD5KGJTrvDJAHHiEIYZ9NHTWVvN4C+3iN4uPmxKiyw6OUfx
         v1wpYUj+w+U77cQn+O6vEGuXVwkHgltObmmwrwDjVmW2D+ilIMlRqrFOdavsOrYtqwVu
         7IjLFgD6lgXDy9XjBMyHn/HOXhMtPNdZ9iF8kAd17YvcWnqw0a+NuW/TSdLiF4znLanQ
         2jCGHTVOvGAKgh4Gsh2f2I3tP9/sjb/5Y1i3cp/OHrGELccQyxcOjC7e36yIvNyyBzBF
         3rNthfGbBybvhEArPJLSN8SemZ38KfquJdQQV1X4D0UhJzckYJ4pmyiTrORBJECo81u/
         tcTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052278; x=1798657078;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPD1ZLMaosWxE98C/b3I3b9gAGzsqZbQOu5M59T0Hfs=;
        b=J2mD2hxawf395UALiWta3zhHquCChrh+twOvVcb4W7AqUfssq7TgRuFXRoAAxFdjpx
         sq2//QR/U02gcb5iS7vLnuLtRLUBRDbsrsoMFaNrvAnQcBuiMTLKhwXsatdmwXE3ODdA
         EQeepHbP4UXbR2olklLbZ+91SJtfN3YxCEFjS5RYyCOyF1GRc1QEzLrvCFbH2uHSW3rV
         yGCs2PAiFks2eG2yYLPEbFA9LeacJFh+VjvsVLpKC8KI79rWYlS4RRQqhsNL4IlqkQp7
         AdDXOjXDXs6y8Y72CUY7VW8VC9tKrCZT0OkyhHlzv0sWGI0R4Is8Dx7WqBS+FGlvhmcU
         20EQ==
X-Gm-Message-State: AB4q+uExRyXnPMy1KlZFUj8burKkLXmpJnbEfuDk9aJpfzHFlxQeEPdQ
	HI/hc7CYaja9qBaYqLovxosTVpkoKPcxKraUdMTbxsPnG18TcvP5nQ1KizXJdaxzNBc=
X-Gm-Gg: AZFdTZdXabzIyWLv5PEeDX8G88b8v3t3R8tFjCplVi54ZztroXpMiuzOkMPl31yZ4Kx
	5RL0ePsJtS2XUTRzPNbRntSjk8RYsVvyUEOC8s8szpgSrYrmDlNIceBIX6xAettgcQ+72trVCtb
	HOENS6nNMG3Uw+9fFlWFEtWzZvlVN8XpSj0fKedwvT5vylGRZ01fPilP0IjTHLnike1sLO0qCqX
	KlnrjnC9+4+ZjsF62O61K3D0XyxekuABGWUnePYGrkSFspf3aoFK+JdN8eZguaCA9BUvRp6FZqd
	D6uHfy6MG5rPyu7iAe7YlCw2UWih5AfH98ae7nJicFolNp30u7ZCh9sQT3rQLkQen+vPlcfAm8R
	fBK4H6guZROO1WdIdzx8oLL75LzxexETG8uqTI7BcjL/T1b7kTXljZGCWDNk5chAJboq3r9h1FW
	aPDBNhACrW2gQDxibXSUUJAT+X+RnbQFkj7lSQqjuwhZWh1KsuhiTSWsuUgM7wi6h5W6WomJtES
	1nuYSsoweNgTAQQMqDF80UgrNRuB2gEAJ4iXy7Evv1e/Hab6zOr3o1aLJoNogQQGQm7yaBi+RhP
	HPW5sSXLDRtORwMRDvDxlxRvMPYleAwCUNPSRCvzYPNGRpE1DUVbnmwhfwKevOi3tyBhPFQ35oX
	tvQF6FbRL1zE6mZgocBSBlBGjbGYwOOb5cVja40XWMY3TUM4Fnd0hzqW/1fM/mJIfmUtP/DQo
X-Received: by 2002:a17:907:96a7:b0:c59:8e91:1044 with SMTP id a640c23a62f3a-c59ea937379mr461832266b.38.1798052277831;
        Wed, 23 Dec 2026 10:57:57 -0800 (PST)
Message-ID: <73655b31-46ef-4492-aad0-11302e3c30d8@suse.com>
Date: Wed, 23 Dec 2026 19:57:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RESEND] Re: [PATCH net] MAINTAINERS: xen-netback: move Wei Liu
 and Paul Durrant to CREDITS
To: Jan Beulich <jbeulich@aol.com>, chunjie.zhu@citrix.com
Cc: xen-devel@lists.xenproject.org,
 Stefano Stabellini <sstabellini@kernel.org>, Wei Liu <wei.liu@kernel.org>,
 Paul Durrant <paul@xen.org>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261223020640.119272-1-chunjie.zhu@citrix.com>
 <f6a93d88-59f9-4cc1-b188-9a209a1bcc92@aol.com>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <f6a93d88-59f9-4cc1-b188-9a209a1bcc92@aol.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------INKw0N0GgfSCswqGL510iGbo"
X-purgate-ID: tlsNG-4011c0/1798052278-526DECFC-B36B4516/35/110847
X-purgate-type: clean
X-purgate-size: 6507
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------INKw0N0GgfSCswqGL510iGbo
Content-Type: multipart/mixed; boundary="------------ALrQ6fSrkEcIAxw94q5eg5Zf";
 protected-headers="v1"; hp="clear"
Message-ID: <73655b31-46ef-4492-aad0-11302e3c30d8@suse.com>
Date: Wed, 23 Dec 2026 19:57:56 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RESEND] Re: [PATCH net] MAINTAINERS: xen-netback: move Wei Liu
 and Paul Durrant to CREDITS
To: Jan Beulich <jbeulich@aol.com>, chunjie.zhu@citrix.com
Cc: xen-devel@lists.xenproject.org,
 Stefano Stabellini <sstabellini@kernel.org>, Wei Liu <wei.liu@kernel.org>,
 Paul Durrant <paul@xen.org>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261223020640.119272-1-chunjie.zhu@citrix.com>
 <f6a93d88-59f9-4cc1-b188-9a209a1bcc92@aol.com>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <f6a93d88-59f9-4cc1-b188-9a209a1bcc92@aol.com>

--------------ALrQ6fSrkEcIAxw94q5eg5Zf
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMjMuMTIuMjYgMTc6NTcsIEphbiBCZXVsaWNoIHdyb3RlOg0KPiAocmVzZW5kaW5nLCBh
cyB0aGUgb3JpZ2luYWwgd2Fzbid0IGRlbGl2ZXJlZCB0bywgaW4gcGFydGljdWxhciwgeGVu
LWRldmVsQCkNCj4gDQo+IE9uIDIzLjEyLjIwMjYgMDM6MDYsIGNodW5qaWUuemh1QGNpdHJp
eC5jb20gd3JvdGU6DQo+PiBGcm9tOiBDaHVuamllIFpodSA8Y2h1bmppZS56aHVAY2l0cml4
LmNvbT4NCj4+DQo+PiBXZWkgTGl1IGFuZCBQYXVsIER1cnJhbnQgYXJlIGxpc3RlZCBhcyBt
YWludGFpbmVycyBvZiB0aGUgWGVuIG5ldHdvcmsNCj4+IGJhY2tlbmQgZHJpdmVyLCBidXQg
bmVpdGhlciBvZiB0aGVtIGlzIGFjdGl2ZSBvbiBpdCBhbnkgbW9yZToNCj4+DQo+PiAtIFdl
aSBMaXUgY29uZmlybWVkIGJ5IHByaXZhdGUgZW1haWwgdGhhdCBoZSBubyBsb25nZXIgd29y
a3Mgb24NCj4+ICAgIHhlbi1uZXRiYWNrIGFuZCBhZ3JlZWQgdG8gYmUgcmVtb3ZlZC4NCj4+
DQo+PiAtIFBhdWwgRHVycmFudCBzdGF0ZWQgaW4gaGlzIFFFTVUgTUFJTlRBSU5FUlMgcGF0
Y2ggdGhhdCBoZSBpcyBubw0KPj4gICAgbG9uZ2VyIGFjdGl2ZWx5IGludm9sdmVkIGluIHRo
ZSBYZW4gUHJvamVjdDoNCj4+ICAgIGh0dHBzOi8vcGF0Y2hldy5vcmcvUUVNVS8yMDI2MDIy
NDExMjIxNS44MzM1NS0xLXBhdWxAeGVuLm9yZy8NCj4+DQo+PiBSZW1vdmUgYm90aCBmcm9t
IHRoZSBYRU4gTkVUV09SSyBCQUNLRU5EIERSSVZFUiBlbnRyeSBhbmQgYWRkIHRoZW0gdG8N
Cj4+IENSRURJVFMgZm9yIHRoZWlyIHdvcmsgb24gdGhlIGRyaXZlci4gV2l0aCBubyBtYWlu
dGFpbmVyIGxlZnQsIG1hcmsgdGhlDQo+PiBlbnRyeSBhcyBPcnBoYW4uIFBhdGNoZXMgd2ls
bCBzdGlsbCByZWFjaCB4ZW4tZGV2ZWwgYW5kIG5ldGRldiB0aHJvdWdoDQo+PiB0aGUgTDog
bGluZXMuDQo+Pg0KPj4gVGhhbmsgeW91IGJvdGggZm9yIG1haW50YWluaW5nIHhlbi1uZXRi
YWNrIGZvciBzbyBtYW55IHllYXJzLg0KPj4NCj4+IExpbms6IGh0dHBzOi8vbG9yZS5rZXJu
ZWwub3JnL3FlbXUtZGV2ZWwvMjAyNjAyMjQxMTIyMTUuODMzNTUtMS1wYXVsQHhlbi5vcmcv
DQo+PiBTaWduZWQtb2ZmLWJ5OiBDaHVuamllIFpodSA8Y2h1bmppZS56aHVAY2l0cml4LmNv
bT4NCj4gDQo+IEFzIG11Y2ggYXMgYWxsIG9mIHRoaXMgbWF5IGJlIHdhcnJhbnRlZCwgLi4u
DQo+IA0KPj4gLS0tIGEvTUFJTlRBSU5FUlMNCj4+ICsrKyBiL01BSU5UQUlORVJTDQo+PiBA
QCAtMzA2MzYsMTEgKzMwNjM2LDkgQEAgRjoJYXJjaC94ODYvcGxhdGZvcm0vcHZoLw0KPj4g
ICBGOglhcmNoL3g4Ni94ZW4vDQo+PiAgIA0KPj4gICBYRU4gTkVUV09SSyBCQUNLRU5EIERS
SVZFUg0KPj4gLU06CVdlaSBMaXUgPHdlaS5saXVAa2VybmVsLm9yZz4NCj4+IC1NOglQYXVs
IER1cnJhbnQgPHBhdWxAeGVuLm9yZz4NCj4+ICAgTDoJeGVuLWRldmVsQGxpc3RzLnhlbnBy
b2plY3Qub3JnIChtb2RlcmF0ZWQgZm9yIG5vbi1zdWJzY3JpYmVycykNCj4+ICAgTDoJbmV0
ZGV2QHZnZXIua2VybmVsLm9yZw0KPj4gLVM6CVN1cHBvcnRlZA0KPj4gK1M6CU9ycGhhbg0K
Pj4gICBGOglkcml2ZXJzL25ldC94ZW4tbmV0YmFjay8qDQo+PiAgIA0KPj4gICBYRU4gUENJ
IFNVQlNZU1RFTQ0KPiANCj4gLi4uIG1hcmtpbmcgdGhlIGRyaXZlciBvcnBoYW4gaXMgaW1v
IGEgbm8tZ28uIEl0J3MgYSBjcnVjaWFsIGNvbXBvbmVudCBmb3IgWGVuLg0KPiBBIG5ldyBt
YWludGFpbmVyIG5lZWRzIHRvIGJlIGZvdW5kIGlmIHRoZSB0d28gcHJlc2VudCBvbmVzIGNh
bid0IGZpbGwgdGhhdCByb2xlDQo+IGFueW1vcmUuDQpJIGFncmVlLg0KDQpBcyBJIGhhdmUg
cmV2aWV3ZWQgcXVpdGUgc29tZSBwYXRjaGVzIGZvciB4ZW4tbmV0YmFjayBhbmQgZG9uZSBz
ZXZlcmFsDQpmaXhlcywgSSdkIGJlIGZpbmUgdG8gYWN0IGFzIGEgbWFpbnRhaW5lci4NCg0K
DQpKdWVyZ2VuDQo=

--------------ALrQ6fSrkEcIAxw94q5eg5Zf--

--------------INKw0N0GgfSCswqGL510iGbo
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmssGbQFAwAAAAAACgkQsN6d1ii/Ey+N
1AgAg/0iJIhUFMBJSBkylgJUBQB4o3iBx6OkWWvAszwE13IOayl2Qxmdp1QEPI2f53kB8uBNIy/7
N7Xt46/uwPuYERoawSPFfdPU7cX99f9XP8f3E4EwzMsGIruf2rFPFrP/NzQfHHNWeDU4eJeEslpd
zX5YVS7c6E3igcdhQR7Su/Pgv+wPGUSCUfTltg5FWunVnbWrFuI+Z+GAuKwAHgSqjY/TGaN0i4Ww
2Uleu6SKvMNU2sYuo9FMa3DXgBKNojJAhnjFQrb3wE1rJUvNtIdiVN+ndyPK59bmZU0hFvN27ag3
Dm+MOwwHZ7MX6kByP/VSuXQ/Uff4FrHMmTL/km1NBQ==
=cMn3
-----END PGP SIGNATURE-----

--------------INKw0N0GgfSCswqGL510iGbo--

