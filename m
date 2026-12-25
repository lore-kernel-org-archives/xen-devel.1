Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D0CD606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 13:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZv+dyQM
Received: from list by lists.xenproject.org with outflank-mailman.1549802.1722941 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh5b0-0002hr-D1; Fri, 25 Dec 2026 13:44:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549802.1722941; Fri, 25 Dec 2026 13:44:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh5b0-0002hk-AH; Fri, 25 Dec 2026 13:44:34 +0000
Received: by outflank-mailman (input) for mailman id 1549802;
 Fri, 25 Dec 2026 13:44:32 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xh5ay-0002he-Ka
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 13:44:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh5ay-00EN0B-1a
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 14:44:32 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2e72e8-e002-0a2a0a5209dd-0a2a4503e358-38
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 14:44:32 +0100
Received: from [209.85.218.51] (helo=mail-ej1-f51.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2e733f-b64b-0a2a45030019-d155da33dd29-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 14:44:32 +0100
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c598afac7ebso465392666b.1
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 05:44:31 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f292csm542632466b.31.2026.12.25.05.44.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 25 Dec 2026 05:44:31 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798206271; x=1798811071; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tVIA1mB7O7poNS9+o+Vyj1yt4sRgQIk9EFNtgwAYOp8=;
        b=hZv+dyQMWqBU8qWyq9e7oqfZlKctmr2i70OEtC8bGYNm2boXZGUiUgFGkh+vacXj6t
         CazP1NIGJSDVA4Yc1BsoAZxMt6hl0gzxmAeuLFnk+BXtzpH9AsZKWJUYGsnx78AByV07
         Cw+1OS3yrxGzbwQLijtSZT/3uBj0AnXI1/hjRBZ2O6azW7UetA6slXKfRenGWKTluKw5
         xrm1ahyJ1R1FkYJRu4PRVBuZPuyUt6WK+w3fmvAjiOXpPOczN8qpKzM/w65Ou97FZSws
         FzDRbggKC2kq7i30iUafuWsZo1T4dDKH0J/E3VLvxCiZAL6AqXToIhaTLGhoXb+d5YPW
         VGlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798206271; x=1798811071;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tVIA1mB7O7poNS9+o+Vyj1yt4sRgQIk9EFNtgwAYOp8=;
        b=PJZmv3LRWb/RgI9+G3aLYzNdj7KLAr8cBAOP8nN0yR0q7jYCdcAhKrA0/LySMGBbRj
         iVJhcJQ9sT3wkSWX2uuo/5ciW+hr1/8jKorq5ZYn8IZg5o+4b6Gw4BiMYEPmKEQ0cZlI
         SolmlSAF/SyMjAnDv27NcI1MUAitDCkeef4aS0kk9OvlJXZIzfOgHchAY35ZGNRXOTEe
         oUGmAloCt/LW7N7NG7XT/5olkCoYESjoBp9o55iirLl+vZNeWqzRiXvZWC1c4gtUxU9K
         SVls0c3cyh8+FaiDKtcEay6f4qJ724/KEptB6mJsAHQ2SDAUXMwGku6yruY3GdJn/n/p
         CGPw==
X-Forwarded-Encrypted: i=1; AL+hErHpQi2NhbfaydcPIhyLlIne4fHiW0CLko81jm0Ev9nuk4p1Q3U7huDSo2Rf4tHRA+2eC7G+C5nPOYs=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGobNOENXzmZJFRp49JyaELkT5vYH5UO1IcgjplW4pMjEWf2LuZ
	htRmq2b1NHzrcj3NQ0MhPWOKGBbiNh1czOPId2IEqfsbNYMLfYMPB6Zp2xrlsw==
X-Gm-Gg: AZFdTZdxUfpD5sZwHWzCp6fXigyABO1f0hEXhKpd8046uVh680PCftX1pjrspcXwpnp
	nGyhA8eAePZeY4qSq/GXeSmw02pnI6WFHnB9YiCLweCXbUCaeHFShk2YMAg6kmt5FbmzdPGoWlC
	ar+0yblLEbszJKkk5s/J62qgjeVRKdNkZmYMlnsD2yM4k8FHL0sPVV/WWuheX/72LY2hsrKJFku
	QoEZEOdNLAl643oi6i+GPEODwIWObQ33emPXPDlCML2VX71NtEsRnp0GoQfZCVOb+aseNErZoTO
	2wA3eBK5GYuYfBgzaymGTp5yWbGGaMwFaNgXlIbfofnPtLr/8OCHghpgxrLhD1pn9/Y0X/RTSgv
	Q2Mru2YxWHsXNZEE4K6IzsiMCHBfJ2YyT7RXU9Go5iyD4+pW32eangHNsgMuc76FLxQS0I44air
	g5qcTsWYB4oq9TGZH7Mthzcq3HH/W8sK5gE9jJX8GVXfCleACPh7yRgwsfdjgCnhDfBDpA53iHl
	qGKcHJShF/p5U5WbolQEd1pPBTaybYJWF2wBfHKErrOb2aKwExVe0G3NSjP9rh/4bwzLgIPOC2U
	BVe41xcfH1vXHxsMQVjH/2DHYnh7MYqoO1cDI5ZZOyLR4Eq0UdnUpyXPmT0SiikpcVqlE+t3iVi
	y8L1FV3VJqB9PB2X/zyc8fCk=
X-Received: by 2002:a17:907:72d0:b0:c59:9ce4:d701 with SMTP id a640c23a62f3a-c59ea961098mr595355066b.49.1798206271353;
        Fri, 25 Dec 2026 05:44:31 -0800 (PST)
Message-ID: <cd6ce46f-cf6d-4360-a33c-3913a255885c@gmail.com>
Date: Fri, 25 Dec 2026 14:44:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] xen/riscv: mask old value in _generic_cmpxchg()
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>, xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>
References: <179818170345.483489.16704613739660927601@otcaix.iscas.ac.cn>
 <179818170345.483489.16038455864914506336@otcaix.iscas.ac.cn>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <179818170345.483489.16038455864914506336@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-33051d/1798206272-31D4787D-5E1DA9FC/0/0
X-purgate-type: clean
X-purgate-size: 1073
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/25/26 7:55 AM, Yang Wang wrote:
> In cmpxchg(), a negative signed 32-bit `old` value (e.g. (int32_t)-1,
> also reachable through atomic_cmpxchg() which operates on `int`) is
> sign-extended when converted to unsigned long before __cmpxchg() is
> called.
> 
> On RV64, _generic_cmpxchg() zero-masks `ret` with `mask`
> (`GENMASK(31, 0)`) inside the LR/SC loop, but passes the unmasked `old`
> directly to `bne %[ret], %z[old_], 1f`. Because the upper 32 bits of
> `ret` are zero while those of `old_` are all ones, the comparison always
> fails, nothing is stored, and the returned `ret` equals `old` after the
> cast to `*ptr`'s type, silently fooling the caller into thinking the
> exchange succeeded.
> 
> Mask `old` with `mask` when passing `[old_]` to the inline assembly so
> both operands of `bne` are consistently zero-extended.
> 
> Fixes: 51dabd6312ce ("xen/riscv: introduce cmpxchg.h")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
> ---
LGTM:

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

~ Oleksii

