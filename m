Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7906D606A33A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyBhabz8
Received: from list by lists.xenproject.org with outflank-mailman.1546302.1721254 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgI73-0003LW-SN; Wed, 23 Dec 2026 08:54:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546302.1721254; Wed, 23 Dec 2026 08:54:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgI73-0003LP-Pk; Wed, 23 Dec 2026 08:54:21 +0000
Received: by outflank-mailman (input) for mailman id 1546302;
 Wed, 23 Dec 2026 08:54:21 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xgI73-0003LJ-3G
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 08:54:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgI71-00AD49-RI
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 09:54:19 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2b8c30-2eae-0a2a0a5409dd-0a2a45039452-32
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 09:54:19 +0100
Received: from [209.85.218.47] (helo=mail-ej1-f47.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2b8c3b-fae8-0a2a45030019-d155da2fe873-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 09:54:19 +0100
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c559e9bf774so217224066b.2
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:54:19 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6374fdsm310848166b.62.2026.12.23.00.54.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 00:54:18 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798016059; x=1798620859; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ADF6KxtcJyOhM4UJUZgUK38JaR2Sdyk0cxvp7UQWIP4=;
        b=WyBhabz8umKEDBcLw7jfdP7Z8rKWB5Q9zGXq675xjZrWAu9kY6oSEHxgA5pehq7mKq
         M7PvlZ4G8F21YSc+QX8pjWhqsedBk2zVC7gYY7QxkwcKEXbZj77TLY5rTPMt0uKHMbLW
         5HT6HYx6j/nc8xaxxDdVFR7JD/WDZMupatokkI6XLmxVFePAgi910XKzVi5Z26K1j11S
         awMAwMfepy7b5QARuFEI0jFWzB18Gy5CQtsRjt5SyjsSS2zeTJUpIdJsxjjTqfzdglRK
         NsALal/3TpXOFHDsi0dqDqQXw0sSLG+9beSqVA+CEaJheQZqOm/qF+2UdlsamtuCbecp
         kQrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016059; x=1798620859;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ADF6KxtcJyOhM4UJUZgUK38JaR2Sdyk0cxvp7UQWIP4=;
        b=hzkjQ/d08vq+xw62u4XtywdzE4k/6VUMiYlWhAPvbtbMa5/N/T9AUsH9YbtDUq1oZZ
         ElF/FvC8WKLv011pzX9f7Ndktq9SPPAXD8H5p20FMZGuy2WodVjNq2Kg/AjSa3gqVR3k
         73PRSGu7Mi//A3iZU6GJDeCbvUZHNzRvQ1QPOYKqo9Jwe/olcZkfhETOrnL+HFHqDfsR
         sviZLR7qj/JE2m6qiF7oCeNUD7VKjVJjOzIqpmQ8dJN+ZduLv0PCASxF4T8kQwmlBwOO
         tTsW4Sh5xTXpmlgEP5fv8XyCHqvVRwQ9zGt610is3CwVtY/NSKYI0sGrL6l7gKZ/L7gV
         OWLQ==
X-Forwarded-Encrypted: i=1; AL+hErG0TTZFXytfwH65KMtGycg2M3inik6cmetzd9bYUetUc5ipMAlI6JZem1M7m6QZ0etEHwxQKgKWdMk=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGJTKgf3ZhGR2W8cDWA2+PQq9J4tjBW4ryBXiFJ/Z5Ws7NaXdAg
	j5Pbxs3btgtW1MFJvLvihV8s0C/XlVevgSwGK/j+cmxOpl2OoF8ufRAJ
X-Gm-Gg: AZFdTZd6Zp9fuM7sRlRIkbDLiLojJ5xu/XdiDY8rgExicl82QnAoR8Fsr9QMsSBHJeX
	hO1jFOFhFU1L1vJUVDwfeoWs2zTlvJ5wkmREJMr1AHda5lzBLdQBTVkYIec/DI4VAdDBnhysTkn
	HUy1zmGOaTYlim/SdcrNdE/wUlBonA1zElchdwQHCHKp8e3p7NJ8fwQuweKc18CMlvh4p1eWJia
	dN22Pv2VfQl3u6+ZiRVtVbwngU0ecqZswSCd6vUvi++cSolj/YF/kYndXxf6Gymyotboc5hNR9Q
	54mXgbc8CrjhIn7DtCSv/pUZEr+/AwuZveWhAWhBfVvsV6b8GiGG1J+sXTNnI2rfQvRMaXl6Oo0
	Tpds/2oTDZPTypv3U5vhl+51i3voCpskuM34Dj+rtGwdoYsqDslKpRZCMQ7F6bCHszacfErye57
	lvR/z6Vy10SeuwLzTYasUtaqcSu82rJ2ZBv2M/idOFWZT65tyviwrqCcrzZTak+5bz9IQWcLrUr
	gheyyf5p1MsPcuxVtTh49HdDjaO74Csn+dfKQ5YEZEPEhvbi2u5Hc3HvSdANryOjPTP51qUJD5J
	oFgBfRZ+zvFqnpQmrhbDFbtEcYuB2uUQZhmnKyJaQVVt8/LuyOx3AOT95cqJgYinmiI4BWZI79s
	mcmdpvzd3u62k477RkQ3cATQ=
X-Received: by 2002:a17:906:c142:b0:c55:854a:55a7 with SMTP id a640c23a62f3a-c59ea7d3ba5mr395064466b.10.1798016058978;
        Wed, 23 Dec 2026 00:54:18 -0800 (PST)
Message-ID: <a6d450f6-0195-4f12-aee7-ad332a4a0511@gmail.com>
Date: Wed, 23 Dec 2026 09:54:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 32/42] xen/riscv: remap interrupts to new IMSIC VS-file
To: Jan Beulich <jbeulich@aol.com>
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
 <cd42546d29e683f0aa0cab44f0ec5622f48075c0.1794562488.git.oleksii.kurochko@gmail.com>
 <83b0f5ab-8a74-46a0-96af-bac2232a93df@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <83b0f5ab-8a74-46a0-96af-bac2232a93df@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-33051d/1798016059-772F54E9-726B19CA/0/0
X-purgate-type: clean
X-purgate-size: 1562
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/26 4:13 PM, Jan Beulich wrote:
> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>> @@ -1101,9 +1188,17 @@ static bool imsic_vsfile_needs_move(const struct vcpu *v)
>>   void imsic_migrate_vcpu(struct vcpu *v)
>>   {
>>       ASSERT(v == current);
>> +    ASSERT(!local_irq_is_enabled());
>>   
>>       if ( !imsic_vsfile_needs_move(v) )
>>           return;
>>   
>> -    BUG_ON("unimplemented");
>> +    /*
>> +     * The move maps the new file into the guest's G-stage, which takes the
>> +     * p2m lock, and sends IPIs to the pCPU owning the old file: both need
>> +     * IRQs enabled.
>> +     */
>> +    local_irq_enable();
>> +    imsic_vsfile_move(v);
>> +    local_irq_disable();
>>   }
> 
> The comment explains why IRQs need enabling, but neither it nor the description
> (afaict) make clear why that's safe to do: The caller may expect interrupts to
> be continuously disabled.

I will extend the comment to:

      /*
       * The move maps the new file into the guest's G-stage, which 
takes the
       * p2m lock, and sends IPIs to the pCPU owning the old file: both need
-     * IRQs enabled.
+     * IRQs enabled. That is safe, as they are disabled here only because
+     * traps from the guest are taken so. An interrupt taken meanwhile 
can't
+     * change the hstatus, sepc and sstatus which @curr enters the 
guest with,
+     * as they are restored from its saved registers, nor deschedule 
@curr, as
+     * softirqs aren't processed from interrupt context.
       */

~ Oleksii

