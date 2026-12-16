Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C775606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=LatTTDq9
Received: from list by lists.xenproject.org with outflank-mailman.1534015.1715571 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdlgW-0000Yu-8U; Wed, 16 Dec 2026 09:52:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534015.1715571; Wed, 16 Dec 2026 09:52:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdlgW-0000Yn-5N; Wed, 16 Dec 2026 09:52:32 +0000
Received: by outflank-mailman (input) for mailman id 1534015;
 Wed, 16 Dec 2026 09:52:31 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27e4476ff000ce16@swg.vates.tech>)
 id 1xdlgU-0000Yh-Ke
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 09:52:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdlgT-00DqFc-Te
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 10:52:30 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27e4476ff000ce16@swg.vates.tech>)
 id 6b225f56-bab6-0a2a0a5309dd-0a2a45089fa0-28
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:52:29 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27e4476ff000ce16@swg.vates.tech>)
 id 6b225f5d-f659-0a2a45080019-b9ff1c22ae89-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:52:29 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27e4476ff000ce16.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 09:52:25 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 0A79B9201DA
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 09:52:25 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=XNBSmM36ZaxolWbAm8Rm/pDfO3fWl8Gp4Y0F1xXbCOE=;
 h=from:subject:date:message-id:to:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=LatTTDq9hlAL9QVNcu8tg2SFLKhiTX8M9Mb6qksphQC0E7qMSH4mKfTKpO6pi0SV+wCn9zQWi
 FY7yGAXeBlkQSHI9VmMsIEVybhv+fGfqZbrGagAg14DeaOb4Dbp7R/ckDe+aeQZ6iMHkcnwPWGJ
 BgnmknUk67fzUUOj0Q7q1OxxSRoAig9+7QnAKn5L+SYZDRSCGBReKW90GftvyJEc93droTsEF8r
 qNDOI95b4WAXPKTBduROHqHUnxuMGEE7lNhX96PfS4IN/46t5JlVGkBT7fUaJ7jm/gaRGhb62Rz
 Q1pPNQ5wbb3coMPagT758Y3DeCTxzBX4YXEiqbuNgT2w==
X-Zone-Loop: 47913b215fd6c07784846fde188cb6c9efdfc4ad7c80
x-campaign-type: default
x-transaction-id: 5142c818-3e6b-4041-8219-baf5b19fa08a
x-swg-uid: 01-f4b96f71-4526-4ce7-9127-e57445cf7a54
X-Mailer: Sweego
Message-ID:
 <1797414745.8631fc262581453bbf619ec5b2062170.1a27e4476ff000ce16@vates.tech>
x-swg-bid: 1797414745.8631fc262581453bbf619ec5b2062170.1a27e4476ff000ce16
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 16 Dec 2026 10:52:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v2] xen/riscv: check IMSIC DT properties against the
 binding limits
To: xen-devel@lists.xenproject.org
References: <1797355774.8631fc262581453bbf619ec5b2062170.1a27ac0a064000ea6e@vates.tech>
 <52cbcd58-2038-36c9-ca52-07c87b6db961@kernel.org>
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
In-Reply-To: <52cbcd58-2038-36c9-ca52-07c87b6db961@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797414745099
X-purgate-ID: tlsNG-c1860d/1797414749-CE14687B-F12F4636/0/0
X-purgate-type: clean
X-purgate-size: 2891
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 12:04 AM, Stefano Stabellini wrote:
> On Tue, 15 Dec 2026, Baptiste Le Duc wrote:
>> imsic_parse_node() checks the index-bit and shift properties against a
>> budget of BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT bits rather than against
>> the limits of the riscv,imsics binding. This lets invalid values through
>> and leads to undefined or wrapping shifts:
>>
>> 1. riscv,guest-index-bits up to 52 is accepted, so IMSIC_HART_SIZE()
>>     computes 1U << guest_index_bits, which is UB for 32 or more.
>> 2. guest + hart index bits of 52 are accepted, so with the addition of
>>     IMSIC_MMIO_PAGE_SHIFT, the group size becomes BIT(64, UL), which is UB.
>> 3. group-index-bits + group-index-shift - 1 is computed in 32 bits, so a
>>     group-index-shift close to UINT32_MAX wraps and passes the check.
>> 4. group-index-shift is only checked against the minimum of 24. The AIA
>>     spec also recommends that the group shift E be >= k + D, i.e. hart index
>>     bits + guest index bits + 12, so that the group field does not overlap
>>     the hart field. OpenSBI's imsic_data_check() already enforces this, even
>>     without groups, but its IMSIC driver only probes M-level nodes and its
>>     APLIC parsing ignores the failure on the S-level node, so that node
>>     reaches Xen unchanged.
>>
>> Issues 1-3 rely on device tree nodes that do not conform to the
>> riscv,imsics binding, while issue 4 can also occur in a conforming one, if
>> the firmware does not reject it, which is the case with OpenSBI.
>>
>> Therefore, check each property against the binding limits, which are also
>> the largest values encodable in the LHXS, LHXW, HHXW and HHXS fields of the
>> APLIC {m,s}msiaddrcfgh registers. With these limits, the group size is at
>> most BIT(34, UL) and group-index-bits + group-index-shift at most 62, so
>> issues 1-3 can no longer happen. Also reject a group shift that overlaps
>> the hart field when groups are in use (4), with its own error message.
>>
>> While at it, compute the group size once before the MMIO regset loop
>> instead of on every iteration.
>>
>> Fixes: c9bd8b322ecb ("xen/riscv: imsic_init() implementation")
>> Reported-by: Andrew Cooper <andrew.cooper3@citrix.com>
>> Suggested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> 
> 
> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Thanks!

> I added on commit the BUILD_BUG_ON suggested on v1

I'm not sure I understand which case this BUILD_BUG_ON() is meant to 
cover. If we increase the IMSIC_MAX_* macros, the values will be wrong 
with respect to the spec anyway...
Worse, if the spec ever moved these values into 128-bit registers, 
increasing these macros would be expected, but the BUILD_BUG_ON() would 
fire even though the change is correct.


