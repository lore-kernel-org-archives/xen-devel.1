Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F30B606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bOW6J25y
Received: from list by lists.xenproject.org with outflank-mailman.1510690.1703379 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYmFS-00063p-5T; Wed, 02 Dec 2026 15:27:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510690.1703379; Wed, 02 Dec 2026 15:27:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYmFS-00063i-1w; Wed, 02 Dec 2026 15:27:58 +0000
Received: by outflank-mailman (input) for mailman id 1510690;
 Wed, 02 Dec 2026 15:27:56 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYmFQ-00063c-21
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 15:27:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYmFP-000xW7-EM
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 16:27:55 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1038ef-2eae-0a2a0a5409dd-0a2a4507e8c6-32
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 16:27:55 +0100
Received: from [209.85.128.52] (helo=mail-wm1-f52.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1038fb-b4ea-0a2a45070019-d1558034b541-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 16:27:55 +0100
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso70169965e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 07:27:55 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bb989b3sm77797397f8f.51.2026.12.02.07.27.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 07:27:54 -0800 (PST)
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
        d=suse.com; s=google; t=1796225275; x=1796830075; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/+ozKhR0MOabGJ+a0jIz0zD9tP4MPUIQhW7jIjWfOTk=;
        b=bOW6J25yfSv/kOVZ6H8wamGPkHQom76FG5X66qHkx3oMuWueTTEODzJNXcPpq98Q5i
         gGIp0TNMeADgEFdtIQ3osTM/Y4LCaJSh/o1YuNZkM/lVI9yhJTR0IJOMvYhmYpdEZk4K
         x4K2G8nGungTeecduYhj7vrpsi0E6vjETzis7jtUlxVF+wOUTC9H/IqWSrO16LNUKLC9
         +d24cvQT5Ee03NwlWGf/5SQagj0xBd1gJgQEpn8ktDNQtlpud0ppY80PtJC1Rbd8Eau4
         ECGNIvlW2Tk2+H8f4UL+0iGMC5Qq5tzDwycgT+8/jJOXN3GpQDVQm9F8h2Hr5WXImJik
         mRNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225275; x=1796830075;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/+ozKhR0MOabGJ+a0jIz0zD9tP4MPUIQhW7jIjWfOTk=;
        b=EgtgN5uwbV+4eRjdFBnlx5XAFLtu/bl1B3o4C2QseJu2DCih+YFlpK2WNIXCFjLa2l
         uaVkcDykuUudDDAoFMoYVyJYchQ77IxlIGq3p1vHib82YAPThaEzeJ4Iq3Oey1zCiIIi
         wyK/m4hxQjXFK4EotdOcBepnaPnsP8PlxSsAT8csnUnKDey/YQRkRuqkqCsVTMfwoSu9
         ahp75BJyZv4o9Obx8PRbInTsAVLBzi4WyEIQ9MFxxn5KHtdnf9ytNhRroEIfzjX7kvTn
         Y6POVc6wg8OydmovwRqzV3VNJuX+l1NsooWJBlpCjUoM7VmDXdurV2YNTnnOoK7rFi9Z
         6sSg==
X-Forwarded-Encrypted: i=1; AL+hErHyKussKdwN7yYBzUiuwT8OonBgbhhR3tRrFLpSmjHW35HWuK5GApmKkqH7r9MGdeDb17v7fdDX9gY=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+akw+3KhU/V24bU1zcvLlNQ9EIZc0QR79wQ+SEo0a4AGYPJ4pF
	8zwbXv50lmzJKiAruMIF1A/Be3JAOotRjZdaZ5VTcDIR6SKC5Qjz0E+eyzDcafvXvQ==
X-Gm-Gg: AZFdTZfAaXVxVlRwD3lEgBZzicZlJP6MJqNQOFXdp+nbjqQy67hzGkxc7HCyM84/kBS
	/f/fJ/tIUI/kseq2gltnYmIM1HdZNI8sS7l2FkcnkBYF86325/gtZ36ygKh5L0CEmUO3iDw1pZz
	9meh7TQzGJbr3ZWHMOMwhTvab7M90G6HddwDZVvLKb5wceOuy/ig2Zsl0BtMslhxVy970Fez1eD
	jh1wcUNcxwkIchi2r6gzmgKkD7QR+NK2YxPpe7yYgqbyB+GqMs9l9fMprKY1Fh/jhHP/tTc9+Bd
	RqXACFzyA+t7eJr9v7JjoaZeGL/POUcpOWVQNv803h26XUxSqMy5MWSBBLOt6FAg3Q/RQ4ICb5A
	pT6qeEkZmF3/pGeUSQfX0KAxbavB9A6U6yKcE+R1zOsGRxnC9+g7uYhLwHKU7r370x1oDRIhuTT
	NhMHx1sPJporpBCoRoifYatWn5vCjH4SRL10754ok6AYJHoWtaFEvRR4+NZh7mezxMSdsT/eM1D
	15COfU4hXbia/G/28M2NE2GfgBFFZuAWRkR03L1YBdx3+mabA4juS+XuwoqbJxsB/CBI+zHOmRq
	TlBGX0Sm0jWCN3GApRy3Qd5DdYnzrN2I6O0pkkktzgW3u7d7DZr1matnACxRlvJVqGjFDoyA9YK
	Xi29gVBGFgGAu8hI=
X-Received: by 2002:a05:600c:310f:b0:4b5:d95c:2378 with SMTP id 5b1f17b1804b1-4bb8881f9b7mr845670055e9.34.1796225274825;
        Wed, 02 Dec 2026 07:27:54 -0800 (PST)
Message-ID: <6a2d282f-a6fa-4c35-80a3-1d69a2b43b91@suse.com>
Date: Wed, 2 Dec 2026 16:27:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/4] x86: extend do_mmu_update() to support returning
 the old PTE value
To: Kevin Lampis <kevin.lampis@citrix.com>
Cc: andrew.cooper3@citrix.com, roger@xenproject.org, teddy.astie@vates.tech,
 xen-devel@lists.xenproject.org
References: <20261125185120.1766552-1-kevin.lampis@citrix.com>
 <20261125185120.1766552-3-kevin.lampis@citrix.com>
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
In-Reply-To: <20261125185120.1766552-3-kevin.lampis@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1796225275-374D3AE4-4C8F6427/0/0
X-purgate-type: clean
X-purgate-size: 3417
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25.11.2026 19:51, Kevin Lampis wrote:
> A new sub-op MMU_PT_UPDATE_SWAP when used will do an atomic swap to set
> the new value and return the old PTE value through the req.val field.
> 
> - The old PTE value is passed back to the guest through the req.val field
> 
> If MMU_PT_UPDATE_SWAP is not set then the old behavior is preserved
>   do_mmu_update -> mod_l*_entry -> UPDATE_ENTRY -> paging_write_guest_entry
> 
> The new MMU_PT_UPDATE_SWAP call chain looks like this
>   do_mmu_update -> mod_l*_entry -> UPDATE_ENTRY -> paging_cmpxchg_guest_entry
> 
> New feature flag XENFEAT_mmu_pt_update_swap.
> 
> Signed-off-by: Kevin Lampis <kevin.lampis@citrix.com>
> ---
> Changes in v6:
> - Use l1e_get_intpte instead of accessing fields directly
> - copy_field_to_guest once at the end of the switch
>   This removes duplication but keeps type safetly
> - I didn't go all the way with passing &req.val through as uint64_t
>   I hope this is an acceptable compromise between type safety and
>   de-duplication.

I think so, yes. Just two more or less cosmetic issues:

> @@ -4161,42 +4162,66 @@ long do_mmu_update(
>              if ( page_lock(page) )
>              {
>                  unsigned int update_flags = 0;
> +                intpte_t old_pte = 0;
>  
>                  if ( cmd == MMU_PT_UPDATE_PRESERVE_AD )
>                       update_flags = PTE_UPDATE_PRESERVE_AD;
>                  else if ( cmd == MMU_PT_UPDATE_NO_TRANSLATE )
>                       update_flags = PTE_UPDATE_NO_TRANSLATE;
> +                else if ( cmd == MMU_PT_UPDATE_SWAP )
> +                     update_flags = PTE_UPDATE_SWAP;
>  
>                  switch ( page->u.inuse.type_info & PGT_type_mask )
>                  {
>                  case PGT_l1_page_table:
> +                {
> +                    l1_pgentry_t ol1e = {};
> +
>                      rc = mod_l1_entry(va, l1e_from_intpte(req.val), mfn,
> -                                      update_flags, v, pg_owner, NULL);
> +                                      update_flags, v, pg_owner, &ol1e);
> +                    old_pte = l1e_get_intpte(ol1e);
>                      break;
> -
> +                }

Why is this blank line going away? (Same again further down.)

> @@ -4221,19 +4246,34 @@ long do_mmu_update(
>                                       mfn) + local_in_use) )
>                              flush_root_pt_others = true;
>                      }
> +                    old_pte = l4e_get_intpte(ol4e);
>                      break;
> -
> +                }
>                  case PGT_writable_page:
> +                    if ( unlikely(cmd == MMU_PT_UPDATE_SWAP) )
> +                    {
> +                        rc = -EINVAL;
> +                        break;
> +                    }
>                      perfc_incr(writable_mmu_updates);
>                      paging_write_guest_entry(v, va, req.val, mfn);
>                      rc = 0;
>                      break;
>                  }
>                  page_unlock(page);
> +
> +                if ( !rc && cmd == MMU_PT_UPDATE_SWAP )
> +                {
> +                    req.val = old_pte;
> +                    if ( unlikely(copy_field_to_guest(ureqs, &req, val)) )

Am I misremembering, or did we arrive at __copy_field_to_guest() already
in an earlier version?

Jan

