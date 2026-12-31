Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD31606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 16:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=n3TDLVFG
Received: from list by lists.xenproject.org with outflank-mailman.1553727.1724979 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjIjw-0001B4-Fo; Thu, 31 Dec 2026 16:10:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553727.1724979; Thu, 31 Dec 2026 16:10:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjIjw-0001Ax-D0; Thu, 31 Dec 2026 16:10:56 +0000
Received: by outflank-mailman (input) for mailman id 1553727;
 Thu, 31 Dec 2026 16:10:56 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2ccde56440005f1c@swg.vates.tech>)
 id 1xjIjw-0001Ar-0e
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 16:10:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjIju-00FIqK-Ua
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 17:10:54 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2ccde56440005f1c@swg.vates.tech>)
 id 6b367e73-02d0-0a2a0a5309dd-0a2a4502b638-32
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 17:10:54 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2ccde56440005f1c@swg.vates.tech>)
 id 6b367e8e-4900-0a2a45020019-b9ff1c22852b-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 17:10:54 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2ccde56440005f1c.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 31 Dec 2026 16:10:52 +0000
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 2FBAA92003E
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 16:10:52 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=Rzv7Emv4deFVL1Clh1ibVHE4A4+UjNaiIz3IjxBixkA=;
 h=from:subject:date:message-id:to:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=n3TDLVFGCklJb0JNo7RT/lPm6j4t34HBJwSgogs2C3+mFTx2KwQVtONLP8MihyyIlsKD1uV5P
 +wXrB02j7hPYGwx/ohksUP87jipDZ1h1HqxLLXlDA2Av5vWCE4MYJCeP6JcJzYAcP9SHya8MUiF
 qyYGaDn7kjoxlvBzQX+XGgZevfkGOtgHpl7XIF7bK3NVsjBybQ9UHUyKKeJJ+gkO7piQG+9V7nZ
 pyY2+AUkCiIvaLbaj6s+ZiDRfpducEa733tEWX23FOMy4mgSeXDrO0zNgbeZh0csAbJ1L3TRS7o
 fdH5wMxJbfg9F1g3DuxKlu07r498zddHusSYYwf+EC7A==
X-Zone-Loop: f8356a0d04a3f83eb8390cb2c6c7b9461197a5c92307
x-campaign-type: default
x-transaction-id: 8790ac54-901d-4d47-aa7d-d0d17b2d3e87
x-swg-uid: 01-324c11de-395e-4258-bac3-bb89f16572ab
X-Mailer: Sweego
Message-ID:
 <1798733452.8631fc262581453bbf619ec5b2062170.1a2ccde56440005f1c@vates.tech>
x-swg-bid: 1798733452.8631fc262581453bbf619ec5b2062170.1a2ccde56440005f1c
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Thu, 31 Dec 2026 17:10:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v5 16/39] xen/riscv: add guest instruction read helper
To: xen-devel@lists.xenproject.org
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <1891821f70292cad88882bab4d4dbe1cef4d06c6.1798106449.git.oleksii.kurochko@gmail.com>
 <1798731804.8631fc262581453bbf619ec5b2062170.1a2ccc52e560005f1c@vates.tech>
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
In-Reply-To: <1798731804.8631fc262581453bbf619ec5b2062170.1a2ccc52e560005f1c@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798733452241
X-purgate-ID: tlsNG-720697/1798733454-F359C6C6-F0598D32/0/0
X-purgate-type: clean
X-purgate-size: 2153
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/31/26 4:45 PM, Baptiste Le Duc wrote:
>> [ ... 28 lines skipped ... ]
>> Changes in v5:
>>   - Report an access fault taken while reading an instruction as an
>>     instruction access fault, as is already done for a page fault.
>>   - Leave only the hlvx.hu accesses in asm(), each done by the new
>>     read_guest_insn_parcel(), and check for a compressed encoding with
>>     INSN_IS_16BIT() and combine the two parcels in C.
> Great.
>> [ ... 137 lines skipped ... ]
>> diff --git a/xen/arch/riscv/include/asm/guest_access.h b/xen/arch/riscv/include/asm/guest_access.h
>> index e94aa838a3..ea9c7906e8 100644
>> --- a/xen/arch/riscv/include/asm/guest_access.h
>> +++ b/xen/arch/riscv/include/asm/guest_access.h
>> @@ -5,6 +5,7 @@
>>   #include <xen/types.h>
>>   
>>   struct domain;
>> +struct trap_info;
>>   
>>   unsigned long raw_copy_to_guest(void *to, const void *from, unsigned len);
>>   unsigned long raw_copy_from_guest(void *to, const void *from, unsigned len);
>> @@ -25,6 +26,34 @@ unsigned long raw_clear_guest(void *to, unsigned int len);
>>   unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
>>                                    unsigned long len);
>>   
>> +/*
>> + * Read an instruction from guest memory
>> + *
>> + * @guest_addr: Guest address to read
>> + * @xlen: Effective XLEN of the guest, 32 or 64. The addresses read are taken
>> + *        modulo 2^XLEN, as by the guest's own fetch.
>> + * @trap: Output pointer to trap details if something went wrong during read.
>> + *        It must be zero-initialised by the caller: it is written only when
>> + *        an access faults, so trap->scause == 0 on return is what tells the
>> + *        caller that the read succeeded.
> 
> That seems a bit odd: as mentionned previously caller forgetting to zero
> @trap would get a bogus failure, and the second parcel wouldn't be read.
> I'd prefer to have read_guest_insn() take an unsigned long *insn and
> return 0 in case of success and 1 otherwise, with @trap only being
> meaningful on failure.
Btw we shouldn't we use unsigned int *insn?



