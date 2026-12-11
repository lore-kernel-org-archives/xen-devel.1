Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E14B606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oOdf6swG
Received: from list by lists.xenproject.org with outflank-mailman.1524061.1710667 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc1fS-0008At-5e; Fri, 11 Dec 2026 14:32:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524061.1710667; Fri, 11 Dec 2026 14:32:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc1fS-0008Ak-30; Fri, 11 Dec 2026 14:32:14 +0000
Received: by outflank-mailman (input) for mailman id 1524061;
 Fri, 11 Dec 2026 14:32:12 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xc1fQ-0008A3-Mc
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 14:32:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc1fP-00CKrx-OI
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 15:32:11 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1c0962-8faa-0a2a0a5109dd-0a2a4507ac4e-22
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 15:32:11 +0100
Received: from [209.85.128.42] (helo=mail-wm1-f42.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1c096b-b4ea-0a2a45070019-d155802ac900-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 15:32:11 +0100
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so4219225e9.3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 06:32:11 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a460e3bsm53322905e9.0.2026.12.11.06.32.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 06:32:10 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796999531; x=1797604331; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2qIM2DdQlqHKi7EYoL+PNWpLteNyKrc1KAg/cUkAl8=;
        b=oOdf6swGrvL3VjUUkEvZRMrtuSYdmaTUP1peE01dLh0yiesH6/gJuAzzJYGXsTCQWq
         Ml8unM7FJzfQqNQfjShbDib4tqsBjIGZrU9RsD9p/MlHra/lz9otiJzIqaU187g6DIfR
         b7cR+lIA1cno7u1xdDJqGqX7+ub9r1pXCT58rlzVp8Mvz5taGltivnDBP+SFQP5AG608
         1/iZp1TqwjXqhwATBdouxVMWClKXGque3L54/aEvzumUbqCpQVHx+Onl3+kPSOKgngni
         cfXjDAHSY/vW/pZadz7fluAmskscRH0wMxrOvHgdwByiI1hXsg8mTNIrqJMuQerYeR8/
         fTyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999531; x=1797604331;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z2qIM2DdQlqHKi7EYoL+PNWpLteNyKrc1KAg/cUkAl8=;
        b=nYAAuiHj03QXB4qfl+Rheldgpfkufo8Cgxy5nztySZwTrTorWBQogScmF+LAstk938
         BpUnNR3uyc4qen0hzGIDcX4RVbwtPs6GsAgTJPEU/oU/kYZd7K0briXJ/D5tgDCgWg7/
         xZczgDgPbdOSiiO7V2073yO6rXg3yZutCTTN/BQea8r1Lt05NGtnZms1kRp3IO2kiwBB
         QHP+L/RvSspJDZpg0NjsrMZaMnBIJ5IiRWZWq7raDFjXMtlrQxIUVmlTrQomezymrMTw
         5wZ2mks2XBRl7EPkOOGhpBh0x1eC1nc5FHtq12QXiwbgec7kuS2FSf0C8ax8qm+oEehC
         ijFg==
X-Forwarded-Encrypted: i=1; AL+hErHjN+/PLSYQySVGCo82dfhgZJBhX1UGN8aXmDhhGfznHc/frKJx5jPZWBRxrm/KbB2hvgrzL85G8Fs=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+5aTiMR0dw3L0ouPwHOeYyEYg7WleI23Hi8ODj4Je8LUjp61a1
	4JZDZk7JCfGRASnXK1P1SMqsiDfdxjdS+b8Nm/df9PRp0jxF1YF3pxt5
X-Gm-Gg: AZFdTZfXxb9cFNXLxdpbHuuIzjZWvGFt/uu51rcVtiP8nd5vy9zlAaPs+ZtCcj0x2RI
	ftxs6dP6axF5mr3Y5szOFXED7hK3G0tRq8Y5IUNQqg+ka8bwmjQVJevwQYdr5rwRJWTF/L3MeA2
	27lBoch2u2Qip82IlZ9JVhyPu5DiIufG3G8ochZIhZ7PTavGnc39v6vn//6Uvr2rURhjoKJuE3G
	Nr3v7djI4jzqf4XkL5baZTvl0VOdoPMnK1l8qk85Hfa/GLOYVnEfXA2tnA7FyvMNSIZOI6e0Rhx
	h7Zv3R6KNWIeYVsD+AeC3AU6nb7Pl0HGE4+gIkclnv7BwwUN/oNAJkQn+SRDA5UGulc6ZL6Xz6Z
	1T2ArnA0ESTLyZnA87euftZaeu1GKAS7gnr4kMw/VMStbaJ4/radQO+wPOm8GPf+aF9qtWdyuZd
	9dXXiNB652Q9H8v754DUuM9PcrXY0OEZg7KyOAiSFL3LVZrA98Hel4+hYu6xabIynOm58Tz2zfR
	cRj752z94qCnqlhuNp8UDzaZ3y2W1cPdGQwqNCzZmX2EWY6wxQNiIYDK0PIHBLxlXJySlmmsz4t
	eCTtZe4QYfk/tKeTfodAVrFwL4sq+Izb+kraXFXXqwxDtAY8FG6a/BW2w+5mMRDKt79gyL5z9aY
	HqA==
X-Received: by 2002:a05:600c:1384:b0:4a3:12fb:1ef1 with SMTP id 5b1f17b1804b1-4bc27a40508mr53199955e9.29.1796999530449;
        Fri, 11 Dec 2026 06:32:10 -0800 (PST)
Message-ID: <075b3e18-c8f2-4aa3-b609-d8555aeeffbf@gmail.com>
Date: Fri, 11 Dec 2026 15:32:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 09/42] xen/riscv: implement virtual APLIC MMIO
 emulation
To: Jan Beulich <jbeulich@suse.com>
Cc: Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <9e6fbb0f0b4f5584ba7c71f4a84b726749267041.1794562488.git.oleksii.kurochko@gmail.com>
 <629929f8-c738-49fa-ae06-3bca92f61db2@suse.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <629929f8-c738-49fa-ae06-3bca92f61db2@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1796999531-374D3AE4-D1EEEE24/0/0
X-purgate-type: clean
X-purgate-size: 1573
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 3:25 PM, Jan Beulich wrote:
> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>>   static int __init cf_check vaplic_make_domu_dt_node(struct kernel_info *kinfo)
>>   {
>> -    struct domain *d = kinfo->bd.d;
>>       int res;
>>       void *fdt = kinfo->fdt;
>>       unsigned int msi_parent_phandle;
>>       char vaplic_name[32];
>> -    unsigned int aplic_size = APLIC_SIZE(d->max_vcpus);
>>       const __be32 reg[] = {
>>           cpu_to_be32(GUEST_APLIC_S_BASE >> 32),
>>           cpu_to_be32(GUEST_APLIC_S_BASE),
>>           cpu_to_be32(0),
>> -        cpu_to_be32(aplic_size),
>> +        cpu_to_be32(APLIC_SIZE(0)),
>>       };
>>   
>> -    BUILD_BUG_ON(APLIC_SIZE(MAX_VIRT_CPUS) > UINT_MAX);
>> -
>>       res = snprintf(vaplic_name, ARRAY_SIZE(vaplic_name), "/soc/aplic@%lx",
>>                      GUEST_APLIC_S_BASE);
>>       if ( res >= sizeof(vaplic_name) )
> 
> I not only fail to understand this change (I can't spot any related part
> in the description), I also don't see how the change belongs in this patch.
> What am I missing?

You're not missing anything: the description doesn't cover it, and it 
probably doesn't belong here. The DT node has advertised IDC structures 
since it was introduced, though vAPLIC only supports MSI delivery mode; 
it is related to this patch only in that the region registered here is
APLIC_SIZE(0) as well. I'll move it, together with the rename of the
parameter of APLIC_SIZE(), to a separate patch ahead of this one, with a
Fixes: tag.

Thanks.

~ Oleksii


