Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7502E606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=ox5Ve6f5
Received: from list by lists.xenproject.org with outflank-mailman.1514092.1705424 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZR06-0005Wl-PU; Fri, 04 Dec 2026 10:58:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514092.1705424; Fri, 04 Dec 2026 10:58:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZR06-0005We-Lf; Fri, 04 Dec 2026 10:58:50 +0000
Received: by outflank-mailman (input) for mailman id 1514092;
 Fri, 04 Dec 2026 10:58:49 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a240b4dc5a0003875@swg.vates.tech>)
 id 1xZR05-0005WY-43
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 10:58:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZR04-000ERI-Gz
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 11:58:48 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a240b4dc5a0003875@swg.vates.tech>)
 id 6b129cdf-e002-0a2a0a5209dd-0a2a450b968a-18
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 11:58:48 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a240b4dc5a0003875@swg.vates.tech>)
 id 6b129ce8-b7e8-0a2a450b0019-b9ff1c228939-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 11:58:48 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a240b4dc5a0003875.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 10:58:44 +0000
Received: from [192.168.31.249] (213.40.31.93.rev.sfr.net [93.31.40.213])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 9599882279
 for <xen-devel@lists.xenproject.org>; Fri,  4 Dec 2026 11:58:43 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=bGU+Vj/38LboKADjE9mFCQlnHz7GB7QGb8VTMQnF/Vw=;
 h=from:subject:date:message-id:to:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=ox5Ve6f5UTT85Lv/8Mzu4St7NevZezQU10wocRSVFxUfJ59WX7Nt6edkbG/BYXv3LUhtlZteW
 0HZpvpooryKaQYMru8BbTsHpERvoBfS8P0i4ZK0Y2b/0Vzs1oeZGBgapyPE8TaMwCSbORFnWnHU
 lJFsApyMyYmY3QqXiSKV4Itl1XvQz6PxPwGmOF0B9Kn4acdF+oPQuOpxahEcV+eFxXZ0YxBfIAx
 LnUKkUpNzWHMVIgpYO52GOWt3COkeBu8KH3H4/+waLE7lR9kMwj60tcyK2cKic5yLw6zV8Qks2X
 T0YK0/e2EJTe5AAC91H76gFhGm2ocvYSV9cT3D22MxUA==
X-Zone-Loop: dba5c63fa7641c8e53018a555f80c4e11ac15b8fc96f
x-campaign-type: default
x-transaction-id: 55e94690-d31c-4b95-82be-34bfe2e2997f
x-swg-uid: 01-e74e033a-3c60-46df-8175-9691f83cfeb9
X-Mailer: Sweego
Message-ID:
 <1796381924.8631fc262581453bbf619ec5b2062170.1a240b4dc5a0003875@vates.tech>
x-swg-bid: 1796381924.8631fc262581453bbf619ec5b2062170.1a240b4dc5a0003875
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Fri, 4 Dec 2026 11:58:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: RISC-V bugs from scanning
To: xen-devel@lists.xenproject.org
References: <fcc19409-9a60-4ff9-b420-c90f3c117508@citrix.com>
 <1796379238.8631fc262581453bbf619ec5b2062170.1a2408bdf9b0003875@vates.tech>
 <1deb05d8-0fea-4bc2-b5c4-d4df7c030b73@citrix.com> <axKa2Eytrwn6HLq2@Mac.lan>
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
In-Reply-To: <axKa2Eytrwn6HLq2@Mac.lan>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796381923662
X-purgate-ID: tlsNG-42698a/1796381928-18ECE9EA-F5BC6353/0/0
X-purgate-type: clean
X-purgate-size: 1083
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



>> To be clear, these were found by scanning the security team did.  None
>> of them are security issues, because RISC-V is still in development,
>> which is why they're fine to be out in public.
> 
> We have done no analysis of those.  Just from reading the title some
> look like they might be security issues if RISC-V was security
> supported, others would be plain bugs.
> 
>> As they're suspected bugs in staging today, if fixes appear, they should
>> be at the top the upstreaming priority list.
>>
>> If it were me, I'd use an "UPSTREAM" label or similar.  I think it's a
>> better fit in this case.
> 
> Yeah, I would avoid using the SECURITY label for anything that's on a
> public issue tracker: that gives the wrong impression that Xen handles
> security issues in public.

Thanks, agreed on both points. I have dropped the SECURITY label from
#67-#74 and labelled them UPSTREAM instead.
https://gitlab.com/xen-project/people/olkur/xen/-/issues/?label_name%5B%5D=UPSTREAM

Sorry for the confusing wording in my first mail.

Thanks,
Baptiste

