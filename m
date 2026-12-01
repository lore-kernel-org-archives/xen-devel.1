Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996D8606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HgQECc0P
Received: from list by lists.xenproject.org with outflank-mailman.1508694.1701569 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYPol-0000QG-37; Tue, 01 Dec 2026 15:30:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508694.1701569; Tue, 01 Dec 2026 15:30:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYPol-0000Q9-03; Tue, 01 Dec 2026 15:30:55 +0000
Received: by outflank-mailman (input) for mailman id 1508694;
 Tue, 01 Dec 2026 15:30:54 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYPok-0000Q3-35
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 15:30:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYPoj-00EnOc-FV
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:30:53 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0ee82c-8faa-0a2a0a5109dd-0a2a4503e6ee-2
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:30:53 +0100
Received: from [209.85.221.52] (helo=mail-wr1-f52.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0ee82d-fae8-0a2a45030019-d155dd34a43c-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:30:53 +0100
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo1895647f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 07:30:53 -0800 (PST)
Received: from ?IPV6:2003:ca:b72b:fefe:7cae:2734:b624:931a?
 (p200300cab72bfefe7cae2734b624931a.dip0.t-ipconnect.de.
 [2003:ca:b72b:fefe:7cae:2734:b624:931a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf685asm73840711f8f.20.2026.12.01.07.30.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 07:30:52 -0800 (PST)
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
        d=suse.com; s=google; t=1796139053; x=1796743853; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o0FHYw9xHFWgZE8Lm6sIGpVOw/sJHEP4RlNL1ew1mm0=;
        b=HgQECc0PRPbznrexkZoEh0cpHp+Y8COiCc5dnTwRyjdQkyVbf+iU9wkSwdzc6pxBfH
         /Jw7YgWUwu+zh4w3lkXf7kI6sYAFJ54/IIox3zeDWfKFMl8u9J2+NMzDzj6emgKoVFDq
         3lutk2YlETBU1eqPFLx2KVGWX0DeTEK7D4tyfqrOJb1PPFced/rz9iGUwkCnKpwSV9NW
         Si5qPHgTHhQ9WYHu0lTNy1h0GvS/rdZ0sN0dwjtC8OxjQ8yHnxHHi+yvuYUSd2GGulbI
         +Zg3hwPw88rLqwTRDxCg5APOBcCUnT32BL2VOtPSWM6CJQYwbWRyTJdQORFjte4i/84a
         bzeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139053; x=1796743853;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o0FHYw9xHFWgZE8Lm6sIGpVOw/sJHEP4RlNL1ew1mm0=;
        b=bP4GrgZg09Zbo7h0OXNIjIcF+6bAgcF+BD4zOkr9TyMYsu2xoqMFGon/j8j/3FGKKH
         cBJagQNcPfmT+hnV07/av2T39xbL/q/gDeO2V/smzJYyGqvfsN3P7ivMwiP6mx//LMU0
         RbPZc11aEl2GxuWuRgZzE2xzo0CeQuDRuCFwyFq+GDTS1vgrdp+o+A8+XK+ZK3uPswQf
         /36WetZtCEw1O43Y29VaU8XUZGcNvmkQFY2LmTqjxeEDF2yu6j5RPiIcgVZa0XRDj+qI
         zWmVRffXylrsGew4Gi6x6yOySVA32oY48FW9bnBtTFRRqy1p7R5/CVU8Mxzv8bB5bLHC
         i9bQ==
X-Forwarded-Encrypted: i=1; AL+hErFlXmtOJMgvM8iTbhBiLMWYrWXbgDlyVnGvBGVT+97es20zmnNSiTGyRsDf9rh245z2irZVK9us7V0=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9p9FuoRdbyxp3BzGnWPRJYAVruH1E22ddEoMAKz0gAWgyTlbTP
	GlpPy92Z/gRHHtHLGkp1MHqEprSIZr6KGBpFE/MjkeoTWNT29kHh2WO4CHkWx95bFA==
X-Gm-Gg: AZFdTZcndxl67EMDyS+LcBS9tQmWRWgSVTUdAMCGTy9SHbY0u1fbuXosxRVRvuEKTm2
	oYF3uVdgShvoFqFG6mqSAwnRCpLtn5WVIj/+u8rmhkd75XYvURusfSQaTlMAI7H22A0yoI5QVM4
	z2jsWxHVoGNjpG8KZ/KpfHr58lQOKHTqosiuMLpcXh584Ke629PN3puUGp710CF6jcFi734YsiO
	zCIMVWrI83q1dY7BoqI8uVuDkSSt0dNlkRIrrt/ftz934VmMwjSTUJv+LKHo69mnI2PqE4sLM7+
	KG0rn6bGaO4QmWMsE1GiX2EnU+ovh/ks/+xPZnWWT0mDxX+pkjNOOQu3TTx7ZnjgBqrUrfnmm6L
	qKRNDT01hE3GNz155BdGhXX5unRhKFg5o81DTFjdRLsPtD7HVjAujUr51DsfshM1IQpyk87QpG8
	jTzPpI+sRgVA5h3zAJzg6L6ZgW7CgB9CcKKw8yoHgaNiCqdasR2IGt9A7STn/IOxHb8EDIR4p2Z
	YCRORtEHxj99BqNQ/OOjW2FTNjB1UJpKGorM3LmgIIn4w9pi1ZPysUPcxRB7wQO7jS+Tdrqg7Dx
	EbDc2r6HnNnoiaFCcwF1hgREeSpBoM7OD7Si70XsCreY4KXa4J1so1FCTw9NNKReayanBJtCquP
	SS6G2x3AAlVv1UAJUIWjwVS09QP9m3UB7rhtlpaEjRVQpsxUF8cWln8Agv4H8
X-Received: by 2002:a05:6000:2c05:b0:48e:6651:5956 with SMTP id ffacd0b85a97d-4aa488c85eamr79541210f8f.0.1796139052666;
        Tue, 01 Dec 2026 07:30:52 -0800 (PST)
Message-ID: <e069f32c-cf81-4733-b026-325ceb21f77f@suse.com>
Date: Tue, 1 Dec 2026 16:30:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] xen/domain: fix domain_pause() and domain_unpause()
To: Juergen Gross <jgross@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261201084146.3180387-1-jgross@suse.com>
 <20261201084146.3180387-3-jgross@suse.com>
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
In-Reply-To: <20261201084146.3180387-3-jgross@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-33051d/1796139053-76EF74E9-9021AC6A/0/0
X-purgate-type: clean
X-purgate-size: 1637
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01.12.2026 09:41, Juergen Gross wrote:
> --- a/xen/common/domain.c
> +++ b/xen/common/domain.c
> @@ -1624,17 +1624,19 @@ int vcpu_unpause_by_systemcontroller(struct vcpu *v)
>  static void _domain_pause(struct domain *d, bool sync)
>  {
>      struct vcpu *v;
> +    int pausing = atomic_inc_and_test(&d->pause_count);

While atomic_inc_and_test()'s return type is indeed "int", it returns a
boolean. To avoid the impression that a count is stored in "pausing", I
would prefer if we could use bool here right away. But see also below.

> -    atomic_inc(&d->pause_count);
> -
> -    for_each_vcpu ( d, v )
> -        vcpu_sleep_nosync(v);
> +    if ( pausing )
> +        for_each_vcpu ( d, v )
> +            vcpu_sleep_nosync(v);
>  
> +    /* Wait might be needed even if already paused, could have been nosync. */
>      if ( sync )
>          for_each_vcpu ( d, v )
>              vcpu_wait_sleep(v);
>  
> -    arch_domain_pause(d);
> +    if ( pausing )
> +        arch_domain_pause(d);

I don't think this is correct: Two racing "nosync" calls could have the
"wrong" one skip this call. (IOW the one with "pausing" set to false
would need to wait for the other one to have had arch_domain_pause()
returning.)

> @@ -1652,11 +1654,13 @@ void domain_unpause(struct domain *d)
>  {
>      struct vcpu *v;
>  
> -    arch_domain_unpause(d);
> -
>      if ( atomic_dec_and_test(&d->pause_count) )
> +    {
> +        arch_domain_unpause(d);
Whereas this ought to be okay: Whoever drops ->pause_count to 0 also
gets to call this function (along with actually waking the vCPU-s).

Jan

