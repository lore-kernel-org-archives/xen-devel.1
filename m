Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 020CF606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SXhsaVbC
Received: from list by lists.xenproject.org with outflank-mailman.1552631.1724114 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiub8-0000SY-Lv; Wed, 30 Dec 2026 14:24:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552631.1724114; Wed, 30 Dec 2026 14:24:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiub8-0000SR-Ig; Wed, 30 Dec 2026 14:24:14 +0000
Received: by outflank-mailman (input) for mailman id 1552631;
 Wed, 30 Dec 2026 14:24:13 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiub7-0000SL-NW
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 14:24:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiub6-003Nyf-TR
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 15:24:12 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3513e6-2eae-0a2a0a5409dd-0a2a4504d484-32
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:24:12 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b35140c-b57f-0a2a45040019-d1558030d170-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:24:12 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bf3a271d7aso22347505e9.3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 06:24:12 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm1010923245e9.3.2026.12.30.06.24.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 06:24:11 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640652; x=1799245452; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wSFUkzuA4PRjcgT6WJ5ZOSkRcrcVftbz8QGoWS5WqAk=;
        b=SXhsaVbCXpoM0HK/7oNumwQG5aUaBMPAhfL9o6IoASq2lErEGq8APBSHDE5raCNBxA
         wPvGdtSK/MB2baEXtYeHHGq460auJOjbaJ0U4t7yYu88G60Ra73xQo7T4dI9P++zocbh
         oKqYYyZzKvif0XwNPxl8+Iw2NZh7dOKTF333oHn2qZpfwNiEXZ2USw3IlPINgQA7NMQg
         3xfVYNRyQdeejl5VtUQaCm5zr0W3xJsJlOiln9Brgkd6fgo1dkLPtzvyRVJqhm9vhcuQ
         cj7sE52SVXlqRQ/lDrlPWYpJbi4dUgExbTePEp850kDUhTwgIMrol6nR9Zy+pMYPdRY1
         dlGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640652; x=1799245452;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wSFUkzuA4PRjcgT6WJ5ZOSkRcrcVftbz8QGoWS5WqAk=;
        b=VyZTvE2cXe0qQKZoZLAuxa9Su97fIr64pNglUBvofSqeWZ8EgWtn18VsEBV7UA56m6
         d+ZBnmV90TViT/p8tzDA8rGeX6/VwRL1XYduDuEmbeN8BT0aJvXioh07ekBiuTDn9xUC
         yNvms0nB5SYrKv/cCXpo5j8eVgi9Q4QqTbLlPw1zZR//DfbQO2wj62oi6qVvk9jhq7L/
         pCZOhKcvdkqLHqgR4bSGaXgeHv01oZdkysnHF1YcVKp2czGELsAaZlnZMSAie3nCe+48
         rS2D7Y3MlnnUKKkyjNkhc0Kp1NtVKzLIWgLkbtOZ412dSLgRztNUMfl4yztAir7lX2EX
         RlSA==
X-Forwarded-Encrypted: i=1; AL+hErGCAZlkG0i+x3QsFPTJLlQBhOfI+JiKinu4BaqeJRC2MjG/Y5mZhmbyPLAAjR8JV0Bke/7VVh9LZJw=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFYdzMV9qWOgwSNU6OIJxqsImJ409mKfs5jEKM6HLgRmbmXbspN
	T8H8Ch+o+bQtRTtsdaLr6kRnuf836aG8XLgx6zRmrN7FCTh5NlEG6mC9kjwv8w==
X-Gm-Gg: AZFdTZegPKkk23lb5EbjSt9LTe/oCgIbcblerzS+N2Gr8M3ecd2/xWKm0Fa0JiKwjDt
	uvnB/1JJIKOu+ujoT2AOrXIzOVWW1yiUek5iPxTi5WIwySbPr6icYpNgWZhD5Kr8XhLmm+Ak4Mg
	wvQ6BbUOyxK1XjtozzL+txFv39D0MkfuoqFGqYleUdgo7TF6lmiytdLOclMkYwmnRc3GHm+H2k8
	Wsar4ZGEt44cPhVnkI3PIt7PJnY7OlldpQxdqCsMob/hWUAc+HWGtmPrtcomyTtuAIIume3ifxa
	2UOSPZy3vco4P+MLuG2Yta1xyRWMC8ZA/+xgDF67q20Z1PQ8BJkc5xL5ygptB/NRIrwcPezECAw
	vGixPHmT5TmUM8Rm2Tw2x2/LC1svopdep3NpV52fiBFX4g5k9zUDEO1o23A3bEvVDMdLTpfvxDB
	JvjWTd5OnKSOTvl3tCAXBuUdogy6EhYqVZ67KyH4qsEBQ6CVfjSYOd1tdU8Z/h5kzNV2EPCPBdF
	vbcg2JEnSNVwPMqLYeZE6W3PgcRTrXJkyC21u94iNleXpflQQ9I9gAbOrvej70vsf2GUirgF+Gr
	BUN4uUUMFnRaSx0+ZdR7LwIspGWoGuxROcsmHhxdMzBLR9vSCOD8LhPLCLub/n+7vzUWbpeMJeg
	FejHRCCWfB9yabiwbwr0smIacimcurbrqLGVWz8NmdhHT
X-Received: by 2002:a05:600c:4705:b0:4bd:b317:22e4 with SMTP id 5b1f17b1804b1-4bdcf85c81amr451556245e9.4.1798640652069;
        Wed, 30 Dec 2026 06:24:12 -0800 (PST)
Message-ID: <d629e752-db77-49c3-b310-b0662aee17dc@gmail.com>
Date: Wed, 30 Dec 2026 15:24:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/public: Correct the SPDX license identifier in
 arch-riscv.h
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 xen-devel@lists.xenproject.org
References: <20261230123234.236155-1-tokita.hiroshi@gmail.com>
 <ca5ed238-2a84-4087-b3ac-25b62be1a941@gmail.com>
 <1798638102.8631fc262581453bbf619ec5b2062170.1a2c72f69110008dff@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798638102.8631fc262581453bbf619ec5b2062170.1a2c72f69110008dff@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ebf023/1798640652-C2ECEB50-0A8F33BF/0/0
X-purgate-type: clean
X-purgate-size: 2078
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/26 2:41 PM, Baptiste Le Duc wrote:
> I don't know what happened, but I couldn't find the patch itself. Was it 
> sent privately?

It shouldn't be. I see xen-devel in CC in the original message.

Here is the full original patch:

arch-riscv.h was introduced with a GPL-2.0-or-later SPDX identifier.
This conflicts with the MIT license specified in CONTRIBUTING for
Xen public headers and caused uncertainty about whether Zephyr could
reuse the header.

The original author confirmed that the header should be licensed
under MIT. Update the SPDX identifier accordingly.

Signed-off-by: TOKITA Hiroshi <tokita.hiroshi@gmail.com>
---
  xen/include/public/arch-riscv.h | 2 +-
  1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/include/public/arch-riscv.h 
b/xen/include/public/arch-riscv.h
index 1990a1eb74..bf3594cbf5 100644
--- a/xen/include/public/arch-riscv.h
+++ b/xen/include/public/arch-riscv.h
@@ -1,4 +1,4 @@
-/* SPDX-License-Identifier: GPL-2.0-or-later */
+/* SPDX-License-Identifier: MIT */
  /*
   * Guest OS interface to RISC-V Xen.
   * Initially based on the ARM implementation.

> On 12/30/26 1:41 PM, Oleksii Kurochko wrote:
>>
>>
>> On 12/30/26 1:32 PM, TOKITA Hiroshi wrote:
>>> arch-riscv.h was introduced with a GPL-2.0-or-later SPDX identifier.
>>> This conflicts with the MIT license specified in CONTRIBUTING for
>>> Xen public headers and caused uncertainty about whether Zephyr could
>>> reuse the header.
>>>
>>> The original author confirmed that the header should be licensed
>>> under MIT. Update the SPDX identifier accordingly.
>>>
>>
>> Probably, it is needed here:
>>
>> Fixes: fa469c5a8601 ("xen/riscv: add public arch-riscv.h")
>>
>>> Signed-off-by: TOKITA Hiroshi <tokita.hiroshi@gmail.com>
>>
>> Changes itself looks good to me:
>>
>> Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>>
>> Probably there is no sense to send v2 because of Fixes tag which could 
>> be added during the commit.
>>
>> Thanks.
>>
>> ~ Oleksii
>>
> 

~ Oleksii

