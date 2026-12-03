Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84DA606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Z+tYukJF
Received: from list by lists.xenproject.org with outflank-mailman.1512749.1704683 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZA3d-0002CJ-9B; Thu, 03 Dec 2026 16:53:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512749.1704683; Thu, 03 Dec 2026 16:53:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZA3d-0002CC-5c; Thu, 03 Dec 2026 16:53:21 +0000
Received: by outflank-mailman (input) for mailman id 1512749;
 Thu, 03 Dec 2026 16:53:19 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZA3b-0002C6-PV
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 16:53:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZA3a-004Lut-QW
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 17:53:18 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b119e60-bab6-0a2a0a5309dd-0a2a450ca344-40
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:53:18 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b119e7e-f479-0a2a450c0019-d155802ee95e-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:53:18 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so148413825e9.3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:53:18 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172f3635csm192967f8f.26.2026.12.03.08.53.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 08:53:17 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796316798; x=1796921598; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z2VVBPGYxZx7K4a4mrBMIST7HhOL1ome/WIM2RRu4u4=;
        b=Z+tYukJFz8moIrxhCtP/MVBUN4O1oZkao3Y0N4RIvq3UAfl4DYBnqTb0DX1wR8yxj5
         lZPYzjzB8ML0E0vIKCXoASLsC5ihBE66TDck0kaMLUtWj3C43Jii6khNa1xp1s5wNO7R
         /GigKJKxAUBPOJWheCHbWbD2GsN01wTC4HwhwvAGNVZW8NUE4UA2rl5i68oY6WgN6Ugd
         JkRxFmES5y/3vihbHgjPTiVYm0aaJ+lyhnfBQ7iVcw2czK7K4eAO8dP4sK4xQvwFhAAW
         aFtxJcAd9PdtSOmPuM5jd3NUCX4NtN8DpBROpEnN+ZjEyM4wlIHjAuvIrllcmhDPHYoX
         fYAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316798; x=1796921598;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z2VVBPGYxZx7K4a4mrBMIST7HhOL1ome/WIM2RRu4u4=;
        b=TF+Y02kPnEOxB9HPM4WmFzZdC6zRHTTb0dUPxSUbSZ9GwjEMUF/PZuZwb3AnRm/GvD
         OvC/3mN47gmrMk7LsfU7IQ5aMjUBjYcBJ1CZb/VbeLADV5HSASTbPmxvb6h2x/AB+0NK
         gyah0GbB5ti1VlGQfcjljVaS66vy1WM68vlNl4IkLk3qrqC8BOwOUd7KeVPTt/4WAdRY
         hrdXxFgVvDqsUjEZtTparpgeBnUyoReGBeMgmioK/Yv2aEDH9sRGZByLnrPnXnCP7O/I
         CH6LZ0T9dSy3dMUV2HSPrhWcT3VicPTZHVT/muiKCLS0fUzu1EFbx8l5qy++vDzAMJO0
         rH3Q==
X-Forwarded-Encrypted: i=1; AL+hErEOWjLPzrabepo7M9TWmpzAS7+u9jIsJVvdza7CYqvULybE0U7HuKVsdVLDgyRhsI73HmlkF1J5OCk=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8lfweEyAhIAvdPMNPyCxIgeU+HzwGTUKrTx9RXJC/V7HldBYoR
	ZAXEVZxDpbQmjJXTc03h55DJ1g52mMyWzjX4DaEIUKQ6nlGu9MHnaJAvu7V06kkC8g==
X-Gm-Gg: AZFdTZfeapdkeyOqoyyn2LqAbFl+VI97QQ30qdIJPxTC3Ty2TTn/FG+T5tHmD/B4XZv
	+JL+NyMt+runG+r5AFNe7J12TpGetMnLtywnxAjLf8DaYg+fx8Q8ugfjeVTH2FIaCJK0aSAtNpJ
	nSlj/BbJaQH404YtQ4JOcyjFFYK9q+aXeWbIjazFGDlviQ0Uu+I+7wdFSS5QakMbNquV/aEka5z
	/pe+IARo2ee252bvuyuspbtbrUHw+Ca/TPb1qEFG5zDLf2Z4q6k7YZR7TTTrXblBEnNX/or/CIZ
	NgoIIIFf/QaH/Ew9JCWF2BdF8ZxsCsMhdU0sy/9RxQ/PhoRRFjaSmZFBxNwZDd9pMnaBa591lIU
	SOz9poabkCwf6P/2eAegjoo43ax73zBysp1Cunw+IDRTBcehgaDLnP4LOfp7obR1SSCCpjeLLPc
	NfE76PNS98lOeDuyXf/6e1p3ZzGVkjduqGuvsNwHP9MrbCoW068EB/DC3o0vf0AppGgemsgczzZ
	gnRxYn1XTePSKQ79mMZ6RyCt+fnECV+A3uGXYxtnDxJt6ZHBolDLAH47Dnme3My0dMVAV7XD+Gx
	kngVOd661uREwLcGuDwiM8M3A6O7R0O97kemaqPAYZQve86wFuhIuVT5e6ZZ19IDbm7jGeehzEs
	5vOap9Hz7E8+KqlMN
X-Received: by 2002:a05:600c:34d3:b0:4bb:c483:ecb2 with SMTP id 5b1f17b1804b1-4bbc483ee3emr300171815e9.2.1796316798229;
        Thu, 03 Dec 2026 08:53:18 -0800 (PST)
Message-ID: <451ecd47-9944-4b50-80bd-8947fcd344f4@suse.com>
Date: Thu, 3 Dec 2026 17:53:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 04/65] x86/svm: Pass struct vcpu to svm_vmcb_dump()
To: George Dunlap <gwd@xenproject.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Jason Andryuk <jason.andryuk@amd.com>, Teddy Astie <teddy.astie@vates.tech>,
 xen-devel@lists.xenproject.org
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
 <20261201-asi-hvm-v8-4-ccdab7ae3032@xenproject.org>
Content-Language: en-US
From: Jan Beulich <jbeulich@suse.com>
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
In-Reply-To: <20261201-asi-hvm-v8-4-ccdab7ae3032@xenproject.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1796316798-778D5A5B-3D6A32BB/0/0
X-purgate-type: clean
X-purgate-size: 521
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 12:17, George Dunlap wrote:
> --- a/xen/arch/x86/hvm/svm/vmcb.c
> +++ b/xen/arch/x86/hvm/svm/vmcb.c
> @@ -268,20 +268,26 @@ static void svm_dump_sel(const char *name, const struct segment_register *s)
>             name, s->sel, s->attr, s->limit, s->base);
>  }
>  
> -void svm_vmcb_dump(const char *from, const struct vmcb *vmcb)
> +void svm_vmcb_dump(const char *from, const struct vcpu *v)

Doesn't this change preclude dumping of nested VMCBs, if such was wanted
e.g. for debugging?

Jan

