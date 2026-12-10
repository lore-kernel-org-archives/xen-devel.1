Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36488606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DJKb6UU7
Received: from list by lists.xenproject.org with outflank-mailman.1520925.1708459 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZLm-0004Mf-PB; Thu, 10 Dec 2026 08:18:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520925.1708459; Thu, 10 Dec 2026 08:18:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZLm-0004MY-Ma; Thu, 10 Dec 2026 08:18:02 +0000
Received: by outflank-mailman (input) for mailman id 1520925;
 Thu, 10 Dec 2026 08:18:01 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xbZLl-0004MJ-5u
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:18:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbZLk-000OUI-6j
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:18:00 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b1a602f-2eae-0a2a0a5409dd-0a2a450a8548-32
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:18:00 +0100
Received: from [209.85.208.48] (helo=mail-ed1-f48.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b1a6038-f2d2-0a2a450a0019-d155d030ac42-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:18:00 +0100
Received: by mail-ed1-f48.google.com with SMTP id
 4fb4d7f45d1cf-6b887ca9f5cso2713883a12.0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 00:18:00 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1?
 (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de.
 [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be66640960sm1491918a12.16.2026.12.10.00.17.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 00:17:59 -0800 (PST)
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
        d=suse.com; s=google; t=1796890680; x=1797495480; darn=lists.xenproject.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xTaEbidiTJ7ZVo5BcGnD05dbhvlke1f3PFFtq4UbR2E=;
        b=DJKb6UU7EbEvFVbD2oRHDp6JSfWqPtMlcxpXlBxw7eTvlS3WuVmA51q0X5+zPmOZqH
         FBCLlqUVOd5GNxf8gYT8fUoIO6vtzHGwhgPC0LQ9eGILjvfC23nn+TvmoBoxYRkBJSBp
         HQc9vJDjCDslMk4P+SSi7DMMZKuzjSz3EBd+F0Tbl0OGHr0UPTIgIq8HJq0Vf8J4O0ZS
         1iS5leeAqV2xDfVLL9npDx46ESPdaiNsd32EYfhIKcuqIren16nqagnJ5qThkRXIKJLB
         +s0GVkc4uybCeaBgLoTAOqf+8PYT0+J+cQWRb+/llYRPtSQ/pndyvpiKii0nA5cM1sxv
         /0jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890680; x=1797495480;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xTaEbidiTJ7ZVo5BcGnD05dbhvlke1f3PFFtq4UbR2E=;
        b=MaHqd94tUrsDlks2+iczs3ssUPU0EVFZquQi/EhpddHGhG2xsUA9ZHB2hoJl5Uvm/1
         pDGINdzXUrcsk+yHLmY/Sb6+WzVQHqRtntclOuxWPQJ4OytjPU6idku3imSzOTew9lx8
         uZDnu6kBQn0ArdtJQJIc7ACQ2+xQF5TjpPOhpCO4OvuenMHYMFxyHSKTF8n8pcp+Pb9U
         S+BBGKXE8+ozlfx+dAX2F//hrFVpNTGwg+CUI/3RfvrQuvxFiiDi3oDjhVyYvaeHWYpN
         fHywHj6iiSmqtjcH9T3mgozv9qGX8C7BeItdqCWysx0o8TPoe/pxy4oaEEHLtOC4Ghhl
         Qjuw==
X-Forwarded-Encrypted: i=1; AL+hErEdZ1VvUvPBdxQtq533VFgcFax/5OooYQOXLWqd1iiqDswIykIVzQBKD60vSEoFy7XAjGIZ9nZbsFc=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFgonV99ZrazkWP+c65D5rClzp1C/4ToYmrIuEUGLLLB+oKa/Uh
	eqWeDfmCEYUXimUhg3xLniz5UHJ4oJamNSFwIYLu94YunrqT7eaVvbshLRZ/qZbqkzqEcvWE9/D
	5h/Cujko=
X-Gm-Gg: AZFdTZcy99N9wpG6lW0MKrtN325K6tb+6SylovsgFe6+kw+JNxpYHkrIjEUGNCK7tae
	OoxH5d3V+22InWkkPiCeYfioNQBKgpfWsdcEk8xUsKkgwY2iCvbSXFxGLQiA6Ng3rAhUBdBI3hI
	FiEfGgYVM2DH+qyEtAsm5mEBZxCL6gZhwoynu6OxsE8mMZMa9hI99CYPkNwj8Szxv4fbGowBkHh
	c6Vlbj7sOh2uf56owW5BrNV6hiSUISwsJ4FsCvucFqVsUu1O7kx0ltOHB9XXj44QItO+2NM2Elf
	xd1l8FDAEHgaz4/geGo3C04kyFbJfopRoKrF2WJMrbrnxZPrBWKhapTAsVwIPswWcCQMAGNL10p
	5cUdAh1E3lBLkQqDqyb/NFONLy/qf/m3weR9lkp7mIqVFnYAAjlh+78A4E8cvB/p0NCJDRKAi44
	1mJi4Uy1H7wPrh4U5md0jz6dADkydaiX59YVxUc/5RFIIDSvJ/GH7s77lKs+mtZ76W7+hqDuNdh
	xSFycNUhU/l6fVUrSonxJNiiziCHcSq2oR0rg+Wnj7mNE+I6K7qPN9PdDbzSNGkSqrLWr23xYrm
	VxJxlyerSKjSgLwnrIP0KOcSvKC8E/Utyu0qJz29l9FOytwShx6I8SwE9nzjXrpfqUrcT9CZVHG
	RSGs/LcAe282+lQ0p/MJQ504zJUvb2tVICqtiKlrL9xLpfwx6tjXRGl0j0qe6Z+6tVQ5g+sw4
X-Received: by 2002:a05:6402:3712:b0:6ba:2f01:8113 with SMTP id 4fb4d7f45d1cf-6be65e4085emr3085545a12.16.1796890679513;
        Thu, 10 Dec 2026 00:17:59 -0800 (PST)
Message-ID: <e61ca481-f412-44d6-bb7a-76eb3dda4bcd@suse.com>
Date: Thu, 10 Dec 2026 09:17:58 +0100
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
 <4df77025-33df-4dfa-bc1a-90d28b4525dd@suse.com>
 <b5b9203d-e1cb-4fec-886f-da0fac194aad@suse.com>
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
In-Reply-To: <b5b9203d-e1cb-4fec-886f-da0fac194aad@suse.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------xU6Zjwg00JqJC9bO6ZvJmQn8"
X-purgate-ID: tlsNG-4011c0/1796890680-52ADCCFC-AAC17570/35/110847
X-purgate-type: clean
X-purgate-size: 7164
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------xU6Zjwg00JqJC9bO6ZvJmQn8
Content-Type: multipart/mixed; boundary="------------6IPo9GVge04yQb9iDIOB0Jyn";
 protected-headers="v1"; hp="clear"
Message-ID: <e61ca481-f412-44d6-bb7a-76eb3dda4bcd@suse.com>
Date: Thu, 10 Dec 2026 09:17:58 +0100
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
 <4df77025-33df-4dfa-bc1a-90d28b4525dd@suse.com>
 <b5b9203d-e1cb-4fec-886f-da0fac194aad@suse.com>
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
In-Reply-To: <b5b9203d-e1cb-4fec-886f-da0fac194aad@suse.com>

--------------6IPo9GVge04yQb9iDIOB0Jyn
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTAuMTIuMjYgMDg6NTIsIEphbiBCZXVsaWNoIHdyb3RlOg0KPiBPbiAwOS4xMi4yMDI2
IDE2OjAxLCBKw7xyZ2VuIEdyb8OfIHdyb3RlOg0KPj4gT24gMDkuMTIuMjYgMTQ6NTAsIEph
biBCZXVsaWNoIHdyb3RlOg0KPj4+IE9uIDA0LjEyLjIwMjYgMDg6MTUsIEp1ZXJnZW4gR3Jv
c3Mgd3JvdGU6DQo+Pj4+IEBAIC0xNjI0LDE3ICsxNjI1LDI1IEBAIGludCB2Y3B1X3VucGF1
c2VfYnlfc3lzdGVtY29udHJvbGxlcihzdHJ1Y3QgdmNwdSAqdikNCj4+Pj4gICAgc3RhdGlj
IHZvaWQgX2RvbWFpbl9wYXVzZShzdHJ1Y3QgZG9tYWluICpkLCBib29sIHN5bmMpDQo+Pj4+
ICAgIHsNCj4+Pj4gICAgICAgIHN0cnVjdCB2Y3B1ICp2Ow0KPj4+PiArICAgIGJvb2wgcGF1
c2U7DQo+Pj4+ICAgIA0KPj4+PiArICAgIHNwaW5fbG9jaygmZC0+cGF1c2VfbG9jayk7DQo+
Pj4+ICsNCj4+Pj4gKyAgICBwYXVzZSA9ICFhdG9taWNfcmVhZCgmZC0+cGF1c2VfY291bnQp
Ow0KPj4+PiAgICAgICAgYXRvbWljX2luYygmZC0+cGF1c2VfY291bnQpOw0KPj4+PiArICAg
IGlmICggcGF1c2UgKQ0KPj4+PiArICAgICAgICBhcmNoX2RvbWFpbl9wYXVzZShkKTsNCj4+
Pg0KPj4+IFdoeSAvIGhvdyBpcyBpdCBzYWZlIHRvIHB1bGwgdGhpcyBjYWxsIGFoZWFkIG9m
IHRoZSBwYXVzaW5nIG9mIHRoZSB2Q1BVLXM/DQo+Pj4gVGhlIGZyZWV6aW5nIGRvbmUgaW4g
VmlyaWRpYW4gY29kZSBuZWVkcyB0byBoYXBwZW4gYWZ0ZXIgdkNQVS1zIHdlcmUgcGF1c2Vk
LA0KPj4+IGFpdWkuDQo+Pg0KPj4gVGhpcyB3b3VsZCBtZWFuIHRoYXQgdG9kYXkncyB1c2Ug
Y2FzZXMgb2YgZG9tYWluX3BhdXNlX25vc3luYyBhcmUgd3JvbmcuDQo+IA0KPiBJJ20gaW5j
bGluZWQgdG8gdGhpbmsgdGhhdCB0aGUgZnJlZXplL3RoYXcgaXMgYm9ndXMgZm9yIHRoZSBu
b3N5bmMgdmFyaWFudHMuDQoNCkkgZ3Vlc3MgdGhpcyB3b3VsZCBtZWFuIHRvIHBhc3MgdGhl
IHN5bmMgcGFyYW1ldGVyIHRvIGFyY2hfZG9tYWluX3BhdXNlLg0KDQo+IFNlZSBhbHNvIHRo
ZSBvdGhlciByZWxhdGVkIHRocmVhZCBbMV0gKCJndWVzdCBjbG9jayBkcmlmdCB3aXRoIHZp
cmlkaWFuIGFuZA0KPiBoYXA9MSIpLiBTbyBwZXJoYXBzIHlvdSBhbmQgVHUgd2FudCB0byBz
eW5jIG9uIHRoZSBvdmVyYWxsIGNoYW5nZXMgYmVpbmcNCj4gZG9uZSBoZXJlLg0KDQpZZXMu
DQoNCj4gDQo+Pj4+IC0gICAgZm9yX2VhY2hfdmNwdSAoIGQsIHYgKQ0KPj4+PiAtICAgICAg
ICB2Y3B1X3NsZWVwX25vc3luYyh2KTsNCj4+Pj4gKyAgICBzcGluX3VubG9jaygmZC0+cGF1
c2VfbG9jayk7DQo+Pj4+ICsNCj4+Pj4gKyAgICBpZiAoIHBhdXNlICkNCj4+Pj4gKyAgICAg
ICAgZm9yX2VhY2hfdmNwdSAoIGQsIHYgKQ0KPj4+PiArICAgICAgICAgICAgdmNwdV9zbGVl
cF9ub3N5bmModik7DQo+Pj4+ICAgIA0KPj4+PiArICAgIC8qIFdhaXQgbWlnaHQgYmUgbmVl
ZGVkIGV2ZW4gaWYgYWxyZWFkeSBwYXVzZWQsIGNvdWxkIGhhdmUgYmVlbiBub3N5bmMuICov
DQo+Pj4+ICAgICAgICBpZiAoIHN5bmMgKQ0KPj4+PiAgICAgICAgICAgIGZvcl9lYWNoX3Zj
cHUgKCBkLCB2ICkNCj4+Pj4gICAgICAgICAgICAgICAgdmNwdV93YWl0X3NsZWVwKHYpOw0K
Pj4+DQo+Pj4gQSBiYWRseSBiZWhhdmluZyB0b29sc3RhY2sgY2FuIHRyeSB0byByYWNlIGFu
IHVucGF1c2Ugd2l0aCBhIHBhdXNlIGl0IGRpZA0KPj4+IGFsc28gaXNzdWUuIFNpbmNlIGJv
dGggX2RvbWFpbl9wYXVzZV9ieV9zeXN0ZW1jb250cm9sbGVyKCkgYW5kDQo+Pj4gZG9tYWlu
X3VucGF1c2VfYnlfc3lzdGVtY29udHJvbGxlcigpIGhhbmRsZSAtPmNvbnRyb2xsZXJfcGF1
c2VfY291bnQgYWhlYWQNCj4+PiBvZiB0aGVpciBjYWxscyB0byBfZG9tYWluX3BhdXNlKCkg
LyBkb21haW5fdW5wYXVzZSgpLCB0aGF0IGFsc28gaXNuJ3QNCj4+PiBwcmV2ZW50ZWQgdGhl
cmUuIEhlbmNlIEknbSBub3QgcXVpdGUgc3VyZSBpZiBkcm9wcGluZyB0aGUgbG9jayBlYXJs
eSBpcw0KPj4+IGFjdHVhbGx5IGNvcnJlY3QuDQo+Pg0KPj4gRG8gd2UgcmVhbGx5IG5lZWQg
dG8gZXhwZWN0IGEgYmFkIHRvb2xzdGFjaz8NCj4gDQo+IEltbyB3ZSBzaG91bGQgbm90IGtu
b3dpbmdseSBhbGxvdyBiYWQgdG9vbHN0YWNrIGJlaGF2aW9yIHRvIGdvIHRocm91Z2ggLw0K
PiBhZmZlY3QgdGhlIGh5cGVydmlzb3IuDQoNCkluIHRoaXMgY2FzZSB0aGUgcXVlc3Rpb24g
aXMgd2hldGhlciBhbnkgYmFkIChpLmUuIGEgY3Jhc2gpIGNhbiBoYXBwZW4uDQoNCkEgbWFs
aWNpb3VzIHRvb2xzdGFjayBjYW4gX2Fsd2F5c18gYmxvY2sgZG9tYWlucyBieSBqdXN0IHBh
dXNpbmcgdGhlbS4gU28NCkkgZG9uJ3Qgc2VlIGFueSBhZGRpdGlvbmFsIGRhbWFnZSBkb2Fi
bGUgaGVyZSBieSByYWNpbmcgcGF1c2UvdW5wYXVzZSBjYWxscy4NCg0KDQpKdWVyZ2VuDQo=


--------------6IPo9GVge04yQb9iDIOB0Jyn--

--------------xU6Zjwg00JqJC9bO6ZvJmQn8
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsaYDYFAwAAAAAACgkQsN6d1ii/Ey/i
CggAlB9oXEWbOnmVjY1jddqr/KPTREzfSUBZSCIrNOOAsIceWGrxXq0UsBUOwzdg9/8XYKRN5yGb
NV2XxE2tpS6YSVLzTdkuoYAvF7BaZgFsbj8U9WdEd+bkFyJa5l+2IVA/Wpq8p1mx4DdzRccNUyYE
zrGDx8HyU/fFtWEA52hv6ALWa7PHXvBdwg74v86ihTc8KGDAA3kYq+NhKDoNZeoU5+6XzrGndt73
rixxAtirKmu6KVyrBAV5/904lXt+3zBpw6whieBLSrXGcMU+hbFTYaS/ytn4e9dpY8N9d6Hl7mr3
l0tzO52yrvV6t2rnPBj/F3MU+WhqbUMqn+0YciaM6Q==
=PKCl
-----END PGP SIGNATURE-----

--------------xU6Zjwg00JqJC9bO6ZvJmQn8--

