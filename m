Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFE4606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nt33zWr2
Received: from list by lists.xenproject.org with outflank-mailman.1552652.1724151 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiuiD-0003Ye-0Z; Wed, 30 Dec 2026 14:31:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552652.1724151; Wed, 30 Dec 2026 14:31:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiuiC-0003YX-UE; Wed, 30 Dec 2026 14:31:32 +0000
Received: by outflank-mailman (input) for mailman id 1552652;
 Wed, 30 Dec 2026 14:31:31 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiuiB-0003YP-Q3
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 14:31:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiuiB-00HOYi-6s
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 15:31:31 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3515ad-02d0-0a2a0a5309dd-0a2a450cc134-38
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:31:31 +0100
Received: from [209.85.221.47] (helo=mail-wr1-f47.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3515c3-f479-0a2a450c0019-d155dd2fa805-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:31:31 +0100
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4efa6ffc0efso4093681f8f.0
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 06:31:31 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1420635cfsm45304118f8f.29.2026.12.30.06.31.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 06:31:30 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798641091; x=1799245891; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o1QoxukI1t9rIwUCjRjWFMf92ReLk2m1hCR8wDzk854=;
        b=nt33zWr2rF422pTo8GFanpCImnBy5diJPKNbACca4ilD6fVOTWsdlyiFTCz+H/msFn
         R7jedxPx5InjWpTLJXsqrNKLAZKrmvgKNJ6n80Qz+aFZ4/8cHVQ0Xrgl6TYhwUmMMjZc
         yc/3AL1pYSB938ovyNd10qFq0hG5sfoX1mmhZcpYPvR/1abhcDb2OboboLJH+AWNtA5W
         aoCy5a4V4S8M0E4vGPzCLLwaAbZ5c67nZyJWgj3gBaGOt6Gnu15J2gsZnsZvyx8k/7NG
         USdjEfMZTFp5buUmbI7/5UU9H6y3q6Yr4uA5rKLxtXrAjtkEtOQ67hogT2VUqSHgDGV2
         st+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641091; x=1799245891;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o1QoxukI1t9rIwUCjRjWFMf92ReLk2m1hCR8wDzk854=;
        b=2Ry/og93wfeph/EFB81aaZxYYSaKKqHq73VRx/ZlBKNthMfsfjzRXlQbWgCAUETw/A
         t6/g/YJAee1umyMbnfZe/3y9NY9YaAX3QsMvhy9FsgG9iGQ6fOIiwJuldOB+nU4Q/mk2
         gASumJ7iU0TjDOYyOAABLbncMuepy2B/vQ+1OR6stWGnyZad+oHw2ZwNTRq9NIRC5BhT
         Y6v7IlsDfSWZXxmZgLwLDgsEh9i++oHHpuQbJzOAQTtXezY9IZfeJBNqhmE+Gfvz+vuz
         V1U2drYCdsRheTKpIunfwq4INeCX74ePgRYKDutTvU6vjPrLvF3W58n0InJsMItS5cHt
         6ZNw==
X-Forwarded-Encrypted: i=1; AL+hErFdgn9Hi76DYEVSMDuYmalO/sNMb9dZ6nacSqv4OS/+9mQ85XWB+aq5NVsO2GRuEnft2t4RZEIg8gg=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGQJLUj55CU2WiYRjDeibwEgyCgYIRWU7z7gftrwYbLpl4ZKxzP
	Ek7u3qu2IRSVYaLzu4+PactFZq8lWVibvIAWLZ/1JJyFZ2AAk0L8ou5Buz+2NQ==
X-Gm-Gg: AZFdTZd+NldHGbhVB8LCShqRfrHRR0w9O0g3lo3AYDROJa0daSkCYax0tjhNGj4OhZ7
	/O3mjBFjkJ8VdwJPmOnPHQ1RE5KJLJOX5eZQ4v3APdwzy9U4UBfyd/Ed2w8zvxbttVGGFtc7qU2
	U5ak/4pa+Hgv54y1tVqjZ1cvq8tDH1ysxmDnEKM59CTQxDo+kay3qRAa0WDibeaoSEZhGyf0u0M
	ANizHwFJISkf/lDL4/dEh8F57hYVVeN61EpHekOsAx3JU+Zk2ud5cpJzeXojvMrcgbeuPQheZyn
	309k81/KSmLB3qSn6sFVWBgHRt7RIcCndOOAOfpmYPJ94L1eSoUw56zMopB3q9i4WZ0V0CxYK11
	VCmEzmJi84ipvZfDfpAXUoIXoH85dUUHmjL/UMECN2qlUf/RkfcVF2jP3Q293o+pkvsUOHLe4VU
	qiOYcwjicvaH6s8GG5UkAMw0RCPQ/rOLs66jIDXJu51TErgTqMMdbqKIKNz5bvX/ZmP1ZIJLhBs
	FXDi3AshsoLsfCTTdshhZPQwWeLGjBuc29s1YWWPIJZns3Cfknnyq+k9QwIHfaTkDmzXG8sHETc
	/Iz9WpZ5t5MTQXZlKKIlAvGNnIg34yyO7C4mKVoUHE0Zs3n8EM3orHIN1tj83K26lpK6Ieba47w
	hyGOs0HAvcO1y5peK4AnvzRY=
X-Received: by 2002:a05:6000:4702:b0:4ef:495a:396e with SMTP id ffacd0b85a97d-4eff7a21c2amr48251121f8f.5.1798641090499;
        Wed, 30 Dec 2026 06:31:30 -0800 (PST)
Message-ID: <6f3618a9-963e-4524-99cb-b64e97b2b92b@gmail.com>
Date: Wed, 30 Dec 2026 15:31:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/public: Correct the SPDX license identifier in
 arch-riscv.h
To: Jan Beulich <jbeulich@aol.com>, TOKITA Hiroshi <tokita.hiroshi@gmail.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261230123234.236155-1-tokita.hiroshi@gmail.com>
 <7ce633fc-9818-409d-8827-0ba7d78e2acd@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <7ce633fc-9818-409d-8827-0ba7d78e2acd@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1798641091-01CC3A5B-763510BB/0/0
X-purgate-type: clean
X-purgate-size: 1266
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/26 3:27 PM, Jan Beulich wrote:
> On 30.12.2026 13:32, TOKITA Hiroshi wrote:
>> arch-riscv.h was introduced with a GPL-2.0-or-later SPDX identifier.
>> This conflicts with the MIT license specified in CONTRIBUTING for
>> Xen public headers and caused uncertainty about whether Zephyr could
>> reuse the header.
>>
>> The original author confirmed that the header should be licensed
>> under MIT. Update the SPDX identifier accordingly.
>>
>> Signed-off-by: TOKITA Hiroshi <tokita.hiroshi@gmail.com>
>> ---
>>   xen/include/public/arch-riscv.h | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> xen/include/public/arch-ppc.h looks to have the same issue, btw.
> 

Likely it was copied from RISC-V.

Do you want me to send a patch to fix that or you will do that by yourself?

~ Oleksii
> 
>> diff --git a/xen/include/public/arch-riscv.h b/xen/include/public/arch-riscv.h
>> index 1990a1eb74..bf3594cbf5 100644
>> --- a/xen/include/public/arch-riscv.h
>> +++ b/xen/include/public/arch-riscv.h
>> @@ -1,4 +1,4 @@
>> -/* SPDX-License-Identifier: GPL-2.0-or-later */
>> +/* SPDX-License-Identifier: MIT */
>>   /*
>>    * Guest OS interface to RISC-V Xen.
>>    * Initially based on the ARM implementation.
> 


