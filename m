Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E45606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=A2P5elGa
Received: from list by lists.xenproject.org with outflank-mailman.1510602.1703298 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYlMT-0003Ar-Ci; Wed, 02 Dec 2026 14:31:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510602.1703298; Wed, 02 Dec 2026 14:31:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYlMT-0003Ak-9o; Wed, 02 Dec 2026 14:31:09 +0000
Received: by outflank-mailman (input) for mailman id 1510602;
 Wed, 02 Dec 2026 14:31:08 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYlMS-0003Ae-Ew
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 14:31:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYlMR-000lqC-RV
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 15:31:07 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b102baa-bab6-0a2a0a5309dd-0a2a450be6ea-4
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 15:31:07 +0100
Received: from [209.85.221.51] (helo=mail-wr1-f51.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b102bab-b7e8-0a2a450b0019-d155dd33e143-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 15:31:07 +0100
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so12559193f8f.3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 06:31:07 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bc8ce06sm73844056f8f.47.2026.12.02.06.31.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 06:31:06 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:Autocrypt:Subject:From:Cc:To:Content-Language:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796221867; x=1796826667; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TaBNzPfk6/p8PReJWfNjNIPI0YXsiZ1NnEx1sm42gJE=;
        b=A2P5elGafn2LqaJVpgdmnLtK6UXJujlMP8tO+RX1oK4G0ES2yhGFJ+o4Ys52d852VO
         McgAwd5PkV1CpIXq9miBf830GOEtzXLAiy1XUZE2AXXyN4LHtFF2EVx2MaZctRyJ01Hw
         cYC/AzeTUH5v182X2NSkxgbvRbyXjPK4MrtDqVRqugx4kkopLASJkNUdVhked3L3/Uc/
         LOuJXCPBoimmDLVbYH4TDo7k//KDs/b0KYiREMBfWlWIyXU3O0/uKGt3Vw8ftKOERHWw
         o9NJn9IJOEwm/qNSnNsX1MnVS6Wluj+dlMzmxL/CgSQX9n+wd9tVKQLp3Km6whoWeEyN
         uO1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221867; x=1796826667;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TaBNzPfk6/p8PReJWfNjNIPI0YXsiZ1NnEx1sm42gJE=;
        b=H+eOm/VKczQO995GA8gnk/x0jXNeDNyn1LLKcAj+5NFeceE3bBrRUL74KpYKfhz6yf
         kHQ0zW6ykZzCVSubhZ9XltAWzYpzBJOQRi+6A/6yM3vK6nCWClL5Om2l5AEB3jOg/Y/b
         WuJzCy7HYa0slE9TWj9ZBqurnq/VePp5jVaB1e5Ufb4dwOyG43BlzdvAVCTpS/tw2k54
         ssLMyEgdi6ccE3e7q31VWnOGJKFbzbnMe4EYGblet1mITfZ5gw6sro+wVwCdqYDDUr97
         JGf4DQyxDCIFtPnUZMbR3n0EaPpae+vsvTLEQPAhWAyXbpf+3UsgnmoSjrtDP0Uu2fIQ
         9t+w==
X-Gm-Message-State: APuU4Z/Hapgnmj5OHvVNArq+UhH2idlBnQq+sFJMX3pLWM+K7dxecDtv
	YC7nNlpcTBKyG7JrI/hBuVJbUaVldmIOvlsGhSAYS6kZRgaemdz+VPo48jjMK503/i+aICAX2cN
	G8SwtZg==
X-Gm-Gg: AZFdTZf9s4T0Y47nGZHF831GicE8dYBcjSp+1j6/trZ0uQ6uWi1lBj8ojPgdWO1gkkA
	SBZtmMzRhZ3wLl1QfzxyTyxui/AAoiXPDryhFoMmyKNq5SGYGccKqXokWxOmJ78NNMym3or6ZcN
	wNp8blAyWmKIqiwkvi6DGPREHL9mazagdiE0EedHbKIkpD4nNfjlp8n7siEsF2W5eIIuM616Up3
	fD1p+QZNbsf824LTzsDShzWu7OjmEcsf6cwqKr5oqPaoBIhhGGKXRrNwXcJ5OhjaD3ZhCBbFJqP
	YYuvqtyCpkkSHFaj1adguMzl/BdYoYw4+M1RMfMnmfiiS/YR/GabyRuxUGwgIQWokEF7qxUcAbW
	DAYZn6QvCpebrEiU46uY2IdlubCsF+MBuN5Zboe0B2JtJr/KVCdNiQw77urxW1bSlXExSobLLL+
	ZjvkDM47poT/NxYW47J7RwkOlZ+b0uK9oxYG/7EvjiZYgI4VzQtn7OPMfFDncrCPPY4ujLwegGL
	uGUq2hv51ntyGI7n2fhZlc72tf9jdqxh8m+6dqsd27bzYdFn452f6UKIcskVIK6OZvPrqBhb2Do
	3A35YUovBEEbLd1llJX+XwxEGfv+UFllHrPBaeQlnSk/Rilq1n5Q5db77atlFzftzixUq2+RkTU
	N1jaqtOjWG51BvGr1
X-Received: by 2002:a05:6000:1a86:b0:4ad:d65:aaf9 with SMTP id ffacd0b85a97d-4ad0d65afa1mr86902813f8f.56.1796221867133;
        Wed, 02 Dec 2026 06:31:07 -0800 (PST)
Message-ID: <90f9ce82-3477-4882-b1f2-550f27e4e3d7@suse.com>
Date: Wed, 2 Dec 2026 15:31:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH 0/2] brk corrections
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-42698a/1796221867-2C39B9EA-7AA32F99/0/0
X-purgate-type: clean
X-purgate-size: 107
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

1: brk: short-circuit secondary calls to brk_cease()
2: docs/misra: efi_boot_mem_unused() is gone

Jan

