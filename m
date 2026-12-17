Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C80606A329
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M5KWAegF
Received: from list by lists.xenproject.org with outflank-mailman.1536562.1716619 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6li-0003y4-Gq; Thu, 17 Dec 2026 08:23:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536562.1716619; Thu, 17 Dec 2026 08:23:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6li-0003xx-D8; Thu, 17 Dec 2026 08:23:18 +0000
Received: by outflank-mailman (input) for mailman id 1536562;
 Thu, 17 Dec 2026 08:23:17 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xe6lh-0003xp-FZ
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 08:23:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe6lg-006JxM-SV
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 09:23:16 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b239bee-2eae-0a2a0a5409dd-0a2a45079a78-12
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 09:23:16 +0100
Received: from [209.85.218.46] (helo=mail-ej1-f46.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b239bf4-b4ea-0a2a45070019-d155da2ea88e-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 09:23:16 +0100
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-c5588e01920so161246666b.0
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 00:23:16 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8064d7f8bsm2595894a12.31.2026.12.17.00.23.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 00:23:15 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797495796; x=1798100596; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+6h/SDAUFttdonpOteUaD3+z1FVYrM7KCl6OQ8uSgk=;
        b=M5KWAegFv7cTErJDFSluU4vYNjBaPIUuAHbjVPwX0323DlS/8zCqoEM2HNZs2fIp+/
         ffGGU/OjcXcGOkEh3TBrMUIAucrcCkQKkqGP1bVRnGMYTGJU4VCeSZmCCpFgedaKO8d0
         d7pkHg07YDS5PmlZ+zxrVqkmEP6jf9cwyoz7HeiTxsJLcUkouik5mBHCODSnwHFjssOt
         DY+mWFKftLgI8XyjTfU3JWW3pAqsy9RoFfEu03JAiqhoTgyvr2PnDt4ffPt1FPHnAtJy
         e/tGgOP4lymqO6nCkSJO1ciPIY3jgaQYIj1r2iknKIE2uK48CQdpW9HbPyE0qcJ1PWL1
         JHmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495796; x=1798100596;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+6h/SDAUFttdonpOteUaD3+z1FVYrM7KCl6OQ8uSgk=;
        b=yglx13C4bIFBLhatlCZAWQt9TVOR07Tnu2ryECoFOvUjQHcoFrafwfrRRJiDX9sXws
         oN3TTp4V7ZjaRb7DILzQ+hpLImSmc5MgTlEFFZcjpEC1EVdmTAGu8hDoUaaVssPu4XcN
         T/eHERUZur34Da6t+6bdV8stTJ3xAEK6oHWBonc64jJWgHTvtlU0peal8ehPDpIH3u5Z
         iPRfafrd6zC+WkoYmMiY8EaVHRsIlWp/QpIG9lI64oZXRq8Ebguc3TLbFrJXs9bIiD0J
         3/MsSiE+w1xr4tD3T0FLG6BlVri2bhTnJsmEqS0XjeC4c3s/beok5KVFb5KkYiK+RMy9
         9s4A==
X-Forwarded-Encrypted: i=1; AL+hErET+p+K20CZMwIrryiQGZ7K2coPTluX4mRvo2blTwtJjL9BH/N/Ip+dJS0gga7CazhfW8RLWORWOHQ=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFuGnfCMjlleBW2EKO3sfoe9KM8a6NtYAezsmn7Y7CJ3S420ABU
	nVLYD6r3SPsH384DiyJPngCrp7WbuUdrmgleZ1Dysz/cpFCFQm25Qa2w
X-Gm-Gg: AZFdTZf0+UhpUWeiqA392TnmiFwBfcZsxNlF4ezYjHnpwBWPLup46e0wJppoX30USKL
	xkHaEFZ1u7sTOQkFyVavlhKNlvMrABE8lxF9bIkkzRf05DASiPtZmWfYTmEwGFLRuaBgOVT80fV
	Q9wlBaB/9DwqnrNzRUr/gr9tgKxaA5qnQn9H27wUb0Kt8Tu2yRpJDwmL8jt2nIG6MAJylfPxOGR
	A9kFbdxfjBEC4EChpeVOvct36xVWsJti9U/ZsBsMmGali29Gw3M/NxrsiaovTTWOmEO+0BNQJ9X
	n+4Sn3xQo8TUXbqECZe0NO0aJEuXYPRXMm4uNv/y3Gql3Tx17fAQJFWB1YjuEhlQoFyB/RcEjcQ
	ftrG6UpCJClOYvQ5dYBZY1WP08SB43Pxj13wyytLb4n1EUqbxTJU7nrIoUVNa4gJpTpeCz11ZOm
	zEzVXWlf/GqbbTBJUBeqs80QQdy7Dl7KOJGBKE/b28XgdYJZtlMFN9GW4yAoTtANQq/f8oOzu3K
	nOy3FPYeWPVDSw8GPJu5krL7TcQQTyKzqBGHbenqhZPhz30mvvO/uN2iQotMgm9o/Zy8xrgeh4R
	ruN3MoNXgzDrbJBMv4eTavQIiMhEvuLsSi3/qYfEr4jVVbOOCnl4/UufCP0mKfKZgiA/IZ3sdR6
	tSeX9A4ZtE5zkeLpFutlJkjs=
X-Received: by 2002:a17:907:3cd2:b0:c55:64aa:921a with SMTP id a640c23a62f3a-c5690fbff8fmr184265766b.3.1797495795926;
        Thu, 17 Dec 2026 00:23:15 -0800 (PST)
Message-ID: <b561dada-ad94-4440-ba95-82d78b5cf26b@gmail.com>
Date: Thu, 17 Dec 2026 09:23:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xen/link: Move SCHEDULER_ARRAY into
 .data.ro_after_init
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
Cc: Jan Beulich <jan@xenproject.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Timothy Pearson <tpearson@raptorengineering.com>
References: <20261216183358.1823129-1-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261216183358.1823129-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1797495796-A4AC8AE4-8C5918EB/0/0
X-purgate-type: clean
X-purgate-size: 415
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 7:33 PM, Andrew Cooper wrote:
> These pointers are only written by scheduler_init(), and read therafter.
> 
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>

LGTM:

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>


Looking at this patch series and the two more which touch linker file. 
Don't we want to have common linker file for all architectures?

~ Oleksii


