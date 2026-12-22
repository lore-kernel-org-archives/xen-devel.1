Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4D4606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RwRNOpih
Received: from list by lists.xenproject.org with outflank-mailman.1545177.1720277 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg0ic-0005WY-Fm; Tue, 22 Dec 2026 14:19:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545177.1720277; Tue, 22 Dec 2026 14:19:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg0ic-0005WQ-Cb; Tue, 22 Dec 2026 14:19:58 +0000
Received: by outflank-mailman (input) for mailman id 1545177;
 Tue, 22 Dec 2026 14:19:57 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xg0ib-0005W4-6P
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 14:19:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg0ia-007dsL-JS
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:19:56 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a8709-bab6-0a2a0a5309dd-0a2a450b8806-12
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:19:56 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a870c-b7e8-0a2a450b0019-d155802ee410-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:19:56 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so6577315e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 06:19:56 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f96d9sm377068045e9.8.2026.12.22.06.19.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 06:19:55 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797949196; x=1798553996; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sFeIy6hUdc7YzD1tyJKX/Uu3puPVXTC16wxIwQlt0Gw=;
        b=RwRNOpihH7qb6IY8N1if38kY4wa4lNjj29qOjnSlRK6yMjJUKXPsE/DlqDH9MnsXqy
         olai1HqQMD2nehEWCw/nDMz2UFFQUIwrWmZqOK6u7pAXkw9SlicNDO9zCFa69CGge/vW
         Ynzuc2FEzZoUzY94OGbrGPu1eSnhLjtV0yHNkmPAF9rLvlaHEjXJFlAlOLcxLIRHuN7H
         SIb4IC8WNDAMUTUqwqZwZhv61HTL1joUbVr+L7ZsWShcKAJkhXGObeYkJpjRqDEfv3E9
         jKDX+4D53aqjq/Woy5tEZ/sC4WvKZEVmwMZbo16mSFGFDgfa+sVosvAp53ulP+eS91jR
         hnDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949196; x=1798553996;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sFeIy6hUdc7YzD1tyJKX/Uu3puPVXTC16wxIwQlt0Gw=;
        b=OW8LloFpO/UKGqG+B4Sr6PiB6sK3dMP9ocSHY6s+OGR4AWUWJY7oQHMogo152dZjuO
         wWBy1eN35zHdjZdls2J3imxXx39WnIp6c/7kqEB5etnqF9EXEnPEMC9IVVF4Rj4t0NSG
         hUsKNFlIsPAjELpV8ypQZX7Ls3qSu2V+uahs3V4cecVrUme8kRhTW3jP1ovYVrctbycc
         aYtoPLzm5HSsB1DLgk7c21GZjYz0E5S+TLmjfLUNaO29hUiEzDZdRF3K4/L8z7I0lljA
         OWBiB5GOk/6ZsFqszw93qSyA5xt81DRX7e/1uCsDdsXPMAvGb8F0uAGPN7bNrje//C94
         xNBA==
X-Forwarded-Encrypted: i=1; AL+hErEvTaF2rb//8+RBYx7Sh4pDJbLRM6zsp5R/p2+VHTvc82bVWDXPQxMkidYhzogCvmgRoo5cwZndGOk=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEnlbptHnOeFPBAdBeqWpLJf0WnMI4VDQtwyOEY0fVFjnqDqBGT
	wPT8Hy87CTM3hnuvv6GqSKaVuZfL9R4MKDJsjw0tjby/KlJTs4TTr1HO
X-Gm-Gg: AZFdTZcLQGl7k4tzLp2Dd+Vm+8mmcC75ZE8GQXaRDaQzHSky5lC2cdBLman/oV7CMug
	BUDCR2U0nBBlQBdMR7WIGP17D5KnGfy/JkADjhx39tUfboWYh3JYdA7w6H2k7Wo3KekzIJ1kjSF
	9ypNtDXnKCssYME2mUALZGF5JueEelEIIzaMoxlj08u7i8HTLPOQJtVuL8vlF65VwzKfN03WV8Q
	ZZKr09LAfkhl6kPshdU7701Nn2LD8FxkkttaYbGR707Vzt0K43PjzJbGVqCxEN4nSmGoUl6KW22
	jMsNEsdzkKNRm4VEA0In92+u9A/OpgI6aR7kmzjeJJBwkG7YxpJ6YIFrlR2b1AGTXVysZiK1Msy
	F7SVdMMixkuk5eLBLc06aF1jvr8WzVgaF/tpB6Cny0SApzBAVaacGQbDF9J0T8El1STdAgLPUIa
	BfyApkxTiVTdDe2x29puBae81ba1qe5jVXROqsYRGTSiR1T0+fPvKLe2zlnWGIaTc7OC1oHycNv
	AF+nzgsQqVqsOQBlO117DKifsv4H04pEB0zCpxXvpBteZV7aG2Vtg/MaNKMTYAaDHoRS/iZNlw7
	LC+F1C26IFZNl9Wr/E2bi1P9WIHZQrcoxrz0v7MFvUft3FhpLMGgPe40QubOtc90dG/Vx3wWQ6y
	G4bioXbCZnQ670kAt0QuYn4HqyyQ6orGHA1zTRd3AIy6H
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdcf8dd21dmr40814665e9.26.1797949195712;
        Tue, 22 Dec 2026 06:19:55 -0800 (PST)
Message-ID: <7a8f0eb4-7a21-41c9-afa1-44d1db315c45@gmail.com>
Date: Tue, 22 Dec 2026 15:19:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 28/42] xen/riscv: introduce IMSIC h/w interrupt file
 attaching to vcpu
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
 <76f940e802db7ac8c4b02c3891678c3e5acb6971.1794562488.git.oleksii.kurochko@gmail.com>
 <4793d889-fbce-4aea-8d5d-2dd08c306ee5@aol.com>
 <3c670f5c-781a-4e0a-8d1b-853bac1b4c03@gmail.com>
 <fdaf6b7a-8207-4a22-ae9d-e24752f7addf@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <fdaf6b7a-8207-4a22-ae9d-e24752f7addf@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1797949196-1A2C49EA-DF722A34/0/0
X-purgate-type: clean
X-purgate-size: 2820
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/26 3:02 PM, Jan Beulich wrote:
> On 22.12.2026 13:54, Oleksii Kurochko wrote:
>>
>>
>> On 12/21/26 12:23 PM, Jan Beulich wrote:
>>> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>>>> @@ -435,6 +479,77 @@ int cf_check vcpu_imsic_init(struct vcpu *v)
>>>>        return 0;
>>>>    }
>>>>    +/*
>>>> + * Arguments of the imsic_vsfile_local_*() helpers, which work on a guest
>>>> + * interrupt file of the pCPU they run on.
>>>> + */
>>>> +struct imsic_vsfile_data {
>>>> +    /* Guest interrupt file to work on, i.e. the hstatus.VGEIN selecting it. */
>>>> +    unsigned int hgei;
>>>> +    /* Number of 64-bit EIx groups to cover, see imsic_cfg.nr_eix. */
>>>> +    unsigned int nr_eix;
>>>> +};
>>>> +
>>>> +/* The state of this hart imsic_vsfile_select() changes. */
>>>> +struct imsic_vsfile_ctx {
>>>> +    unsigned long hstatus;
>>>> +    unsigned long vsiselect;
>>>> +};
>>>> +
>>>> +/*
>>>> + * vsiselect/vsireg only reach the guest interrupt file selected by
>>>> + * hstatus.VGEIN, so point VGEIN at file @hgei of this hart for the accesses
>>>> + * which follow. hstatus and vsiselect hold the state of the vCPU running on
>>>> + * this pCPU: save them into @ctx, for imsic_vsfile_deselect() to restore.
>>>> + */
>>>> +static void imsic_vsfile_select(unsigned int hgei,
>>>> +                                struct imsic_vsfile_ctx *ctx)
>>>> +{
>>>> +    unsigned long hstatus;
>>>> +
>>>> +    ctx->vsiselect = csr_read(CSR_VSISELECT);
>>>> +    ctx->hstatus = csr_read(CSR_HSTATUS);
>>>> +
>>>> +    hstatus = ctx->hstatus & ~HSTATUS_VGEIN;
>>>> +    hstatus |= MASK_INSR(hgei, HSTATUS_VGEIN);
>>>> +    csr_write(CSR_HSTATUS, hstatus);
>>>> +}
>>>> +
>>>> +static void imsic_vsfile_deselect(const struct imsic_vsfile_ctx *ctx)
>>>> +{
>>>> +    csr_write(CSR_HSTATUS, ctx->hstatus);
>>>> +    csr_write(CSR_VSISELECT, ctx->vsiselect);
>>>> +}
>>>
>>> What does "deselect" mean here? Not "nothing is selected afterwards", aiui?
>>> Is "deselect" the right wording choice then? Else what guarantees that it's
>>> "nothing" which is selected, when you only restore a previously saved value?
>>
>> Indeed it isn't: whatever was selected before, i.e. the file of the vCPU running on this pCPU if it has one, is selected again.
>>
>> Also, I have in mind the following pairs:
>> A. imsic_vsfile_select() / imsic_vsfile_restore_selection()
>> B. imsic_vsfile_switch() / imsic_vsfile_switch_back()
>> C. imsic_vsfile_access_begin() / imsic_vsfile_access_end()
>>
>> Option (C) looks good to me. What do you think? Any better suggestion?
> 
> A': imsic_vsfile_select() / imsic_vsfile_restore() ?

It suits me too. Let's go with this naming.

~ Oleksii

