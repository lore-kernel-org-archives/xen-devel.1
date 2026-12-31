Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99749606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 16:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=pMtDxziI
Received: from list by lists.xenproject.org with outflank-mailman.1553717.1724971 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjIYx-0006ED-KL; Thu, 31 Dec 2026 15:59:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553717.1724971; Thu, 31 Dec 2026 15:59:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjIYx-0006E6-Gc; Thu, 31 Dec 2026 15:59:35 +0000
Received: by outflank-mailman (input) for mailman id 1553717;
 Thu, 31 Dec 2026 15:59:33 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2ccd3e0850005f1c@swg.vates.tech>)
 id 1xjIYv-0006E0-PL
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 15:59:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjIYu-00CE96-NB
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 16:59:32 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2ccd3e0850005f1c@swg.vates.tech>)
 id 6b367be4-02d0-0a2a0a5309dd-0a2a4504c800-0
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 16:59:32 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2ccd3e0850005f1c@swg.vates.tech>)
 id 6b367be4-b57f-0a2a45040019-b9ff1c1280b5-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 16:59:32 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2ccd3e0850005f1c.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 31 Dec 2026 15:59:27 +0000
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 5F34D92003E;
 Thu, 31 Dec 2026 15:59:26 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=fyhnvKSmuxzO5eF03kKgvsd8cOuQ0SYucC59hehiHP4=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=pMtDxziIrncq2nK5x9aPcd5fLG4dFro+KXpRFQ9UZcFa03fo7WZTl3Mbi7UisOXsS3Sy/NDlU
 xZlYgACDYhzzawPwmiNP4EUFOMtYJ8VDdcguoYr222GZAmY52hAnT9TKchEqi3KMjmg7+hCdMy+
 o7+Wn3J3SB+c/hTbNzcNYFFk5fi1oioB3Z7HYJ/7LH8srgecbClQPnc/KFRC/ASn0DUWNpPfK8L
 ZE/L1IJgEmS7v1STmtLyfikGiKuNIdobQMonALlUUzJLF0/CHYyx8fGGRduW8w/7bu2ObpD9zZU
 5zcJzPXDuGq8o4Yf1LfWrmpeHB/+P5ltfkPlKpDQKK8A==
X-Zone-Loop: 1ee54f6b9bdc814675c7cf5f44684f317da4e7e13e3e
x-campaign-type: default
x-transaction-id: 04551528-1913-4d87-bde6-2a28a9707dcd
x-swg-uid: 01-57ffc8b8-7614-4451-aea8-9297b8f28247
X-Mailer: Sweego
Message-ID:
 <1798732767.8631fc262581453bbf619ec5b2062170.1a2ccd3e0850005f1c@vates.tech>
x-swg-bid: 1798732767.8631fc262581453bbf619ec5b2062170.1a2ccd3e0850005f1c
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Thu, 31 Dec 2026 16:59:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v3 1/2] xen/riscv: check that riscv,num-ids is 64 * n - 1
To: Jan Beulich <jbeulich@aol.com>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <1798723177.8631fc262581453bbf619ec5b2062170.1a2cc418db6000f201@vates.tech>
 <1798723357.8631fc262581453bbf619ec5b2062170.1a2cc444a78000f201@vates.tech>
 <4621108d-546a-4a37-87d2-05dcf4902916@aol.com>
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
In-Reply-To: <4621108d-546a-4a37-87d2-05dcf4902916@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798732766593
X-purgate-ID: tlsNG-ebf023/1798732772-583C0B50-8DEFAA36/0/0
X-purgate-type: clean
X-purgate-size: 1342
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/31/26 4:49 PM, Jan Beulich wrote:
> On 31.12.2026 14:22, Baptiste Le Duc wrote:
>> From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>>
>> According to the AIA spec, the number of identities an interrupt file
>> implements is one less than a multiple of 64, from 63 to 2047. Only the
>> range of riscv,num-ids is checked though, so a host IMSIC node with e.g.
>> 100 there is accepted, although no such interrupt file can exist.
>>
>> Introduce imsic_nr_ids_valid(), which checks both the range and the form of
>> the number, and use it to reject such a node.
>>
>> Fixes: c9bd8b322ecb ("xen/riscv: imsic_init() implementation")
>> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>> [Baptiste: leave the riscv,num-guest-ids check to a separate patch]
> 
> Imo this shouldn't be here, but ...
> 
>> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
>> ---
>>   xen/arch/riscv/imsic.c | 13 +++++++++++--
>>   1 file changed, 11 insertions(+), 2 deletions(-)
> ... somewhere here in the revlog. Same for the other patch. Can of course
> easily take out while committing, if the two of you now agree on this
> shape.

Makes sense, I'll put such notes in the revlog from now on. Thanks for
offering to take it out while committing, that's fine with me for both
patches.

> Jan
> 

