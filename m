Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8FC606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MYGT2s6Y
Received: from list by lists.xenproject.org with outflank-mailman.1518389.1707168 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xauvv-0004Xf-Nf; Tue, 08 Dec 2026 13:08:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518389.1707168; Tue, 08 Dec 2026 13:08:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xauvv-0004XX-Ke; Tue, 08 Dec 2026 13:08:39 +0000
Received: by outflank-mailman (input) for mailman id 1518389;
 Tue, 08 Dec 2026 13:08:37 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xauvt-0004L6-Od
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 13:08:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xauvs-00Gh5k-Uf
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 14:08:36 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b18014b-8faa-0a2a0a5109dd-0a2a4505c30c-20
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 14:08:36 +0100
Received: from [209.85.208.43] (helo=mail-ed1-f43.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b180154-4cb1-0a2a45050019-d155d02badbd-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 14:08:36 +0100
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fd5so6019159a12.1
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 05:08:36 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1?
 (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de.
 [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c559029615esm8587166b.71.2026.12.08.05.08.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 05:08:36 -0800 (PST)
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
        d=suse.com; s=google; t=1796735316; x=1797340116; darn=lists.xenproject.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WHoooxbCWUYUiNOY8f4A357j9yZpAdgjVkpJn7aOjsc=;
        b=MYGT2s6YMkP6AhQa7LFMjdyrM5t6NlLWFfUYeYi5xxNuUmLmSOjZbW16T7S2CFZTMZ
         002vqbgafsGB1URa3vYc3YlCuuBhwBS3ht1XCOx4Q7zsyuQttGhxrR8MfObI7mLSSF19
         wiYjluMmCYaaw9zce1FbYchPr5c4k/0FNoqHP/gt2MNG60e/UNGowRZJ/GyvGDpBBmPF
         jTmrM/wTrDG6bsMmkWJpoB17yB3o5P+XBOuhS50gFh92aZOExkTEw4fnQWCY0MwBaXhu
         GR+qSoO1oquwnNYt2QMmQlEAY5PfCCyzq5SQtldVQWlgNZt+Dc8KSMtTHrqswHW9doo5
         DR/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735316; x=1797340116;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WHoooxbCWUYUiNOY8f4A357j9yZpAdgjVkpJn7aOjsc=;
        b=2v9H93hP3VLtP6rc/NF0g3fu3esWvBfEueiLWSXUBIwYaLxSZnETbrLOjAdmgVXN34
         Jo+OziY6TbRo5P6G7HvZJpSM4hxmnPdWK71yyacijNfMKBHwApuvKJBCjQdEWT+Ovu8I
         0OBa9ijjkspA7SeBiCOyGcsMoEBvhbGTh2znYlxAa/JnxOsNwXXap2T/HG+DGrtUPxP+
         /Kep8QuybbyVPDinh+a9JOyp4PNGStOjbuWhqhPMMVuLU7D7tgHWHEeFJ9lKygHGeOhS
         dqGVtVeP+2zvcQ3vKv2pM4+BSwsew6pxhm3q5B0NOC0bltCZt40MlFvUdzP9ujNfyDCg
         PGbQ==
X-Gm-Message-State: APuU4Z//NsAOSBpJ8xtCOVgbTXBwJAMfcFrbke9gBNRI1Jaiii0kHzl9
	Gz77F6XBepKN/rmztVgQHie+xI3Aiiivhr20sKktlv1JBC9VfpGc0yAbmz0q07A8WB8=
X-Gm-Gg: AZFdTZcNG54Xy8mfQmKFksDYvOXenD5uiKk9fXykysGbgfcD1KQqSsHTYwVC6BqLur6
	5q0czwgCvlen71X9BvJn032m+BhjAvQot5yY3vtkRuHGt1xPrIjJRDFsa7dABQr64qhsgHhvDmc
	aWjqtLXdsyRZVQDdixBrfGPM7tdwxxEK1gU13urxnoiE6QSHGJKm49EbtcQydueWonduXPsTPys
	1exP0/5osjlyjbjtnIY6eKHK8zhWx/5qMyYQNIXWCpnoANlbDK1Z/Vn51SM+pBCcy2/nrhMbHv0
	slXJqc3HbgjzWjFZ0uUIoKP5tuIpataJ4i2xG2EtNdR202rcnTPXAuOEo+KE0YwTYtq4xmWE3bI
	4AnXPxbNXMMiW8J6brjaGys8ff1qeS1VFYIjij93pkQ61ts+MMLHgat0N3NrmtZu0ijIeMifJVK
	OsIfsNmmNTpaBSWBbXQ7/u3GWyTc54mgi/7t7uO3GO0NDUogYHCrtc5vD/6rFV6XgXOCAg0QVHW
	oihi0BNRnmXNaESrzARUjJr7CZmR2+2mb3wCvmQhpXYl0WLRmeN0RcvCjkYF70B37uXFAqIb4rn
	ENLB61Ad5ZdLBGwfun9Rg9eiiKcLdSdnEf9p+Dm5MoT8kFx6l0wTWVy/C6euND31sTo21QdOSiB
	R8dz2v4wzmXwa0b7JpxZKScuTLR/1efurOKqWjmaDzyV5RcV7pw==
X-Received: by 2002:a17:906:794f:b0:c51:de44:dcdf with SMTP id a640c23a62f3a-c526269dbbcmr878382366b.43.1796735316349;
        Tue, 08 Dec 2026 05:08:36 -0800 (PST)
Message-ID: <34da4815-0817-41b5-853b-b826193a8c21@suse.com>
Date: Tue, 8 Dec 2026 14:08:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/xenbus: make XEN_BUS_ID_SIZE large enough for 5-digit
 domids
To: Lunfan.Zhang@citrix.com, Stefano Stabellini <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: xen-devel@lists.xenproject.org, stable@vger.kernel.org
References: <20261208-xenbus-bus-id-size-v1-1-3569ee6e0f02@citrix.com>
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
In-Reply-To: <20261208-xenbus-bus-id-size-v1-1-3569ee6e0f02@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------BgGBVgCqiX2d7xEU1cdGjeqL"
X-purgate-ID: tlsNG-c201ff/1796735316-F4AA72A1-26008648/35/110847
X-purgate-type: clean
X-purgate-size: 5251
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------BgGBVgCqiX2d7xEU1cdGjeqL
Content-Type: multipart/mixed; boundary="------------5GgJ6hAM7jEWx5KnaicA2Mr0";
 protected-headers="v1"; hp="clear"
Message-ID: <34da4815-0817-41b5-853b-b826193a8c21@suse.com>
Date: Tue, 8 Dec 2026 14:08:35 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/xenbus: make XEN_BUS_ID_SIZE large enough for 5-digit
 domids
To: Lunfan.Zhang@citrix.com, Stefano Stabellini <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: xen-devel@lists.xenproject.org, stable@vger.kernel.org
References: <20261208-xenbus-bus-id-size-v1-1-3569ee6e0f02@citrix.com>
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
In-Reply-To: <20261208-xenbus-bus-id-size-v1-1-3569ee6e0f02@citrix.com>

--------------5GgJ6hAM7jEWx5KnaicA2Mr0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDguMTIuMjYgMDg6NTgsIEx1bmZhbiBaaGFuZyB2aWEgQjQgUmVsYXkgd3JvdGU6DQo+
IEZyb206IEx1bmZhbiBaaGFuZyA8THVuZmFuLlpoYW5nQGNpdHJpeC5jb20+DQo+IA0KPiBB
IGJhY2tlbmQgZGV2aWNlIGlzIG5hbWVkIDx0eXBlPi08ZnJvbnRlbmQgZG9taWQ+LTxkZXZp
ZD4sIGFuZA0KPiBiYWNrZW5kX2J1c19pZCgpIHJldHVybnMgLUVOT1NQQyB3aGVuIHRoZSBu
YW1lIGRvZXMgbm90IGZpdCBpbg0KPiBYRU5fQlVTX0lEX1NJWkUgKDIwIGJ5dGVzIGluY2x1
ZGluZyB0aGUgTlVMKS4gVGhlIGRldmljZSBpcyB0aGVuIG5vdA0KPiBjcmVhdGVkLCB3aXRo
b3V0IGFueSBtZXNzYWdlLCBzbyBubyB1ZXZlbnQgaXMgc2VudCwgdGhlIGhvdHBsdWcgc2Ny
aXB0cw0KPiBuZXZlciBydW4gYW5kIHRoZSB0b29sc3RhY2sgdGltZXMgb3V0IHdhaXRpbmcg
Zm9yIHRoZSBkZXZpY2UuDQo+IA0KPiBFeHRlbmRlZCBibG9jayBkZXZpY2UgbnVtYmVycyAo
eHZkcSBhbmQgYWJvdmUsIGUuZy4gMjY4NDM5NTUyKSB0YWtlDQo+IDkgZGlnaXRzLCBhbmQg
ZG9taWRzIGdvIHVwIHRvIDMyNzUxLiBXaXRoIGEgNC1jaGFyYWN0ZXIgYmFja2VuZCB0eXBl
DQo+IHN1Y2ggYXMgInZiZDMiLCB1c2VkIGJ5IHRvb2xzdGFja3MgdGhhdCBydW4gYmxrdGFw
MyBpbiB1c2VyIHNwYWNlLCB0aGUNCj4gbmFtZSAidmJkMy0xMDAwMC0yNjg0Mzk1NTIiIG5l
ZWRzIDIxIGJ5dGVzLiBTbyBvbmNlIHRoZSBkb21pZCByZWFjaGVzDQo+IDEwMDAwLCBldmVy
eSBkaXNrIGZyb20gdGhlIDE3dGggb24gZmFpbHMgdG8gYXR0YWNoLiBEb21pZHMgYXJlIGhh
bmRlZA0KPiBvdXQgaW5jcmVtZW50YWxseSwgc28gYSBsb25nLXJ1bm5pbmcgaG9zdCBnZXRz
IHRoZXJlLg0KPiANCj4gUmFpc2UgdGhlIHNpemUgdG8gMzIsIHdoaWNoIGZpdHMgYSB0eXBl
IG9mIHVwIHRvIDE0IGNoYXJhY3RlcnMgd2l0aCBhbnkNCj4gZG9taWQgYW5kIGEgMTAtZGln
aXQgZGV2aWQuIFRoZSBtYWNybyBpcyBwcml2YXRlIHRvIHhlbmJ1cyBhbmQgb25seQ0KPiBz
aXplcyBvbi1zdGFjayBidWZmZXJzLg0KPiANCj4gRml4ZXM6IGRmNjYwMjUxZWI1MyAoInhl
bjogYWRkIGJhY2tlbmQgZHJpdmVyIHN1cHBvcnQiKQ0KPiBDYzogc3RhYmxlQHZnZXIua2Vy
bmVsLm9yZw0KPiBTaWduZWQtb2ZmLWJ5OiBMdW5mYW4gWmhhbmcgPEx1bmZhbi5aaGFuZ0Bj
aXRyaXguY29tPg0KUmV2aWV3ZWQtYnk6IEp1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNv
bT4NCg0KDQpKdWVyZ2VuDQo=

--------------5GgJ6hAM7jEWx5KnaicA2Mr0--

--------------BgGBVgCqiX2d7xEU1cdGjeqL
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsYAVMFAwAAAAAACgkQsN6d1ii/Ey/L
EwgAn5eCxjgsUJ3X6fctbQ5v3Dj+8SQS6+7EgEeqAW2156tieoOtlpPNJfJ8M3rxjFWHPpf5Q3+K
pjgKBEoAva+wK9Rb6wTil1MHZnB35pHHeHH+B2vgle93eiqAkBwqUNYImG7y1Iy7Scu8l05gPHwI
0Jk+1tqeXG6XReS4rBajrLljzvZD67zIlSN9LtpfZfQaXkw2eCkCAZ3KY3CS1KbvgyUWayLTjZw5
84Yj3UPu7j9TN7P1Js5I5zZL5nD6XMBOJKrDLpF2VJxxwL4jkczhUh0wU93At5yqnlAw7b4aJgUi
l31a2033LV7JA6UEiY7F0qQfxBbzpet0iShnNvbSGQ==
=0woj
-----END PGP SIGNATURE-----

--------------BgGBVgCqiX2d7xEU1cdGjeqL--

