Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1329E606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=PX2J1RtD
Received: from list by lists.xenproject.org with outflank-mailman.1552635.1724124 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiudO-0000w9-0T; Wed, 30 Dec 2026 14:26:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552635.1724124; Wed, 30 Dec 2026 14:26:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiudN-0000w1-Tj; Wed, 30 Dec 2026 14:26:33 +0000
Received: by outflank-mailman (input) for mailman id 1552635;
 Wed, 30 Dec 2026 14:26:32 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c7585f0e0008dff@swg.vates.tech>)
 id 1xiudM-0000vt-CB
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 14:26:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiudL-007O7h-KL
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 15:26:31 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c7585f0e0008dff@swg.vates.tech>)
 id 6b351477-2eae-0a2a0a5409dd-0a2a450780e6-22
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:26:31 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c7585f0e0008dff@swg.vates.tech>)
 id 6b351497-b4ea-0a2a45070019-b9ff1c12b635-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:26:31 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2c7585f0e0008dff.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 14:26:27 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 6A12592003E;
 Wed, 30 Dec 2026 14:26:26 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=zWvDzpzn3eCUMmVS//87ygkad9OuRGulV52J96vkF2w=;
 h=from:subject:date:message-id:to:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=PX2J1RtDLM0iiHS0qLG+6+sduUAhjn5VEWVDec8Hhnqdx0qFO5GrQlNeznfVCYP3Jrh86Cjv8
 qP1rFRRE0l/XeVwtRUezwUhFeL2yHqdTVwHDUwuUmwoBkAoswakZj7oMJC2LmxxNw+cwsQopFuu
 jd3HENOK7/LhpChXhp00zxgyJA477uHmHOdQk+hVaVZr3G6ELnPBXs0L4T2UB9epW0YYy1y2ddl
 0sLMnaphN71WCSUzhR/10YMFVKIzVjTbD3wNNIF4bBzjIzCbBhIWKldJzr7uoxS+a0lRo71aRSE
 s7iRSTkIj69MrWz852szp6fKZnxM+5LSiRbowcReqAFA==
X-Zone-Loop: 64c2b088e179994b3a1256b09c9c9629fbe3a3c96da1
x-campaign-type: default
x-transaction-id: 3b041916-2bb3-4858-ab39-de88eb898622
x-swg-uid: 01-63d62bd0-fe5e-487a-ac48-e6030ce08110
X-Mailer: Sweego
Message-ID:
 <1798640787.8631fc262581453bbf619ec5b2062170.1a2c7585f0e0008dff@vates.tech>
x-swg-bid: 1798640787.8631fc262581453bbf619ec5b2062170.1a2c7585f0e0008dff
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 30 Dec 2026 15:26:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH] xen/public: Correct the SPDX license identifier in
 arch-riscv.h
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 xen-devel@lists.xenproject.org
References: <20261230123234.236155-1-tokita.hiroshi@gmail.com>
 <ca5ed238-2a84-4087-b3ac-25b62be1a941@gmail.com>
 <1798638102.8631fc262581453bbf619ec5b2062170.1a2c72f69110008dff@vates.tech>
 <d629e752-db77-49c3-b310-b0662aee17dc@gmail.com>
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Content-Language: en-US
Autocrypt: addr=baptiste.le-duc@vates.tech; keydata=
 xsBNBGoPSX8BCADSuTikqW3FD4mscQugY1thRaKlIhcJ2G9YCWYXAlp+xosvTlzfIftOZZim
 750MLvyKtLPkQzB6TZtFZBiexSraaF/MdDKRTT5DcVa3r7ZnHgqMclWlPa4ioysS4yFcJanL
 cyNOT7HUFvIdirMMqiViedfYtS0GORPBBPVISD6ClMz3ecHIxqllfq9CHYQn4amKEfHmh6tm
 Rufo4Gjl6x8cUFZZlRQf+aCmUzdSPA0P5u3sueYH1uEz4w/jbD53MlKqzCvxUeOsfS2swTQA
 6mS9jIgOjNadpUTOzKfDHMgFirtG+HFpm45Nwp6KQizxgDVOfTnOfVHm5Gwqm3ETl9y5ABEB
 AAHNPEJhcHRpc3RlIExlIER1YyAoVmF0ZXMgWXViaWtleSkgPGJhcHRpc3RlLmxlLWR1Y0B2
 YXRlcy50ZWNoPsLAjgQTAQoAOBYhBGiSJ6HgW88MgT/gfu2Cu2XL9M6QBQJqD0l/AhsDBQsJ
 CAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEO2Cu2XL9M6QuMcH/ihiy/Nrxp919AmY0ENnc0NK
 r/2LDvW/hrX4FfbpxAmrGmQ7MU1aQTk0JDbfcsG8OYH6wO5sqnXb1gz50YrEdpfVSbHz5YTZ
 EhDIxE4g7NrvJZh3Qc0m0CAyjYTNHen7J6olVaCMjrOH7uRHUYZ7Pl3am9mZosfLmez/aWJO
 a6ihQxBXHI75brlk1teIURkep2kP7P0Flmfl4cA//saREoTF7GXCtjOSQk/xg8PP0Sswqp5G
 TdJptn3FQn6lAzfz0eFSYqkaoX2c2k1MDa7o+UX9cfGPL8ybMKnYkasLxck6eOWGJWf+YTrm
 ga/r0kBaftmqNDgt5nI2jNTDwZcT9g3OwE0Eag9JfwEIAM6IWbuBSvz+erv27oGDDpo8M6Fp
 dGUvft7v+WceHUfxiXpYFx9qgIU6XGy6y+3lJMAvNcltS8DuhioqMlfKRSYGKZlpliY65dNP
 557IuM4ctVJ+I9CVclvv9eahARQKgF5auLJAAlvGSmU+ufNvlwTUmLIRcrPviTmB6X5jJYc+
 fiNeyI0HcsgcN21C0r62tUCypuZ+vgEJXw2bx1V8mVGZKxdGJPh58QF6kRK+xmd4kEComLGV
 BeM6BcVOtEjDcGNC0tLhXb0p9g1Ys55iA8sd6s4WacyolW2J6rwmcOkjiWexWw1caYgIWAV1
 004M3gwUaOz0dGq2i7HQ0AiVfVkAEQEAAcLAdgQYAQoAIBYhBGiSJ6HgW88MgT/gfu2Cu2XL
 9M6QBQJqD0l/AhsMAAoJEO2Cu2XL9M6QovYH/RjstyL5o/V5K74ylBtz0j5t3pLX5JKbwApi
 656rGgDdqElImyvvZppNMl/mgHNzvxmfFAhJXnSX9f1fqVEQKOGEhLUastnl/ssBiE5x7btM
 V0GAffxXbXJZbVv4b/DI+gVrOPc2YXlVwruapvTZNtD3hqPrkjrmq5WTtGR2loIVSe62hmh0
 BGD2Fy79b/hYWyBqhayPBEjwGW75u4/yn+Yqy1PgG3hIcvg7GSuT3akhHZSB2Mbguzcoyf9Q
 DJl6t33JxPRkkNrEdkPPmRlQCTSiUkVjKqMDF3jlINWsJ5t4jKFsNF91ksdw7aQgiX+tQIpE
 ugMC1NuNi5dDGip66bw=
In-Reply-To: <d629e752-db77-49c3-b310-b0662aee17dc@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798640786518
X-purgate-ID: tlsNG-ef75cf/1798640791-A72DCAE4-15183D5C/0/0
X-purgate-type: clean
X-purgate-size: 2305
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/26 3:24 PM, Oleksii Kurochko wrote:
> 
> 
> On 12/30/26 2:41 PM, Baptiste Le Duc wrote:
>> I don't know what happened, but I couldn't find the patch itself. Was 
>> it sent privately?
> 
> It shouldn't be. I see xen-devel in CC in the original message.
>
> Here is the full original patch:

Thanks.
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

> arch-riscv.h was introduced with a GPL-2.0-or-later SPDX identifier.
> This conflicts with the MIT license specified in CONTRIBUTING for
> Xen public headers and caused uncertainty about whether Zephyr could
> reuse the header.
> 
> The original author confirmed that the header should be licensed
> under MIT. Update the SPDX identifier accordingly.
> 
> Signed-off-by: TOKITA Hiroshi <tokita.hiroshi@gmail.com>
> ---
>   xen/include/public/arch-riscv.h | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/xen/include/public/arch-riscv.h b/xen/include/public/arch- 
> riscv.h
> index 1990a1eb74..bf3594cbf5 100644
> --- a/xen/include/public/arch-riscv.h
> +++ b/xen/include/public/arch-riscv.h
> @@ -1,4 +1,4 @@
> -/* SPDX-License-Identifier: GPL-2.0-or-later */
> +/* SPDX-License-Identifier: MIT */
>   /*
>    * Guest OS interface to RISC-V Xen.
>    * Initially based on the ARM implementation.
> 
>> On 12/30/26 1:41 PM, Oleksii Kurochko wrote:
>>>
>>>
>>> On 12/30/26 1:32 PM, TOKITA Hiroshi wrote:
>>>> arch-riscv.h was introduced with a GPL-2.0-or-later SPDX identifier.
>>>> This conflicts with the MIT license specified in CONTRIBUTING for
>>>> Xen public headers and caused uncertainty about whether Zephyr could
>>>> reuse the header.
>>>>
>>>> The original author confirmed that the header should be licensed
>>>> under MIT. Update the SPDX identifier accordingly.
>>>>
>>>
>>> Probably, it is needed here:
>>>
>>> Fixes: fa469c5a8601 ("xen/riscv: add public arch-riscv.h")
>>>
>>>> Signed-off-by: TOKITA Hiroshi <tokita.hiroshi@gmail.com>
>>>
>>> Changes itself looks good to me:
>>>
>>> Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>>>
>>> Probably there is no sense to send v2 because of Fixes tag which 
>>> could be added during the commit.
>>>
>>> Thanks.
>>>
>>> ~ Oleksii
>>>
>>
> 
> ~ Oleksii


