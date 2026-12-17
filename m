Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D07606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O954eGmp
Received: from list by lists.xenproject.org with outflank-mailman.1537402.1716972 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCOg-00016u-Cg; Thu, 17 Dec 2026 14:23:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537402.1716972; Thu, 17 Dec 2026 14:23:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCOg-00016n-9w; Thu, 17 Dec 2026 14:23:54 +0000
Received: by outflank-mailman (input) for mailman id 1537402;
 Thu, 17 Dec 2026 14:23:53 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xeCOf-00016h-Ka
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 14:23:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeCOf-008lde-0Y
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 15:23:53 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b23f063-2eae-0a2a0a5409dd-0a2a4508d8fa-48
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:23:52 +0100
Received: from [209.85.221.44] (helo=mail-wr1-f44.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b23f078-f659-0a2a45080019-d155dd2cc08c-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:23:52 +0100
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso525013f8f.2
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 06:23:52 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327cc2sm12627835f8f.37.2026.12.17.06.23.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 06:23:52 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797517432; x=1798122232; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBjC25ugJlBowkmeWO5J+gaIdBp8JMx84SvHnzcSg/w=;
        b=O954eGmpGJHuRkcc29oYZL8crrt/bJ+nFgUyf2yQ1H0xUbuKzVbcDlBtY1tblXpPMn
         xdBc6RF22xpuEFIEnfUKg/s2YPaZXLkHywa0fKFy5GDlVrpd0o6op1ZnQ1Qcycu+W0FP
         0phkSYjn1d5+Sn/wvmE7EpGqeQK/iS6Vis3m6AbU9Rs7IjFizDc/us18qrydp4KzBfLK
         qPDT0MGnysboVkXU6Nl8ogpjOngqW2EG3frc2c3Z+Od0n88JeikND7gr4+BwUJsagWDd
         RPsmQmqCP+YH9lc/YnSedjaK+PRUdtONL68ScDNJkrkJqbwLuEmQpAN587S+7oAJPGse
         dOjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517432; x=1798122232;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SBjC25ugJlBowkmeWO5J+gaIdBp8JMx84SvHnzcSg/w=;
        b=wypu+Dd3xIezjXYfXakUsDcxQHLsY/qFWBoAemrPxBohnWMjW9Tcep8c+xQUUtKF9B
         NZgiI9fPdtaNX+CoH/KeU/56P0yOrH1+CyjktMBpXbYmTqe0FMNj6RdK8dO39N5Gd+fF
         zEMAHrRytcaRRSmvqvsVfv3JywYBHEgnBy7YW2ka+af4VgoBg2BLCPpGizsfwAwZFFE2
         FQEngX1JI65oFak8UpUOjJ4VjvDKpXo1F0YYuAszN6HXYAXzEzKyCl4w+iXmcOHBc1zm
         1Aqbhwrf+iJmdaiCiq/vAM6BC9dZcd/KMJIdTicFKArccvSYRkBJA3usuFvb4D52n5wR
         jxXg==
X-Gm-Message-State: AB4q+uF8gKwoIZrhXkBMxgSC1qBD8uEnXGEHDtWgEVp5zWtIXBSwIfqI
	lWH1X2MrNDIh3kYOQkAZMwpKCqD6irmKKspX33BQrNGQ4DcfzS7A77JDcnjSYw==
X-Gm-Gg: AZFdTZf09el0ScEpu/R8up9A32UYJb5OLQABT+Zm1KEB065GnFirbpr26TfYsme1QTN
	dPGshXJ8HSjHrBnKiW0JbsmJxbdrZJcIu6k+W6Lx71FXeMujHcaezByoYdzERADBQ26r31MLLrS
	1ufg5DgdSO31XjAZprYVcy4VvE3q8mq39RHz4rF0jQPpbm5QPSqPPFe6Uo7ttgcDEVHNzqzT6rJ
	uVpfzNs4vsSc0sfjgz1/jWwX/vlPa2gTavrm/SwZPAS6MPZz8fFU18kgQfkPaVccIKB7OyASE0A
	+ckdNo6m9kOAyjxM88MdHTfEdgnSgoh3ZCsKdC1sLKvn7w+WNNPqrZhC+4zL6Vkrov6ejXJrgLR
	iS1Ontj+T2vtozJPTPoJbj2ovPQE+OO0X4OiIWsSexzn3CU7yqDR3+BGHkXz8mDGiUciRhq802u
	K9gCISaWYGsJ4JlFgDkwYfDP5+k9B85PAd2oMJbLhbyYAKubOntlLARE1HtG2nlBuSpH3izMj5t
	clxZzkBL0HYa2JRGRWef/jVvQE9RZVIBItBzWDXScg4aNJdACCRf0tE6PgwFwpOyOqqDD6dOZaQ
	qEffdVn4bMnyeNq8rfuNGAS3E3WglVpTqxrjzxDmqDGx4IZX4UBIPCgjuZVdtsm98LsOz7XI/mq
	IWW9glFVM/Y84ZvteLA419Hc=
X-Received: by 2002:a5d:5f46:0:b0:4c9:845e:7722 with SMTP id ffacd0b85a97d-4ec1a883b73mr4348391f8f.3.1797517432303;
        Thu, 17 Dec 2026 06:23:52 -0800 (PST)
Message-ID: <eac139bd-634a-4fd4-a57b-7a81f41aa0fa@gmail.com>
Date: Thu, 17 Dec 2026 15:23:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 30/42] xen/riscv: implement APLIC-IMSIC-hart sync
 barrier for vCPU migration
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
 <2a550952791c51f2f895e954da6f280a42d13cbe.1794562488.git.oleksii.kurochko@gmail.com>
 <1797504425.8631fc262581453bbf619ec5b2062170.1a2839cdda1000b29b@vates.tech>
 <d1e54318-ab14-4ed3-be01-d918cea7a4da@gmail.com>
 <1797514310.8631fc262581453bbf619ec5b2062170.1a28433b17e000b29b@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1797514310.8631fc262581453bbf619ec5b2062170.1a28433b17e000b29b@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1797517432-CFCD387B-97F35965/0/0
X-purgate-type: clean
X-purgate-size: 1905
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 2:31 PM, Baptiste Le Duc wrote:
> On 2026-12-17 13:27:33+01:00, Oleksii Kurochko wrote:
>> On 12/17/26 11:46 AM, Baptiste Le Duc wrote:
>>
>>>> [ ... 88 lines skipped ... ]
>>>
>>> I'm not sure this BUILD_BUG_ON() check belongs in this function. Why
>>> didn't we put it directly in imsic_parse_node()?
>>
>> I'd rather keep it here. It doesn't check what imsic_parse_node()
>> parses, but what this function assumes. imsic_parse_node() already
>> limits nr_ids to IMSIC_MAX_ID, which is an IMSIC limit, the assumption
>> that any such identity fits into the EIID field of genmsi is made only
>> here in aplic_genmsi_barrier().
> Ok I see, thanks.
>> [ ... 50 lines skipped ... ]
>>
>>       static unsigned long imsic_eix_isel(unsigned long base, unsigned
>> long id)
>>       {
>>           return base + (id / BITS_PER_LONG) * (BITS_PER_LONG /
>> IMSIC_EIPx_BITS);
>>       }
>>
>> with base being IMSIC_EIP0 or IMSIC_EIE0, as the other accessors take
>> the register number rather than a bool.
>>
>> The suggested commit message will look like:
>>
>> xen/riscv: introduce imsic_eix_isel()
>>
>> imsic_local_eix_update() open-codes the computation of the *iselect
>> value of the eipX or eieX register holding the bit of an interrupt
>> identity. The same computation is about to be needed in more places, so
>> factor it out into imsic_eix_isel().
>>
>> No functional change.
>>
>> Suggested-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
>> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>>
>>
>> What do you think?
> Why don't you keep it inline? Instead of that LGTM! Thx.
> 

IIRC, there is no any sense to have inline for static function in C 
files as compiler is smart enough to optimize it and actually inline it.

static inline for the functions only useful if the function is in header 
file.

~ Oleksii


