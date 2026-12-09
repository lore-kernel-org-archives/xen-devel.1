Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957BB606A334
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VV49VY68
Received: from list by lists.xenproject.org with outflank-mailman.1519591.1707917 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbJAm-0003eU-IL; Wed, 09 Dec 2026 15:01:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519591.1707917; Wed, 09 Dec 2026 15:01:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbJAm-0003eN-FZ; Wed, 09 Dec 2026 15:01:36 +0000
Received: by outflank-mailman (input) for mailman id 1519591;
 Wed, 09 Dec 2026 15:01:35 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xbJAk-0003eF-Ux
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 15:01:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbJAk-000EHf-4V
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 16:01:34 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b196d41-2eae-0a2a0a5409dd-0a2a450aa718-36
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 16:01:34 +0100
Received: from [209.85.218.45] (helo=mail-ej1-f45.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b196d4d-f2d2-0a2a450a0019-d155da2de0f8-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 16:01:33 +0100
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c559930c761so127971566b.2
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 07:01:33 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1?
 (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de.
 [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bf8153sm87210766b.35.2026.12.09.07.01.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 07:01:31 -0800 (PST)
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
        d=suse.com; s=google; t=1796828493; x=1797433293; darn=lists.xenproject.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9iwR2jrY05fSYZSN16slPEyjhJF2pijhDVcCs4j11Ls=;
        b=VV49VY68WvlvQNGc8bQKHiD1/JCnNol3/ZeDZ9/hr1Rev+Gt/TFppwfYd43s1ZNx3g
         1VXvzIdoonL8Zk7AKlX72zSeHmi1d6hhiCNMlY59yMkjsJjb/OW6DmEPwJPkO1gPAgLA
         5xTwoy012GSFgMhJepjK033U60u4ro3RHOVFrNN3c3VMgsZ6ZRUqTl1aZievKL4Umxxe
         7NZharZzq9F7iJgKjpljCQSodMT4uIK+8RNs5AUClfbq43y2keZOWx+dAgOPwUsTBzQO
         /e6ABGcE2ROVbYoIKdrdGzRiTXE04xV5G1A3MgtjK6uptMVHedWUJNIdk2eMjUDUA4/J
         zltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828493; x=1797433293;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9iwR2jrY05fSYZSN16slPEyjhJF2pijhDVcCs4j11Ls=;
        b=sjZSeqdi5jrQzMD32kzJIol5Cfrf22TwsSlQIYd+o6gwBreWquba+Fbsy++P7O9ghc
         ylT3rppejHiXafyp68ieNqaAfP5j1c+0RlZps7yrXS33SRAwWJj1E7zS8n/z8HGYPJ+t
         w1qA+EM5G5FxP+8XRpwSSPeYHrDQy9+ENK1VFsKP2nombQL6+rdx0W2/S/tZOqt4Mf70
         CgV2jre3bVJWSoU8f2Ff0TWDeDIMlvADl7hk2RtGn26RtmhH1DW3qrAN+mW74tHQ4gM0
         0iRK2KNTG4itourLr9aZMnw7/nfcYkAhQj97uyoABaBNY36rzS3bJIOTYuz28GZ2g9r4
         Fmwg==
X-Forwarded-Encrypted: i=1; AL+hErFp4bwMnSr2c5WYihcbGNMRdMXrKCzKoiRc1wSCqkS7dOqBqoj+G19pxMwD5k4okwxNVkB9wtzc1AY=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHzXOHKUFm+bLLorRXs1Yu9fBM9H1ifw6CAjiL1RVgIm+nB2sdU
	cu812oonE9PakwcDgeMbVtMt6nRfpFV2srdil5G/iy6JgkA8v5sDMBQhaoQvUYwrD3Y=
X-Gm-Gg: AZFdTZdMujGYIqLyN4QzSJ38gnF4TyePlKko4SqMAt/8ZfYDG5nS9o8sLe88Wpf3rA0
	tUlFPLqLciK46kCw5hgKlkuOHlzqASIKU++i5XpMWcOnrFqqfAXt1PLzJjqev/ZYFokm8jUB5QL
	JUAwPgSSHNIbjXA5sHcRNOk4uo2bDiQuEm6m3HCKDQ+ehQx+KdzCJ3sTZXbs3aBwEBwP5xZ4Zfv
	NZAWUwjFWyYdpt2RyxNbq2D4fTuuBsmvkRpT5r2TTm61dbbKNb1fOYxlTlqXqbn/jgnqU3e35pd
	E5BBJEJgtyhzeJu9HB2whJ+ygtNsBWOqR8lbOc0gMgh2kOxC3m8FPkgZzxrQyIAVm3t6Z99S6QN
	dQu687+L+xk7GhZ0A7DcyPJFOt6NNS6zo4hbfH/AN+G8UeqSFKCUx6Oykt8+n+pg0wkrobOqpdc
	EGeFGt5PsJlFfJyHajHWNQByh1nMXWhZ1S9hNpjB9MobHwEIOh1aviSzrXOGT+IpuVhtSLqZQQI
	BPwzbfm6DsUJuYzTRqw8Zpt8rxpI3P76Q793sgV/QwzFRrhPwg7o+qobAfXAyrS+OnVY4vLf2xh
	hxpyeDJiwjmZN1YVmO3l8STrmePf7/BRIYRViTt2sebmGbzGFp+9Qvhe4ZlZlzwq/8Cv7US26XM
	z1X7s9PhMF7hvMx/fWONwHYfba9VMi/tttn9itSzzIelGmGeuz5w=
X-Received: by 2002:a17:907:7b8f:b0:c55:a0c8:f8fa with SMTP id a640c23a62f3a-c55a0c8fa4dmr134032166b.44.1796828492245;
        Wed, 09 Dec 2026 07:01:32 -0800 (PST)
Message-ID: <4df77025-33df-4dfa-bc1a-90d28b4525dd@suse.com>
Date: Wed, 9 Dec 2026 16:01:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] xen/domain: fix domain_pause() and
 domain_unpause()
To: Jan Beulich <jbeulich@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261204071523.369318-1-jgross@suse.com>
 <20261204071523.369318-2-jgross@suse.com>
 <01fdc31a-81ca-4746-9aa9-a82f3d19768c@suse.com>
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
In-Reply-To: <01fdc31a-81ca-4746-9aa9-a82f3d19768c@suse.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------WPqWjbhny6Sfkify4LwArHAO"
X-purgate-ID: tlsNG-4011c0/1796828494-585CBCFC-8F189DE1/35/110847
X-purgate-type: clean
X-purgate-size: 8653
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------WPqWjbhny6Sfkify4LwArHAO
Content-Type: multipart/mixed; boundary="------------r107mYnKONUTEaYZOKU906cS";
 protected-headers="v1"; hp="clear"
Message-ID: <4df77025-33df-4dfa-bc1a-90d28b4525dd@suse.com>
Date: Wed, 9 Dec 2026 16:01:29 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] xen/domain: fix domain_pause() and
 domain_unpause()
To: Jan Beulich <jbeulich@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261204071523.369318-1-jgross@suse.com>
 <20261204071523.369318-2-jgross@suse.com>
 <01fdc31a-81ca-4746-9aa9-a82f3d19768c@suse.com>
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
In-Reply-To: <01fdc31a-81ca-4746-9aa9-a82f3d19768c@suse.com>

--------------r107mYnKONUTEaYZOKU906cS
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDkuMTIuMjYgMTQ6NTAsIEphbiBCZXVsaWNoIHdyb3RlOg0KPiBPbiAwNC4xMi4yMDI2
IDA4OjE1LCBKdWVyZ2VuIEdyb3NzIHdyb3RlOg0KPj4gQ2FsbHMgb2YgZG9tYWluX3BhdXNl
KCkgY2FuIGJlIG5lc3RlZC4gU28gdGhlcmUgc2hvdWxkIGJlIG5vIGFjdGlvbg0KPj4gb3Ro
ZXIgdGhhbiBoYW5kbGluZyB0aGUgcGF1c2VkIGNvdW50ZXIgaWYgYSBuZXN0ZWQgY2FsbCBp
cyBkZXRlY3RlZC4NCj4+DQo+PiBFc3BlY2lhbGx5IGNhbGxpbmcgYXJjaF9kb21haW5fdW5w
YXVzZSgpIHVuY29uZGl0aW9uYWxseSBpbg0KPj4gZG9tYWluX3VucGF1c2UoKSBpcyB3cm9u
ZywgYnV0IHRoZSBhcmNoX2RvbWFpbl9wYXVzZSgpIGNhbGwgaW4NCj4+IGRvbWFpbl9wYXVz
ZSgpIGNhbiBiZSBza2lwcGVkLCB0b28sIGlmIHRoZSBkb21haW4gd2FzIHBhdXNlZCBhbHJl
YWR5Lg0KPj4NCj4+IFRoaXMgcmVxdWlyZXMgdG8gZHJvcCB0aGUgc2NoZW1lIG9mIHRoZSBw
YXVzZSBjb3VudGVyIGJlaW5nIG1vZGlmaWVkDQo+PiBqdXN0IHZpYSBhdG9taWMgdXBkYXRl
cywgYXMgdGhlIGNhbGxpbmcgb2YgdGhlIGFyY2hfZG9tYWluX1t1bl1wYXVzZSgpDQo+PiBm
dW5jdGlvbnMgbmVlZHMgdG8gYmUgZ3VhcmRlZCBhZ2FpbnN0IHJhY2VzLCB0b28uDQo+Pg0K
Pj4gSW50cm9kdWNlIGEgcGF1c2VfbG9jayBpbnN0ZWFkLCB3aGljaCBpcyBiZWluZyBoZWxk
IGFjcm9zcyB0aGUgdXBkYXRlDQo+PiBvZiB0aGUgcGF1c2UgY291bnRlciBBTkQgdGhlIHBv
dGVudGlhbCBjYWxsIG9mIGFyY2hfZG9tYWluX1t1bl1wYXVzZSgpLg0KPj4gV2hpbGUgdGhl
cmUgbWlnaHQgc3RpbGwgYmUgcmFjZXMgd2l0aCBjb25jdXJyZW50IHBhdXNlL3VucGF1c2Ug
Y2FsbHMsDQo+PiB0aGUgdmNwdV9zbGVlcCgpIGFuZCB2Y3B1X3dha2UoKSBjYWxscyBjYW4g
aGFwcGVuIG91dHNpZGUgdGhlIGxvY2ssIGFzDQo+PiBlc3BlY2lhbGx5IHZjcHVfd2FrZSgp
IGlzIGxvb2tpbmcgYXQgdGhlIHBhdXNlIGNvdW50LCB0b28uDQo+IA0KPiBJJ20gc3RydWdn
bGluZyB3aXRoIHRoaXMgbGFzdCBzZW50ZW5jZSwgbm90IHRoZSBsZWFzdCBiZWNhdXNlIEkg
Y2FuJ3QNCj4gc3BvdCBhbnkgdXNlIG9mIC0+cGF1c2VfY291bnQgaW4gdmNwdV93YWtlKCku
DQoNCmlmICggbGlrZWx5KHZjcHVfcnVubmFibGUodikpICkNCg0KPiANCj4+IEBAIC0xNjI0
LDE3ICsxNjI1LDI1IEBAIGludCB2Y3B1X3VucGF1c2VfYnlfc3lzdGVtY29udHJvbGxlcihz
dHJ1Y3QgdmNwdSAqdikNCj4+ICAgc3RhdGljIHZvaWQgX2RvbWFpbl9wYXVzZShzdHJ1Y3Qg
ZG9tYWluICpkLCBib29sIHN5bmMpDQo+PiAgIHsNCj4+ICAgICAgIHN0cnVjdCB2Y3B1ICp2
Ow0KPj4gKyAgICBib29sIHBhdXNlOw0KPj4gICANCj4+ICsgICAgc3Bpbl9sb2NrKCZkLT5w
YXVzZV9sb2NrKTsNCj4+ICsNCj4+ICsgICAgcGF1c2UgPSAhYXRvbWljX3JlYWQoJmQtPnBh
dXNlX2NvdW50KTsNCj4+ICAgICAgIGF0b21pY19pbmMoJmQtPnBhdXNlX2NvdW50KTsNCj4+
ICsgICAgaWYgKCBwYXVzZSApDQo+PiArICAgICAgICBhcmNoX2RvbWFpbl9wYXVzZShkKTsN
Cj4gDQo+IFdoeSAvIGhvdyBpcyBpdCBzYWZlIHRvIHB1bGwgdGhpcyBjYWxsIGFoZWFkIG9m
IHRoZSBwYXVzaW5nIG9mIHRoZSB2Q1BVLXM/DQo+IFRoZSBmcmVlemluZyBkb25lIGluIFZp
cmlkaWFuIGNvZGUgbmVlZHMgdG8gaGFwcGVuIGFmdGVyIHZDUFUtcyB3ZXJlIHBhdXNlZCwN
Cj4gYWl1aS4NCg0KVGhpcyB3b3VsZCBtZWFuIHRoYXQgdG9kYXkncyB1c2UgY2FzZXMgb2Yg
ZG9tYWluX3BhdXNlX25vc3luYyBhcmUgd3JvbmcuDQoNClRoaXMgaXNuJ3QgaW1wb3NzaWJs
ZSwgdGhvdWdoLiBEb2luZyB0aGUgY2FsbCBhZnRlciBhIHBvc3NpYmxlIHN5bmMgd291bGQN
CmJlIGRvYWJsZSwgYnV0IHRoYXQgd291bGQgbmVlZCBzb21lIGFkZGl0aW9uYWwgc3RhdGUg
KGFzc3VtaW5nIHdlIGRvbid0IHdhbnQNCnRoZSBzeW5jaHJvbm91cyBwYXVzaW5nIG9mIHRo
ZSB2Y3B1cyBpbnNpZGUgdGhlIGxvY2spLg0KDQo+IA0KPj4gLSAgICBmb3JfZWFjaF92Y3B1
ICggZCwgdiApDQo+PiAtICAgICAgICB2Y3B1X3NsZWVwX25vc3luYyh2KTsNCj4+ICsgICAg
c3Bpbl91bmxvY2soJmQtPnBhdXNlX2xvY2spOw0KPj4gKw0KPj4gKyAgICBpZiAoIHBhdXNl
ICkNCj4+ICsgICAgICAgIGZvcl9lYWNoX3ZjcHUgKCBkLCB2ICkNCj4+ICsgICAgICAgICAg
ICB2Y3B1X3NsZWVwX25vc3luYyh2KTsNCj4+ICAgDQo+PiArICAgIC8qIFdhaXQgbWlnaHQg
YmUgbmVlZGVkIGV2ZW4gaWYgYWxyZWFkeSBwYXVzZWQsIGNvdWxkIGhhdmUgYmVlbiBub3N5
bmMuICovDQo+PiAgICAgICBpZiAoIHN5bmMgKQ0KPj4gICAgICAgICAgIGZvcl9lYWNoX3Zj
cHUgKCBkLCB2ICkNCj4+ICAgICAgICAgICAgICAgdmNwdV93YWl0X3NsZWVwKHYpOw0KPiAN
Cj4gQSBiYWRseSBiZWhhdmluZyB0b29sc3RhY2sgY2FuIHRyeSB0byByYWNlIGFuIHVucGF1
c2Ugd2l0aCBhIHBhdXNlIGl0IGRpZA0KPiBhbHNvIGlzc3VlLiBTaW5jZSBib3RoIF9kb21h
aW5fcGF1c2VfYnlfc3lzdGVtY29udHJvbGxlcigpIGFuZA0KPiBkb21haW5fdW5wYXVzZV9i
eV9zeXN0ZW1jb250cm9sbGVyKCkgaGFuZGxlIC0+Y29udHJvbGxlcl9wYXVzZV9jb3VudCBh
aGVhZA0KPiBvZiB0aGVpciBjYWxscyB0byBfZG9tYWluX3BhdXNlKCkgLyBkb21haW5fdW5w
YXVzZSgpLCB0aGF0IGFsc28gaXNuJ3QNCj4gcHJldmVudGVkIHRoZXJlLiBIZW5jZSBJJ20g
bm90IHF1aXRlIHN1cmUgaWYgZHJvcHBpbmcgdGhlIGxvY2sgZWFybHkgaXMNCj4gYWN0dWFs
bHkgY29ycmVjdC4NCg0KRG8gd2UgcmVhbGx5IG5lZWQgdG8gZXhwZWN0IGEgYmFkIHRvb2xz
dGFjaz8NCg0KQW55d2F5IEkgZmFpbCB0byBzZWUgd2hhdCBiYWQgY291bGQgaGFwcGVuIGhl
cmUuIEFuIHVucGF1c2Ugd2FraW5nIHVwIHRoZQ0KdmNwdXMgYW5kIGEgc3VjY2Vzc2l2ZSBj
b25jdXJyZW50IHBhdXNlIGFyZSBub3QgZGVzdHJ1Y3RpdmUgaGVyZSwgYXMgdGhlDQp2Y3B1
X3dha2UoKSBmcm9tIHRoZSB1bnBhdXNlIHdpbGwgTk9UIHdha2V1cCB0aGUgdmNwdSBpZiB0
aGUgcGF1c2UgaGFzDQppbmNyZW1lbnRlZCB0byB1bnBhdXNlIGFscmVhZHkgKHNlZSBhYm92
ZSkuDQoNCj4gDQo+PiBAQCAtMTY1MSwxMCArMTY2MCwxOSBAQCB2b2lkIGRvbWFpbl9wYXVz
ZV9ub3N5bmMoc3RydWN0IGRvbWFpbiAqZCkNCj4+ICAgdm9pZCBkb21haW5fdW5wYXVzZShz
dHJ1Y3QgZG9tYWluICpkKQ0KPj4gICB7DQo+PiAgICAgICBzdHJ1Y3QgdmNwdSAqdjsNCj4+
ICsgICAgYm9vbCB1bnBhdXNlOw0KPj4gKw0KPj4gKyAgICBzcGluX2xvY2soJmQtPnBhdXNl
X2xvY2spOw0KPj4gKw0KPj4gKyAgICBBU1NFUlQoYXRvbWljX3JlYWQoJmQtPnBhdXNlX2Nv
dW50KSk7DQo+PiArICAgIGF0b21pY19kZWMoJmQtPnBhdXNlX2NvdW50KTsNCj4+ICsgICAg
dW5wYXVzZSA9ICFhdG9taWNfcmVhZCgmZC0+cGF1c2VfY291bnQpOw0KPiANCj4gVXNlIGF0
b21pY19kZWNfcmV0dXJuKCk/DQpSZWdhcmRpbmcgdGhlIG5leHQgcGF0Y2ggSSBkaWRuJ3Qg
Ym90aGVyLiA6LSkNCg0KDQpKdWVyZ2VuDQo=

--------------r107mYnKONUTEaYZOKU906cS--

--------------WPqWjbhny6Sfkify4LwArHAO
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsZbUkFAwAAAAAACgkQsN6d1ii/Ey9d
4Qf/TckBjf6H4C9Y3hebA6pAm2fj9saDVqHuSG+M5PRoCdWFASjV9YPHM/t0vzK3ReZQfLBWmRWh
z64/Z8M89qdsfNUUToCFwpB5veDNemMXpktFScavPWEJpGI5E44njneGffbjfihy660pSsuGLyDC
8piEoJFd62yWVLvli6JqPB8gfKg1v5TUG6MIs6YKmxaoPdBM+AoDeOQtSbviqXTksQXbYFzBc6w0
noeNUzJ6VGULMQDt2bHKCGs15PqZprpwqIvyYsireJoJPuY8vt1eDucQ3KpJOlkq1l/414rNuAdj
P9WVAttUUvLUFjfpREd5j1ap15M/BCVLU5lyN3lDlg==
=RX7y
-----END PGP SIGNATURE-----

--------------WPqWjbhny6Sfkify4LwArHAO--

