Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 089E8606A329
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QUpVtYkG
Received: from list by lists.xenproject.org with outflank-mailman.1523359.1710166 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbuqK-0006a5-Dz; Fri, 11 Dec 2026 07:15:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523359.1710166; Fri, 11 Dec 2026 07:15:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbuqK-0006Zs-8s; Fri, 11 Dec 2026 07:15:00 +0000
Received: by outflank-mailman (input) for mailman id 1523359;
 Fri, 11 Dec 2026 07:14:59 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xbuqI-0006ZW-Sz
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 07:14:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbuqH-00Az1Q-Pz
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 08:14:57 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b1ba2e9-8faa-0a2a0a5109dd-0a2a450adf66-30
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 08:14:57 +0100
Received: from [209.85.208.54] (helo=mail-ed1-f54.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b1ba2f1-f2d2-0a2a450a0019-d155d036ec58-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 08:14:57 +0100
Received: by mail-ed1-f54.google.com with SMTP id
 4fb4d7f45d1cf-6ba12b00c76so604782a12.0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 23:14:57 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1?
 (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de.
 [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0985528sm50837466b.44.2026.12.10.23.14.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 23:14:56 -0800 (PST)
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
        d=suse.com; s=google; t=1796973297; x=1797578097; darn=lists.xenproject.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GmEpuUeWBQxUpJg65j74HVSvZbE1MowFIDR0ORrFo4s=;
        b=QUpVtYkGAWkWKOjIoMBfJ0cglCZK5ECg4mYonz5uq/axNs14phalQDLtT4ueacm91B
         qcLqMqcnpHfJKvVTdq4hAUZVr7+op+XkXbvAY5c95BBy1s4Hy1GeUcXanAbMyCe1AX6c
         yVeXA3RM4czKyVnbhjYleaAC5AJeP5YLx06keT5SLiNQbnowQ22boeD/u4L/FkvS6t6v
         h2TK21+8uaxnNxGlVOjEVxtQa9u5QcZf5nR6esKJyvLSr7bpbPo0lCh8VA6SQoAp44Kb
         N3ANkuZsg91vDIFxmFW7OMuWWym+4aUeHZYEgFr2tAT0y84OzjpNfZbsOEwlcr+eo6Zk
         Vx1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973297; x=1797578097;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GmEpuUeWBQxUpJg65j74HVSvZbE1MowFIDR0ORrFo4s=;
        b=1W1kTi9Gk57AKKYrH4RHPDsv7NRX8TNeuDBZYmuN8CDAgpjHs2SrEi4reWuly/Y0Ny
         uNiv7UfP1HVi0m/uG52zujrLzRMOnq256G39fhnENUDPLR2/S1JQJv7dE+oNyOXbHASu
         VMAK8eWtCetUOXIWEYdcBECmPNMxYb9GZ8/vu6O5lSHWxaOy/kkulyA5vyeQxQ4M8zP/
         UuXtssSJVd3tiv2IMyvpWj+VoWcz6feKMCpcVjm7hO/jK5K7UmkfV5nDzKqQhRFSlTRy
         AnscxwbcSamuXUn1CjUhXSL48ZGvS76qjSKjCCo2g/hYGd1AYv5J69N5g/+SVpOEgv2x
         66og==
X-Forwarded-Encrypted: i=1; AL+hErE5JfmZ2wb4/vJtX6XnyGuIfJ3pcMoz7dmvmARZpt/dFCdv2DAfP7n2aYzg6j2VSeMVr+M9aaJ2Ksw=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHmjd0NbGJ4B7idmscQqu75S4NeDWcYFI2wu1cywjmRDOhJIknE
	v027vf8JI8wmPjWB3s/5+pC1XHAnGqinHYNh/2RBhgndCvuYkuZXOA/76uXx9s7IiKQ=
X-Gm-Gg: AZFdTZcyP+eIuyix6/MnaMkMjF0MhxseCfLt3Q8POpXx/UkCcG5ZaRrih8WAc/R7paf
	KKqEFWrR8Z8o/+VW/9Fqzq8LIs31hT0C/JKU4bkmAetes2vWLFvFlZskSLrBswJGyTQCjLyDLHi
	rlRL/zLbAQuwzv6KTs07sj31X67a6EBS5fITP2ntYKEJlu/j0ewjEwYrcE8EcbjM5t9C44Nyn3z
	D0JQsMNGBQPd31jjSd7E0PflpbQ45lTvOGfnz7xo+TZflJQn3toIfuDhXrahXAyvLvaRkcoOkYB
	g0a3saTbO1QHh8F4ikFSbkQGQLlbcbHK92LkgIIMC8MXXYlzkW05u596AOUXK6MLQjw+8zX+K5t
	wOMvvToO0krEovgvSYa0whGMBVL4TS6j/DPcTmUCUS5BC1JGOzzYWKqlvst+DiS58zEJuZHSgXC
	EmfkAoTpMyUyVLCPufnnWQEjylRLuhIHf/9Z9OKXGuXB56n6S0cc7g4PO1GVtuW5ceDKABef+rZ
	j0LnZoU6yo5adx845T4DWFuGZdZVNmf3Omnpy/nRlUH5ZqLZ8RzsbCAVzZR+Rq1rQG3Jar2+a/A
	tbWraWk5yfYapNhdAA4EYgasw60VF0UAQvR6ogbeBDJ2hMVBAvQ1hliza7b8wz/A9CFAOdUZWjG
	P3+eJgOy53O6YGLzrVOWU8dSfGmbV/rnBjcl6pSWZ+TCG7fPVqwg=
X-Received: by 2002:a17:906:7306:b0:c31:7495:e57 with SMTP id a640c23a62f3a-c55d1192dbamr110802366b.44.1796973296942;
        Thu, 10 Dec 2026 23:14:56 -0800 (PST)
Message-ID: <1ad0cfad-9ae0-40db-87be-6294726e84fc@suse.com>
Date: Fri, 11 Dec 2026 08:14:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
To: Christoph Hellwig <hch@lst.de>, Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 Peter Zijlstra <peterz@infradead.org>, kernel-team@meta.com
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
 <20261211070223.GB27360@lst.de>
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
In-Reply-To: <20261211070223.GB27360@lst.de>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------Zm2XGXq1ZXg099U4h3Znvei4"
X-purgate-ID: tlsNG-4011c0/1796973297-587CACFC-1DC07F3D/35/110847
X-purgate-type: clean
X-purgate-size: 5315
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------Zm2XGXq1ZXg099U4h3Znvei4
Content-Type: multipart/mixed; boundary="------------yvnf7yWgKl4sp80mRAJtBgLt";
 protected-headers="v1"; hp="clear"
Message-ID: <1ad0cfad-9ae0-40db-87be-6294726e84fc@suse.com>
Date: Fri, 11 Dec 2026 08:14:55 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
To: Christoph Hellwig <hch@lst.de>, Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 Peter Zijlstra <peterz@infradead.org>, kernel-team@meta.com
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
 <20261211070223.GB27360@lst.de>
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
In-Reply-To: <20261211070223.GB27360@lst.de>

--------------yvnf7yWgKl4sp80mRAJtBgLt
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTEuMTIuMjYgMDg6MDIsIENocmlzdG9waCBIZWxsd2lnIHdyb3RlOg0KPiBPbiBUaHUs
IERlYyAxMCwgMjAyNiBhdCAxMTozODoxMFBNIC0wNTAwLCBDaHJpcyBEb3duIHdyb3RlOg0K
Pj4gYXBwbHlfdG9fcGFnZV9yYW5nZSgpIGxldHMgYSBkcml2ZXIgd3JpdGUgdXNlciBQVEVz
IGRpcmVjdGx5IHdpdGhvdXQgYW55DQo+PiBvZiB0aGUgY2hlY2tzIHdoaWNoIHZtZl9pbnNl
cnRfcGZuKCkgYW5kIGZyaWVuZHMgZG8uIERyaXZlcnMgc2hvdWxkDQo+PiBhYnNvbHV0ZWx5
IG5vdCBiZSAoYWIpdXNpbmcgaXQuDQo+Pg0KPj4gVW5leHBvcnRpbmcgaXQgbmVlZHMgbG9u
Z2VyIHRlcm0gZGlzY3Vzc2lvbiBhYm91dCB3aGF0IHRvIGRvIHdpdGggaTkxNSwNCj4+IGdu
dGRldiwgYW5kIHByaXZjbWQsIGJ1dCBmb3Igbm93IGxldCdzIG1ha2Ugc3VyZSB0aGUgdHVt
b3VyIGNhbm5vdCBncm93DQo+PiBhbnkgZnVydGhlciBpbiB0aGUgaW50ZXJpbS4NCj4gDQo+
IFllYWg6DQo+IA0KPiBSZXZpZXdlZC1ieTogQ2hyaXN0b3BoIEhlbGx3aWcgPGhjaEBsc3Qu
ZGU+DQo+IA0KPiBJSVJDIHdoZW4gSSB0cmllZCB0byByZW1vdmUgaXQgb25seSBpOTE1IHVz
ZWQgaXQsIHNvIHRoZSB0d28gWGVuDQo+IGNhbGxlcnMgYWN0dWFsbHkgc3RhcnRlZCB1c2lu
ZyBpdCBkZXNwaXRlIHRoZSByZW1vdmFsIGF0dGVtcHQuICBTaWdoLg0KPiANCg0KeGVuLWdu
dGRldiBpcyB1c2luZyBpdCBzaW5jZSAyMDExIGFuZCB4ZW4tcHJpdmNtZCBzaW5jZSAyMDEz
Lg0KDQpJdCBzaG91bGQgYmUgcmF0aGVyIGVhc3kgdG8gbW92ZSBib3RoIHVzZSBjYXNlcyBp
bnRvIGJ1aWx0LWluIGNvZGUgaWYNCnRoYXQgaGVscHMuDQoNCg0KSnVlcmdlbg0K

--------------yvnf7yWgKl4sp80mRAJtBgLt--

--------------Zm2XGXq1ZXg099U4h3Znvei4
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsbou8FAwAAAAAACgkQsN6d1ii/Ey/Z
2wf+PyFtW2fx9A8wvke0v5eJwxZ9MaSSezqw8DoYu+Vv/xO48raDOqtSoOUddNyPwidXjVWipIat
po5HIIGpxR1ONeQDI14DmH0G3ecz6h/4jY/FaIwfiDZLRbChAT5JZBr8j9Dl1N1Y5rgEFZWwkVl3
xyTfpO49Cyu7P5C4XSbKUu+bdLAhFgzTjrelSqKvGuAZTkKMMxPqOM7lQ0d+noLL1+lBf07fvH0m
pM59spz2f5fSK1a+7XP2nXgcdRjOvoXSZLub5j5RRywlJjp3JGnLV4GMSclTTk9pmXgIuFJM/tdN
YUVhd3T+JO6ZsVPE6WD1eXVNrB6IC853XvYY7iqiBA==
=QNsn
-----END PGP SIGNATURE-----

--------------Zm2XGXq1ZXg099U4h3Znvei4--

