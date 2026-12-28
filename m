Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA692606A698
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=pg+rw0oT
Received: from list by lists.xenproject.org with outflank-mailman.1551688.1723440 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8bj-0006cP-WF; Mon, 28 Dec 2026 11:09:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551688.1723440; Mon, 28 Dec 2026 11:09:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8bj-0006cH-TE; Mon, 28 Dec 2026 11:09:39 +0000
Received: by outflank-mailman (input) for mailman id 1551688;
 Mon, 28 Dec 2026 11:09:38 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xi8bh-0006cB-Sv
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 11:09:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi8bf-005uFx-Oe
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 12:09:35 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b324368-e002-0a2a0a5209dd-0a2a4504a8d0-26
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 12:09:35 +0100
Received: from [74.6.130.123] (helo=sonic316-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b32436d-b57f-0a2a45040019-4a06827ba3e7-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 12:09:35 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic316.consmr.mail.bf2.yahoo.com with HTTP; Mon, 28 Dec 2026 11:09:33 +0000
Received: by hermes--production-ir2-7c4859dc89-7fxqz (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 8ace1f66db9ae2a848210cda62efd227; 
 Mon, 28 Dec 2026 11:09:29 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:To:References:Cc:From:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1798456173; bh=h4YXDGIQ3arF56sgFoiTzSUNq3YGWM/cmhSUGoQDbmQ=;
 h=Date:Subject:To:References:Cc:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=pg+rw0oTDjp+FY7l38v/pgvkCaOGJwLe3r+Wh2OJfyfj4qaitC32GqLEBgAcBV4UDYXKHiwAAuj
 oh41woO3mloXgT18tDWPsCNKJcXJRWNnjumDreRuSxQhy9oqAAE/a+YZQbNcYz48F3A1dZe9iNnYU
 x9FhykBqoKvi3hsRUNrIQezG4gtsFxlecZrBLqxstV1faL/jcpGrfjBcwRJsYya9mLikprEKbg1j9
 jZZuOYvDLvG58ZiuW5CGc89OaE/+sTvNTTEFXNt8KFhweOLhQngTFJUyg3PyPghjEoQmabXBkbe3F
 U0YRgP/7Eh9x2dhzDI0PjD3cziBANvdN7guQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798456173; bh=/XcP6Ch9nIKtzmpm74dYjfmCye9UYGbkXOXAHyMsdtp=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=ShKr859LMPWf+kXJmf/doFKgaM7
 VXwqg3iuU0vPbS5k/I3iyVMpCg96uDwhmcL9872ecPmUguEdYALax5WQFlsqqHgIBe8VUEAfe1N32
 x1mDep5ySDd4dfQ+wdKpC6A/jeWm0ZCj0cN9l93EPYzK2akM7vy8JLap/R7AHxSgN44ugEpzhbtsO
 UEYXiotImRXTdUi/2CGV8xuxn/Ehvy/R5ZkuXDlFcViVJT9AMOo01p4qWPmsBHpq46bVIqVDKQGT8
 4WVd+e4tvUoZ7FNrcwhZHfn+ePj3mOU4pTMCsv4Yg15/BjquuoFIcKVCnq6tYDUsWiLmWGV08SuiI
 Z5pyEjw==
X-YMail-OSG: p2t7oicVM1nDyGB40S2jtZJ3uoLJrdU0_sjwyB6swYfiGLUHaPS.y09Gp6jl2Iy
 ks86QHDLu.G83zIzU0QZZUuzb84qeVRoPRL50dhQfNcJgAD0JLNN7d0Dt_lgqc_2LqUodf8h7qVZ
 5fAH05sd8hYk92SGJWbjQ8ndBH9f1sfWKqJcaryTpROl.RAk_lS9mgP6MkMNf.FOPH7XVjgrWkNl
 A_UO3cdQdjKdSX2_p3AczCgv5lr3WshWfgLxI7la9Qz9NFbPCDGcRoYOQLCUXyRZ_UhLM3.qyf6F
 bx6_OVBIulcEwCzfX3AZMD3FCDtYIHJklT54Yu20UycE.Y2z51p3fwUt.0fymQQtZchWxsUwsjMD
 VUeXLaFAQt1meIbXKifBq6fj_o722Odf70btLMdEqB._nJArFZztotyamxiP4hyfgKQ6vuzMWffe
 aAqhWmShMze3dq8gq9YXz99hutoV5Fw4.RrVnB72utgMmwHr086.vnzH_2BxSklZlX3K1BCJ3kIO
 ubbt2DltIOwlSjBZUYtW29zGNColNo5xuK2xbM_jX9ghVrErM6.WTpFaRJ7NLGmGHmH7VT.IYEOw
 iGmnOnEEN_p9fz5R5pDEoOIck_1RMQfT1cnJe00.x6SWePf73GSPpYUBIb9nrNHZt1nD5GiY0li1
 955tIDs31he72QuWXXW.bWEhTNggu2SX4mt0NmZSzQv4jaBhRHnTh9fML_7IQ65EXSdoD4ydCMYM
 VU4aeCCMkkSzwd6fGNkjizkIlAQoBfT1msjWgWHhzXbKRyUjRkmEm0GMBAT6WvbaBiMiMvbvu0mH
 RD7jqTdF5G6NgOSKcZzFnre9VUqIlyME2aOs4MC3dLu5CzQp._5Z97H_.VI1BIONYhPTD8AxFO4c
 HJnAJcGw7FxOZtVyaP7sUhuIoa7.3oskJqu7X5oH8AevUDjlJivgE9Ml_KS.S7hmalHFjOB66Wzj
 yhTvh_BU3fQIUezqDmBZgnlwsupc2gK8yuT2ThB6JYD2CYiFpSYJlvN_6.kumuzLeCTOvtKqDBN0
 F4RTgRjeyDqosuaLrp8S4dJ1j5b0nUEvWaH.fT0DsgIdN1rPsB2adoXkIMVUHVK.pYLtMMxXSLxP
 1QweHrxbywpf6Wj9JsU3Imf_pYHZI3weFd6g__bwkrJDzuKX6XoRxbb37kxEIfUliirj1dINaAVh
 DfGKy_lKVbk2Ga.RUG1DtwyNkBYcC96_9Vs57O6SJp62IDpU5gRJb25R1okRV0pYdT_IPo_OunCT
 yCSSN1NCFWY_LG1CpcqfxyvSKOUfAX9nxX0IPSTFVTFKvTLyLXZBwZhA4yJNA6X96U8_8MNXPuSr
 zrCwEkFP.pb4r_tXt6CuYCOWtKDPltsQB_SP73omdBPGkifWqVVg12zHXSA3QMlVQiuanw.H6rsY
 waMdzpFgjxbLgO04Fi8KQ.KGVWEhiDs2nfD07.qIZ1G7kk58DlMkfLOxcyW0itDlwH1RJJFNZNwp
 hiQsRSdM3FW5e28MfhbVGJiFJQrg2dZutKikaPDgt5nnCaP0h3ZLg3WdyJ3.8WUcbP9JLpZ5o7bW
 Y3Ni7vAc0fjuDZybFPVZPko5iBPY8QLQbXxslNti_aZWPo4wezODt44YDRtu_YVcYZpNfa1pf89x
 E7qlnC2gm5jj90emk5Gn9kdpbenAPeOocWfedlA_W780PFW7rwaY9_W3YiQI7lqiV9Ys8Pc4EjLV
 YuK3yw8mKqRB5KxjqpxmxBtvRf5Ji62cfa2gqzqrmech0in8os7fR7CGyIBpeSZrsDq5RKAKBa0m
 F2NCM7oUBp.2rD.1UmD8rCBxHE9aQ9xQoVn4StulUkyPKWEVd_PtZST4yZZ7QSzLpMOMYvWJsmww
 .Lvsiqza9uxZFqOj0LcVUXBhfuOZcHWwkk_7av_suuSEX4.7Fua6uywrKhF81IMJZ_12JAKWneBo
 _WrFoTmcKFC8KbumnEdfR8D7sm84sv9pXGDQdqbD1Br1H7nXxJHI31hofyiNlrvnXsbUZRuYlrxG
 2XCesNLKuyl0wq3nFFTXqW1Ohb0CnV9qTzjr7.ld..Xs8nFL1Cf_gxs7qA9Dxg7XDd1nEMWydlzb
 jD.Fq6XovuwtOk9k.nG_3xf1y4zFjDf9zOM.VoRVUDKPIA2L2nEFRdFLo0o64_b7nw6c4Ox5L03D
 lOss4ICheY4TJXGJXswhIloP8KhPFQC4.1c3nwWWmLX2Vea6dRcRODT4tYv95jtpPfkuW86UMjuE
 aa6cYBss5b.h21VwCmn.JGzQ9NZJ70VE17kAyy4R.En4dE7WlUTu1VA--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: d96287d5-7141-4710-bb3b-b9ff8f538144
Message-ID: <dde063b0-2147-4f1b-8b1b-877fecbd339f@aol.com>
Date: Mon, 28 Dec 2026 12:09:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] efi: Ignore authenticated-write attributes of the
 SecureBoot variable
To: Corentin Oparowski <corentin.oparowski@vates.tech>
References: <1798451227.8631fc262581453bbf619ec5b2062170.1a2bc0becce0005ffa@vates.tech>
Content-Language: en-US
Cc: xen-devel@lists.xenproject.org
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <1798451227.8631fc262581453bbf619ec5b2062170.1a2bc0becce0005ffa@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ebf023/1798456175-502E4B50-39B00183/0/0
X-purgate-type: clean
X-purgate-size: 1843
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 28.12.2026 10:46, Corentin Oparowski wrote:
> The Secure Boot state is given by the value of the SecureBoot variable, but
> init_secure_boot_mode() only trusts a value of 0 (disabled) if the
> attributes are exactly BOOTSERVICE_ACCESS | RUNTIME_ACCESS, as listed in
> the UEFI specification.  Otherwise it assumes Secure Boot is enabled.
> 
> Some old firmware additionally sets EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS

Nit: You omit the EFI_VARIABLE_ prefix in the first paragraph, so for
consistency it may be better to omit it here as well.

> on SecureBoot, so Xen wrongly assumes that Secure Boot is enabled.  Tested
> on a Dell Latitude E6430 (attributes 0x16, size 1, value 0 with Secure Boot
> disabled in the firmware setup); other old firmware may be affected too.
> 
> The authenticated-write attributes only control who can write a variable:
> they make it harder to forge, not easier, and say nothing about the Secure
> Boot state.  Mask them before the check.  This covers both the
> counter-based attribute seen here, which UEFI 2.7 (section 8.2) deprecates,
> and its time-based replacement, which has not been seen on SecureBoot but
> is equally harmless.
> 
> Any other unexpected attribute still results in Secure Boot being assumed
> enabled.  This includes NON_VOLATILE, as the firmware recreates SecureBoot
> on each boot and a persistent variable could have been planted.  A value of
> 1 is still always treated as enabled.
> 
> Fixes: cb41b4ce14a9 ("efi: Add a function to check if Secure Boot mode is enabled")

I'm not convinced of Fixes: here, as I'm uncertain whether the named commit
was flawed: If it was, i.e. if we're required to deal with the two flags
potentially being set, why would we not also be required to cope with
EFI_VARIABLE_ENHANCED_AUTHENTICATED_ACCESS?

Jan

