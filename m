Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383A9606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 12:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=G+g9bF8X
Received: from list by lists.xenproject.org with outflank-mailman.1552580.1724069 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xisOC-0005lH-3C; Wed, 30 Dec 2026 12:02:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552580.1724069; Wed, 30 Dec 2026 12:02:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xisOC-0005lA-0M; Wed, 30 Dec 2026 12:02:44 +0000
Received: by outflank-mailman (input) for mailman id 1552580;
 Wed, 30 Dec 2026 12:02:43 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c6d4b69a0008dff@swg.vates.tech>)
 id 1xisOB-0005l3-Cj
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 12:02:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xisOA-009UjF-Pw
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 13:02:42 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c6d4b69a0008dff@swg.vates.tech>)
 id 6b34f2e2-8faa-0a2a0a5109dd-0a2a45039eb2-0
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 13:02:42 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c6d4b69a0008dff@swg.vates.tech>)
 id 6b34f2e2-b64b-0a2a45030019-b9ff1c22b4e5-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 13:02:42 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2c6d4b69a0008dff.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 12:02:38 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id EA32992003E
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 12:02:37 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=bMnihisEhoDYpmlumEfA18JYXUBIry/GvK9sJIJnwdA=;
 h=from:subject:date:message-id:to:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=G+g9bF8XBKn6eVo3CPT7kh4f/J3Z5CV+QlEt3VJAu2VBE2y8PiDE0KgB4lou+flG8zDr/2qTv
 Oigk0lMspn68SDe9rAkAo6se9HnIFyaqagnJY69T8PSpIAvnH6Uf/lF7wKiG3yl50yYC8M7DwXf
 t6H3qQQRU2xeIHPMAOs4gAY/Lok5PMgCpOPd3wHq+5q/D02PS0ai/dyeNYMxuMgw3nKj6ctDRCt
 zfM1R/5PoI78PeXH6mUpc4hfwMvtTFDMcSd8HmR1ie+VYpALzxPaB2egbWaUfXbNybhmJ4SDaK1
 hTRmWGLHpx0OURbL7P7BOBILbkoyMGrQILNdynM+Vtrw==
X-Zone-Loop: 49d2cd16e6e81c75ee83272d24d214f737b3b95220d9
x-campaign-type: default
x-transaction-id: 70da2d5a-0641-4f2d-b61f-b2172795b66d
x-swg-uid: 01-b52e11bb-83d2-4a6b-ab7f-c0135617dd62
X-Mailer: Sweego
Message-ID:
 <1798632158.8631fc262581453bbf619ec5b2062170.1a2c6d4b69a0008dff@vates.tech>
x-swg-bid: 1798632158.8631fc262581453bbf619ec5b2062170.1a2c6d4b69a0008dff
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 30 Dec 2026 13:02:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v2 2/2] xen/riscv: check that IMSIC identity counts are 64
 * n - 1
To: xen-devel@lists.xenproject.org
References: <cover.1798539673.git.oleksii.kurochko@gmail.com>
 <8e69877e4a5c61704add7db324e55fa49c2ee863.1798539673.git.oleksii.kurochko@gmail.com>
 <1798626982.8631fc262581453bbf619ec5b2062170.1a2c685b8de0004b69@vates.tech>
 <04af8394-007e-4bee-bb0b-227f1e5ac16f@aol.com>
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
In-Reply-To: <04af8394-007e-4bee-bb0b-227f1e5ac16f@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798632158017
X-purgate-ID: tlsNG-33051d/1798632162-3037487D-FB40485A/0/0
X-purgate-type: clean
X-purgate-size: 562
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/26 12:55 PM, Jan Beulich wrote:
>> Do we actually need GUEST_IMSIC_MAX_MSIS? Now that the number of
>> identities is validated, couldn't it be reported to the guest as is? The
>> comment only says that the value is inspired by QEMU, so is there other
>> reason?
> Reporting as-is means to exclude migration. I understand that isn't a
> primary goal right now, but it wants keeping in mind.

Ah, I okay I see. Then I think it would worth to extend the comment with
migration explanation it currently only refers to QEMU.

Thanks

> Jan

