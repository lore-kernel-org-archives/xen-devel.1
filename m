Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4590A606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Lq996RZE
Received: from list by lists.xenproject.org with outflank-mailman.1531490.1713949 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNVV-00032D-Me; Tue, 15 Dec 2026 08:03:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531490.1713949; Tue, 15 Dec 2026 08:03:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNVV-000326-Js; Tue, 15 Dec 2026 08:03:33 +0000
Received: by outflank-mailman (input) for mailman id 1531490;
 Tue, 15 Dec 2026 08:03:32 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xdNVU-000320-57
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:03:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdNVT-009aVs-HM
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:03:31 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b20f44d-bab6-0a2a0a5309dd-0a2a4509da96-42
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:03:31 +0100
Received: from [209.85.221.50] (helo=mail-wr1-f50.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b20f453-be1a-0a2a45090019-d155dd32bc09-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:03:31 +0100
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a358881793so244920f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:03:31 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28af70b3sm314947835e9.5.2026.12.15.00.03.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 00:03:30 -0800 (PST)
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
        d=suse.com; s=google; t=1797321811; x=1797926611; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=goCyqhnioCzzxvLtFxIrIfCXcpneiIfif80R+ADhuiA=;
        b=Lq996RZEJbPOLYj+NEmwhhK63Mwq1kNcuG7oBNbEY2ogmZD0CC8bMuaI6+kLhW9NNm
         82hQd9CSYBPrcVRcgNfOFNBnA+pBMpctXw5BBxQ/8BhBeCiUHQWUz56D1pgkK05qYeOe
         ETwoVZ8N4KuOzh4Lk3jTWpHr6Rh2vsUDUNa1tUu9rRAm5hEo/R2yePJZ5/lVrEtYOeyx
         Lr1CPdsWtr/A7GB2d+xHRs9v+Bty5qI7l4mSM5ibpz6rkxSMogyEWIiv+fdJGDx7iAvC
         REPY9q0vDYpeFvPOCXXgB8kMjv5/dEKpbLM1jWxjbkWHJ5diSzUZRw0Hrrjx48YQTtdK
         +iKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321811; x=1797926611;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=goCyqhnioCzzxvLtFxIrIfCXcpneiIfif80R+ADhuiA=;
        b=hfPmWFwl6uh1Amm4Kgck4a02EV865gtlYN8Ql3k/pnIb3xurtQW+PGPkNsd9Uytwlz
         uPRlxzuE1Q78F7qKkQWp5KQL0TfY9yp3dGNzZBomZsVJ8WU2QgjTFNkYpSs9NxX4coNF
         F5/DmkovZs6dOjSr0qiQ54XhT05j6a0Bwdp4SPTeAYOL9enlnr1hNtqTQQE/zGWVN8Qv
         HXKiaLi79F8qQNTKrGR+QTB9F2i+lDqTWJCrCdUVAaaKsU1K6Tqau8PLVYkrzDa60WQD
         I1FJUWaRDcpdTwTQElIe1ipqTa/q0cLBw9aiC2j6FnGhukAVgdScaUvNI9CHNTADYNKy
         zybA==
X-Forwarded-Encrypted: i=1; AL+hErEGcofuL9C9DNsENme6MbnNaMgIyLrrEEzrGcQ2MD7bpC2IqHYaioe/SxvmWPcRd7GX2Oyzw60gpiU=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9H9Y2BnWnSWxo3OyLnaMjcH5D1rTL2X5btYdNm8QfTqKRLNr3O
	9J3Q2yhA0pvcGpgU61Bfw2HwtX00bfE8miWTaP/iVUiD2M8SN+mFQ9vRJtYpWZFveQ==
X-Gm-Gg: AZFdTZfQaGTuzstKFOsctcDbF7R2uOHYzwsOzQHwwNWt3Yk/NXVKrkzWoXYocoqqLBZ
	mL10qJM7qjdxpBdsGRnF4PAAnvokvDfPF5b7GTILx1IvQ0RFMJkI19fiS/DUofaE5C6Tub7Hech
	M4i63S5ub0Z72w5MkjibJWfdtYMt5kkMAGzdnmDbO/VrInWpsKS/zcYqxWb0tPYLLHXL/BNmVvg
	MjWAnPv69xLd0/qsdyWl5R4ebsehxyOJMF7K+SLqB3mR6bS/NokOzP/9onhn+Q7D6KXMWz7h98V
	L4TdTVPvSNIEdfk5LVUkY3Qi12IrVLsA7P36DSlOXfyKden71rTHaCxhWji9xTjPujlk3H0N/Uq
	fHxjkJF5QexTe6uWOpDB8CP4fkYq31kh/ErH48pMYyDerX3kxWYrq+YwHjmC16rVjSTlOZcg5f8
	dHln+5MdK/D3fb391/oekbIjHMP/UCQTkkpE0Fln+1mX5VVLpa6OrIS8oPsP5fOBvD4L+GWzCfR
	62pxi/6PWZWFiCyQSmBAPLpMJiIHN6IrcNcrVF3Ex0pDeLvNuXWdgGdCSh7/5hAiJsmLPQA1h/S
	QqAt1TgEaT/OM2jcfRES2CJ90ZWWqTJb339Cn2VFmPQTtN3o2pQCGwv359SqqukV0T9RcL/RDms
	XvOusn7X2OaXzKsE4
X-Received: by 2002:a05:600c:4f0e:b0:4bd:8f9a:9654 with SMTP id 5b1f17b1804b1-4bd8f9a9750mr6498935e9.5.1797321810969;
        Tue, 15 Dec 2026 00:03:30 -0800 (PST)
Message-ID: <7b30fa19-cd5f-439e-a505-9868d6a9433f@suse.com>
Date: Tue, 15 Dec 2026 09:03:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/21] eclair: set the STD.macident limit
To: Nicola Vetrini <nicola.vetrini@bugseng.com>
Cc: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>,
 Doug Goldstein <cardoe@cardoe.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 xen-devel@lists.xenproject.org
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
 <1e035e95fe5fc2d042bcb4a372f125e65fadd3d3.1797276215.git.dmytro_prokopchuk1@epam.com>
 <7e773253-fa96-45ca-9765-64e6d1245bad@suse.com>
 <b0c3ba5f9699f1c13e7d2237b2ea0269@bugseng.com>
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
In-Reply-To: <b0c3ba5f9699f1c13e7d2237b2ea0269@bugseng.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1797321811-3BCD7034-4F88606C/0/0
X-purgate-type: clean
X-purgate-size: 677
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15.12.2026 09:00, Nicola Vetrini wrote:
> On 2026-12-15 08:55, Jan Beulich wrote:
>> On 14.12.2026 21:04, Dmytro Prokopchuk1 wrote:
>>> From: Nicola Vetrini <nicola.vetrini@bugseng.com>
>>>
>>> Give ARM64 and x86_64 an 8192 limit on macros defined in one
>>> translation unit, and document it. This replaces the placeholder
>>> STD.ppifnest entry.
>>
>> What is the choice of 8k based upon?
> 
> My rationale was "the smallest power of two that doesn't trigger a 
> violation".

And we're closer to the lower bound of that range (4k) right now, or closer
to the upper one (8k), putting us at risk of unexpected breakage as new
macros are introduced?

Jan

