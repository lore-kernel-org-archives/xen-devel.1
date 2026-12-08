Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36881606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XsX8MIy5
Received: from list by lists.xenproject.org with outflank-mailman.1518000.1706837 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xapmu-00061U-F5; Tue, 08 Dec 2026 07:39:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518000.1706837; Tue, 08 Dec 2026 07:39:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xapmu-00061N-CS; Tue, 08 Dec 2026 07:39:00 +0000
Received: by outflank-mailman (input) for mailman id 1518000;
 Tue, 08 Dec 2026 07:38:59 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xapms-00061H-W6
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 07:38:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xapms-00Ckch-1O
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 08:38:58 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b17b406-e002-0a2a0a5209dd-0a2a450cdc28-30
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 08:38:57 +0100
Received: from [209.85.221.44] (helo=mail-wr1-f44.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b17b411-f479-0a2a450c0019-d155dd2ceda6-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 08:38:57 +0100
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so3138064f8f.1
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 23:38:57 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174ef2372sm30469863f8f.59.2026.12.07.23.38.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 23:38:57 -0800 (PST)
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
        d=suse.com; s=google; t=1796715537; x=1797320337; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vx7EPFPPzGsmyaG3u1bphQhtr4QDLClhvl6QcO4rk5k=;
        b=XsX8MIy5x85cac6DAoA/1l+6twU9F9vyroZtEsLSZ64rG/0QNBHTDloJTMOrgNcjZB
         Btv9TKyYP3TOxRbeFALGHF6zntUnDtFR4cs3htqYSmgyO3Ud6wuJYnx8SQBolbfF+Yzf
         FXIQJK2vJClW3L82UzZ5ywu1yCirJ1EckD/Rc+JLsTneIuBgZdTLy5u+whImdZyZJTYG
         5gFCBqZ7AXfJIbT7YQ/iBlQpbeBymOUbNLQEqHXk409UWSKGar7tV8mDJnGpwU24YY79
         hUhBB4eS0dORw4ORl/K18uLOCJ2j7Y8g5v6Ty1SBZjig+v4t5CXT2HtHyNPyb6n9LWtJ
         ddDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715537; x=1797320337;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vx7EPFPPzGsmyaG3u1bphQhtr4QDLClhvl6QcO4rk5k=;
        b=kOLVmES9w1/rkzoY90eYNFMfSmPo9zVUiZ7Go9Mc1gz+iKfoJnnlPiaydS+8r7vrUp
         XQYyBlCNIaxgow8bN8ryDyLDVhAFL6VzDcnChaF4fJfoEBRUvlwUPnONY/JTt9xSlaxm
         KKW4gAKTnzbpKj7CKKx5CM21Vxk3MErXlRf8rBvlPNZijaPpfUApBCyKBpj/IBpkOg1I
         TFTQJlcfMnlvKRIBm9ngX1nadtQlznf36zpxV/zfwM1+X7DpH+6gomQUz8aIPNcGLZw4
         zYgPuleAX66O+MpUZ15G5Ad49KggJEneA9WSaRUbeQ0okd7YWgcrsnOHQnUSzKJpNo1C
         g+zg==
X-Forwarded-Encrypted: i=1; AL+hErEFKPbdGbC9butqYwEwQRkhQqGQzWxBNMZA5iZL4RX3Zwi49tBSY6Hq0ihkHlDzmnvbbjQOoMOAJqQ=@lists.xenproject.org
X-Gm-Message-State: AB4q+uE8X5H5o76ZQjIH/aawBfeIIYkLr5jYAcegq7mVoDCTFpzJb3b/
	ZFLXTdjW8/2ckhsRjCytuinxZv6xFE2ymZqlatOcq+MbCrV0JqUzpAk9gL5nVWXeuQ==
X-Gm-Gg: AZFdTZdhCGeJRjKTxtpWFn3bQEMLLOoPxGb984rrvLOI7ipk9ocwhqQYMhhQXC3XtZ2
	pkKGEqJcU1igd8gBB1VZ5SSfI68hEhDYAt076grBkPKB7C8r32+Ug4l9Mp60rHADv2jx3jXEPHE
	u2EvyluNbX3upz36bOTN3rzfH+EAjZkYp8XkdNmwKp2wYF0MXtsvbs2N9/yxTBYV8K0cQZyVGhg
	VUHY34I+tV2WSOU9xij3FXEgBm948hFgrPSYgqZZ+d9T68bU5JhN4d7jF7i3TAp6R886TpKND/x
	fNIQulji+Urmxbx2Hv2HR9M/FfA20HtnwmgcsKbwZqi1DL5E0N6vptfG1yNIx0Xd5SIT7tOO3gJ
	1HItzLZrVOKSEIX+kVtvxHP5+7/vuJeDo21jyKB1uKJdlYu46zQYXbID+Af2AGhHEJOVI2Koja6
	S51hpMnhgZDIsgKjPomYuZtoUsN/iWR7ecTn6aI8c1a/DB6r+2jrZpUCqgUwr4V21gH/cR81Une
	mzKyQ1fLvZlq6MoXBBOOlIE3iwjPStTsC+MyLNautpi7JvC/RcOyaVHBNztkJt+yQPnSpeq/do2
	UvqVkVUykC8tLdRNg9sJOxT4IXcWbAt1hsEP9EWQz7FTA0pimt2lmPF8OryBGCjRrKg0jfa5NF0
	p/LbDVc0PkSRxjxc=
X-Received: by 2002:a05:6000:290c:b0:4ce:4963:cbdc with SMTP id ffacd0b85a97d-4d1e8db79f9mr26952025f8f.17.1796715537349;
        Mon, 07 Dec 2026 23:38:57 -0800 (PST)
Message-ID: <1e24f0c5-53b4-4228-876a-ca225a018c15@suse.com>
Date: Tue, 8 Dec 2026 08:38:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: vtimer: handle expires above STIME_MAX
To: Hiago De Franco <hfranco@baylibre.com>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Ronaldo Nunez <rnunez@baylibre.com>, xen-devel@lists.xenproject.org
References: <20261207-vtimer-fix-v1-1-1a0c0ba860e7@baylibre.com>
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
In-Reply-To: <20261207-vtimer-fix-v1-1-1a0c0ba860e7@baylibre.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1796715537-01EC2A5B-96A9ABF7/0/0
X-purgate-type: clean
X-purgate-size: 1278
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07.12.2026 18:14, Hiago De Franco wrote:
> --- a/xen/arch/riscv/vtimer.c
> +++ b/xen/arch/riscv/vtimer.c
> @@ -37,7 +37,7 @@ void vcpu_timer_destroy(struct vcpu *v)
>  void vtimer_set_timer(struct vtimer *t, const uint64_t ticks)
>  {
>      struct vcpu *v = container_of(t, struct vcpu, arch.vtimer);
> -    s_time_t expires = ticks_to_ns(ticks - boot_clock_cycles);
> +    s_time_t expires;
>  
>      vcpu_unset_interrupt(v, IRQ_VS_TIMER);
>  
> @@ -56,6 +56,31 @@ void vtimer_set_timer(struct vtimer *t, const uint64_t ticks)
>          return;
>      }
>  
> +    if ( ticks < boot_clock_cycles )

Isn't there another problem here: How can we have guests specify time in
terms of Xen ticks? If a VM is migrated to another host, its
boot_clock_cycles is almost certainly going to be different. The "start-
of-time" for a guest should be a per-domain property, and it likely would
want to start from 0 (i.e. latching an offset relative to Xen's ticks at
domain creation time).

Along these lines: Is the rate at which Xen's ticks count uniform across
all hardware? If not, scaling would also be necessary. (Yet that is
[supposed to be] transparent to the guest, i.e. could be added later,
when migration is actually to become a thing.)

Jan

