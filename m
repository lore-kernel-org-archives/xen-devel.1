Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E927A606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HkwDS8f5
Received: from list by lists.xenproject.org with outflank-mailman.1519550.1707900 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbIc9-0006Lb-LG; Wed, 09 Dec 2026 14:25:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519550.1707900; Wed, 09 Dec 2026 14:25:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbIc9-0006LU-I9; Wed, 09 Dec 2026 14:25:49 +0000
Received: by outflank-mailman (input) for mailman id 1519550;
 Wed, 09 Dec 2026 14:25:48 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbIc7-0006LO-UC
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 14:25:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbIc7-00HLMG-01
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 15:25:47 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1964e7-8faa-0a2a0a5109dd-0a2a45069cc6-28
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 15:25:46 +0100
Received: from [209.85.221.43] (helo=mail-wr1-f43.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1964ea-195a-0a2a45060019-d155dd2be469-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 15:25:46 +0100
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so696850f8f.0
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 06:25:46 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029007665sm7194501f8f.38.2026.12.09.06.25.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 06:25:45 -0800 (PST)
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
        d=suse.com; s=google; t=1796826346; x=1797431146; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xdolr0BTicKb6jYyDOaQZ0A7zDuGOEGUhmD038LrAt8=;
        b=HkwDS8f5cJgHMZSBUAKB0JjJR00Bslb9TIBj9jRtZwONEEUR01/kEymxN2Pq3y1rJA
         +Y0GigM5ot9f7EXM1LrD3pvmG6Mz8QbaPWgwNVDLWVSvZCPjcc+8GEx0Jq+yD9MePIMB
         ADBoNy+6mSHQOPgCc+kGBZdDgiMmWyJHAuV4dy7ycaq6vXTTMXNRIy4uBPdvMf7t+3xb
         E1mgNI0NkRP+3Fu1kLFm+MwDjxxokSKKWlfyIBoWQdbw+z70xu3qSLk2UYCk+JDydN23
         u0gDM4T8tky0EjkKQDePqFafZQmCllKZvVjm8EMrSxpD/MDw8WXtCtJg/rc3O4dh88uV
         Hqew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826346; x=1797431146;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xdolr0BTicKb6jYyDOaQZ0A7zDuGOEGUhmD038LrAt8=;
        b=BgegEyZFW0Mz/gWo6qPfsJtBwcC/3LNLX9OtTlMvWgNn41VQlQ/ayvu4w6+k/H5+kr
         xlPAOygzJDfKa90X3pO6Bat7Gb4uEmV6q7CGBUbAJomS7R1YxSSHDkbfQtZlheBh/dYn
         mGf/0oSVA/MVFG2JjSTBpQYdYis6l29E5pxAKNgwUwOd9zZHQOW3Aluql56gJ3/C02nX
         sl9Ds2EYJQ63GIMfjcd7rO9kvRo2NJQeCarTQe4J4KcnZfi9AFIFnCHxDHizOjMPDPxz
         QTHm9Hr2m8QOrCxqzRgoPdjHGeTlZu0XbitxgNVeXvHjK/iIxumBbZyNOWKHIp4Pdqoz
         0pcA==
X-Forwarded-Encrypted: i=1; AL+hErGOISmax4Me285we347DPqWwtsKX7L+DQhsLAPEk7HiKMziHtEDNUSZg5AoWDgt4tFWzGcq5bueyc4=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGaODJOqbiXx79qEDHy1/tEc5+mhoZ+YccjdWUqYezzTrWsL2jl
	Ci2dl1qBdRwrq0kff3846Pf/azaVIJ/X5IvECKYS8uf9JW2n+NrhQUmU2PRyTLA02Q==
X-Gm-Gg: AZFdTZfasRc0ipkbEdZp9fBs0lMklxggTHjFeFEGvMZiPJkEUkVQjvnOREA6ZDPb4cc
	lsO1ppLqwlHys2yZDdHNbDbnWumNFZc3ewXxN1I1IbRZc4LngLnSw9+VcCBfSXAmNmRF5PysjxT
	2Ay2brhzZ5J0fDMzdUyWhnvoV5ZuYEcwA5M/5QO1djPRoYbZD6BQE6QskgvpeQGOno3ZWkzdOqA
	fqtUQr+eegm4OEggvpYaMJ+Z8zVjEFb0c5D1blOt2bm/0oRhg/8BfWz3Ek2I83zN4paFb7Sj6au
	gGU9gQBJQEzot5FtG2QDcC4LIVg10+aIjjiUk+Xhdeco8smy3P5VoBhxFHiXSLc+o1luqgyvwcO
	7Qu4eWmiFOqaZ04D6ehpqRk1dCJeOECVe5jvyYeTKbMOuzfNlF391iHIWIzUTeRrLp29m7DRPy+
	MtzzcDZPNFyWN7WphahkJ7JEQV87D2auRwBfCjSWZuBYRYyIVVogacFwgwQnAPVnN6V2Fqqq0/n
	2gHSLO170f9uXh7aYsIaF0ygwvKfHtLrPN4ZW4kGbZx2LOlWLgHkePhpSUGtkBI5ab9o208NOky
	cDDI1u8nu8xQ8fLMWIAU8Z4TzYv2g1cIYzRDE8AZLHq+y1fwoJsB78XMS/JMPJN48jj/bZ78HWc
	GboMBbDx8UB0au/dd
X-Received: by 2002:a05:6000:2908:b0:4bf:2f54:9818 with SMTP id ffacd0b85a97d-4e047286935mr6264821f8f.34.1796826346135;
        Wed, 09 Dec 2026 06:25:46 -0800 (PST)
Message-ID: <629929f8-c738-49fa-ae06-3bca92f61db2@suse.com>
Date: Wed, 9 Dec 2026 15:25:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 09/42] xen/riscv: implement virtual APLIC MMIO
 emulation
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <9e6fbb0f0b4f5584ba7c71f4a84b726749267041.1794562488.git.oleksii.kurochko@gmail.com>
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
In-Reply-To: <9e6fbb0f0b4f5584ba7c71f4a84b726749267041.1794562488.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-16d1c6/1796826346-1F8CB77B-80884194/0/0
X-purgate-type: clean
X-purgate-size: 1013
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13.11.2026 16:48, Oleksii Kurochko wrote:
>  static int __init cf_check vaplic_make_domu_dt_node(struct kernel_info *kinfo)
>  {
> -    struct domain *d = kinfo->bd.d;
>      int res;
>      void *fdt = kinfo->fdt;
>      unsigned int msi_parent_phandle;
>      char vaplic_name[32];
> -    unsigned int aplic_size = APLIC_SIZE(d->max_vcpus);
>      const __be32 reg[] = {
>          cpu_to_be32(GUEST_APLIC_S_BASE >> 32),
>          cpu_to_be32(GUEST_APLIC_S_BASE),
>          cpu_to_be32(0),
> -        cpu_to_be32(aplic_size),
> +        cpu_to_be32(APLIC_SIZE(0)),
>      };
>  
> -    BUILD_BUG_ON(APLIC_SIZE(MAX_VIRT_CPUS) > UINT_MAX);
> -
>      res = snprintf(vaplic_name, ARRAY_SIZE(vaplic_name), "/soc/aplic@%lx",
>                     GUEST_APLIC_S_BASE);
>      if ( res >= sizeof(vaplic_name) )

I not only fail to understand this change (I can't spot any related part
in the description), I also don't see how the change belongs in this patch.
What am I missing?

Jan

