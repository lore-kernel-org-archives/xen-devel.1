Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE8F606A323
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8Xd/cYj
Received: from list by lists.xenproject.org with outflank-mailman.1537703.1717135 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeEMG-0000hc-MM; Thu, 17 Dec 2026 16:29:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537703.1717135; Thu, 17 Dec 2026 16:29:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeEMG-0000hT-JO; Thu, 17 Dec 2026 16:29:32 +0000
Received: by outflank-mailman (input) for mailman id 1537703;
 Thu, 17 Dec 2026 16:29:30 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xeEME-0000h7-TK
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 16:29:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeEME-009CC4-41
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 17:29:30 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b240de8-e002-0a2a0a5209dd-0a2a45078ab0-4
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:29:29 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b240de9-b4ea-0a2a45070019-d155802fe872-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:29:29 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so7020295e9.2
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 08:29:29 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfcaf37sm224281115e9.11.2026.12.17.08.29.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 08:29:28 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797524969; x=1798129769; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0r0wm8y7PlwfntoR3TpN3g1S7sl4JgGkUq4x909UXis=;
        b=e8Xd/cYjdUG0fM9f51xfDtknt6vQ8GE01ijGkflCBGDIywbwzIy+bZKyCvXQK2u4e0
         gDbph+aMi5U5kVYXKFrMbg0iWA2RsVBTCH7xu07LPbVeg4jR5dz7lF5EBDGIphnLfI/E
         GRcvUxHJ7RyqrnRAwbMeP+ZWZwlD4adxSIcWFRw1fVgzEk51CoZTiARZLamckZCsCKCc
         Ah2TmCQgELmtF//t38+fKO434JRXD0hsAR98IAkPGZzosQ0Hn/DlqKck9YaL5vCCrmJ7
         EAqW+F6flJxixOzsdbIo8kxkJ5hY1Kvi5aelw3DoSv/PpnldoT+vq6EDR3g2kS/U3tfT
         3VFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524969; x=1798129769;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0r0wm8y7PlwfntoR3TpN3g1S7sl4JgGkUq4x909UXis=;
        b=g2GHog4gJRu/+Z53XIMdZcnN6/zOkvlG2jDLRQh5MQ9ojTiRGjHlhaCjbsQ97dzGP4
         E8V3Ty4I/bQMCdLrTlg6Yqj3IxOUdtwDQfiPQ4leNVC1RQRmR69CE0zkPX9dNj5hcirr
         SF1+K/UC/LluGVL2qd0oi4zC/VQw+XfCHLxxgNlxmrOVqRkse6aF29rjNEFVjd5GKQrl
         p3MRHuQUuvqDvmMqY2PVy4W6lfliE/k0oz14mjeTxqvd/fPHriWscbXZgSvJJaI3HVMM
         R6MAVK600Lcqd5AnvnF9imEGfDtu6+IOtJqDN819xaMDFqJ9sVG5ySUje6X5BMixzf9A
         ZlWw==
X-Gm-Message-State: AB4q+uHsctgmDx2uK98AFv/BqsWow+6haJbxus/cXuer9/7VqW84f1Hu
	ldb8DheYcbvWP72GXjtF7sAhkw8YIA1HuPCj622IkkcE9jyNfIaEU1+l
X-Gm-Gg: AZFdTZdgjN6jlbszOV/m9y0VBWQGBdmz7TTNaEnXOw89UAeJ7G67rGscZs+Wtd3x2LB
	rzr3zsHOB0zaZlOQmJdidEd/7U/vwxDLJ3I2HmxNlhNOaWDI61b84hXhxUZLs4hc7jvTLytMRXv
	4jy52qHPlNytIfDMDzuhLUOQRg7YCJkb0g+xW40Y+JEZhX+UEsl55U97Dp0YYZJHOKjFYF9ZfOF
	9/D6IBzc6/bOwbUkCZDhZPjsK6kg3PkWRPmUx23RuuW9kIwSEQG3Z7OhPnUgF4dpwebTC561K9y
	Lvj/iVpDn35pmTPwF6m4XggPyAN2RVAf82Xls1VCj4tRQIlyCLQZEdAbj0YNEJknaNXzdZxXax/
	TYJlYDEfAllAQAMj3XelVKzVYNS0UZn2t3oXMfgJU+3z7cukdJ7aQa4DUoLEfkrKTbaSOMl6jcr
	9sRP7vPnVTkbMCL9peE4cJu2yn9dK9qcPzvXuolWwgFUCA1vc9O1boUMjN9sWICj0txmiNmZ4Iy
	fRCh2bXZGbNbLpLcm2/ivtB+sLKWVU7EU4w17cSzo/ad2ghyKXiyNkXkD8vWJWHPvNyyl1Vefr2
	93WH183BMDZ2eZZgSejDR7TyhBY/LlXZk47Pa0W+7EckZ2QthXStNkaIda5PVyYzpqmvLFazejr
	MFesZ49+NVY/3KYe4xRsEUhE=
X-Received: by 2002:a05:600d:1:b0:4bd:a1a5:eae7 with SMTP id 5b1f17b1804b1-4bda1a5ebb4mr22711445e9.12.1797524969145;
        Thu, 17 Dec 2026 08:29:29 -0800 (PST)
Message-ID: <a0a73dd5-f399-42f8-bbeb-dab30965e688@gmail.com>
Date: Thu, 17 Dec 2026 17:29:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 31/42] xen/riscv: introduce imsic_migrate_vcpu()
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
 <9fc0a0e78859f22b93b2ed222c684425733676fd.1794562488.git.oleksii.kurochko@gmail.com>
 <1797521071.8631fc262581453bbf619ec5b2062170.1a2849adbf1000b29b@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1797521071.8631fc262581453bbf619ec5b2062170.1a2849adbf1000b29b@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1797524969-37AD0AE4-200DF4EC/0/0
X-purgate-type: clean
X-purgate-size: 2175
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 4:24 PM, Baptiste Le Duc wrote:
>> [ ... 10 lines skipped ... ]
>> The function has to be called by the vCPU itself, right before it
>> enters the guest: as long as a vCPU runs on a pCPU, it can neither run
>> on nor be moved to any other one, so its file can't be in use elsewhere
> 
> I first read "as long as a vCPU runs on a pCPU, it can neither run on nor
> be moved to any other one" as saying that vCPUs can't be migrated at
> all, which is the opposite of what the series does. What I think is
> meant is that the scheduler moves a vCPU only while it is descheduled,
> so the file is moved during a window in which nothing else can touch
> it. Could this be made explicit? Something like:
> 
>    The function has to be called by the vCPU itself, right before it
>    enters the guest. The scheduler moves a vCPU to another pCPU only
>    while the vCPU is descheduled. Once it is current, it can neither run
>    elsewhere nor be moved, which makes it the right moment to move its
>    file.
> 
> The same applies ...
> 
>> [ ... 59 lines skipped ... ]
>> +/*
>> + * Make the h/w guest interrupt file of @v belong to the pCPU @v runs on.
>> + *
>> + * Has to be called by @v itself (see the ASSERT() below), right before it
>> + * enters the guest: as long as @v runs on this pCPU, it can neither run on
>> + * nor be moved to another one, so its file can't be in use elsewhere while
>> + * it is moved.
>> + */
> 
> ... here.

I'll take your suggestion for both the commit message and the comment 
above imsic_migrate_vcpu() in v5.

> 
>> [ ... 9 lines skipped ... ]
>> diff --git a/xen/arch/riscv/include/asm/imsic.h b/xen/arch/riscv/include/asm/imsic.h
>> index 1f3ccfbccd..f7e537be29 100644
>> --- a/xen/arch/riscv/include/asm/imsic.h
>> +++ b/xen/arch/riscv/include/asm/imsic.h
>> @@ -133,4 +133,6 @@ int imsic_map_guest_file(struct vcpu *v, unsigned int vsfile_id);
>>   
>>   void imsic_vsfile_attach(struct vcpu *v);
>>   
>> +void imsic_migrate_vcpu(struct vcpu *v);
>> +
> 
> Except that:
> 
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> 

Thanks a lot!

~ Oleksii


