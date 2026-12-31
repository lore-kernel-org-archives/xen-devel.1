Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01988606A683
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 16:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN38bGu8
Received: from list by lists.xenproject.org with outflank-mailman.1553744.1724989 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjIyK-00035R-Oi; Thu, 31 Dec 2026 16:25:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553744.1724989; Thu, 31 Dec 2026 16:25:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjIyK-00035K-MA; Thu, 31 Dec 2026 16:25:48 +0000
Received: by outflank-mailman (input) for mailman id 1553744;
 Thu, 31 Dec 2026 16:25:47 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xjIyJ-00035E-Ku
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 16:25:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjIyH-002Juy-F3
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 17:25:45 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3681cb-02d0-0a2a0a5309dd-0a2a4507af94-36
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 17:25:45 +0100
Received: from [209.85.208.49] (helo=mail-ed1-f49.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b368209-b4ea-0a2a45070019-d155d031bcad-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 17:25:45 +0100
Received: by mail-ed1-f49.google.com with SMTP id
 4fb4d7f45d1cf-6de3cd256a3so4528000a12.0
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 08:25:45 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6e1c6761321sm1199955a12.28.2026.12.31.08.25.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 31 Dec 2026 08:25:44 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798734345; x=1799339145; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y/RzghSow+Hqr1q+1tWZD1afZGkhWWxWC8S6csePha0=;
        b=NN38bGu8OutGek+mCTgp9G0c/7fbIM0ZyxXAHOWdqcrbcet/MFeLzJQHxWyEhXaQfv
         uGsbDvmkKZ/viV3AeVSimwYStmIbQDafJefOEfKw4UI1JRRPzzV0mMsgIriZOIaaakoB
         aOwSQpYtE53c/Xu+s1XPFTWGCiIqnVIXiSWGRnRljWMxSC6OQYiaWSbdhFCshS2ToQs0
         HMBrONkazANsMrtmuvANwa6FteDQI3aJKYTwM55WJpu7vK5/XH6RzkBcfSaaaLMZmJMa
         5WYne2YQVBxp7CSZ2Ue/YHnUCUzebu3YJRatYTlTXvYIr2WUxBTckuhjVAVrB44ITK/9
         7zYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734345; x=1799339145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y/RzghSow+Hqr1q+1tWZD1afZGkhWWxWC8S6csePha0=;
        b=Th8OfLjglOMxYZtIMRKEz0ak9pgrejVAyXlQ7ITIv0br0FvXL0C5SjO6yIpMX2Pj6r
         U9w7E1savz18J3azLRnevp3H8lglQkvCbu+IziEm70JLPN7QY7Ky2iPfMkBspTN3q2x8
         5MZTBeD210YjVHwiTNJ3NN/qYSmE/tT3Ya2ROUPotKRjVwwb/FVQA5V039fJSW4YnCWM
         XQHWmruvF26/bKSt0qR+Nby/J4H6gLuAt5HOQupDUTHQ10Mgq4CmmavAdND5ks2whNdp
         fmm3CpXHAhuU18sg4H9t9ezqp2joKKlKVzJninhHUnq1h+cDBGAHlwX/yjGPlQ+tw8hn
         Bklg==
X-Gm-Message-State: AB4q+uFhoR+md8B/1kUXB1iU0/mxRPP3LFOY6z3FTG+s7u+rZB8sVxR4
	s9TbdmgQ3wkHyGDL2W92YDCwswZRA/5rtfZvnH50GG/UTNOm4nWwXIFF
X-Gm-Gg: AZFdTZcJsDXtva/vRRUlfCXH4Pwwu2QeK44oavm9AbwLNcsUhf0AVXBUj69WDvj1vBt
	Sey+067cEm4RLSzr0F/fhBIhoIlFmGmqpvidvs41JZx3IcRsLzKPauhJcfVKCNoVGVDGaynXvoH
	JZN/EiixH/g3aKcJ3J+UCL7XqgtfOZWZiHO70qSROB6hmmq+QolqrJBMhKWTbEE1Ww4Cofn7617
	if6wS5xwYYFdjOOIe6HR1ruMfNmXSKqB5aEuZLycPMrw5LgveG+8G6UT0Bmli0uuze7P2kWHV0v
	+mKAd69RH4pjJauo+0hSaHSp0IGkqXnDfKGanx3DRcY4GAGHj8YFCAFp6F8uFPiClNEGXhfKnSf
	3vzv6/jN/VpzGw2cYPrSFv2JC8Gue6NBAoNd4axdJhAr4imjFsXYAgD03w2MrDvWJaa9D2h/3o9
	FzU4jrAFXT5gGLH6Cs1N8fmaVmLsfU6MU1911FIoMjnWEuPAn2cQlSWilM4zf73uW652O6Df8Lw
	3vYo7QASNELaIqpLHzmfsIy4fqB/D3h2CfnsKAhUglLx1+2+vP5oUqpJgMTRMoHRtwN9OYF0ngD
	Elga6o9U+dZeQE3qdtCQ7Ln/W/2v/FakxvTkfuqLGhgMP3nGujfdlr+ms2aJcG71us8eHee0BCl
	qmMrTPChoef71IIXL2g2rabQ=
X-Received: by 2002:a05:6402:a6c1:10b0:6dd:26a0:6138 with SMTP id 4fb4d7f45d1cf-6dd26afc41amr4717676a12.33.1798734344636;
        Thu, 31 Dec 2026 08:25:44 -0800 (PST)
Message-ID: <c69ec511-3081-4ac9-a24b-c0ff5d9c039a@gmail.com>
Date: Thu, 31 Dec 2026 17:25:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 12/39] xen/riscv: add guest page fault handling stub
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <78c0f7990d3760eb7d60f8dcb9babeafe8e3e703.1798106449.git.oleksii.kurochko@gmail.com>
 <1798726297.8631fc262581453bbf619ec5b2062170.1a2cc712715000f201@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798726297.8631fc262581453bbf619ec5b2062170.1a2cc712715000f201@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1798734345-378D1AE4-79BC6535/0/0
X-purgate-type: clean
X-purgate-size: 3146
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/31/26 3:11 PM, Baptiste Le Duc wrote:
>> [ ... 221 lines skipped ... ]
>> +void handle_guest_page_fault(struct cpu_user_regs *regs, unsigned long cause)
>> +{
>> +    struct guest_fault gf = {
>> +        .regs = regs,
>> +        .cause = cause,
>> +        .gpa = INVALID_PADDR,
>> +    };
>> +    int rc;
>> +
>> +    gf.htinst = csr_read(CSR_HTINST);
>> +    gf.htval = csr_read(CSR_HTVAL);
>> +    gf.stval = csr_read(CSR_STVAL);
>> +
>> +    /*
>> +     * htinst reports one of the special pseudoinstruction values when both:
>> +     *   (a) the fault is caused by an implicit memory access for VS-stage
>> +     *       address translation
>> +     *   (b) htval holds a nonzero value: the guest physical address of that
>> +     *       VS-stage PTE, not of the guest's original access, which is
>> +     *       unknown as VS-stage translation didn't complete.
> 
> While reading that, I found that htinst_is_pseudo() doesn't check that
> htval holds a nonzero value to determine if it's a pseudoinstruction or
> not. Is it expected? If yes, it looks weird when reading the comment (and
> the commit message).

Yes, it's expected. A pseudoinstruction value by itself means the fault 
was taken on an implicit access for VS-stage address translation, i.e. 
(a); that's what the values in the "Special pseudoinstruction values for 
guest-page faults" table stand for. (b) only says when hardware has to 
write one rather than zero ("If both conditions are met, ... zero is not 
allowed"); it isn't part of what the value means.

Besides, htval isn't used on this path: we only inject an access fault 
of the original access type. Requiring a nonzero htval as well would 
instead send a pseudoinstruction with a zero htval down the MMIO 
emulation path, as if it were an explicit access of the guest.

I can add the following to the comment:

      * A pseudoinstruction means (a) whatever htval holds, so htinst 
alone is
      * checked.

Probably it will be more clear than.

> 
>> [ ... 34 lines skipped ... ]
>> +    case CAUSE_FETCH_GUEST_PAGE_FAULT:
>> +        /*
>> +         * Guest is trying to reach unmapped/unpopulated, or G-stage PTE
>> +         * doesn't allow execution (X=0). Generate fetch fault in this case.
>> +         */
> 
> Just for my own understanding: here the faulting access is the
> instruction fetch itself, whose GPA fails G-stage translation, right?
> And htinst isn't a pseudoinstruction because it isn't an implicit memory
> access for VS-stage translation?
> 
> If so, I think it could be worth rewording the comment to something like:
> 
>          /*
>           * The guest is trying to fetch an instruction from a GPA which is
>           * either not mapped in G-stage, or mapped without execute
>           * permission (X=0). Inject an instruction access fault.
>           */
> 

Right: a fault on an implicit access for VS-stage translation, i.e. the 
pseudoinstruction case, is dealt with before the switch, so what gets 
here is a fault on the fetch itself. I'll take your wording.

Thanks.

~ Oleksii

