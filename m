Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA60606A330
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=L6Bkd5Hu
Received: from list by lists.xenproject.org with outflank-mailman.1511741.1704128 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1lg-0002bQ-0k; Thu, 03 Dec 2026 08:02:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511741.1704128; Thu, 03 Dec 2026 08:02:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1lf-0002bJ-U0; Thu, 03 Dec 2026 08:02:15 +0000
Received: by outflank-mailman (input) for mailman id 1511741;
 Thu, 03 Dec 2026 08:02:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ1le-0002bD-QF
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 08:02:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ1ld-00BI4H-V6
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 09:02:13 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b112204-8faa-0a2a0a5109dd-0a2a450b97ba-22
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 09:02:13 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b112205-b7e8-0a2a450b0019-d155802ea457-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 09:02:13 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb55cda775so3848895e9.0
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 00:02:13 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0032c77sm58052865e9.2.2026.12.03.00.02.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 00:02:12 -0800 (PST)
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
        d=suse.com; s=google; t=1796284933; x=1796889733; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vlK7HSYQGEcGGyqja4wM/6+VGCniptQM/lF376jvGRU=;
        b=L6Bkd5Hu3ovO3Mjsmxoy3l5t1ULNZO+BqoR75XZZNnoi5VjC88St3BN2niZKgnGZfL
         oBG7cwLKGPbJYZAZmBWlf0VsQ5SCP2+SECpr6zCyj8y31KR/R11Sfhf6ZUBe8oIbqKmk
         Pa6pDvXs42ThjSLGQmbCBBoYNwWd3XF7mIrKMgUFjRTQv3qeWEgyDRczuiC2gH4h3ZaN
         ZcxVCo0XZkcWUoXjsCQU1M8ihF+/so6fEhP3MTc6qMXZ4VQsqZMLCY4El52b9g7Nsl6z
         n2JFYf9Z61DuYg0dvvh+ZtXAY+sgIG4+gEJNYD6uNnzNd5t5yqTzyPQJpsorVt4RpRC4
         pBwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284933; x=1796889733;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vlK7HSYQGEcGGyqja4wM/6+VGCniptQM/lF376jvGRU=;
        b=h9aAA95WoMnhye8ZTlEweh2zqcuXUdC/eVaIgFzHftp9A8cWAMD3UOVUevL4ij/x6s
         ft+d2sgOkGuI6oVJAZyt+iPDUc64NQmAQJyj6UL8mo7ar26bANSRf/0U0KzOXLbmIKac
         m3y82Uu7hm+qVv1T86o7pwrMv8FKkcla7pPFdqEgSSkhen6rHLlFOobYKtrujEaQTW1c
         eyn9ypquJxGm8ttPNjscG4h0doe21m9JCCBa8SvpMSGRtvwGVZ1IgNCaS8v7xz6k3ydc
         C27F/PIxV/ST7b2ge/HyM5ngIZBFHP5/61HlDHSLPqLqRLHThkt3unB+tMi84xtTi0x4
         kdfQ==
X-Forwarded-Encrypted: i=1; AL+hErFP2TqcPFg7CLviPpCG5teNgJltraWdMjwBmfg8vnr4/vuGzAZhNPudGUO6wO4j8+YRUdMs3FO0NEI=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/BUGN1iyE4ZNjlVvfnDPOWclQ1Bou4qzYVCEAc7Wn4OGAfHJkY
	fLUhVDDkCYWShfxclneXHYz/TxjVjgZmDDserDeOZKnFyG7Lqqa0zRrtHn10nEa+5Q==
X-Gm-Gg: AZFdTZdR9LTs8yc6cBAY4kPE2Yai/2z19Y0LdAmEsjyugoC03I8ujgOzxqCtU8ZL/r3
	1DRit8IcsdzcWArvdIlNfEYAXEVEI1ULF5VZBhHRSO860BWbTp3K1EuVIbawJ6N+pDj13AZnawa
	3KBV9j7FpLtLcRgGpN+vjn6OstxWhfzEbXVV5tWK4EQRAy7P83ZHxxnbb9d6+yLkfw79VPbIkX3
	lKiMsTpHwzb2mSjkgufkVYSmnZfCgCrrzZHg44A7CNt/WrxiDMkXHC8qz4/d651D3f0c3ktSYRl
	qRwTZSeQ3vxknQaDap35vT6hpnOmsqboiU8OImnBAgkjH57CQJoFGkXBfTzOth4fZcrVWap4oE2
	Zzy8hXVvZ1OQ34TLqF7b/+EJ/R7N1+KRAgpDk+cnPGJcK1am/4q3sgqzUCB1q/r9B/N7VG5+6c+
	FBjelGVBsdyJaVFp1cAVaEueV8owui9fwGRXvhJrnAGD0X/Idg0NAHVMCoVbUxlhv3vCXTpyIqc
	D4ZkOTwxHeBqWs5LWnuK5t55b5cGSuChIo4XzVI1LTKxAr9V6A2UvsY/MudsVzMCzZGHB7TbZgL
	iwgAi29hEsHkEmtbzNh6W9BCzRQvH6mgwNsOcfi5GE6jNJqc6XLTUMYefHAWv7EfYwL9vCWU1fr
	CdYaUmnNSfvnUmbQ=
X-Received: by 2002:a7b:cc0e:0:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bbe199b5edmr12991705e9.17.1796284933164;
        Thu, 03 Dec 2026 00:02:13 -0800 (PST)
Message-ID: <6ee7386d-6e2a-43d2-8d49-dfc9e0de32fa@suse.com>
Date: Thu, 3 Dec 2026 09:02:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 2/2] x86: extend do_mmu_update() to support returning
 the old PTE value
To: Kevin Lampis <kevin.lampis@citrix.com>
Cc: andrew.cooper3@citrix.com, roger@xenproject.org, teddy.astie@vates.tech,
 xen-devel@lists.xenproject.org
References: <20261202182536.2452477-1-kevin.lampis@citrix.com>
 <20261202182536.2452477-3-kevin.lampis@citrix.com>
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
In-Reply-To: <20261202182536.2452477-3-kevin.lampis@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-42698a/1796284933-198C19EA-AA08C665/0/0
X-purgate-type: clean
X-purgate-size: 2677
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 19:25, Kevin Lampis wrote:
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
> Changes in v7:
> - Use __copy_field_to_guest
> - Put missing newlines back in (smaller diff)

Well, I really don't know what to say. You did ...

> --- a/xen/arch/x86/mm.c
> +++ b/xen/arch/x86/mm.c
> @@ -4105,6 +4105,7 @@ long do_mmu_update(
>          case MMU_NORMAL_PT_UPDATE:
>          case MMU_PT_UPDATE_PRESERVE_AD:
>          case MMU_PT_UPDATE_NO_TRANSLATE:
> +        case MMU_PT_UPDATE_SWAP:
>          {
>              p2m_type_t p2mt;
>  
> @@ -4161,42 +4162,69 @@ long do_mmu_update(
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
>  
> +                }

... keep the newlines, yes, but you placed the figure braces wrongly.
We want the blank lines to _separate_ the case blocks. With the
adjustment:
Reviewed-by: Jan Beulich <jbeulich@suse.com>
Yet as said on patch 1 - a little more care would be nice. This sending
of a v7 has ended up pretty pointless, as on both patches there now
still need to be on-commit adjustments.

Jan

