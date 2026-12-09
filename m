Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18565606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=btjIw9MF
Received: from list by lists.xenproject.org with outflank-mailman.1519447.1707819 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbHXW-0001T7-4u; Wed, 09 Dec 2026 13:16:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519447.1707819; Wed, 09 Dec 2026 13:16:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbHXW-0001Sz-1U; Wed, 09 Dec 2026 13:16:58 +0000
Received: by outflank-mailman (input) for mailman id 1519447;
 Wed, 09 Dec 2026 13:16:57 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbHXV-0001St-92
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 13:16:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbHXU-00HH9n-Ec
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 14:16:56 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25af31d4d00079ba@swg.vates.tech>)
 id 6b1954b9-8faa-0a2a0a5109dd-0a2a45089c20-40
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 14:16:56 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25af31d4d00079ba@swg.vates.tech>)
 id 6b1954c8-f659-0a2a45080019-b9ff1c239ddd-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 14:16:56 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a25af31d4d00079ba.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 09 Dec 2026 13:16:51 +0000
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 0F82982310
 for <xen-devel@lists.xenproject.org>; Wed,  9 Dec 2026 14:16:51 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=L76doDN8NuS+pXFpJqpiKbyNBeRqhi6wHaRqDT2IjzQ=;
 h=from:subject:date:message-id:to:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=btjIw9MFkIbKhrSs6y7pV/M02jQsolGXxYk0J0N2JGck8xlUbnKoRUpMrudYA4uvMZ76dBrrK
 NQIh6PFpPQCfussYv79pofYzjivFLrpZ/sVIqoOljPjSCpN/9A0L3l4NaF07sqtQYPY+Jl9NCvX
 E5iZyw9bAl9C4R2MpYRRbVp445HWghrRW3X0mvRWZGNbPVwMIVHAR0sAp0UD4B+Sfz0bODFhv//
 Bxe+zPWolEd1MpmYkr/toPYP4EHkmHegWatjZKsFrOej1lFC4toHwdGDmeOC6A3s7vKiZTYVT3N
 PtMxS5wseYmnT9BxLYSif0PxBdHBjRek0o8aOveFQpKw==
X-Zone-Loop: 7157905dca317e174112c6f1859bc0efa1b47f62a59e
x-campaign-type: default
x-transaction-id: a66a6535-8f88-43a7-b4ec-9248ad47cb63
x-swg-uid: 01-e112a663-a349-463a-98c7-c795c59d9467
X-Mailer: Sweego
Message-ID:
 <1796822211.8631fc262581453bbf619ec5b2062170.1a25af31d4d00079ba@vates.tech>
x-swg-bid: 1796822211.8631fc262581453bbf619ec5b2062170.1a25af31d4d00079ba
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 9 Dec 2026 14:16:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH] xen/riscv: drop unused GPR accessor macros from
 riscv_encoding.h
To: xen-devel@lists.xenproject.org
References: <20261209114840.95280-1-oleksii.kurochko@gmail.com>
 <cca64d26-b519-4492-9b9e-5c9ea28ed1cd@suse.com>
Content-Language: en-US
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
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
In-Reply-To: <cca64d26-b519-4492-9b9e-5c9ea28ed1cd@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796822211109
X-purgate-ID: tlsNG-c1860d/1796822216-D5B4987B-F508174D/10/73395122804
X-purgate-type: spam
X-purgate-size: 1214
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 2:04 PM, Jan Beulich wrote:
> On 09.12.2026 12:48, Oleksii Kurochko wrote:
>> REG_PTR() and the GET_RS1(), GET_RS2(), GET_RS1S(), GET_RS2S(),
>> GET_RS2C(), GET_SP() and SET_RD() accessors built on top of it came in
>> with the rest of <asm/riscv_encoding.h> in commit aa492912a64c
>> ("xen/riscv: add <asm/riscv_encoding.h header"), but have never had a
>> user.
>>
>> They locate a saved GPR by adding a byte offset to the start of struct
>> cpu_user_regs, i.e. they silently rely on x0..x31 sitting at offset 0
>> of that structure. Rather than keep that assumption in sync with the
>> structure's layout for macros nobody uses, drop them, together with
>> REG_OFFSET(), REG_MASK, SHIFT_RIGHT(), LOG_REGBYTES and REGBYTES, which
>> only served to implement REG_PTR().
>>
>> No functional change.
>>
>> Reported-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
>> Assisted-by: Claude:claude-opus-5-5
>> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> 
> As long as you're certain you're not going to miss them when adding (more)
> emulation:
> Acked-by: Jan Beulich <jbeulich@suse.com>
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Jan
> 


