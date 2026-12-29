Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AE5606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xb1DC+tZ
Received: from list by lists.xenproject.org with outflank-mailman.1552092.1723809 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiVil-00082a-OI; Tue, 29 Dec 2026 11:50:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552092.1723809; Tue, 29 Dec 2026 11:50:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiVil-00082T-LE; Tue, 29 Dec 2026 11:50:27 +0000
Received: by outflank-mailman (input) for mailman id 1552092;
 Tue, 29 Dec 2026 11:50:26 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiVik-00082L-AS
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 11:50:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiVij-009s8R-Nd
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 12:50:25 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b339e79-8faa-0a2a0a5109dd-0a2a450cc962-12
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 12:50:25 +0100
Received: from [209.85.221.45] (helo=mail-wr1-f45.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b339e81-f479-0a2a450c0019-d155dd2dd413-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 12:50:25 +0100
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4f16f23042fso805376f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 03:50:25 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef510accc5sm65873853f8f.59.2026.12.29.03.50.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 03:50:24 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798545025; x=1799149825; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qfE2XzqMZ/BBnFrm6kWAJwDY+TA1wfQi6znfxkxOzm4=;
        b=Xb1DC+tZpoF/wUJ/ozRuazBE6f1FKIo/RFWtTNczgyxGI8bQx1UljzODBxu9l8o4Z4
         UV2u/mqH/zQ00zX2lBmT1CtNZkGZM3N7VSqcnTCpWB/IbGGTwVpvw6MwPfZyWahbkFbz
         XxEO/o68sZayEmLvn9qufUIL+i5mf9UFLOJVvtMYzvhkr06MAz5M0h7XGaLE3P4YGRpC
         7XumQYl26SPct7a+pwxj4bu2A7VBmA46UQLqTrkssnGYiwe6Yle9WyPBRIzUeCagDSGG
         UeXroHEM0LERJgiXh8JV+AU+1vvkRpgAZvkATu2pKtT9s7bnCnBsVmtfHPu/f+PL41YF
         XDxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545025; x=1799149825;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qfE2XzqMZ/BBnFrm6kWAJwDY+TA1wfQi6znfxkxOzm4=;
        b=NJ5ujOyLW0elj1P3xAM+ro+GGR7h3L41bl//CgXZF8yw4vGfmkCH2af2zxQiDVnaVR
         0XKg6B1KvmEAArS+4XazzbUVyhZrQv17LX2hj3IVXePezeZkAAdTAk8Q7pgMGWskfBwR
         A1yYy44+YGF20gal3ZkiMFALQmaDZkq+UnOYRsdUENb0RfHwSBRmchjDFMku8UTQlx+l
         EBeS8WvX9ngnRnoa3ovsN8LMIkpFAXz1I53DalWKKk8SP+06BQjKh1Qj/utvvL7zi4Lg
         RU22NTeyfDqMmeDt/PvGwm91dUjg6n2ERU9ShsRU4NrloBGbmBtWmrp8iclwLkh4J5oc
         7eWQ==
X-Gm-Message-State: AB4q+uFSlTpiJ+Z57COawzUdnGDYsp5yR0ys+E/wTzhzhqtmwimydcXL
	bwkxNeG/Kz1Ww7W11N6fJFicG2Hfqw8Mwy4+/gzybU/VEnw7zndk/nrq
X-Gm-Gg: AZFdTZcCx7jwaKXvNrQyf7PBJ1J9eJmpZMEqqA1jXCskF8ePU0paGpzh4zdIWEy5vLy
	s9UdBqB4EBd86digQ85ZwH1iMf7tyY1EIoryD7SZNh+FPzQeNGdz1Pbh+jH8SFsTXRYe//OPDkj
	/LRFcMOEX00fAgzHHVZddj+2YAthU9BuavyUW5vKTH9be9CJvai6xqlLvQMVYJvp7eRNWeZgPjy
	4Mp4GecXO8Uoclqyav7r53RX/Jw+2ACqdAczCDE/B8mO7YRJXcMio/Rghy2r/DnhCGmy/4zf4qh
	YNZTyPvZYOL6SwAa9azEZefVl13HwO7DsfHwwoqBHaRn8SNCiPaflXRFuYZvHxLJ50lWYgsYNlN
	czPyAntGFqwD7Qsi5TsQ9saVe72boT9OrKwAE1izVc9hKJohRY0OMLQ6CzvdQVpxCM+zGUBHmhO
	zQmFkC8vWYxKRLSS3rc6IOUjVfuAxq5nZPilfiTg+SaukeTlQk/Ydo1T9tdylYF7z6Lj9ws0Wf0
	nRhszrDu6d2zWKhCKd67PgGJ1Il/f1kxz6sS6pIrgZUyabwMm5MH06DCVkKkCVsFJWm3K5lRrAx
	0Taj3yVXeanWmdVkkM48tVjFfoVX+yr82cB9oDekHqTXqezZyWvXvybDyb4icD9Un/0FOBJGinv
	gSzSkeuLg+ACBZTp/1qwVxl0=
X-Received: by 2002:a05:6000:144b:b0:4f1:5f1d:5627 with SMTP id ffacd0b85a97d-4f15f1d5c44mr16909007f8f.36.1798545025176;
        Tue, 29 Dec 2026 03:50:25 -0800 (PST)
Message-ID: <ca10c4e7-9dac-4bca-9257-9e782faf3c90@gmail.com>
Date: Tue, 29 Dec 2026 12:50:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 01/39] xen/riscv: don't advertise IDC structures in the
 vAPLIC DT node
To: Jan Beulich <jbeulich@aol.com>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <cf3ceb7499c6a4ae9c606d3aa60d30a327c7c55b.1798106449.git.oleksii.kurochko@gmail.com>
 <1798466666.8631fc262581453bbf619ec5b2062170.1a2bcf7817d0005ffa@vates.tech>
 <904da44c-406c-4212-bfcf-8006e25f90ce@gmail.com>
 <578d3482-cdca-4a00-a6c5-dd841f36bf67@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <578d3482-cdca-4a00-a6c5-dd841f36bf67@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1798545025-768DDA5B-70996967/0/0
X-purgate-type: clean
X-purgate-size: 2204
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/26 12:30 PM, Jan Beulich wrote:
> On 29.12.2026 11:34, Oleksii Kurochko wrote:
>>
>>
>> On 12/28/26 3:04 PM, Baptiste Le Duc wrote:
>>>> vaplic_make_domu_dt_node() sizes the reg property of the guest's APLIC
>>>> node as APLIC_SIZE(d->max_vcpus), i.e. with an IDC structure per vCPU.
>>>> IDC structures are used only in direct delivery mode, which vAPLIC in't
>>>> planned to be supported: it is to emulate MSI delivery mode only, so the
>>> Typo: which vAPLIC isn't planned to support.
>>>
>>>> interrupt domain of a guest holds none, and the region the guest is told
>>>> about is larger than the one there is.
>>>>
>>>> Advertise APLIC_SIZE(0), the domain control region alone, and rename
>>>> the parameter of APLIC_SIZE() to nr_idcs, as it is the number of IDC
>>>> structures rather than of CPUs. Drop the BUILD_BUG_ON() checking that
>>>> the size fits in a cell, as APLIC_SIZE(0) is a constant.
>>>>
>>>> Fixes: 3ecc6da8d633 ("xen/riscv: create APLIC DT node for guest domains")
>>>> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>>> Nit: overall reword suggestion:
>>>
>>>       vaplic_make_domu_dt_node() sizes the reg property of the guest's APLIC
>>>       node as APLIC_SIZE(d->max_vcpus), i.e. with one IDC structure per vCPU.
>>>       IDC structures are used only in direct delivery mode, whereas vAPLIC
>>>       emulates only MSI delivery mode and isn't planned to support direct mode.
>>>       The guest's interrupt domain therefore has no IDC structures, and the
>>>       region advertised to the guest is larger than the one actually emulated.
>>>
>>>       Advertise only the domain control region, i.e. APLIC_SIZE(0). Rename the
>>>       parameter of APLIC_SIZE() to nr_idcs, as it counts IDC structures, not
>>>       vCPUs. Drop the BUILD_BUG_ON() checking that the size fits in a cell, as
>>>       APLIC_SIZE(0) is a small constant which always does.
>>
>> I will take that into account in v6.
> If taking the replacement text is all that's wanted, I could swap it in while
> committing. 
I would be happy with that.

Thanks a lot for doing that.

~ Oleksii



