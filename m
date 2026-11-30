Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC80606A320
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FBbgOQrV
Received: from list by lists.xenproject.org with outflank-mailman.1507627.1700664 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY0yE-0005Ce-6I; Mon, 30 Nov 2026 12:59:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507627.1700664; Mon, 30 Nov 2026 12:59:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY0yE-0005CX-3g; Mon, 30 Nov 2026 12:59:02 +0000
Received: by outflank-mailman (input) for mailman id 1507627;
 Mon, 30 Nov 2026 12:59:00 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xY0yC-0005CR-TT
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 12:59:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY0yB-0049R4-V0
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 13:58:59 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d7311-e002-0a2a0a5209dd-0a2a45019094-12
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 13:58:59 +0100
Received: from [209.85.128.54] (helo=mail-wm1-f54.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d7313-5bcc-0a2a45010019-d1558036b563-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 13:58:59 +0100
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso47103675e9.1
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 04:58:59 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8849e598sm937134685e9.8.2026.11.30.04.58.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 04:58:58 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:Content-Language:References:Cc:To:From:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796043539; x=1796648339; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oda788um/LSYyvOOxCgRjS4viLHMxMIUXsD+QlEr3tM=;
        b=FBbgOQrVbsJfKdJjsUWivJTuNKYOyEwuHueIfq+aNoDcYkE3gOrjO2LD2GC/2ox3Uf
         a0pQsqcVSv5jCJqrTOeAAxLoxwyj8HYcx743Lg8tF9QSpO9N1wWepI0yXogfsUetTJtD
         UnrRYpYLw0+M2ENH+HTYdkKfwRrBlfRbDrPvu3GluuF+tcd4/Io49r8fYLLvHd4VYy+C
         RwfFf/C2AnVM2vJ6OBiI+5Fu6ch3yF8r6gILqo7z5TiLq51NZZBBIBOAle47hdpzT3ho
         sj+O2RcOAQD6KPCeeREJnpOBMxz7UZFWT5WX6+Tv+pGmjZ3CSRKS6zsauC3DsbtobSuO
         ZLUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043539; x=1796648339;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oda788um/LSYyvOOxCgRjS4viLHMxMIUXsD+QlEr3tM=;
        b=r3RCnuO6J1ZWi5hij+dHS7xY7qy+e//j8u1WV39p4irdpRJXVxoPI79FVj1xlX5tUk
         U0ppm39MyvEVsdfUtn2onRJ4FZh6a5VaQM42Ph8zGmKtzRk3qWCzDPDWpO4AOIrbcVoz
         0QR2tHgO0/2hadS5G0bgcqwcbRKmLMUv+cIxd+pnBa7ge86KJaL881yjmKb554p/Mqkn
         UdnXvk/zKiO0f1vZbWguK7DUe6dPTGOQB+Fq7/Yb7T6SDzZVQC9ce4jWrWa1JUtA5aiE
         ErzpJ260P+8AB/qWlaxK7nQPwdv+zwHMq6xNsD+aF2mUkNyq59GXy+74I30AKXht1pM7
         LOkA==
X-Forwarded-Encrypted: i=1; AL+hErHwrrKR1EEPUgd0iQZ+dq3ukfZpbdWr0VzSF4E8/q6CCFuLA5mfMr7E5JFxgfCiedPsah42KkOiGrA=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+fgCZKF3tm8uztQOLDpSqhFXbbIVpL90fSWoFwXdHektvFf7jE
	D/kM5g14xREOTFE/XefLdxSg+D+F6JHb97iXJJXExgmrNw7s9hBz4UsvlXnJ4I8bsQ==
X-Gm-Gg: AZFdTZfcpCvo0YsTh1Fi02u8H3dtxTTKASPvoCBG8jGho/R/q0S6fGhYr8ThRbcED/5
	6pAiRSbLgo/gSQy37jrF2ba/zdZGxT1Kimc9DKeuL0TWbAEP2lZMlQxblhZzwpryUqcPyoRSRLJ
	/HHWk3JbS4y2jUy3qmNB+3pMtmfXleu3Qf03SX5JTU5SvrxQBsRDK+vr/1bDaHgAhvK7+ykcxF5
	BYqjLDPbSCUJ6w9vizQ4Tg0Lo/Icg3grMtPOrcCQy2M9hurdcf+oRgx80Pe047C4r510F2wLWV+
	ik29qgV6/YvgCkl3TCZqtINC6iiTNd+015BT0eCv8ZFUJ+E3SwGMNJ8mlySJtV8RBB66axKwxSF
	OdEPIMv6apnH2vTCLRin++rSogOnW/1C4cV46S4ZFBwHwNdbvRZPy4JDNBnT7yJpPMXe46MoNdW
	sr4ix7ZXeLVhEVgPFhkoNB7QH/m9OfqKpJzOZY0CnY1dVXRao1lsT0qBabSilz0oARR6rdAaUOI
	5L9FEe6g0sFmlQxuS0EV2MttzvX6MMQJgNkg+2FpuK6joUX6108WSbHvDgB1zZahl6NJbh2uSkd
	u5Lp7mA7k+pAFTEp4sZLVbGllsQ4hlH6zi1gHgKrvbCWib1JW8IkhlhjZcST6jofTH/9kuhawZK
	luwartLZttcnsQlo1K2Q=
X-Received: by 2002:a05:600c:5308:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bb887ca192mr667227545e9.2.1796043539143;
        Mon, 30 Nov 2026 04:58:59 -0800 (PST)
Message-ID: <4749a2b7-6468-47c1-b559-ebab7e6a4073@suse.com>
Date: Mon, 30 Nov 2026 13:58:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] x86/hvm: don't let EFLAGS.IF block #MC in
 hvm_interrupt_blocked
From: Jan Beulich <jbeulich@suse.com>
To: chunjie.zhu@citrix.com
Cc: andrew.cooper3@citrix.com, jason.andryuk@amd.com, roger@xenproject.org,
 teddy.astie@vates.tech, xen-devel@lists.xenproject.org,
 ross.lagerwall@citrix.com
References: <cover.1794482561.git.chunjie.zhu@citrix.com>
 <b1b1e6b0b0f5630debc9d6f2a05ccc90693c1631.1794482561.git.chunjie.zhu@citrix.com>
 <4d445414-07bf-4743-a358-cca5fd6ac913@suse.com>
Content-Language: en-US
Autocrypt: addr=jbeulich@suse.com; keydata=
 xsDiBFk3nEQRBADAEaSw6zC/EJkiwGPXbWtPxl2xCdSoeepS07jW8UgcHNurfHvUzogEq5xk
 hu507c3BarVjyWCJOylMNR98Yd8VqD9UfmX0Hb8/BrA+Hl6/DB/eqGptrf4BSRwcZQM32aZK
 7Pj2XbGWIUrZrd70x1eAP9QE3P79Y2oLrsCgbZJfEwCgvz9JjGmQqQkRiTVzlZVCJYcyGGsD
 /0tbFCzD2h20ahe8rC1gbb3K3qk+LpBtvjBu1RY9drYk0NymiGbJWZgab6t1jM7sk2vuf0Py
 O9Hf9XBmK0uE9IgMaiCpc32XV9oASz6UJebwkX+zF2jG5I1BfnO9g7KlotcA/v5ClMjgo6Gl
 MDY4HxoSRu3i1cqqSDtVlt+AOVBJBACrZcnHAUSuCXBPy0jOlBhxPqRWv6ND4c9PH1xjQ3NP
 nxJuMBS8rnNg22uyfAgmBKNLpLgAGVRMZGaGoJObGf72s6TeIqKJo/LtggAS9qAUiuKVnygo
 3wjfkS9A3DRO+SpU7JqWdsveeIQyeyEJ/8PTowmSQLakF+3fote9ybzd880fSmFuIEJldWxp
 Y2ggPGpiZXVsaWNoQHN1c2UuY29tPsJgBBMRAgAgBQJZN5xEAhsDBgsJCAcDAgQVAggDBBYC
 AwECHgECF4AACgkQoDSui/t3IH4J+wCfQ5jHdEjCRHj23O/5ttg9r9OIruwAn3103WUITZee
 e7Sbg12UgcQ5lv7SzsFNBFk3nEQQCACCuTjCjFOUdi5Nm244F+78kLghRcin/awv+IrTcIWF
 hUpSs1Y91iQQ7KItirz5uwCPlwejSJDQJLIS+QtJHaXDXeV6NI0Uef1hP20+y8qydDiVkv6l
 IreXjTb7DvksRgJNvCkWtYnlS3mYvQ9NzS9PhyALWbXnH6sIJd2O9lKS1Mrfq+y0IXCP10eS
 FFGg+Av3IQeFatkJAyju0PPthyTqxSI4lZYuJVPknzgaeuJv/2NccrPvmeDg6Coe7ZIeQ8Yj
 t0ARxu2xytAkkLCel1Lz1WLmwLstV30g80nkgZf/wr+/BXJW/oIvRlonUkxv+IbBM3dX2OV8
 AmRv1ySWPTP7AAMFB/9PQK/VtlNUJvg8GXj9ootzrteGfVZVVT4XBJkfwBcpC/XcPzldjv+3
 HYudvpdNK3lLujXeA5fLOH+Z/G9WBc5pFVSMocI71I8bT8lIAzreg0WvkWg5V2WZsUMlnDL9
 mpwIGFhlbM3gfDMs7MPMu8YQRFVdUvtSpaAs8OFfGQ0ia3LGZcjA6Ik2+xcqscEJzNH+qh8V
 m5jjp28yZgaqTaRbg3M/+MTbMpicpZuqF4rnB0AQD12/3BNWDR6bmh+EkYSMcEIpQmBM51qM
 EKYTQGybRCjpnKHGOxG0rfFY1085mBDZCH5Kx0cl0HVJuQKC+dV2ZY5AqjcKwAxpE75MLFkr
 wkkEGBECAAkFAlk3nEQCGwwACgkQoDSui/t3IH7nnwCfcJWUDUFKdCsBH/E5d+0ZnMQi+G0A
 nAuWpQkjM1ASeQwSHEeAWPgskBQL
In-Reply-To: <4d445414-07bf-4743-a358-cca5fd6ac913@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1796043539-4E7445FD-856B619F/0/0
X-purgate-type: clean
X-purgate-size: 1083
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12.11.2026 15:15, Jan Beulich wrote:
> On 12.11.2026 12:35, chunjie.zhu@citrix.com wrote:
>> From: Chunjie Zhu <chunjie.zhu@citrix.com>
>>
>> EFLAGS.IF doesn't mask NMI or #MC, but hvm_interrupt_blocked() only
>> exempted NMI from the EFLAGS.IF check, so a pending #MC was held off
>> while the guest had interrupts disabled.
>>
>> Exempt hvm_intsrc_mce as well.
>>
>> Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
>> ---
>> v3:
>>  * New patch.  hvm_interrupt_blocked() only exempted NMI from the EFLAGS.IF
>>    check, not #MC, as noted by Ross.
> 
> I.e. Reported-by: wants adding? (Happy to do so while committing.)
> 
> Reviewed-by: Jan Beulich <jbeulich@suse.com>

Hmm, noticing only now that a long while ago I posted a patch addressing
this in (imo) a better way [1]. I don't think I ever had any (written)
feedback on the v2 there. ISTR Andrew voicing unspecific concerns, but
imo that shouldn't be a reason to keep a patch in limbo state for several
years.

Jan

[1] https://lists.xen.org/archives/html/xen-devel/2023-09/msg00357.html

