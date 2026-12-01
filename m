Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F448606A333
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fNrvlQRd
Received: from list by lists.xenproject.org with outflank-mailman.1508865.1701704 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYR7H-0002WG-Bu; Tue, 01 Dec 2026 16:54:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508865.1701704; Tue, 01 Dec 2026 16:54:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYR7H-0002W5-8a; Tue, 01 Dec 2026 16:54:07 +0000
Received: by outflank-mailman (input) for mailman id 1508865;
 Tue, 01 Dec 2026 16:54:06 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYR7G-0002Vz-DA
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:54:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYR7E-008cs9-Uj
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:54:04 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0efbac-e002-0a2a0a5209dd-0a2a4509ccce-8
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:54:04 +0100
Received: from [209.85.221.49] (helo=mail-wr1-f49.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0efbac-be1a-0a2a45090019-d155dd31dd84-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:54:04 +0100
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso9329525f8f.1
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 08:54:04 -0800 (PST)
Received: from ?IPV6:2003:ca:b72b:fefe:7cae:2734:b624:931a?
 (p200300cab72bfefe7cae2734b624931a.dip0.t-ipconnect.de.
 [2003:ca:b72b:fefe:7cae:2734:b624:931a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b33a596f9csm40829554f8f.12.2026.12.01.08.54.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 08:54:03 -0800 (PST)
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
        d=suse.com; s=google; t=1796144044; x=1796748844; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rgx6QGt6UE+B9BLRcuTuYw8WxfS+6JuDfas89EJxUHY=;
        b=fNrvlQRd5pUt1COS9YOBxJa63wpbaSGHKaDUIgyPNmoshkZOS2H8Sw3HDItERDy2Hf
         VbDwZy18wc9j4oGbvLSoUXkIzAxWR1chgDRFqqbKIdm9WBoZOowdRQ7wiuc48brhFXMc
         q7+COXQUOaP8QBNjZ/0+VbMcxu8VVfRQi+mBQ4FxpetoflxiGK78CUHR73Z1uEK13Pmq
         74RIt4OdFCycQbdixxto98TutIvZ9iC4pI3Q+4ONOP9apbgNcjyDfpKsCNgfV+dFbKpU
         P1RAS0Ycw9RKPqrgmLYsJ5ro163RnWPOgHoPnyKhckm6ast7ls3Dru7/3kWW5cSzoSJ5
         L7qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144044; x=1796748844;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rgx6QGt6UE+B9BLRcuTuYw8WxfS+6JuDfas89EJxUHY=;
        b=EYPyRMz9hrEwJLmpQ7B40p/cBz3p1H7qIPaIteG8RFyKkGf75jujF8MJsLl3BQL9QC
         BNnIWVJzvixo54KKNgxrUhyYtBROw17Id/vX8ejVSLmKF65DKx9giS2dmHyX7uK/c0Nx
         slW8nFaXJs0vxXUyJ4+3Y1i3iyC5weFR/M+kmikGbmI0SusQBVSNts3qxuLkvqliuMN7
         9fJZqgRjfnDbDOUII0gVIul2Fn8g0Dae5CtGVoFvB4g5FeFp2vT4ZMscE2dRWqGuH4Ze
         fg4YFRObvckQgMXUj1jt1SBDPBVCQwPug/7rzCldPBdYA0jsI/c7AHz5EcOU3FTSQhq7
         KVdw==
X-Forwarded-Encrypted: i=1; AL+hErEcz/EvxXR7zpGj45pWcBQfludang3lSvGww6md06iHiyWNKAFNuRptz+mALVRJBkN3Kxv8eEBKdE0=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8HGpx3E12c/r5mmsJ6be7EU0MWP1Akl3eP2Menpb+OHMwavzsG
	iMAeHm+ROLq0yMzdSTX5GJXkscUFxu0i/i9X7VGR08MHIJQ3Emi53IFsDcResRpONg==
X-Gm-Gg: AZFdTZcrOiB+NMxT2rt3QtxU46f81pHhfqd6w7dOt0kDvAzv26NOoDaMgRmujouqeyA
	fq88bE9KauGEqEbN8Sm3SYL9pBlSimGkWCW1ARfmyb3BUyOH+2iCW8S8YLGlWdH3d0mygUUKjT7
	KjR7A+6vJCWnrFArDXdnCfz71MLInNf3+VMM42Heo25pxoqk2zuiNTAIV7U+ST6mOP+7wlRBMAn
	z7Ljh+ZDJjzSHZQcwuJ8kXyKKrCU270xWergHO3Cnfn89m+3K0LEYSAdzxRmuvTZNcIjHPsE20X
	JAqP4iv/XM/m6CWLUpwiSFtOAYRI9RLZm3JLxvoiou8qbBNfOqZbfqEpkZPpB44aW0+Zk3Vrqkg
	LMx+FUvOJlpHhn0RuKKpIErOGfOaqTgnts6MQd9yLaoQi3WxJptC8gcT42H/990kvV/tFAi9Wwh
	FEHJ5nFfn6/eDs9c+JCQUD/bJcmglaOZ7Lxg9jLB6TAbmv+g8pWZ7vdge1gsv+OUMk/X0+WfeJ7
	Q1hYmsz1U5kL9DGIYQtwoR1yEnaFR/x5AZdJzEcl4E0nwmzfkBR3B9nfMoZ82SEskDoLPtaTlih
	qsCtvMP6VnEg+P5yaUznzwp59da5CXtqSPeFDk2CrUQzeTMMX0DnU56P4twlxRIQy/KWevbU4iI
	vT6ZLS/DzC9lrgjYeJqx7pPi+m7QV/Jpmhn+tq2XPm1Dd9LBQUTCch3I8X1+x
X-Received: by 2002:a5d:5308:0:b0:48c:67d6:a87a with SMTP id ffacd0b85a97d-4abb36786femr61511525f8f.32.1796144044036;
        Tue, 01 Dec 2026 08:54:04 -0800 (PST)
Message-ID: <d9981836-46ec-4277-bb2a-f47deeef7a1e@suse.com>
Date: Tue, 1 Dec 2026 17:54:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/cpufeatureset: Spelling and grammar fixes
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <20261201155246.954740-1-andrew.cooper3@citrix.com>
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
In-Reply-To: <20261201155246.954740-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1796144044-FDC6D034-69B24157/0/0
X-purgate-type: clean
X-purgate-size: 2034
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01.12.2026 16:52, Andrew Cooper wrote:
> No functional change.
> 
> Assisted-by: LLM
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>

Acked-by: Jan Beulich <jbeulich@suse.com>

Irrespective, ...

> @@ -114,7 +114,7 @@ XEN_CPUFEATURE(PBE,           0*32+31) /*   Pending Break Enable */
>  XEN_CPUFEATURE(SSE3,          1*32+ 0) /*A  Streaming SIMD Extensions-3 */
>  XEN_CPUFEATURE(PCLMULQDQ,     1*32+ 1) /*A  Carry-less multiplication */
>  XEN_CPUFEATURE(DTES64,        1*32+ 2) /*   64-bit Debug Store */
> -XEN_CPUFEATURE(MONITOR,       1*32+ 3) /*   Monitor/Mwait support */
> +XEN_CPUFEATURE(MONITOR,       1*32+ 3) /*   MONITOR/MWAIT support */

... there's no strong need to adjust this, ...

> @@ -146,8 +146,8 @@ XEN_CPUFEATURE(HYPERVISOR,    1*32+31) /*!A Running under some hypervisor */
>  XEN_CPUFEATURE(SYSCALL,       2*32+11) /*A  SYSCALL/SYSRET */
>  XEN_CPUFEATURE(NX,            2*32+20) /*A  Execute Disable */
>  XEN_CPUFEATURE(MMXEXT,        2*32+22) /*A  AMD MMX extensions */
> -XEN_CPUFEATURE(FFXSR,         2*32+25) /*A  FFXSR instruction optimizations */
> -XEN_CPUFEATURE(PAGE1GB,       2*32+26) /*H  1Gb large page support */
> +XEN_CPUFEATURE(FFXSR,         2*32+25) /*A  FFXSR instruction optimisations */
> +XEN_CPUFEATURE(PAGE1GB,       2*32+26) /*H  1GB large page support */

... or either of these, ...

> @@ -324,7 +324,7 @@ XEN_CPUFEATURE(MOVRS,        10*32+31) /*a  MOV-read-shared instructions */
>  /* AMD-defined CPU features, CPUID level 0x80000021.eax, word 11 */
>  XEN_CPUFEATURE(NO_NEST_BP,         11*32+ 0) /*A  No Nested Data Breakpoints */
>  XEN_CPUFEATURE(FS_GS_NS,           11*32+ 1) /*S| FS/GS base MSRs non-serialising */
> -XEN_CPUFEATURE(LFENCE_DISPATCH,    11*32+ 2) /*A  LFENCE always serializing */
> +XEN_CPUFEATURE(LFENCE_DISPATCH,    11*32+ 2) /*A  LFENCE always serialising */

... nor this. In particular I don't think we should adjust British vs
American spelling - it's always going to be a mix anyway.

Jan

