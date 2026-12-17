Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18E1606A323
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bnJlsvrF
Received: from list by lists.xenproject.org with outflank-mailman.1538065.1717234 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHVq-00022Z-Tg; Thu, 17 Dec 2026 19:51:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538065.1717234; Thu, 17 Dec 2026 19:51:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHVq-00022S-Qp; Thu, 17 Dec 2026 19:51:38 +0000
Received: by outflank-mailman (input) for mailman id 1538065;
 Thu, 17 Dec 2026 19:51:37 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xeHVp-00022M-5e
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:51:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHVo-00A45S-Et
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:51:36 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b243d36-8faa-0a2a0a5109dd-0a2a450ca528-14
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:51:36 +0100
Received: from [209.85.218.52] (helo=mail-ej1-f52.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b243d48-f479-0a2a450c0019-d155da34e54a-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:51:36 +0100
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c566eb60272so203173166b.1
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 11:51:36 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1?
 (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de.
 [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ecf3ccsm206200366b.56.2026.12.17.11.51.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 11:51:35 -0800 (PST)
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
        d=suse.com; s=google; t=1797537096; x=1798141896; darn=lists.xenproject.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/qXl5aWp3cCZbKZ0iLSsei1Frua8K0IQXEhDwUzMr+g=;
        b=bnJlsvrFU2GbHZvo1a9OGHkDMWqSguQQmv0wc+kcWXlF7pjoaEJOisZuQLtWGrh5av
         7zh8sZ1V5aslGJzfUgW+SsJtTFCM9RYoYEZEg3wqRSf15gywaoh0/5BguLiKw21CI4JR
         f9nasm8AYzvtr0Tt6lCoMzpHMoN9qk0SUuF6tKU37zUvqZgnWVeYx1deg6FFVG2ddI5w
         oRyGZBoSgqKQYhB49izil8MF+TBRruf+Q7AomAmNP779LlxdqXnzn6Ct34Q4FF4lUyRj
         g3160r2bCkkLGqe6Mv8eIIiDtTahfP6mP76hz3Ya/ZFgUdNhUr+n9p0l5V/m2wMAmPlH
         FNYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537096; x=1798141896;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qXl5aWp3cCZbKZ0iLSsei1Frua8K0IQXEhDwUzMr+g=;
        b=cEsArRX/fO786jxg/Fa7tQ+9VOKVD/+RhFPzxVbj5k31MeEpqpTkHLl8uuvklZvyGV
         ozkkXP5AzcTndPQLN/84dZXMP5tRfvN6FG4iNbEzbm7zQx8XZ4piLzWrBasDmmhiw1aR
         4x5AphUSgxaeMzklkoQ6hPRYKC7CxIYbhLVELNvSidrKsmoX4GdNUF0phokCQm8E446J
         6sJumrqacPifQzniZ7PBH6vwP+BlZOGPi2a8gvQyW4ETxH1nqmJkr/YAtgVA4/8kRYZl
         hcMK8pORA31iVgwlK5czLO2PWzFrMrRJxkSZTKiriOgEw+QD+J8VEBEZ5PnMfKBxPUFx
         YPOg==
X-Forwarded-Encrypted: i=1; AL+hErFpUyJwtoTB+l48FZoArNMiaLvWunBBrlRmZvJRRACV0FoFtAvIl6G/i+Is9TUBIhLRSfn5rrkfqSY=@lists.xenproject.org
X-Gm-Message-State: AB4q+uG2uotGdvKSQkvfyWM05dVsCctOuEWedLT7e5gXp1dWUMDMYhpw
	blk6ncWeEzdJ74OmGO22krn3KPZGTauRC+L/LJXW7mnsJXK2ip3dqezvsUttHwhbSJ7/D4+UAYC
	F/vbL/iE=
X-Gm-Gg: AZFdTZeJ7JBCWZioXuKwzvGBHf52laMKj26E0ZD1xWkq1g2OQRCK1V4g2QRoO5JVv7v
	4Ma/H8K3OXzKdTh7yzcX61YPbkk/lM6hEAor8UlbKNNlJhJTdOfq0tymwvTGcF45yhL7QEA41wq
	xoaQZwGxUWrw9JFfCxn/omnmEur6ODYbq4bRhWZoJcZrAyvqNW1XLIM8YLb+p6Xcb0JASOtGvr+
	7cmPTXjJTKwj0G5EbxyhP1LDmWS6Nx8FeIpXVZd238ELbqrW30O387H5RtWRzdKAEnN7QKTpx/U
	WFkYf2KcfWWIN6LNTurCoNjcoFcBUYrGV/nZfsxnty3c9Df+fpr5Tvrh/MtQia3EzNuvxUvLrGl
	rEaCl7HqFndZweRRiQVEd1aTPIUAw0yKv+8IKE7Az57quegAvrcxWV3TkkhJBDQSqe25dXGfZtA
	Zr7zkOk9fso8Hd04LosUofbAmSWJYsbKE3I8GdJgxDaD5OUwExvdnBXwqZmTJAvEZOdnX0WFQjm
	72Ax0z7wjuqEtTKWK93J3azuwn7ddGdiNUk4ZTt38U1elgSlocSpqicdrxudmmz9DU1eAExHz+4
	HOGfC/yz54tzgwa0dWS9lKjsCkjv9OXaOyDGQDKLUWP/w0cssng12rwA4NBu1HYNzCS2m4jJnPn
	N+SG4kFjh55PK/svpIb3R/4t8vNdWQRgm8hwRgg05nwNQrFWjALZxZDCrtXRLCMbEYR3KcikrJQ
	==
X-Received: by 2002:a17:907:72c5:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c56a3788d31mr204152966b.45.1797537095726;
        Thu, 17 Dec 2026 11:51:35 -0800 (PST)
Message-ID: <ce2c0c75-f09e-464b-9ccd-db917a922134@suse.com>
Date: Thu, 17 Dec 2026 20:51:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/pcifront: make sh_info_lock a raw spinlock
To: Bjorn Helgaas <helgaas@kernel.org>, Sasha Levin <sashal@kernel.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 linux-rt-devel@lists.linux.dev,
 Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
 xen-devel@lists.xenproject.org, linux-pci@vger.kernel.org
References: <20261217183002.GA2764120@bhelgaas>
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
In-Reply-To: <20261217183002.GA2764120@bhelgaas>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------7bDvYqzIe2ejQIkUUDASJCyd"
X-purgate-ID: tlsNG-d25034/1797537096-51936A5B-1D12CB98/35/110847
X-purgate-type: clean
X-purgate-size: 5934
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------7bDvYqzIe2ejQIkUUDASJCyd
Content-Type: multipart/mixed; boundary="------------dMpi4jV0AL2JqgUjPXgYyWtZ";
 protected-headers="v1"; hp="clear"
Message-ID: <ce2c0c75-f09e-464b-9ccd-db917a922134@suse.com>
Date: Thu, 17 Dec 2026 20:51:34 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/pcifront: make sh_info_lock a raw spinlock
To: Bjorn Helgaas <helgaas@kernel.org>, Sasha Levin <sashal@kernel.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 linux-rt-devel@lists.linux.dev,
 Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
 xen-devel@lists.xenproject.org, linux-pci@vger.kernel.org
References: <20261217183002.GA2764120@bhelgaas>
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
In-Reply-To: <20261217183002.GA2764120@bhelgaas>

--------------dMpi4jV0AL2JqgUjPXgYyWtZ
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTcuMTIuMjYgMTk6MzAsIEJqb3JuIEhlbGdhYXMgd3JvdGU6DQo+IE9uIFRodSwgRGVj
IDE3LCAyMDI2IGF0IDA4OjA0OjM5QU0gLTA1MDAsIFNhc2hhIExldmluIHdyb3RlOg0KPj4g
UmVhZGluZyBvciB3cml0aW5nIHRoZSBjb25maWcgc3BhY2Ugb2YgYSBwYXNzZWQtdGhyb3Vn
aCBkZXZpY2UgaW4gYSBYZW4NCj4+IFBWIGd1ZXN0IHRocm91Z2ggc3lzZnMgKGxzcGNpLCBv
ciBhbnkgdXNlciByZWFkaW5nDQo+PiAvc3lzL2J1cy9wY2kvZGV2aWNlcy8qL2NvbmZpZywg
d2hpY2ggaXMgd29ybGQgcmVhZGFibGUpIGdvZXMgdGhyb3VnaA0KPj4gcGNpX3VzZXJfcmVh
ZF9jb25maWdfKigpIG9yIHBjaV91c2VyX3dyaXRlX2NvbmZpZ18qKCkuIFRob3NlIGhvbGQg
dGhlDQo+PiByYXcgcGNpX2xvY2sgd2l0aCBpbnRlcnJ1cHRzIGRpc2FibGVkIGFuZCBjYWxs
IHBjaWZyb250X2J1c19yZWFkKCkgb3INCj4+IHBjaWZyb250X2J1c193cml0ZSgpLCB3aGlj
aCB0YWtlIHNoX2luZm9fbG9jayBpbiBkb19wY2lfb3AoKS4gVGhhdCBpcyBhDQo+PiBzcGlu
bG9ja190LCBzbyBvbiBQUkVFTVBUX1JUIGl0IGlzIGEgc2xlZXBpbmcgbG9jayB0YWtlbiBp
biBhdG9taWMNCj4+IGNvbnRleHQsIGFuZCBpdCBjYW4gcmVhbGx5IGJsb2NrLCBiZWNhdXNl
IGRvX3BjaV9vcCgpIGlzIGFsc28gY2FsbGVkDQo+PiB3aXRob3V0IHBjaV9sb2NrIGZyb20g
dGhlIGxvY2tsZXNzIGNvbmZpZyBhY2Nlc3NvcnMgYW5kIHRoZSBNU0kgcGF0aHMuDQo+PiBP
biBvdGhlciBrZXJuZWxzIGxvY2tkZXAgcmVwb3J0cyBhbiBpbnZhbGlkIHdhaXQgY29udGV4
dCBvbiB0aGUgZmlyc3QNCj4+IHN1Y2ggYWNjZXNzIHdoZW4gUFJPVkVfUkFXX0xPQ0tfTkVT
VElORyBpcyBlbmFibGVkLCB3aGljaCBpcyB0aGUgZGVmYXVsdA0KPj4gb24geDg2IHdpdGgg
UFJPVkVfTE9DS0lORy4NCj4+DQo+PiBNYWtlIHNoX2luZm9fbG9jayBhIHJhd19zcGlubG9j
a190LiBUaGUgc2VjdGlvbiBpdCBwcm90ZWN0cyBjb3BpZXMgdGhlDQo+PiByZXF1ZXN0IHRv
IHRoZSBzaGFyZWQgcGFnZSwgbm90aWZpZXMgdGhlIGJhY2tlbmQgYW5kIHBvbGxzIHRoZSBl
dmVudA0KPj4gY2hhbm5lbCB3aXRoIGh5cGVyY2FsbHMsIG1heSBwcmludCBhbmQgbWF5IHF1
ZXVlIHRoZSBBRVIgd29yay4gTm9uZSBvZg0KPj4gdGhhdCBzbGVlcHMuIFdpdGhvdXQgUFJF
RU1QVF9SVCB0aGUgc2VjdGlvbiBhbHJlYWR5IHJ1bnMgd2l0aCBpbnRlcnJ1cHRzDQo+PiBk
aXNhYmxlZCwgYW5kIHVuZGVyIHBjaV9sb2NrIGl0IGRvZXMgc28gb24gUFJFRU1QVF9SVCBh
cyB3ZWxsLg0KPj4NCj4+IEZvdW5kIHdpdGggc2xvY2tkZXAuDQo+Pg0KPj4gRml4ZXM6IDk1
NmE5MjAyY2QxMiAoInhlbi1wY2lmcm9udDogWGVuIFBDSSBmcm9udGVuZCBkcml2ZXIuIikN
Cj4+IFNpZ25lZC1vZmYtYnk6IFNhc2hhIExldmluIDxzYXNoYWxAa2VybmVsLm9yZz4NCj4g
DQo+IEFja2VkLWJ5OiBCam9ybiBIZWxnYWFzIDxiaGVsZ2Fhc0Bnb29nbGUuY29tPg0KPiAN
Cj4gSSBhc3N1bWUgSnVlcmdlbiB3aWxsIHBpY2sgdGhpcyB1cC4NClllcywgd2lsbCBkbyBz
by4NCg0KDQpKdWVyZ2VuDQo=

--------------dMpi4jV0AL2JqgUjPXgYyWtZ--

--------------7bDvYqzIe2ejQIkUUDASJCyd
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmskPUYFAwAAAAAACgkQsN6d1ii/Ey8V
vwf9GhAF73eTg2NTC2DFcW/u2f+5v2BT3NdRcxHh9KpK87nUIIfsup8X60yBVB+iPYfPS7a/ZdSC
X17NAhBVOex3SivYcWqmwZpurURT4YbAr9k4GUdRechrj9nzCTcccs4HPyZ6Hm13WS0bv8pBjuWu
4pbn6Eq8/q7fPvKqZoguKeVKph1ThqL9rFbqpj3OAJsjo9ajcgdL1m9yqnp6jd2C/oUw3hrUUTZI
voEgkLes3/ExsIWrZMF2CNXcuJgi0xFEUVTBnun+BHET1JvXEOX4IT4QtHSvj+wd2zLbxkT0M9TJ
xiJoNqyjp1qRPVGuAI6KEGVnKINsdMAFcuWfpDPgvw==
=Zh9+
-----END PGP SIGNATURE-----

--------------7bDvYqzIe2ejQIkUUDASJCyd--

