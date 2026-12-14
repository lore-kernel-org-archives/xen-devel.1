Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB95B606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNcDXv6K
Received: from list by lists.xenproject.org with outflank-mailman.1530295.1712965 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd99r-0008R7-Cl; Mon, 14 Dec 2026 16:44:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530295.1712965; Mon, 14 Dec 2026 16:44:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd99r-0008R0-A4; Mon, 14 Dec 2026 16:44:15 +0000
Received: by outflank-mailman (input) for mailman id 1530295;
 Mon, 14 Dec 2026 16:44:14 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xd99q-0008Qr-C1
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:44:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd99p-00FFGX-P5
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:44:13 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b201cba-8faa-0a2a0a5109dd-0a2a4503c6ce-28
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:44:13 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b201cdd-fae8-0a2a45030019-d155dd2ac0c6-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:44:13 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso2065567f8f.2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 08:44:13 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9cff1sm11072200f8f.42.2026.12.14.08.44.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 08:44:12 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797266653; x=1797871453; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NNuc2+dVCks2H/xz003vxZLrYI4PfE8dWVER4OtG8yk=;
        b=sNcDXv6KV88oXPWorBfbm1iLSrf2R7IWe+UzJElJeXgSIU0iSU0mGGe57vkS0B2Ki7
         p1RLC3lm2Rav6AcgktrOLDWU4plNzJEbMJTFnLPoDHrTgjDUALCoDkcrO6y1RY/Ff9HU
         er+bUgZNCRU1unedQAD5XixHnwmyIPdVHwQGrj3OtchnRG1R+Bpe7gMAiNLkmi7me7Fn
         15buu+/LarleIJPPi6WJwwjcVn5kzxkhzc5EaHI9HUS10J1soUwc/QnXhJ+FtU2TRwIt
         Ef/6hTkNdRw9ALGrmur2v/pjJFM45bVhyNQ4VElNndOGOWO1sWpF7CcSf8nFQ3bAObEa
         ZJkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266653; x=1797871453;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNuc2+dVCks2H/xz003vxZLrYI4PfE8dWVER4OtG8yk=;
        b=PEbwl+NCNeJUUOZna+IMK5u+RqgDmewT/oezs/J07IXyaM81fqW3NCK8TjFPHFaC72
         dyenDprsK0Em+6XGeBamfKHl0kDg9+/LXAmsBC7zRjUhMMStRr9wbuX/aIWqOTPC8Oqh
         5jesPt8NP8hYO2oxhZsLm161IIfHEq2TZDdz3QVMfmGZWvpFJJNnszzOZ8TYsbJT6TZv
         xuCEqQTLuAP/dN6yQtxwlpxCBONyCz2LI9HcwQYT7Z+koxQGWgLYmX3khMOb4cA00L60
         hWUVs9xuZsUBk3Fr+t9iPyWqQz4MhpEkk7gvkcWGg6UHYIR79292z3Q+rrGs92QQMvJB
         m5ew==
X-Gm-Message-State: AB4q+uGuaXebML3HUra3ZfW3hhOybxNpQ5N0oTbF+GQKhgHX51Ny+bRT
	0Pd/T6dT4zb8MB5+nHD9z4yQT2nBEoPe9EhjVReS5CwSBqmRxDMpL7DW
X-Gm-Gg: AZFdTZepasTADvifLu37SnqCe2AFI15qEiSnFTqPEwzhVDqopILTfKVlht55pmk3qsu
	ONIh1VLyQYevyVaTkrE94uhQ1YeurNtWYxsnkfmd4eURXonBdKiX8EiAdAGYPpDcme/qEPX4j1E
	RRd690CUu14fpV2r0FmrFHlx0mwa42/45Zrmes1xtRRE4NsVNu5F5AJ1N9bcYy5x+J/6FRE4LLz
	cPtMLQl2aIO8dJSsg+smJVhoBvY2uwqGb03Z066C8PVNO2o+qb49Ic/36V7L6NlN7oYmgzJamKe
	2AIKiNslL3XW/WSoLYemKx2WqTgEW5Wd8w1GUkzbSoxuBVpLcMV7ZFS6XcE9ueRoW8ak3AFSxOb
	e1JkqsvFULlfo+55JU1jhPjIEtwkBIdk7RGN26ZZ242t1szuzHyDXmGJaBBWkVSKVNQoqFLKkJk
	2/J6N1T3su7X5spjD6gc9/13wdekoGbmWSuacP3SYQKeW3jmrboIc65LdkldYil2aiSaQm4gqkp
	PKPbRbAHp+KWFFLJcN+bkPhvAcUy1ZlOJRbMFr8XtbCR/bXA7h3uaV14C036V6cqv3Cdz8Abfou
	tzXcFsvOxN+AGL1sG4qO99j5ytWQMJGCcC4oNDkD5hM9H+uvTNpZevE7liBGlTLVeDXiVqGqHKF
	r+A==
X-Received: by 2002:a05:6000:238a:b0:494:6f49:246d with SMTP id ffacd0b85a97d-4e4e4bf4bacmr14217144f8f.24.1797266652948;
        Mon, 14 Dec 2026 08:44:12 -0800 (PST)
Message-ID: <b92e7fdf-3fd2-4ea8-bcb7-89bd9b51f7b8@gmail.com>
Date: Mon, 14 Dec 2026 17:44:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 23/42] xen/riscv: set the guest's XLEN explicitly in
 hstatus.VSXL
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <8f471a61403d58af5e0d542bcce3882810a9f527.1794562488.git.oleksii.kurochko@gmail.com>
 <1797261237.8631fc262581453bbf619ec5b2062170.1a2751e1baa000a182@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1797261237.8631fc262581453bbf619ec5b2062170.1a2751e1baa000a182@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-33051d/1797266653-766FB4E9-F8AA3DB1/0/0
X-purgate-type: clean
X-purgate-size: 2070
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 4:13 PM, Baptiste Le Duc wrote:
>> [ ... 124 lines skipped ... ]
>> +unsigned int domain_vsxl(const struct domain *d)
>> +{
>> +    switch ( d->type )
>> +    {
>> +    case DOMAIN_32BIT:
>> +        return XLEN_FIELD_32;
>> +
>> +    case DOMAIN_64BIT:
>> +        return XLEN_FIELD_64;
>> +
>> +    /*
>> +     * No default case: -Wswitch then fails the build should a new
>> +     * domain_type (a 128-bit one, in particular) be added without
>> +     * updating this mapping.
>> +     */
> Nit: The logic of the sentence seems akward to me (but it could be due to my
> level of english...) here is a more simple rewording, feel free to take
> it (or not ;) ):
>       * No default case, so that -Wswitch fails the build if a new
>       * domain_type (e.g. a 128-bit one) is added without updating
>       * this mapping.
> 

If ,at least, one person has an issue with understanding of the original 
comment then lets use your option; it looks fine to me.

>> [ ... 77 lines skipped ... ]
>> +/*
>> + * Set the guest's XLEN explicitly rather than leaving it to the WARL
>> + * behaviour of hstatus.VSXL.
>> + */
> Nit: we are not writing the hardware hstatus register here, so the word
> "explicitly" may be misleading. We still rely on the WARL field; we
> have only checked beforehand that the value we store will be kept once
> it is written.
> What about:
>    /*
>     * Set the guest's XLEN in the saved hstatus.VSXL. The value was checked
>     * to be supported, so the WARL field keeps it once hstatus is loaded.
>     */
> 

Acked.

>> [ ... 88 lines skipped ... ]
>> @@ -149,6 +149,8 @@ void __init noreturn start_xen(unsigned long bootcpu_id,
>>   
>>       init_csr_masks();
>>   
>> +    init_hstatus_vsxl_settable_mask();
> Couldn't this be a part of init_csr_masks()?
> 

Yes, it fits there: both probe what the H-level CSRs accept, under the
same assumption that all harts behave the same. I'll call it from
init_csr_masks() and make it static in v5.

Thanks!

~ Oleksii

