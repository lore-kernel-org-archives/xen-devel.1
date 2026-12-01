Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA844606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=M1lWv+uU
Received: from list by lists.xenproject.org with outflank-mailman.1508912.1701740 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRWl-0000rX-3G; Tue, 01 Dec 2026 17:20:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508912.1701740; Tue, 01 Dec 2026 17:20:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRWl-0000rN-05; Tue, 01 Dec 2026 17:20:27 +0000
Received: by outflank-mailman (input) for mailman id 1508912;
 Tue, 01 Dec 2026 17:20:26 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYRWk-0000rH-EM
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:20:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYRWj-00F8NX-Ff
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 18:20:25 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0f01d9-2eae-0a2a0a5409dd-0a2a4509addc-0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:20:25 +0100
Received: from [209.85.221.50] (helo=mail-wr1-f50.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0f01d9-be1a-0a2a45090019-d155dd32c1aa-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:20:25 +0100
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so8121967f8f.3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 09:20:25 -0800 (PST)
Received: from ?IPV6:2003:ca:b72b:fefe:7cae:2734:b624:931a?
 (p200300cab72bfefe7cae2734b624931a.dip0.t-ipconnect.de.
 [2003:ca:b72b:fefe:7cae:2734:b624:931a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110c3csm69332718f8f.36.2026.12.01.09.20.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 09:20:24 -0800 (PST)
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
        d=suse.com; s=google; t=1796145625; x=1796750425; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sRgtFn7I7FlHAfzHV26P/6YRzK3H2LVMwkoGuNWqGAQ=;
        b=M1lWv+uUaQ6ZSQTuL//lpfUvqLNL6IMBVvCnOVvs4e01GUK1McVhOGNl+SIK7WHAaa
         GKqOD2E5SAQSftk3DR/bSg0zGpMKqG0Dbl46Y3t2eAgVNJ50pj8YoykDwimm5+uLAdPN
         3xHz5fE/QgD3tbXOgWbXluzl+G0h/NatlCsPom7A+F25pIVemJ8wHpW2TQf7YEtDUSST
         hf/13w+SSKL+jjKnh5NBTAdUOxYwIb8NgfPkrY6/q4YFb1In9heeK1vy7nfHWiVcIkMn
         6C/rtnyr6YdBBO29aeJMR8AyMNRv1vuUIlNvg9JHDj2CDEAna74E9yZEBGhJZgQ/ABdi
         Qaag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145625; x=1796750425;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sRgtFn7I7FlHAfzHV26P/6YRzK3H2LVMwkoGuNWqGAQ=;
        b=sONZ98Mhm7inbBf5potadDFN/zFWtmpVQMS4uf94Z2mCUsEG/dhCnC7Sg7qXcPNa7x
         iac9h1j+yS+53iPq8AK9mlvuGabk9AdTCINQjNKBh7zefvOH8hzJfJjDGD4zXpmhYSvz
         1eINeswqQpQd4XzA6SDZ3uls2+Rwf0dbxjDn7Ww1UTfievS5WGOTIBtO5PoeVSt1Ez0U
         4nrW9p2Y3dMkndZXC6zDm3vBKmuBENVt/CUE4dabNeEwUMXyxyzUUkDHubUdC7UF7ciR
         VeByOlT9ysx1Mq80mjeRw/92HApT9NryrIxyE12JhkZXzla86/N80mHG1o69Bqw4dvBo
         JMJQ==
X-Forwarded-Encrypted: i=1; AL+hErGK0ZrmZ/LEdFQAVefiqm8DvkS50xuSxBlvEENq5Hl0fkvNTErt3G3l6wgf4wNUig8BsXgn6iwbdK8=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8R1rryARzD6RBshHS1dQnOLdzVCHl+cPqWRhSCR8VioPixf6XG
	yKjiaW3iowwfODj0TxczJmWKQ4GMDGWuGT30k1rjoYzJmJRndoMoM2J/IBrT/ztO2w==
X-Gm-Gg: AZFdTZe+4NH441aSKc2XdlP4IKWelrwS088NvlG/jenwCwE15iRcSFK/Dri0Ezqhj56
	tVCUhoElKzsGFSAk8mOEAnfzFo3mhiwja2DtTk8YCaWobmr68mqNaqJd4cyLVjACJbyE019sGd4
	pyu2GyI5mxO3LbhHyrvBQxIhmiHGm+C+/LunurSdbX95YyPRXV18mw8/AgMilCDXuIFjp7uSk8G
	TABqed0uovB/DX+yICBnNVhL39AsYxmrCOFQY3ABBpkDHpmf20tHoPiZgpSTrHGeTVQ3zUs+iY9
	h8MZDX6L1wL2C99cxhy1nBWwM1B+3RQ4amafcA3UlZDYk7eOlkdLdpiGp+2aHlzW04fRhbtyODT
	BqdxRUj8AXuqiktl3Kwl0BzQo3VulsKn7kvDhyFQe/WfTdzEVQLZcn2tEXLu3w8C7e1LrkC8PaR
	YC7L3G1RjW32Ifharn94gkC9J0D5H9XpZNbuIKzcuhg1ztkiC2coJ9MP4U/UUvY+wKFA1XRPZ3K
	Ng3EGpBh4TjgMP5LmveJwrP+FXpfvbnrOSXAg9BF7PZE4iy41zmNj81b7qszJ6vrGOeZo4EA7Tw
	UsJ+rA7lVkJL+qtbyGI/ASmhYmVVxbyn601x0D9rABBQLmZWvPJZwkNrye+j8YyGOTyIQ6iBAQp
	HEyXie2kEfXdwGpnFv2lgULH9tCS57/BhFlgGeInWroih3e9iMby7cU16Dru9
X-Received: by 2002:a05:6000:2585:b0:4a6:d298:8329 with SMTP id ffacd0b85a97d-4abb6b1b034mr72583715f8f.43.1796145624792;
        Tue, 01 Dec 2026 09:20:24 -0800 (PST)
Message-ID: <bf8239fd-802b-4774-b41e-e19bb77c4547@suse.com>
Date: Tue, 1 Dec 2026 18:20:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XEN][PATCH v5 8/8] xen/memory: copy add_to_physmap batch entries
 in bulk
To: Haseeb Ashraf <haseebashraf091@gmail.com>
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>, andrew.cooper3@citrix.com,
 anthony.perard@vates.tech, michal.orzel@amd.com, julien@xen.org,
 roger@xenproject.org, sstabellini@kernel.org, xen-devel@lists.xenproject.org
References: <cover.1795336377.git.haseebashraf091@gmail.com>
 <e0e98f5026453b9e95501c2e5c8da98e91fe22e9.1795336377.git.haseebashraf091@gmail.com>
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
In-Reply-To: <e0e98f5026453b9e95501c2e5c8da98e91fe22e9.1795336377.git.haseebashraf091@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1796145625-3AAD8034-E51F18E4/0/0
X-purgate-type: clean
X-purgate-size: 1584
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22.11.2026 10:54, Haseeb Ashraf wrote:
> --- a/xen/common/memory.c
> +++ b/xen/common/memory.c
> @@ -1077,6 +1077,14 @@ int xenmem_add_to_physmap(struct domain *d, struct xen_add_to_physmap *xatp,
>      return rc;
>  }
>  
> +/*
> + * Number of entries copied from and to the guest at a time. Every access to
> + * guest memory needs a guest virtual to machine address translation, which
> + * is very slow when Xen itself runs on top of another hypervisor, so it is
> + * not done once per entry.
> + */

This is common code, and an equivalent to AT doesn't exist on e.g. x86.
Comments here want writing in a way to applies to all arch-es.

> @@ -1120,27 +1128,52 @@ static int xenmem_add_to_physmap_batch(struct domain *d,
>  
>      while ( xatpb->size > extent )
>      {
> -        xen_ulong_t idx;
> -        xen_pfn_t gpfn;
> -        int rc;
> -
> -        if ( unlikely(__copy_from_guest_offset(&idx, xatpb->idxs,
> -                                               extent, 1)) ||
> -             unlikely(__copy_from_guest_offset(&gpfn, xatpb->gpfns,
> -                                               extent, 1)) )
> +        xen_ulong_t idxs[XENMEM_ATPB_CHUNK];
> +        xen_pfn_t gpfns[XENMEM_ATPB_CHUNK];
> +        int errs[XENMEM_ATPB_CHUNK];

This looks like a lot of data you put on the stack for something which
may not help non-Arm very much. I think if such an optimization is
wanted in the first place, it wants either demonstrating that it helps
all arch-es, or it wants making conditional, for an arch to opt in.

Jan

