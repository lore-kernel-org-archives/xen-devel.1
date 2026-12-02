Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CD9606A331
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cUOGFW3d
Received: from list by lists.xenproject.org with outflank-mailman.1509677.1702280 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgMc-0001xy-93; Wed, 02 Dec 2026 09:10:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509677.1702280; Wed, 02 Dec 2026 09:10:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgMc-0001xr-5W; Wed, 02 Dec 2026 09:10:58 +0000
Received: by outflank-mailman (input) for mailman id 1509677;
 Wed, 02 Dec 2026 09:10:57 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYgMb-0001wX-2z
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:10:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYgMa-007mKq-FY
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:10:56 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fe09f-e002-0a2a0a5209dd-0a2a4509dcd2-8
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:10:56 +0100
Received: from [209.85.128.50] (helo=mail-wm1-f50.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fe0a0-be1a-0a2a45090019-d1558032a8a1-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:10:56 +0100
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso117216565e9.0
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 01:10:56 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906635c7sm737730345e9.2.2026.12.02.01.10.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 01:10:55 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:Autocrypt:Content-Language:Cc:To:Subject:From:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796202656; x=1796807456; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RbzcIhdJEAc2NnVZ5q/DqqowtNqEMRKyjJRJMO2MDlk=;
        b=cUOGFW3dMVgpAM888Tqt4lib/x+17QUeZD3T2UQ/MUyeBjbftX/jMCqjv4r+JHdHdc
         t7hsjrAfS3z6PDqhAW2haN7cK4FF7xb79jECwiXrv2x0eU7GuZPlJvuq4bu733rZgsgA
         hw0+cBywTynRcRe0E46o1sQxjxyLwSsLD/nhPUfbAmE3rFDMAyLAyTxUoIHTAMGUVimW
         vK13XB5MLF4m8+BZbJ+DeYKdw23Sg7T8oHR6wK8LsUcM207i6eeAzUniprgdXWjEAiAL
         tO+sjCQ10Fdxfz8s3BqWkeuoSQUyi19/leOr67zeX4R6Jc5vmGKMTCAz+HxmsrS58gQ0
         uOlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202656; x=1796807456;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbzcIhdJEAc2NnVZ5q/DqqowtNqEMRKyjJRJMO2MDlk=;
        b=uXpSDpl8DIy+3rUFF/9Ly24MumPQ42eJlNkoeY/b1BCx/JkaxXZTDLs8EI2vRkxwxb
         rXgRYBkfeWwUwqdxzqg8FcEYH7rKT/lkAln/uYxIGMuR1MYJzuEt3971eirF55k4NEDv
         V7HOLzlVv8NL/9iD0Qv8+okRmbaOFNqK5qkB1dldJ8fm1cs29OuqgydXm8+cVREb/JuP
         U0FZmW/aaDLv6o2sV+Ob2daS0ryo+UB8xm+efa/v+jB1axgx4c2qB3UAesOAcG6laW5F
         0kig+r2vOkLIn8kkspgCiz8drWa6Ldn83jPnY9//9L52IDQcODG6A68rnz+30mxNDj7O
         seBw==
X-Gm-Message-State: APuU4Z9hRnkKtUW9yJB3sgNFxN3g3Hfu9nvnIrAZlScIrSOL50liSriu
	WTqRYNpjt8jzOJVjoAp/qfZk6a75qGL/s/h65abRofKmjLigdAvQgoibzu4bf/0CJsuRIZNVdxk
	+dfRYqQ==
X-Gm-Gg: AZFdTZf4v1Vji0GznUYdXh0GpNniIP1YkGK0Bl5ys/P2mtCE2bO+XMm+kCHa5aU6yKO
	W3hgeD4WYN+1Z6wvHeUMcrIXJWVgwQxvg/IYu7UP8ilzB+EIbXmUOPTIt1vl7EaHAINC1kwAjZy
	Lg2UayVXQHDLZ0CCh+JqXMnOHvQnJBt0VBuJghIKclD4tGN8o0KlFFViZ6UuzzETrPsRii89Z+s
	8unKvuu3tB7Laj/cgQ1LxXFQlfFomnklm6kEkvNpK2QTtmuxOepwxDio3s/HdETG1lWxE2aD1AZ
	Syzk1z9UlVJtjaUxYrCTExxSbc393dUfFxqKwvPXjubX6o8yqni2X6Q16SG1/WSp0joaJAsA/zg
	Zd7iMDq2QPedxzFN0RbHIxhKR8VyX4dS3ngL1qTC0pdOiRePylZk4zK+ltSrP3EcvC/mLAntdGK
	8NhX/O7bGOcv4grgxYyQnxXanTqkvrQZegD5/+p8S7HMmzszZxMcQzqPxvFIe9sYuAlRiLn/fgM
	rkWM51E9AKpUaAJvSrxwsVwNs2qKrKHtIs+vNmde4UnCVo/jcn0p8PXgb+6mBjJjQSiKFYi/S1o
	4XNsv7OvtzNb4/HuIzQnIBgObXsPadMDsummg8NWgFBGYt5LevK7B0f0YdiyPHyKfYn7JoFNy6A
	oUdnh1GCVrCzmtwdq0mt1rvrwjbSDN5ja/Ef0
X-Received: by 2002:a05:600c:154c:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bb887c3428mr785800485e9.1.1796202655822;
        Wed, 02 Dec 2026 01:10:55 -0800 (PST)
Message-ID: <0619e546-20ff-4824-9878-4a5a4487cfac@suse.com>
Date: Wed, 2 Dec 2026 10:10:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH v2] x86/AMD: check divisor in amd_parse_freq()
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1796202656-FCE14034-0ACCC135/0/0
X-purgate-type: clean
X-purgate-size: 587
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While firmware ought to put sane values there, let's not risk failing to
boot because of flawed firmware.

Fixes: f6b6517cd5db ("x86: retrieve and log CPU frequency information")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>
---
v2: Correct mask used.

--- a/xen/arch/x86/cpu/amd.c
+++ b/xen/arch/x86/cpu/amd.c
@@ -497,6 +497,8 @@ static unsigned int attr_const amd_parse
 		break;
 
 	case 0x17 ... 0x19:
+		if (!(value & 0x3f00))
+			break;
 		freq = ((value & 0xff) * 25 * 8) / ((value >> 8) & 0x3f);
 		break;
 

