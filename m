Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF75606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 07:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dkw83sww
Received: from list by lists.xenproject.org with outflank-mailman.1547613.1722243 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgdgn-0001C7-PL; Thu, 24 Dec 2026 07:56:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547613.1722243; Thu, 24 Dec 2026 07:56:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgdgn-0001C0-Ma; Thu, 24 Dec 2026 07:56:41 +0000
Received: by outflank-mailman (input) for mailman id 1547613;
 Thu, 24 Dec 2026 07:56:40 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xgdgm-0001Bt-21
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 07:56:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgdgk-00DShG-UJ
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 08:56:38 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b2cd021-e002-0a2a0a5209dd-0a2a4509c9a6-24
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:56:38 +0100
Received: from [209.85.208.51] (helo=mail-ed1-f51.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b2cd036-be1a-0a2a45090019-d155d033c5d6-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:56:38 +0100
Received: by mail-ed1-f51.google.com with SMTP id
 4fb4d7f45d1cf-6ceed5105cbso3311637a12.1
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 23:56:38 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1?
 (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de.
 [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca777sm412448566b.17.2026.12.23.23.56.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 23:56:37 -0800 (PST)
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
        d=suse.com; s=google; t=1798098998; x=1798703798; darn=lists.xenproject.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MM19197ah+bvOzZjO2D1YShtjRFtafLfp+6RB1STnmU=;
        b=dkw83swwP22zFb7qtf38CB3QE7iBrFH9vUY3EbqiT1S/7qVaKVJ2emFuhCz9+CNwtD
         Q9JU73RwEaq847vIi5spYQEv2jpaaQJ/nda6FEkx/eTkqOGLXR3Xd4VlO4al/WVuwo+q
         odUsptL5dJXkeHn8ODK6qizjjuMYbeo8nA7Nsy5VDViiYItkQzDn2GKCsoOQ0l+Q02/K
         IzI3qxKWJLczuKG2YqQyHb6XGYmdIMGhRlUcEPfQ/GY541m4m42+wI8e5fHoLIA4qH1k
         XB7/Ck7NJj3UMiE0THP1u+7ApcZBjGAPMAF51efqKPFiSsofkytF2xOw5Alxvt+4+4iY
         UTXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098998; x=1798703798;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MM19197ah+bvOzZjO2D1YShtjRFtafLfp+6RB1STnmU=;
        b=b6BWUk3pCLb4DDEDV3BwhZUl4ikyAAD52hSLoG/+/c0S4JuAEcgtGS955A7tl0h3+D
         UchsbsD+EBxaTyM1PSmcVf89rjgxTOcErMloclyEWfMNAm/etqy5X5rstYIiNaY+Fbti
         vcpvojh2MDvD3kCZ9slRnXXpcNHnr2D1rdzc71U1Gpa1Bc7aXWN1rP2OP3Plz0EcdogH
         h2E4jQrJp/iSUZvaNV/Yejo6hMxTsJwgNu5IdQfQLQzDxK1FTBCVd9gFVe9Lqy/lmPpM
         q0xG+azkUhFFysZjM4i0BGA3nR9SFVp5q6qjSinFVtICkr0JJZUMaBY2kj+mfwYo6ZpD
         4Zqw==
X-Gm-Message-State: AB4q+uGRQchJU1yb/XqEVwTD2dUcjVD4V75l0+rtzztBgyLgSOHNH0+s
	nXaiQ/BowQ3rpzP7ztdjQSLcUqw8iBcZEMHb1GRBwLcJvsTBBu9WKFMErj9S6CylchU=
X-Gm-Gg: AZFdTZdfjVz9I0rm+fbdaT/DBowlrSpiIURxJz/XWqw3oSJ79xV/xZLHqyDUCKXGi63
	43SEPwiX9Esqc5xelE4GIQX43nijooFIusVslkubSO/VJhTlXtyi83a1rq3OGLVbf8HWIn1a0SK
	YP3jo7U/XNmWPlcgqtNXkCNVu633r+X8WDSSSYb65kYY26LqfF1BVQI0143lJiuQS0SzkAqL9bk
	cm6V2//zxPZCkRiVy2lputoFH7deflO0nAbpXp/gkjat88jSvD0mIeYNaNTFYwkmwh6sZ0Vu7T+
	zwPETBOaDJOH7+mzrIon4g6oZYcnDmQn+3gVT3cKHVdHx231GguMVIaPlgJWciXKl0B5NzdRK3a
	Ha2yZ+DM+qdqTume6k1LUzxMBtaAFOZYOwJkcBpvxo187YbnA5fHmQ9XrvuRnpPpbIno+LReBzl
	A5ugy2+VDupksLyUsi2lSwiQyBpjqupSzUHXW6czrzqcHaS6qbmkBms9N0+MHyjk9+z3rYm6n95
	msk/JHZhPSDwtkrkN5LbA6mvPVNf78m9eWyAnuIaVNcxC/nw0Qddn+IwEaHl4m3fkE15rPjsaA/
	h3DU+lkzggGg8QiXCcho1cFcoDJ1Gpmy4NiMwS22NloHmEOWByJLppdB/NoDcBFMswYuMVc6JNF
	4RGMmL4eYnNYSdm9/FsiP6FpnatdK0TsxDph3J5iDGbjI3BxJYKP2PppkSra1lQ4zPZeRjR+/
X-Received: by 2002:a17:907:cf87:b0:c56:8cdc:84d1 with SMTP id a640c23a62f3a-c59ea5fee3amr479814966b.2.1798098998280;
        Wed, 23 Dec 2026 23:56:38 -0800 (PST)
Message-ID: <1f52aa81-70ad-4cd7-aaee-7d41337b5cc4@suse.com>
Date: Thu, 24 Dec 2026 08:56:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] MAINTAINERS: xen-netback: update maintainers
To: chunjie.zhu@citrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: xen-devel@lists.xenproject.org, jbeulich@aol.com, sstabellini@kernel.org,
 wei.liu@kernel.org, paul@xen.org, linux-kernel@vger.kernel.org
References: <20261224072918.146125-1-chunjie.zhu@citrix.com>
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
In-Reply-To: <20261224072918.146125-1-chunjie.zhu@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------biJkW7ywC6lOamb62q0AAYlo"
X-purgate-ID: tlsNG-bad1c0/1798098998-BCCCF034-4B976F3C/35/110847
X-purgate-type: clean
X-purgate-size: 5198
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------biJkW7ywC6lOamb62q0AAYlo
Content-Type: multipart/mixed; boundary="------------rxDPX5ce4harFr4Jwl0Hbie3";
 protected-headers="v1"; hp="clear"
Message-ID: <1f52aa81-70ad-4cd7-aaee-7d41337b5cc4@suse.com>
Date: Thu, 24 Dec 2026 08:56:37 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] MAINTAINERS: xen-netback: update maintainers
To: chunjie.zhu@citrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: xen-devel@lists.xenproject.org, jbeulich@aol.com, sstabellini@kernel.org,
 wei.liu@kernel.org, paul@xen.org, linux-kernel@vger.kernel.org
References: <20261224072918.146125-1-chunjie.zhu@citrix.com>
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
In-Reply-To: <20261224072918.146125-1-chunjie.zhu@citrix.com>

--------------rxDPX5ce4harFr4Jwl0Hbie3
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMjQuMTIuMjYgMDg6MjksIGNodW5qaWUuemh1QGNpdHJpeC5jb20gd3JvdGU6DQo+IEZy
b206IENodW5qaWUgWmh1IDxjaHVuamllLnpodUBjaXRyaXguY29tPg0KPiANCj4gV2VpIExp
dSBhbmQgUGF1bCBEdXJyYW50IGFyZSBsaXN0ZWQgYXMgbWFpbnRhaW5lcnMgb2YgdGhlIFhl
biBuZXR3b3JrDQo+IGJhY2tlbmQgZHJpdmVyLCBidXQgbmVpdGhlciBvZiB0aGVtIGlzIGFj
dGl2ZSBvbiBpdCBhbnkgbW9yZToNCj4gDQo+IC0gV2VpIExpdSBjb25maXJtZWQgYnkgcHJp
dmF0ZSBlbWFpbCB0aGF0IGhlIG5vIGxvbmdlciB3b3JrcyBvbg0KPiAgICB4ZW4tbmV0YmFj
ayBhbmQgYWdyZWVkIHRvIGJlIHJlbW92ZWQuDQo+IA0KPiAtIFBhdWwgRHVycmFudCBzdGF0
ZWQgaW4gaGlzIFFFTVUgTUFJTlRBSU5FUlMgcGF0Y2ggdGhhdCBoZSBpcyBubw0KPiAgICBs
b25nZXIgYWN0aXZlbHkgaW52b2x2ZWQgaW4gdGhlIFhlbiBQcm9qZWN0Og0KPiAgICBodHRw
czovL3BhdGNoZXcub3JnL1FFTVUvMjAyNjAyMjQxMTIyMTUuODMzNTUtMS1wYXVsQHhlbi5v
cmcvDQo+IA0KPiBSZW1vdmUgYm90aCBmcm9tIHRoZSBYRU4gTkVUV09SSyBCQUNLRU5EIERS
SVZFUiBlbnRyeSBhbmQgYWRkIHRoZW0gdG8NCj4gQ1JFRElUUyBmb3IgdGhlaXIgd29yayBv
biB0aGUgZHJpdmVyLg0KPiANCj4gVGhhbmsgeW91IGJvdGggZm9yIG1haW50YWluaW5nIHhl
bi1uZXRiYWNrIGZvciBzbyBtYW55IHllYXJzLg0KPiANCj4gSnVlcmdlbiBHcm9zcywgd2hv
IGhhcyByZXZpZXdlZCBhbmQgZml4ZWQgeGVuLW5ldGJhY2sgcGF0Y2hlcyBmb3IgYQ0KPiBs
b25nIHRpbWUsIGFncmVlZCB0byB0YWtlIG92ZXIgYXMgbWFpbnRhaW5lci4gQWRkIG15c2Vs
ZiBhcyByZXZpZXdlci4NCj4gDQo+IExpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3Fl
bXUtZGV2ZWwvMjAyNjAyMjQxMTIyMTUuODMzNTUtMS1wYXVsQHhlbi5vcmcvDQo+IExpbms6
IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3hlbi1kZXZlbC83MzY1NWIzMS00NmVmLTQ0OTIt
YWFkMC0xMTMwMmUzYzMwZDhAc3VzZS5jb20vDQo+IFNpZ25lZC1vZmYtYnk6IENodW5qaWUg
Wmh1IDxjaHVuamllLnpodUBjaXRyaXguY29tPg0KQWNrZWQtYnk6IEp1ZXJnZW4gR3Jvc3Mg
PGpncm9zc0BzdXNlLmNvbT4NCg0KDQpKdWVyZ2VuDQo=

--------------rxDPX5ce4harFr4Jwl0Hbie3--

--------------biJkW7ywC6lOamb62q0AAYlo
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmss0DUFAwAAAAAACgkQsN6d1ii/Ey/z
EAf+L0xc38fiZTmdaf2hrRmZoK5gsar9wMj/FqQYMG+GBAkVHs9pPqWsV4nXyqZL7Ugh+ILJP5py
ostMLIuswoxZoERW5Uee0fmvEdEPBgyqncUNxu4RJyiRxu+Fqg4NnAbAn2DlA25q3DOosKF4IxVw
nQDOy83g+dor0yyllVroHyk6W8ciy5xy8ZaMYohXDZvHXXSeyZEcFyvlrft3XjWZ9qeVZXVdwCx+
Wy4FvOSiYMR2D8i7iUobzlKnU00bblUAs8Eltn+O1RKaPR0ckqqksuA0ihWm/O/m7aY8JUlJ0VyO
OqN10AjSyfmJ30sTshiR5APS8LSldGE9xsoAJ0zMcQ==
=MsVq
-----END PGP SIGNATURE-----

--------------biJkW7ywC6lOamb62q0AAYlo--

