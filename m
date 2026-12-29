Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21912606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=hSWWGoi3
Received: from list by lists.xenproject.org with outflank-mailman.1552258.1723935 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xibQ5-0001wQ-AI; Tue, 29 Dec 2026 17:55:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552258.1723935; Tue, 29 Dec 2026 17:55:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xibQ5-0001wJ-7P; Tue, 29 Dec 2026 17:55:33 +0000
Received: by outflank-mailman (input) for mailman id 1552258;
 Tue, 29 Dec 2026 17:55:31 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c2f162c7000ce5a@swg.vates.tech>)
 id 1xibQ3-0001wD-F4
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 17:55:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xibQ2-00ARUS-SI
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 18:55:30 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c2f162c7000ce5a@swg.vates.tech>)
 id 6b33f3ff-8faa-0a2a0a5109dd-0a2a450ce096-12
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 18:55:30 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c2f162c7000ce5a@swg.vates.tech>)
 id 6b33f412-f479-0a2a450c0019-b9ff1c22afe1-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 18:55:30 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2c2f162c7000ce5a.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 17:55:29 +0000
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 160C792003E;
 Tue, 29 Dec 2026 17:55:28 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=NcOinE0mPjje+bvx4sxNaCQJA9yJcAIDuSksozuRh5I=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=hSWWGoi3S62zvmMzQJ3Dr4l5LRvGukyNMAKplYnYiQseNgSac4o1BJFxp2qV3WPtyAsg1VT8D
 hbpCDKS7LwoeBC0hf1fIbyoX4XLkIHxLJvsmAGa68HGPDH6PeeXeHs0MCpySuMg9a0pERs5fwET
 J/HMP3ID9Uw3MVO/3YLYUZcanGZOrVb4t6b6oDtSvROHJ2w90zedc/uGRztPPnWU5ViImpQGion
 EsQpJXqD0wfuwahGvK+Qump5lFUKrMei7KPw/bVV4axQBD2zWy/pms7NOOIQTNB/4P+Hk2ZgaRk
 eXbEG2FnVy26OZwhGlFWwYIXpYFbOj1GBW90l4+gCC0g==
X-Zone-Loop: cbc0cdabdb7fe67f4831b188c4cd7575d490ee8e8783
x-campaign-type: default
x-transaction-id: 0d5e0789-b0e6-455e-9a6e-5637baee9864
x-swg-uid: 01-a889ac07-cfbc-4354-96c7-a43be94c0c62
X-Mailer: Sweego
Message-ID:
 <1798566929.8631fc262581453bbf619ec5b2062170.1a2c2f162c7000ce5a@vates.tech>
x-swg-bid: 1798566929.8631fc262581453bbf619ec5b2062170.1a2c2f162c7000ce5a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Tue, 29 Dec 2026 18:55:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [XTF][PATCH v2 8/8] MAINTAINERS: add a MAINTAINERS file
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 xen-devel@lists.xenproject.org
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>
References: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
 <1798454466.8631fc262581453bbf619ec5b2062170.1a2bc3d574e0005ffa@vates.tech>
 <a9a5732c-0cc9-4089-b7d2-b068c01575e3@gmail.com>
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
In-Reply-To: <a9a5732c-0cc9-4089-b7d2-b068c01575e3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798566928310
X-purgate-ID: tlsNG-d25034/1798566930-016C6A5B-D8D9A74C/0/0
X-purgate-type: clean
X-purgate-size: 2765
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/29/26 6:05 PM, Oleksii Kurochko wrote:
> Hello Baptiste,
> 
> On 12/28/26 11:40 AM, Baptiste Le Duc wrote:

[...]

>> +   A patch of course needs Acks from the maintainers of each file that
>> +   it changes; so a patch which changes arch/riscv/setup.c and
>> +   common/setup.c would require an Ack from each of the two sets of
>> +   maintainers.
> 
> RISC-V specific details in the common file I think isn't a good idea. 
> the part after ';' will be useless if we will have just a maintainer 
> script which could be mentioned here. (also, see my comment below about 
> this script)

Agreed, in fact I tried to add an example of multiple approvals like Xen
does, but I agree the part after ';' is useless as it just gives an
example.

[...]

>> +2. Each change must have appropriate approval from someone other than
>> +   the person who wrote it.  This can be either:

[...]

>> +  b. A Reviewed-by by anyone of suitable stature in the community
> 
> Is it R-by really enough? Above it is mentioned that " However, they do 
> not have a formal governance role, and are listed here simply because of 
> their own request." so sounds like it even Reviwer doesn't have enough 
> power to approve changes.

I took that from Xen. I assumed "suitable stature" is more or less vague
to let the maintainers decide who has such stature in the community.

[...]

>> +1. Under normal circumstances, the Ack of the most specific maintainer
>> +is both necessary and sufficient to get a change to a given file
>> +committed.  So a change to arch/riscv/setup.c requires the Ack of a
>> +RISCV maintainer for that part of the patch.
> 
> Do we really want to have such detailed explanation and again RISC-V 
> specific one?

Again, I tried to reproduce what Xen does, but I agree it isn't really
needed, so let's drop it.

[...]

> Probably, i is also needed to introduce something like Xen has then in 
> scripts/get_maintainer.pl. Xen's one can't be re-used but with these two 
> lines added to THE REST:
> 
>       L:    xen-devel@lists.xenproject.org
>       V:    xen-maintainers-1
> 
> it works from the XTF tree, e.g. for patch 4 it gives Andrew,
> you and xen-devel. The L: line (and its description, dropped from
> the "Descriptions of section entries") would also document where
> XTF patches go.
> 
> But it could be weird to use Xen's scripts/get_maintainer.pl script so 
> maybe better to introduce a separate. Could be done separately and not 
> inside this patch, I think, if it is necessary at all.

I would prefer to wait for another maintainer's opinion (Andrew?) on
that point before doing it, but I agree it would be better to have a
dedicated one.

Thanks for the review!

