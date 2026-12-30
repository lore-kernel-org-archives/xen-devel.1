Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D937C606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 13:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=Ln1FEgYw
Received: from list by lists.xenproject.org with outflank-mailman.1552618.1724106 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xitw5-0003M9-BA; Wed, 30 Dec 2026 13:41:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552618.1724106; Wed, 30 Dec 2026 13:41:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xitw5-0003M2-8U; Wed, 30 Dec 2026 13:41:49 +0000
Received: by outflank-mailman (input) for mailman id 1552618;
 Wed, 30 Dec 2026 13:41:47 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c72f69110008dff@swg.vates.tech>)
 id 1xitw3-0003Lw-F3
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 13:41:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xitw1-00DKXr-Ss
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 14:41:45 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c72f69110008dff@swg.vates.tech>)
 id 6b350a17-8faa-0a2a0a5109dd-0a2a4501d9bc-10
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 14:41:45 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c72f69110008dff@swg.vates.tech>)
 id 6b350a19-5bcc-0a2a45010019-b9ff1c238a6f-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 14:41:45 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2c72f69110008dff.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 13:41:42 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id E20F292003E
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 13:41:41 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=1htEt4+q8ZDBT2Ye5CsEuL7yovXUSbPouOHQqEENvMI=;
 h=from:subject:date:message-id:to:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=Ln1FEgYw9WabXv0vgK1RUGxPBp205icgDzxDlh65477WPt7dv5Fyx7ZqcXlKvYSofRGnSu91M
 6k03DA2Hn13rT2VDeiNinNMhFCqvFyCWEx0+usr8H9/2H3jbc/hupAUQ96XS89cwDJ5G7EK0Mw/
 lQmnIxOyNZo86SQYNMrv+mMIREMPUwgd7DUieNMG5mokJ9fAZv4urtZSeGNWQDdmBtTnww3R1Gd
 2nk2w7itYzNHtDFH2tIkZAQe9kZKmuXIuLCGIyi6uDFaiPDljWvCH4uj+V0ifOyy13154ro9/HL
 yNiAV5OdvfiXuPIwKyBZcDue5dKXSqk7NTU0EBQE6Ksg==
X-Zone-Loop: cd9992b5809eb01793d0a1178cbeded40516470b529c
x-campaign-type: default
x-transaction-id: fa079510-3098-4939-8038-98d6c297ab73
x-swg-uid: 01-78cd689f-4a0d-41e7-8ed3-c20231e0c3b1
X-Mailer: Sweego
Message-ID:
 <1798638102.8631fc262581453bbf619ec5b2062170.1a2c72f69110008dff@vates.tech>
x-swg-bid: 1798638102.8631fc262581453bbf619ec5b2062170.1a2c72f69110008dff
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 30 Dec 2026 14:41:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH] xen/public: Correct the SPDX license identifier in
 arch-riscv.h
To: xen-devel@lists.xenproject.org
References: <20261230123234.236155-1-tokita.hiroshi@gmail.com>
 <ca5ed238-2a84-4087-b3ac-25b62be1a941@gmail.com>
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
In-Reply-To: <ca5ed238-2a84-4087-b3ac-25b62be1a941@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798638101985
X-purgate-ID: tlsNG-d62444/1798638105-4CF505FD-FD2DD124/0/0
X-purgate-type: clean
X-purgate-size: 983
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I don't know what happened, but I couldn't find the patch itself. Was it 
sent privately?
On 12/30/26 1:41 PM, Oleksii Kurochko wrote:
> 
> 
> On 12/30/26 1:32 PM, TOKITA Hiroshi wrote:
>> arch-riscv.h was introduced with a GPL-2.0-or-later SPDX identifier.
>> This conflicts with the MIT license specified in CONTRIBUTING for
>> Xen public headers and caused uncertainty about whether Zephyr could
>> reuse the header.
>>
>> The original author confirmed that the header should be licensed
>> under MIT. Update the SPDX identifier accordingly.
>>
> 
> Probably, it is needed here:
> 
> Fixes: fa469c5a8601 ("xen/riscv: add public arch-riscv.h")
> 
>> Signed-off-by: TOKITA Hiroshi <tokita.hiroshi@gmail.com>
> 
> Changes itself looks good to me:
> 
> Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> 
> Probably there is no sense to send v2 because of Fixes tag which could 
> be added during the commit.
> 
> Thanks.
> 
> ~ Oleksii
> 


