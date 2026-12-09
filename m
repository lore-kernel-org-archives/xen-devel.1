Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8556606A32F
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cWBXvXhc
Received: from list by lists.xenproject.org with outflank-mailman.1519598.1707927 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbJBP-00045G-Qb; Wed, 09 Dec 2026 15:02:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519598.1707927; Wed, 09 Dec 2026 15:02:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbJBP-000459-Nn; Wed, 09 Dec 2026 15:02:15 +0000
Received: by outflank-mailman (input) for mailman id 1519598;
 Wed, 09 Dec 2026 15:02:14 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xbJBO-00043n-DW
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 15:02:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbJBN-00EvcW-QN
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 16:02:13 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b196d67-e002-0a2a0a5209dd-0a2a450b92e4-36
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 16:02:13 +0100
Received: from [209.85.208.43] (helo=mail-ed1-f43.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b196d75-b7e8-0a2a450b0019-d155d02ba97b-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 16:02:13 +0100
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-6bc48670261so3596932a12.1
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 07:02:13 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1?
 (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de.
 [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597c4d539sm87560466b.59.2026.12.09.07.02.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 07:02:12 -0800 (PST)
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
        d=suse.com; s=google; t=1796828533; x=1797433333; darn=lists.xenproject.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LC890meBR+sq6h2bhz3+X7wmGbIywYp2/JSEb+KhIS4=;
        b=cWBXvXhctcv1g+q/3Gvq1qe2u+czYVUNR5Gj9o/sWu8D2gCOn6XkxB1Wggr8jjdVpP
         KuWbtrEIY+iAaHZr4CoBkAdbYn5L2xb0UOTO/PwWbya4IvrUe2BoA8hBnVfykw0xIamt
         iJTE5CGTWbBLWFu19ouvvN8T91h6VpdvFr5ttbFvs1ehT55rrklNUDLo3SEmrfeg2lB3
         Dkn4hc/XN6/0MoT3oc+LReAct57NOKlrbLAAMTs8Gkn3DahkUOaT3o25qef+x2lci33N
         +u65Wv5eP9B58F+9z0884N/US59oIk7PT5cP5QZxS/teWIQ7dltfsAsZi8/NlXMnqKU1
         Ki1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828533; x=1797433333;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LC890meBR+sq6h2bhz3+X7wmGbIywYp2/JSEb+KhIS4=;
        b=GwPZ+650OMllYEQmshU5nwI9BG20vJrKXV0oIw/g7tYf/a9xi0Ui/+VeLq63W4coQt
         7b4mKWjYrJWObmWTUlgebRKffGQB94PmydVHqZuRS3ytt9HAcPVLVQ02TN5P6aDW0V8p
         EnJTTPXBd3h3YzqOsK3yHeuukUB9/XgGm1qoevKtjodb9CXuIcyOTw2w654WdZX1I1fg
         h7cQ5gvtlRq3f1CTL/eNsT+SLzRIqZnqD7TcDNdRpKrCo1PwdZE5zFq3r3Tqi5tXnkWf
         e1CdzSQU24U4+kNMsmWLb8RKvDXO0vuOfzMqr01b/Ucb2BWy9aLjMwX63N15A9kSB8hy
         C+yg==
X-Forwarded-Encrypted: i=1; AL+hErGXvXqTcg5lPqxpAxWmHYCZUVGmJBYOgNs08F+4tqQe2MS3ZnVdjE3NieY2YTfk+dkI86cnIX8eeJ4=@lists.xenproject.org
X-Gm-Message-State: AB4q+uESOKqVKAwoYor2sS6earOrdFZTeEz1uBegnPDMiAENMXQK8ITv
	tw++fTtYQcX70RGgsNdWeANfwU4x+dh++e2zn0f10LF066gMuE6tFwLjiXDVAbYjlPY=
X-Gm-Gg: AZFdTZeL1UI/qf2AYb2US2OABZasuf5kI25U394WlNr77laW4rCUPbDYVrmulZ9hItl
	6jnW6a7/t1liE1vUBUMfgIVKikjVhIMPGlIBkz6Ujvdg7C68p3vv7jFmcCiCstM7iNVuZwI/fiu
	gbDrUU6Pr2GRjMT2EbSeLUIoB48P/PtOTgyLsQMlM2R4b16NUbqKWuD+ai152q/xF37s+oVh8UT
	e0DzYVtXuCPyv+yDlEUSJx0LtboWjs44JgWUoUv7JKJ+HfosEFPb7ZxlJvXVanSSQQFV4smqhhy
	pz9GRFK0ge0Tvl0lcUZ4DkK4ivG1iO6glZ6of1YKfj8aMLYIx3Ir4ZwBd9x0SSDYf3SPtgnDoSV
	4IaNEk0lM/xAUq6S6pJ5ad1a656NuKQH1Te+3Of2ZGzBWFRYiSWFvbHtgtfQwWRe7hnLIizZeWA
	4tniHT2+LKJcfX3Q/LxX0XIWdAuBbhvgZdlWZnVS6gWP19dferChW+hHZld3gELWHwDuuprbUHb
	5FTn9ao3h7gAq8wSYNLALMb/PcoW6Wc/ii13QS07f+U1Em4S50V/cIbkL6TEjZGkgKMSQbe5LVU
	oxWc1hmGpzg3i47quGrlvmbdDAHbSU9RkiOFg1gNCPKGSOq8xnqhznJiCPRBI1t6YBopJ199HGZ
	H8llAByd2xfixj7391LRd+8JDdzlVEPWBnif5OjhjOL36X6dXLQ==
X-Received: by 2002:a17:906:b7d9:b0:c4c:c62a:b9b3 with SMTP id a640c23a62f3a-c559615c14emr186222266b.22.1796828533163;
        Wed, 09 Dec 2026 07:02:13 -0800 (PST)
Message-ID: <bc5398ae-d978-4d8f-9b32-dac6d0e039dd@suse.com>
Date: Wed, 9 Dec 2026 16:02:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] xen/domain: make domain pause_count a plain
 unsigned int
To: Jan Beulich <jbeulich@suse.com>
Cc: Tamas K Lengyel <tamas@tklengyel.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <20261204071523.369318-1-jgross@suse.com>
 <20261204071523.369318-3-jgross@suse.com>
 <6358f2db-c4fe-4e51-870e-564cba770127@suse.com>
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
In-Reply-To: <6358f2db-c4fe-4e51-870e-564cba770127@suse.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------00inG80xH5HdMrD6v4d1d8KY"
X-purgate-ID: tlsNG-42698a/1796828533-A92CC9EA-57B8D2DD/35/110847
X-purgate-type: clean
X-purgate-size: 5296
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------00inG80xH5HdMrD6v4d1d8KY
Content-Type: multipart/mixed; boundary="------------fg5I510EGCSSx9I00HGcMoGj";
 protected-headers="v1"; hp="clear"
Message-ID: <bc5398ae-d978-4d8f-9b32-dac6d0e039dd@suse.com>
Date: Wed, 9 Dec 2026 16:02:12 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] xen/domain: make domain pause_count a plain
 unsigned int
To: Jan Beulich <jbeulich@suse.com>
Cc: Tamas K Lengyel <tamas@tklengyel.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <20261204071523.369318-1-jgross@suse.com>
 <20261204071523.369318-3-jgross@suse.com>
 <6358f2db-c4fe-4e51-870e-564cba770127@suse.com>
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
In-Reply-To: <6358f2db-c4fe-4e51-870e-564cba770127@suse.com>

--------------fg5I510EGCSSx9I00HGcMoGj
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDkuMTIuMjYgMTU6MDEsIEphbiBCZXVsaWNoIHdyb3RlOg0KPiBPbiAwNC4xMi4yMDI2
IDA4OjE1LCBKdWVyZ2VuIEdyb3NzIHdyb3RlOg0KPj4gTm93IHRoYXQgdGhlIGRvbWFpbidz
IHBhdXNlIGNvdW50IGlzIG1vZGlmaWVkIG9ubHkgdW5kZXIgbG9jaywgdGhlcmUNCj4+IGlz
IG5vIG5lZWQgdG8gdXNlIGF0b21pYyB1cGRhdGVzIG9uIGl0Lg0KPj4NCj4+IE1ha2UgaXQg
YSBwbGFpbiB1bnNpZ25lZCBpbnQuDQo+Pg0KPj4gU2lnbmVkLW9mZi1ieTogSnVlcmdlbiBH
cm9zcyA8amdyb3NzQHN1c2UuY29tPg0KPiANCj4gSSB0aGluayBhIGxpdHRsZSBtb3JlIG5l
ZWRzIHNheWluZy4gVGhlIGF0b21pYyBhY2Nlc3NlcyBhbHNvIHByb3ZpZGVkIGUuZy4NCj4g
b3JkZXJpbmcgZ3VhcmFudGVlcy4gVGFraW5nIC4uLg0KPiANCj4+IEBAIC0xMDU0LDcgKzEw
NTUsNyBAQCBzdGF0aWMgaW5saW5lIGJvb2wgdmNwdV9ydW5uYWJsZShjb25zdCBzdHJ1Y3Qg
dmNwdSAqdikNCj4+ICAgew0KPj4gICAgICAgcmV0dXJuICEodi0+cGF1c2VfZmxhZ3MgfA0K
Pj4gICAgICAgICAgICAgICAgYXRvbWljX3JlYWQoJnYtPnBhdXNlX2NvdW50KSB8DQo+PiAt
ICAgICAgICAgICAgIGF0b21pY19yZWFkKCZ2LT5kb21haW4tPnBhdXNlX2NvdW50KSk7DQo+
PiArICAgICAgICAgICAgIHYtPmRvbWFpbi0+cGF1c2VfY291bnQpOw0KPj4gICB9DQo+IA0K
PiAuLi4gdGhpcyBleGFtcGxlOiBJZiB0aGVyZSB3YXNuJ3QgdGhlIG90aGVyIGF0b21pY19y
ZWFkKCkgaGVyZSwgdGhlIHdob2xlDQo+IGZ1bmN0aW9uIHdvdWxkIGJlY29tZSBhIHBvc3Np
YmxlIHN1YmplY3QgdG8gQ1NFIG9yIGFsaWtlLiBXaGljaCBtYXkgbm90IGJlDQo+IHdoYXQg
Y2FsbGVycyBpbnRlbmQuIEkgdGhpbmsgdGhlIEFDQ0VTU19PTkNFKCkgbmVlZCByZXRhaW5p
bmc7IG9ubHkgdGhlDQo+IGF0b21pY190IHdyYXBwaW5nIGNhbiAodmFsaWRseSkgYmUgZHJv
cHBlZC4NCkZpbmUgd2l0aCBtZS4NCg0KDQpKdWVyZ2VuDQo=

--------------fg5I510EGCSSx9I00HGcMoGj--

--------------00inG80xH5HdMrD6v4d1d8KY
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsZbXQFAwAAAAAACgkQsN6d1ii/Ey81
AAgAhUygOs9R2VK7WfA1fkBg8tnPE/NJrD8GhG8UEXn2ny81hDIptIda2grnFWnflPE6IxBtBNrm
HIzUU4mt5M8xIkRr7E+wtSQc0N5DhLmWMrtjFL2iyWTv3P1BnGyGAs5HJ62feRhFFbjC2LbWyhB0
s+BCLMRv1GLnHibVzCGza1PVwvkWwQ0lXOOoK2aAG8+sGRn6718xBfAaHwI5vMgBjq0YJ9hSC9vY
545YkJQGfUOSPyGu6fMhZnlmCbCelV7EdjdTBXPsgbxbP1l2YC9151uhv1nNke6zDno5iSrenqnK
6ai5lHsppGxZsrqvD7K87KQ1BiPSddNvMeW1ITjLsA==
=z8/b
-----END PGP SIGNATURE-----

--------------00inG80xH5HdMrD6v4d1d8KY--

