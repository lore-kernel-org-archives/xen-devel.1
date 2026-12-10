Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B588606A338
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VHYhWxxj
Received: from list by lists.xenproject.org with outflank-mailman.1521192.1708714 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbbpJ-0004UE-Ra; Thu, 10 Dec 2026 10:56:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521192.1708714; Thu, 10 Dec 2026 10:56:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbbpJ-0004U6-OM; Thu, 10 Dec 2026 10:56:41 +0000
Received: by outflank-mailman (input) for mailman id 1521192;
 Thu, 10 Dec 2026 10:56:40 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbbpI-0004Ty-H2
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:56:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbbpH-00HOYF-SF
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 11:56:39 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a8561-bab6-0a2a0a5309dd-0a2a45079ad8-32
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 11:56:39 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a8567-b4ea-0a2a45070019-d155802edca6-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 11:56:39 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso4702335e9.0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 02:56:39 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4c3a95sm35351685e9.9.2026.12.10.02.56.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 02:56:38 -0800 (PST)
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
        d=suse.com; s=google; t=1796900199; x=1797504999; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YquDL5RmaVSF1kBbfVUZrc06I+4NLxkHtC/taKkuAOs=;
        b=VHYhWxxjc8YgQhVTJ393WrknC4L8NLX3Z72AG9XBWCJEgjfKnMdoB/NaA8OlOYcl+G
         hX4/tAvqj4bFTs1jrZNIOeUeJsQIgE1YP9y8E0+YYJBQNptSwiq5qDdmYN+F9mGl9dT/
         d2cUfzUHAOKdWQVQ7gQRJvoRn2lJ8KiYO46KuCWsOrbnYxkz+iL01j5/mkeuXha/pr7e
         lnChKYfjf27JV3YT1CRWCRmgw72pzD62MJMuahxmViW9/LJSN54Xad+BFSui12HmFJ3i
         EDFU4gAedE4ip+YgSoyz6437kK/TSwOLm+51JZ6zmBjMR4HajupJvcWOUoGPb8L+Ff+W
         T4Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900199; x=1797504999;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YquDL5RmaVSF1kBbfVUZrc06I+4NLxkHtC/taKkuAOs=;
        b=cdF5ZL/smYSEqgO/MKYW+AFdlPVxbnip59J61cEQanTv108Ab8eYS/z6r6VhdhTGKI
         oF5FHmgFLfvt80EhFNIFxpEJe6/1erFXntA8IEQzrO7wrBZX660dr6+pu7ICedsoRc7K
         SwS1CLHzgfKK3S/O6jQAU5k9k+deNQ6lWnts0Nxl+OdPjCnldkGVOppA2ynwKl7auQm+
         kihYu7JfvSd8lb+j+K3xpB+weOfs60o52k+wYayxY319cFMPb4/B2BxK/GOQ1oT3YA5e
         SQOHAXM2I/EhjPxtIiPRFdpINSzkM1Weus4+2bjvaLJALoIzQBgsfSUI1qU0MLFdoNvj
         clHQ==
X-Forwarded-Encrypted: i=1; AL+hErHPQwNLov+rJsA6uKqbk+l2VnlvxV5zoBXIoBsLc61s3th/xdvt6iJBRF7NngmIxDHUq2UZPJv5Bpo=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/wRwdxqugF2EdRVLaAf+6sam84Oef8UrzEj8IIMzNlmDJ9Rz0L
	kNWi4lX1GfZaBaIiTM+oIkyCyRflXgegmie5izGeewKe7JzbF4A9DuBZ181ZA+Uhsg==
X-Gm-Gg: AZFdTZdCx7qwmsdKtJi6MvZ8Px8T+wVwNNyProotRWhUeS8NkHM+geLlcPwgU3elrin
	Gx3ZStWYKjpCD2uuDFNkv9cIhEV8yk2//vljQ6Qu+n4kVwpQR9iXtM8ljJWob8AC/bcgLGx2uXK
	e9xPGlZ7r+nVBNCrhBiSXR+gMAVfahRR7t45UMqgcQDACytg6fDQlNRpHi61lQw7ruj530Tf9jQ
	GHCulwjZVdFPhyMFiEyb2dZD6vfJjWx0Elg0HMzJ4AFd3m0WSFG4CjDIn4zZtLweV6kCMuq/xtV
	lklJ0VT6lHf3RfbASDDSody552s3XWnxSl8lhsmiBKSsKUubkdIosl5H/Dlksy/r8nf+2t9RQzA
	iePSUHnTOqO+JcnkDdw6WCWCDXmB4aQ9S/flD2E8kcVt+69XMiPUZhBiZskLuNtnNqF3PkxF6bm
	qeDHL1bezMjtPNhMxAaJaxAmdLWkDZOdwLTioJQN1CdthTKY2vx7NP8Bg3znkaZ7kDdB0wM8j3J
	EqEkS51NPR7srh60SEQA1Hbq+27VU5Hhf8hiWZWMzczt9tZHBzmLVGKIxHmOrfo9/x+JsKOdyiJ
	aCvk4XcYcRyrNMht48Dw8oyrCddVmnLPEfH2rmW6ZK5/fm9Lk3yzGciLx7B9VH3RAtE1gkNsGR5
	PiewptFrY6/gOqcnD504=
X-Received: by 2002:a05:600c:34c7:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bc0ed3c9b2mr102710065e9.19.1796900199087;
        Thu, 10 Dec 2026 02:56:39 -0800 (PST)
Message-ID: <cdcabcab-1a39-4dfa-bf85-563895742f6e@suse.com>
Date: Thu, 10 Dec 2026 11:56:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/6] x86/vlapic: Assert the vLAPIC always exists
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Ross Lagerwall <ross.lagerwall@citrix.com>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
 <20261210091428.1754368-2-ross.lagerwall@citrix.com>
 <daded814-c11b-4faa-acfc-4209c499c02b@citrix.com>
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
In-Reply-To: <daded814-c11b-4faa-acfc-4209c499c02b@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1796900199-A4AC8AE4-F4F43FC7/0/0
X-purgate-type: clean
X-purgate-size: 2322
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10.12.2026 11:17, Andrew Cooper wrote:
> On 10/12/2026 9:14 am, Ross Lagerwall wrote:
>> HVM domains always have an APIC so the register page is always
>> allocated. Remove the misleading code indicating that the APIC may not
>> be enabled and replace it with an assert.
>>
>> Signed-off-by: Ross Lagerwall <ross.lagerwall@citrix.com>
> 
> There is more history here than perhaps you realise.
> 
> The original PVH lumped vLAPIC together with all other emulation as "not
> wanted".  This is why there's a control for it in the emulation flags.
> 
> Then XSA-256 happened.  This was a CR8 bug, whereby skipping the vLAPIC
> setup causes us to not intercept CR8 at all, and guests wrote the real
> CR8 register.  The fix was to disallow creating PVH VMs without vLAPIC
> emulation enabled.
> 
> To do nested virt correctly, we will have to fix all of these bugs,
> after which it would in principle be safe to permit this configuration
> once again.
> 
> As I argued at the time, the LAPIC is different to all other "devices"
> because it's an integrated part of the core.  CR8 really is a forcing of
> the architecture to have an interrupt controller, even if it is
> expressed in abstract terms, and there is only one; the LAPIC.  Since
> that time, even more hardware acceleration has appeared which depends on
> having the vLAPIC configured properly.
> 
> Up until now, the only thing blocking the vulnerable configuration is
> emulation_flags_ok() in arch_domain_create().  If we're going to
> formally kill this configuration, then I think we want an explicit check
> in arch_sanitise_domain_config(), and probably drop has_vlapic() entirely.
> 
> Personally, I think running an HVM/PVH domain without a vLAPIC was a
> fundamental mistake and should never have been allowed in the first
> place in the PVH design (I use the term extremely loosely).  I'll be
> very glad to see yet another early PVH mistake be purged from the codebase.

I largely agree, if only there wasn't the "hardware-disabled" state,
behaving as if no LAPIC was there at all. One might argue that it shall
be possible to run a system in (just) that mode. However, this not being
very useful, simplifying by dropping the (internal) control bit will
likely be the best course of action.

Jan

