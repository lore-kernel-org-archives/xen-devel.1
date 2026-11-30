Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEB3606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XNSuTmzY
Received: from list by lists.xenproject.org with outflank-mailman.1507471.1700473 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXxHN-0004Q4-VR; Mon, 30 Nov 2026 09:02:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507471.1700473; Mon, 30 Nov 2026 09:02:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXxHN-0004Px-SN; Mon, 30 Nov 2026 09:02:33 +0000
Received: by outflank-mailman (input) for mailman id 1507471;
 Mon, 30 Nov 2026 09:02:32 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xXxHL-0004Pr-Vc
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 09:02:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXxHL-008Elq-Be
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 10:02:31 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d3ba3-8faa-0a2a0a5109dd-0a2a4501b770-22
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 10:02:31 +0100
Received: from [209.85.167.47] (helo=mail-lf1-f47.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d3ba6-5bcc-0a2a45010019-d155a72fed6c-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 10:02:31 +0100
Received: by mail-lf1-f47.google.com with SMTP id
 2adb3069b0e04-5be53e5fce1so9757136e87.1
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 01:02:31 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6ae2dcf9sm62215454f8f.32.2026.11.30.01.02.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 01:02:29 -0800 (PST)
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
        d=suse.com; s=google; t=1796029350; x=1796634150; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7riiTD/D/0BS5fHxYIXW0AZKh2f4HDeJGnifDUO5rZ4=;
        b=XNSuTmzYTgzGdekh/hHwTPUJY63hZBLlZARTYH+Tr8AXPIePrSF4kXRz17kOM/4l38
         qBa75IqnGEJv0Bcm6ywhv8lVDJefQnXiAve+LVjxcNviF3Ufpgt9sLLz9iGcn/yhmSAr
         EPrOVq+KmHAeFqJ4BRyleKS2P5aIA8jBhqvVRBnVpwynjfju02ufFWn3+AafRDQVHPAQ
         ThhzPdo6H0SPqSgtO3bbtwTt6kuMiKQxZcX6IvbDPlLGRd6BUhdZ1BEvPVnpg6X650Tu
         Y++jFuUQlbLW8RwxU4rZWE2uyuFAVSUHl/NG4nu1U3E5pHPk8/8z1JsFqRVcWvB1icOH
         ETng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029350; x=1796634150;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7riiTD/D/0BS5fHxYIXW0AZKh2f4HDeJGnifDUO5rZ4=;
        b=FQUuXDsn/z2i+lFSnuIBdAa7zuMgqLxQQPmwN6DuDv0NX8yUy5IOL7pvuTMEbbD4TR
         kAGbiV50Tirq02dWxVOcnNNNONyfBkDHBVPhOUBbUqPKbi9KnM87jx5DV2WspbQZmHMV
         FmrPnJLf93U8xfVsx2T23suNBAUMufOmAAXr0vcRjNN/PEBI7euHJqFVFuS48s1sYU44
         9PkPi4ygufpLwfKR7aCU7C4JiNmGbpzYD9XHoPk9UY2skWOnOxlqA6U1ew8KQOVfs0CR
         S5Iakd8yC7udGWyKcEsWDTA0aQwi4JHmDnjzv5rKT1c76jct7cOY1W1jz12n9JeJXUYj
         fg8g==
X-Forwarded-Encrypted: i=1; AL+hErEPtmKSG6d5sD7tMK0NWEvm7SaJMj2iyjTMpZvR1s/LXkXPlgvoUOCvBo2lBFIGowY7B5a7qtVdWgM=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/yAykcAAgcJsdyXMoqYm98lPyz7mYX1CxKEtHfo1urCk91j6pB
	BCy7lrC4sC9uLCxhqijnp9xp6OtbfE19nEJerhtc+3Vv+yjXSjNFK4DB2npOv+V5Iw==
X-Gm-Gg: AZFdTZcWmBgu399B8ObOPqMCsJEItgWXiLMBcwFqK1wt+WhMvZaEeXcTuvd23HwtIQR
	CGZMor13ShHRkX7xDqr1HjE8iFGeCOkQk1LmYB5+5hJrqO6eNWTZr2Lm8mQknLbxtKiuvU2a8MO
	7/9G2A2qQ3zVxOXqVxF88ix7BqsbcfDsPdTu9Tu9DaCHpzrCyxL8dnctWVE+OrM3NA5vVIZ2uwQ
	I7HVwgoCQDdHgyuwUB8Cnh8c1JtSJD9VxLJGGbs4mV64K66xgOZMLw5814RjCdR3I0xqF6Qs2IV
	YDnWa4YYPzlTlO7fxf/3+vyaOvk8kMJWX8CeG3bXeBZuAtpStOvAMFfC3S+AS4xbc4hsjOMUF1h
	S3my8S9YUCrdONW3xlnJv+4r/aIpAET1SvRzO6gPrj+gj7rcbOzQVhSi2jVUYSB64XTDkI0Lweo
	omAtiAGBIem/Jyx4Ejd0huWKhz51jaD8mzQtQ4yLABTqZ++D3d1C/w/6/OH0cl1XkkzMEFN0g5S
	fRIG+tz2RFD2yQjKDkAB2YF5F5Sb8PPlCn6i2c29ARPxFyWWVizCzqhMQP1qyz5zpa314erJZc5
	rLQRpCkKavWAKK/XQ4HehOJB9VqTOPEWQ/srZUJ/0G/7/ZEljbo1HDyF2gQHtetkPIVQbH9v89N
	lHh7b6aZqbKx62OxXkQ==
X-Received: by 2002:a05:6512:238a:b0:5c1:4bd9:d696 with SMTP id 2adb3069b0e04-5c1bc6803dfmr9263169e87.8.1796029350285;
        Mon, 30 Nov 2026 01:02:30 -0800 (PST)
Message-ID: <a4430b23-2bc0-4ec3-ae21-89ae07d8b637@suse.com>
Date: Mon, 30 Nov 2026 10:02:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/vmx: advance guest RIP on PAUSE-triggered VMEXIT
From: Jan Beulich <jbeulich@suse.com>
To: chunjie.zhu@citrix.com
Cc: andrew.cooper3@citrix.com, roger@xenproject.org, teddy.astie@vates.tech,
 xen-devel@lists.xenproject.org
References: <20261130052251.18990-1-chunjie.zhu@citrix.com>
 <e6f1b216-e8b1-4759-ae58-83587811df41@suse.com>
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
In-Reply-To: <e6f1b216-e8b1-4759-ae58-83587811df41@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1796029351-4DD595FD-FBF42835/0/0
X-purgate-type: clean
X-purgate-size: 552
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30.11.2026 09:32, Jan Beulich wrote:
> On 30.11.2026 06:22, chunjie.zhu@citrix.com wrote:
>> From: Chunjie Zhu <chunjie.zhu@citrix.com>
>>
>> The handler yields the vCPU but doesn't advance RIP, so the guest
>> re-executes the same PAUSE on resume and can exit again straight
>> away.
>>
>> Call update_guest_eip() so the PAUSE is retired before yielding.

Fixes: b67758cda13b ("vmx: Add support for Pause-Loop Exiting")

>> Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> Reviewed-by: Jan Beulich <jbeulich@suse.com>

Jan

