Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95AC606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CMe5PJzu
Received: from list by lists.xenproject.org with outflank-mailman.1508738.1701605 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQ1z-0003hk-SF; Tue, 01 Dec 2026 15:44:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508738.1701605; Tue, 01 Dec 2026 15:44:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQ1z-0003hd-OE; Tue, 01 Dec 2026 15:44:35 +0000
Received: by outflank-mailman (input) for mailman id 1508738;
 Tue, 01 Dec 2026 15:44:34 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xYQ1x-0003hX-WE
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 15:44:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYQ1x-00D8vG-CT
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:44:33 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b0eeb5c-8faa-0a2a0a5109dd-0a2a4504d0da-20
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:44:33 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b0eeb61-b57f-0a2a45040019-d1558035c132-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:44:33 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bb606491faso62087565e9.3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 07:44:33 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1?
 (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de.
 [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf61e8sm74281214f8f.11.2026.12.01.07.44.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 07:44:32 -0800 (PST)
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
        d=suse.com; s=google; t=1796139873; x=1796744673; darn=lists.xenproject.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tLLRFQc8vJeUtW8vzHTk6P8ul2k0puKCNut3hH7DnYQ=;
        b=CMe5PJzujiD2HPqDgSFyVtTJRA2UVybmOHr2v8zLZTDcS3gkoDNuBHSsUlB1YjDM8e
         tyeQ+Z72rPx1i2y3I0R5CDbIRtwiZlg7SgMBSt/MonlDJIcF/vZbIMrVAr9GE8DkH354
         XPMFVlDsVZz6FNTUmioBqliX0kp8YU0pUiH1dXPDaUs7d2SzyQLKh5aXb1A/Z/jlgPfC
         QKtwUVlSCp766Tyq4qVaGyar/yJEiftqk5ugVjO8iyQBbelOH2L0NHBh0ABzLAJCGMye
         CSUtXk7LFxQI+9oXBq8pvvrjzM9uSjBIT95LBmlGzzzvz71stWqVhPGAocZA1CTjIXw9
         3KJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139873; x=1796744673;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tLLRFQc8vJeUtW8vzHTk6P8ul2k0puKCNut3hH7DnYQ=;
        b=QG3CNNWmX1RTvzpnff4IHSrQuT5bjdTTQeIF1QJDNwwb2o42N9kaD5qqagkEdlIOrv
         2TxBeJP1Llwk2NqixVuKvfnKGOq1f8PERcnWhmLSeg4Q9tCYr9ebpsC1QsEnYtJ/kj/k
         YD4xiGLoQLE6b4vUv8c6NsCHSQW3zWMeaBwF4one3508GwKjQ+33jcQTXWkFWs+A/5Vn
         ptdmenszlwTv6gKtdGdavAtLImpO7mzyt2p44ny7P/qjqgovlrYQAt+4LSmOgnQJMx8O
         unyHx8Prmh7+UoF60bsTw698ZGsS2zW3lQ/6NIcyiqf5S5IZwsyPm40sdu9SQpQ801hP
         vGpQ==
X-Forwarded-Encrypted: i=1; AL+hErHsCR4W5r3poO3ar3H9UoqzH0r5SVFCVlGxLNGQjXr7OSOe/2NgCmcaODMMnEo69VPy7xSa9OqJIDQ=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+31tyj9oBSwtfqMNzIoKRLxzfNiHwllVHning/zFIdXl1uwSEV
	tmdjab79m3xdo6yKI9AbBaAfQ5x4s59iehhY+cWXPdoN43IkgeX6CuvwYerDBAkJvIc=
X-Gm-Gg: AZFdTZetkLrhSeb1UWRxoB7p88iaAdpJVPXCiWXQDJzV2eBg0zxSiY/kyx00pdobZSj
	y4A82e1WmCEGkJxjHhaYD/IFi8+4trAcrR4iTy9KhIw0rh9+JF+X/HcQ1MZ4y4yP2HuVLqi4Nqx
	Ly7sSWDwxsR1QLIXfu6lIwL61eVug/uXqI6OneSkP6QvZ1s7B12No8RfqOU54sjtsB5EOhT7rfn
	vgZzxD++iC8Zh9GMstGEr0onogQaewWG8TUKYPcPGd9gm+ko6syVWuv/GcqJ+wRs2mCU1Vm88A/
	ipdyRdCVKE51ZY5K5HuBWlK+/d9pGtL+wZ2RsUoYig/goSyZD+6gcap2FgEUWWnATCcRgNC1kfY
	HUDDrR6/Mv7xCArL8qKPC68snVqsealr60EtnqVQmlf25zjRncEVBbCZsvjC4WGiuh8y9tLw+ZW
	X66M25bd010+Wfd+6Fk9EF1B0iN4hlC1pwlk4/jDwrz4QUrwXL5Gl9SppyqHDFCm45QHj/h36ti
	DLgJQOa5iDG/+EvwCW1jh5hsGWVM5xCKDdDnJuu11DnO7nwNpLQe/F/RFiduN2rIs3WERYNxkwA
	YSxJebI9A/KB0UWkIwkeBt7lkT4/XIEauUJ/A4dRHaLkIMB/OEh7CDzhkJcPTrvf5a+1AZvdyds
	AtOlOUFcfnzC5/15aRwKW3KC8+tlgZO7q9D2g2XCvQEn5pfvBeD+QPzdIT0d0K9CYqJzkQYI=
X-Received: by 2002:a05:600c:5395:b0:4a3:5a98:c279 with SMTP id 5b1f17b1804b1-4bb8880e599mr740311175e9.8.1796139872702;
        Tue, 01 Dec 2026 07:44:32 -0800 (PST)
Message-ID: <635b2cb6-f074-4d6f-8487-d4fca611a8bc@suse.com>
Date: Tue, 1 Dec 2026 16:44:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] xen/domain: fix domain_pause() and domain_unpause()
To: Jan Beulich <jbeulich@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261201084146.3180387-1-jgross@suse.com>
 <20261201084146.3180387-3-jgross@suse.com>
 <e069f32c-cf81-4733-b026-325ceb21f77f@suse.com>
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
In-Reply-To: <e069f32c-cf81-4733-b026-325ceb21f77f@suse.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------9o4CB7fTi0Ex2c45WsyHRM9f"
X-purgate-ID: tlsNG-ebf023/1796139873-C1AD0B50-9AD0D512/35/110847
X-purgate-type: clean
X-purgate-size: 5842
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------9o4CB7fTi0Ex2c45WsyHRM9f
Content-Type: multipart/mixed; boundary="------------nwENyww0E57LzXvSND2Mim64";
 protected-headers="v1"; hp="clear"
Message-ID: <635b2cb6-f074-4d6f-8487-d4fca611a8bc@suse.com>
Date: Tue, 1 Dec 2026 16:44:31 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] xen/domain: fix domain_pause() and domain_unpause()
To: Jan Beulich <jbeulich@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261201084146.3180387-1-jgross@suse.com>
 <20261201084146.3180387-3-jgross@suse.com>
 <e069f32c-cf81-4733-b026-325ceb21f77f@suse.com>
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
In-Reply-To: <e069f32c-cf81-4733-b026-325ceb21f77f@suse.com>

--------------nwENyww0E57LzXvSND2Mim64
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDEuMTIuMjYgMTY6MzAsIEphbiBCZXVsaWNoIHdyb3RlOg0KPiBPbiAwMS4xMi4yMDI2
IDA5OjQxLCBKdWVyZ2VuIEdyb3NzIHdyb3RlOg0KPj4gLS0tIGEveGVuL2NvbW1vbi9kb21h
aW4uYw0KPj4gKysrIGIveGVuL2NvbW1vbi9kb21haW4uYw0KPj4gQEAgLTE2MjQsMTcgKzE2
MjQsMTkgQEAgaW50IHZjcHVfdW5wYXVzZV9ieV9zeXN0ZW1jb250cm9sbGVyKHN0cnVjdCB2
Y3B1ICp2KQ0KPj4gICBzdGF0aWMgdm9pZCBfZG9tYWluX3BhdXNlKHN0cnVjdCBkb21haW4g
KmQsIGJvb2wgc3luYykNCj4+ICAgew0KPj4gICAgICAgc3RydWN0IHZjcHUgKnY7DQo+PiAr
ICAgIGludCBwYXVzaW5nID0gYXRvbWljX2luY19hbmRfdGVzdCgmZC0+cGF1c2VfY291bnQp
Ow0KPiANCj4gV2hpbGUgYXRvbWljX2luY19hbmRfdGVzdCgpJ3MgcmV0dXJuIHR5cGUgaXMg
aW5kZWVkICJpbnQiLCBpdCByZXR1cm5zIGENCj4gYm9vbGVhbi4gVG8gYXZvaWQgdGhlIGlt
cHJlc3Npb24gdGhhdCBhIGNvdW50IGlzIHN0b3JlZCBpbiAicGF1c2luZyIsIEkNCj4gd291
bGQgcHJlZmVyIGlmIHdlIGNvdWxkIHVzZSBib29sIGhlcmUgcmlnaHQgYXdheS4gQnV0IHNl
ZSBhbHNvIGJlbG93Lg0KDQpJJ20gZmluZSB3aXRoIHVzaW5nIGJvb2wuDQoNCj4gDQo+PiAt
ICAgIGF0b21pY19pbmMoJmQtPnBhdXNlX2NvdW50KTsNCj4+IC0NCj4+IC0gICAgZm9yX2Vh
Y2hfdmNwdSAoIGQsIHYgKQ0KPj4gLSAgICAgICAgdmNwdV9zbGVlcF9ub3N5bmModik7DQo+
PiArICAgIGlmICggcGF1c2luZyApDQo+PiArICAgICAgICBmb3JfZWFjaF92Y3B1ICggZCwg
diApDQo+PiArICAgICAgICAgICAgdmNwdV9zbGVlcF9ub3N5bmModik7DQo+PiAgIA0KPj4g
KyAgICAvKiBXYWl0IG1pZ2h0IGJlIG5lZWRlZCBldmVuIGlmIGFscmVhZHkgcGF1c2VkLCBj
b3VsZCBoYXZlIGJlZW4gbm9zeW5jLiAqLw0KPj4gICAgICAgaWYgKCBzeW5jICkNCj4+ICAg
ICAgICAgICBmb3JfZWFjaF92Y3B1ICggZCwgdiApDQo+PiAgICAgICAgICAgICAgIHZjcHVf
d2FpdF9zbGVlcCh2KTsNCj4+ICAgDQo+PiAtICAgIGFyY2hfZG9tYWluX3BhdXNlKGQpOw0K
Pj4gKyAgICBpZiAoIHBhdXNpbmcgKQ0KPj4gKyAgICAgICAgYXJjaF9kb21haW5fcGF1c2Uo
ZCk7DQo+IA0KPiBJIGRvbid0IHRoaW5rIHRoaXMgaXMgY29ycmVjdDogVHdvIHJhY2luZyAi
bm9zeW5jIiBjYWxscyBjb3VsZCBoYXZlIHRoZQ0KPiAid3JvbmciIG9uZSBza2lwIHRoaXMg
Y2FsbC4gKElPVyB0aGUgb25lIHdpdGggInBhdXNpbmciIHNldCB0byBmYWxzZQ0KPiB3b3Vs
ZCBuZWVkIHRvIHdhaXQgZm9yIHRoZSBvdGhlciBvbmUgdG8gaGF2ZSBoYWQgYXJjaF9kb21h
aW5fcGF1c2UoKQ0KPiByZXR1cm5pbmcuKQ0KDQpIbW0sIHJpZ2h0Lg0KDQpXb3VsZCB5b3Ug
cHJlZmVyIHRvIGRvIHRoZSBjYWxsIG9mIGFyY2hfZG9tYWluX3BhdXNlKCkgdW5jb25kaXRp
b25hbGx5LA0Kb3Igc2hvdWxkIHRoZSBjb25kaXRpb24gYmU6DQoNCisgICAgaWYgKCBwYXVz
aW5nIHx8ICFzeW5jICkNCg0KDQpKdWVyZ2VuDQo=

--------------nwENyww0E57LzXvSND2Mim64--

--------------9o4CB7fTi0Ex2c45WsyHRM9f
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsO618FAwAAAAAACgkQsN6d1ii/Ey+f
jQf/XnrCo1QGNiFgNeIyjWYrA5btGr0aaikokJNnfAMNImr3MI8a0/midp6fynTFFJ1T1b7IYC2r
CpqI/JaB2A4BMjj7+PTHH+0Tk4pVI2laNTy2jEGUyOY14ZMXwcsWjZ6N0FvMPSrTbMz7IPwt/v+9
LqUpn5x+BiA3MAiQmgZUDExXUfH0QrjN6AGceQOWoqYn05TG0LZK3IG1JwAkTn6SOj81PcrOTNhP
ZnR7oq2QNN8USAaA1frfZCaQyfZL5y4Jwpt3UAyT4XTxmDPBPV99IYHEZenPAM4uzJoYFH0gE8fW
In+M5FX7ZG3wHHFFVGwzjCFcLhT6zucnTK7+U9UgMg==
=qCEi
-----END PGP SIGNATURE-----

--------------9o4CB7fTi0Ex2c45WsyHRM9f--

