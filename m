Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA91606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G/RrDvJL
Received: from list by lists.xenproject.org with outflank-mailman.1507422.1700416 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXwo0-0003vf-GM; Mon, 30 Nov 2026 08:32:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507422.1700416; Mon, 30 Nov 2026 08:32:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXwo0-0003vY-Dk; Mon, 30 Nov 2026 08:32:12 +0000
Received: by outflank-mailman (input) for mailman id 1507422;
 Mon, 30 Nov 2026 08:32:11 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xXwnz-0003vS-E3
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 08:32:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXwny-0087Tv-Bk
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 09:32:10 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d3472-e002-0a2a0a5209dd-0a2a4506d000-16
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 09:32:10 +0100
Received: from [209.85.221.54] (helo=mail-wr1-f54.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d348a-195a-0a2a45060019-d155dd36c851-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 09:32:10 +0100
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so6438644f8f.2
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 00:32:10 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110ba3sm52358718f8f.35.2026.11.30.00.32.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:32:09 -0800 (PST)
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
        d=suse.com; s=google; t=1796027529; x=1796632329; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8XrXqHc93baiE5R7obrglj8ctQfX7cakEXVPdFJ/8R0=;
        b=G/RrDvJL6+SLdQYWMOIIk1jWYJSqITcYTa89e3NZLCCnTBuvQ7JKyPFPjhBounDec6
         51XcueeGxDtfIoGduMHE30J4XiCFKUO0ri6QdLYCGXZUPl0zns5774ekHRH9HP7ncIm/
         P684uLmztairZvhYUqbWNSalYIbgqFk6iH++sqLq/1o45Q44qJ2BhpRKs/5IUULr0sta
         yUuMlRbTfITCgOy+YcKBV9ajK2TYmuZfWMtf5KJFoSph9bQmMSuS13un9IEIJMJeQCAw
         /SfxJWUjWXySAQ239uggYAjbvL3XiuTSSh0OeAqwgF8FiziCqzvrqCswBLiLuM4ew4Ru
         EuOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027529; x=1796632329;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8XrXqHc93baiE5R7obrglj8ctQfX7cakEXVPdFJ/8R0=;
        b=mY3vnF6atXFthHNgig4zE/guMLu1EUqq3tMnZ9mnh6ZPqN/bfLZ6alN92D/Tn6pKvt
         TUpQmj+59JDQsruAN2Y83EhdVOtr/wv5KoCEzRqA/MEmYic6hd/52xIXBA7q+/Wz2YTs
         cHE0t2ZfsWR9IRhYm3HCZKXgSAI/svRsJH54jT9rSwAiixTO7WHkQfqWYuEtGskDD6fC
         Zg1piyXZBwuOthFDRcTek78mP0kyF4VjQ3cvqOIDWD2YJs/dVd3R50EGVYVaTPF2+3H+
         Wd/C7OMT/70X75DxaCptIwDmb6BJqNbuQclCzQrauxv1kL7oRBeqEem+2SZf0iZw/NQr
         l9cw==
X-Forwarded-Encrypted: i=1; AL+hErGq3r4QMxDPb4KndBX1hV4Hu4p1Y4HxBWS+2/Fdj0ejC+AjI/TuMJcPKqBpYEb74bT7VoyGT4wNQSA=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+XYNoQ89BgYemNg+CB1UC1wpkYW2ISYP1VR4USFDuVgfBlf/Pa
	JOWoC6+0+T3WXZydKVXCwnW9wLjj2tTnQW6+To9YcyNZBQ4YHZfjkhCjlUo7Jgd7ew==
X-Gm-Gg: AZFdTZeOrsd2kgOlbhnTWdRauWr/ggV5WPiWuuIPiE0K5bQehIob7cVdYTL7BW0O2ML
	LPyvx3z4VLXRzmOjg7sOcbsAMowU17nCs/Zg9sACAHssg36avODCl1mP8lYF98KyuuECHyYb4D+
	lmGHAnwnbTmH4xRESx0CtbSUqr1lfqazl6VC6C7QwMgYqx1CgIfmHVFwZC0FKS5s2w/caoeNMRd
	ipS2bfEZ4EaMS4MiLMtpEEvEp+j++MHiso0MSqiQHkJ9KUcRxL71OLecg33AMu2ZfpGGPhdNHJI
	B0583zP84T4/k82cx31BryoMEI9pdrIPclG3jMfZi9A7tXiF0zinRtIrHAQAtGzvoAc39ah7aMY
	XbruB+5LvMIuc/qcUKCuz5ygGr1YhiGV6BKtFo4CcRwIeb0R2q+se3tsUd9AMWCaWC7SzQ0dF5H
	nTdkFT2nTRZ4XFvvVa0bopDfL5AMO2FYeRasgzuZq7PdXYIOjn1GpV4D7FWczKyFkHll837sDtg
	WWIK7TzHqvwCZX0PdQOkih/U++kHEVtfRLqRb3fRKbiDg7322fekJkbzHtcCjAKsN/jAWyycKoi
	r6I1K10rhSiQN2M+bgwPYAmtibiqVDSqQVLv4l7GFuTYaumKHZ8Br+RDRyVWaVnrPNOsrJstEsw
	EO60oj9mwWG502sWz
X-Received: by 2002:a05:6000:4807:b0:490:39ba:4359 with SMTP id ffacd0b85a97d-4abb19c16f4mr55328692f8f.23.1796027529549;
        Mon, 30 Nov 2026 00:32:09 -0800 (PST)
Message-ID: <e6f1b216-e8b1-4759-ae58-83587811df41@suse.com>
Date: Mon, 30 Nov 2026 09:32:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/vmx: advance guest RIP on PAUSE-triggered VMEXIT
To: chunjie.zhu@citrix.com
Cc: andrew.cooper3@citrix.com, roger@xenproject.org, teddy.astie@vates.tech,
 xen-devel@lists.xenproject.org
References: <20261130052251.18990-1-chunjie.zhu@citrix.com>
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
In-Reply-To: <20261130052251.18990-1-chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-16d1c6/1796027530-1FACA77B-5E5A3A4B/0/0
X-purgate-type: clean
X-purgate-size: 429
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30.11.2026 06:22, chunjie.zhu@citrix.com wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> The handler yields the vCPU but doesn't advance RIP, so the guest
> re-executes the same PAUSE on resume and can exit again straight
> away.
> 
> Call update_guest_eip() so the PAUSE is retired before yielding.
> 
> Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>

Reviewed-by: Jan Beulich <jbeulich@suse.com>


