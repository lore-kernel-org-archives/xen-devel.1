Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4954606A685
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iAMqSIpj
Received: from list by lists.xenproject.org with outflank-mailman.1553383.1724784 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBT7-0005cz-UA; Thu, 31 Dec 2026 08:25:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553383.1724784; Thu, 31 Dec 2026 08:25:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBT7-0005cs-RZ; Thu, 31 Dec 2026 08:25:05 +0000
Received: by outflank-mailman (input) for mailman id 1553383;
 Thu, 31 Dec 2026 08:25:03 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xjBT5-0005cg-ND
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 08:25:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjBT5-00EUKK-46
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 09:25:03 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b36115e-2eae-0a2a0a5409dd-0a2a450aebe2-2
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:25:03 +0100
Received: from [209.85.208.45] (helo=mail-ed1-f45.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b36115f-f2d2-0a2a450a0019-d155d02dd0f0-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:25:03 +0100
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6d30bdc64cdso9219102a12.2
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 00:25:03 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d36dba61c4sm7966845a12.10.2026.12.31.00.25.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 31 Dec 2026 00:25:02 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798705503; x=1799310303; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CeIFybggEyEMsjpLD+FARfj7QRxhy/occmTPv6R8iE8=;
        b=iAMqSIpj+BLcEtQL/MUyFHizEx6dJA7nQaO/t63pjcYkiC4Yg+ug9y/dmtn5s91cN1
         LEj45mRUO26gCZd8V8pI4w1DyVR9L3B4Co2WfIWz3+x5pMZzqkmkMNGnfgQ74uHobUpA
         RdWMQ15VzgV8ZOpWw+d1coTYh7BMqfvOSklarq69I7qtJzYeniXVP6TJ8hfXlFWcmE9U
         mv2lbqtboG3XqoQmmXxLzbvmF50nCwFwMWtyqTcNubTk3sa92zqrZugwnAKFnO5/UKpu
         1Nb3c3r2nnSk+0F9YWueo8mNZZuIclMYtDyOoDyAzRv9b6kOA8etPEG+4TzUOQdqilsH
         jW6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798705503; x=1799310303;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CeIFybggEyEMsjpLD+FARfj7QRxhy/occmTPv6R8iE8=;
        b=HxSKSIMKvDBmnJAdJ/AEw7J/CqCbR0bCugeWFHplTLhQtZKAPA1zst+3t+26+85OVC
         DzO/LRatjtzLq1uesU+iSrrYhou0uN9oZn4adI3+i+fgs2x85u0BkdZ7xg6B1VKVMiEk
         Vy6sCCU+4Eg2mB09s9UDWWWZTmwNnUISD4yoQH0McccYWm9OCq6cbcEvMMqbxmJUHHIx
         0tqgR9sHtl0/8lHEvtR/3vGehIRoUbdehdfXSzAANVyx4fGPJEY9D5QGa/iWQ2yPugpj
         HqCgkq43idYW35b9TzgWyq7NJAeugTjXFlSjdvffV/2gvzD5C+JjBn/d6suLdKMTPcLa
         hx7w==
X-Forwarded-Encrypted: i=1; AL+hErG0MDXbGDHimEU5Xei1fhcwccN4oWPX1+2PBjS62v3Q3C+112icWmYiyceocBVlOrOMNbq4i9pkDto=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEd96hpUqzZg7fA/MMPK+rOqeBkhXG2zksvrnib979nk5/MBbth
	BR2WlTHrWQICirjFYYSLIt43F2A3n376fwqsyUj9DUqpr5U/i0E0hpaf
X-Gm-Gg: AZFdTZc40xo1SKSz+cAvgyyqDbI8io6E1u68xooATEFyb7cHsUbn+vTgeJP/Bj9mLkI
	5oDFPug0TGpBy7D3VlTgsJlmdgKgd3XrQyg9fq8+SWbJcylZcrvMaUS4ki3DE2Z9/E5wFxACKGl
	v+jPNcbgIGQO1S0ec2BnAsT0Yc5MWnJctMM5GZ9SbrVI7ZrQ40EQ1M8f6dLFYK1XJTJh9SDmAyg
	ChTUGpqydqP3H+/aZombtXvT209oMg67y9RP1JGWWwJk/nqsiXEZ9idAjf53VXt4g1IOvrmaif+
	YsqYSWjY+A2CAgGeXqvdDS8eQzsEvPzxToBF0tt1W/zJRJOcnskD5AbqwGhvMQfTO+8rhrfJkkg
	XZgPybvP0pjReOyJtyNSkNMfCplqmkQXIjF5MR046st6miRHIhdjLdyFUNEMU1MfT6kEOzQCe3p
	0tGXJd8j2hGJq1X+oir5Ms95Y7hjYBL+dVH2Gi5jpqjjhK1JdEbpz5gbC86uTQ3g1Uf56mvn9+6
	P6JhI3T1VlbIa5+CNKAIYqXhovIUhJ3AWiHr1PAh0+p+qphQm9zbsZdZcXviiBf8TPWhLrMy49E
	XKqJoZe/sN+/cV7jDFxS2S3Sxkmm4gGIE4VseHoIz7c7e3DXkHzquONLicjWHhW9TSZhcL28vnG
	n5upEo6qWVklKK0sJ50/izgg=
X-Received: by 2002:a05:6402:2b91:b0:6d1:8dc1:740d with SMTP id 4fb4d7f45d1cf-6d2ff7d41eemr13169056a12.18.1798705502470;
        Thu, 31 Dec 2026 00:25:02 -0800 (PST)
Message-ID: <0411cb24-5625-40ee-b337-74734da7cef9@gmail.com>
Date: Thu, 31 Dec 2026 09:25:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 00/39] [RISC-V] virtual interrupt controller
 (vAPLIC/vIMSIC) support
To: Jan Beulich <jbeulich@aol.com>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <79b25fbe-e327-4bda-b1bc-21b204584e17@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <79b25fbe-e327-4bda-b1bc-21b204584e17@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-4011c0/1798705503-58FC6CFC-A34ACDE4/0/0
X-purgate-type: clean
X-purgate-size: 1616
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/31/26 9:23 AM, Jan Beulich wrote:
> On 24.12.2026 17:12, Oleksii Kurochko wrote:
>> This series adds the initial virtual interrupt controller (vINTC) support
>> for RISC-V guests in Xen, based on the Advanced Interrupt Architecture
>> (AIA): a virtual APLIC (vAPLIC) in MSI mode backed by a virtual IMSIC
>> (vIMSIC) using hardware guest interrupt files.
>>
>> Rather than emulating APLIC in direct-delivery mode (which requires
>> trap-and-emulate for every interrupt and is costly), the series targets
>> IMSIC from the start. AIA lets a hart implement several "guest interrupt
>> files" (up to GEILEN), so external interrupts can be delivered to a vCPU
>> directly by hardware via the VGEIN field of hstatus, without a hypervisor
>> round-trip. Xen only has to emulate the APLIC MMIO programming interface
>> and route the guest's intent onto the physical MSI topology; interrupt
>> delivery itself stays in hardware. Interrupts of devices emulated by Xen
>> itself (virtual sources) are supported as well: vAPLIC keeps their state
>> and Xen injects their MSIs into the vCPU's guest interrupt file.
>>
>> The series depends on "xen/riscv: default riscv,num-guest-ids to
>> riscv,num-ids" [1], sent separately.
> Btw, if there are fully-acked patches which can go in despite earlier ones
> or the one mentioned above not having gone in yet, you will want to mention
> that explicitly. It would be nice if the v6 re-submission could be shrunk
> some.
> 
There are some.

I will double check the things and reply to correspondent fully acked 
patches.

Thanks.

~ Oleksii

