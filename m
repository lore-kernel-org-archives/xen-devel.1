Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51470606A33B
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=P6wDzzPg
Received: from list by lists.xenproject.org with outflank-mailman.1507453.1700453 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXx28-0008C0-E6; Mon, 30 Nov 2026 08:46:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507453.1700453; Mon, 30 Nov 2026 08:46:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXx28-0008Bt-B7; Mon, 30 Nov 2026 08:46:48 +0000
Received: by outflank-mailman (input) for mailman id 1507453;
 Mon, 30 Nov 2026 08:46:47 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xXx27-0008Bl-9r
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 08:46:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXx26-003F0S-DW
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 09:46:46 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d37f5-e002-0a2a0a5209dd-0a2a4506e68e-8
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 09:46:46 +0100
Received: from [209.85.221.47] (helo=mail-wr1-f47.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d37f6-195a-0a2a45060019-d155dd2fc4ac-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 09:46:46 +0100
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so7896311f8f.0
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 00:46:46 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb90655f5asm634780395e9.1.2026.11.30.00.46.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:46:45 -0800 (PST)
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
        d=suse.com; s=google; t=1796028406; x=1796633206; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/8h58LOEa9PkVM7QrsrYZPvRViHLWcRSxLEXcsiRxZE=;
        b=P6wDzzPgvp94XKecBlpaEpPkD00KvdgVYxrtJX8827Wo91NBwc8cV0sNhJqqyWW7Jy
         PtOSfaPbuwurlnXHRoxK7QcyJ3vFGQLHseo67LjGZ/KGaoD3torbvEZSvml9MXVmpFuZ
         HpVloC15tGb06IA+vDaYcx+9lRU8AxPESfC1AHNS+k3neC40LpdOELMMyZoBibqoo5dj
         QGRSZQ7Vir7ahEHjgJc1vXu5/7/L9sqYkDT87SzqbpciS3j4zH/+J+ndcIrVxFBlVSma
         krFBBT9+LAXqE8FFELIFnQMwS5unagA6IapFxkQRUQ6lJLQ1JZ8lqYauL4Q86KWyF1AW
         b7OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028406; x=1796633206;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/8h58LOEa9PkVM7QrsrYZPvRViHLWcRSxLEXcsiRxZE=;
        b=GtDxs0HittPMF5gyb414VHb/r47kZFcVP99H3nD1kpvui5aE0mOqaUxm5B5my2aOe6
         PYvVr5G03H34putHSGyQt5Olhc9z3njZjvDM6rs2B9XTp7TNcDTBNB2ksO7FX0BhJzpj
         8/OEWfaWGlKvCABjyLtIDbLhlrar1kC/pFzz95e5I1bkwdgcEMAt38pFhgETqvqlWSqB
         sdONKHiNrJCG6jr7Tp4DEHEP8FcAgAPHwYXnbnXvOl85LRG1jWlI6bZNRIF9PBU2TrGa
         x5jGB3tAshtop5vZUCmEOaJmFt9DktlgP/ZeWiImLqfhMRU0NA9X6J+B2NpnozemgKGw
         9l7g==
X-Forwarded-Encrypted: i=1; AL+hErErcw0TsiMnSi5nGstyEKuV82xv/zCgvif+fSUhYJNaqWzj3V4xxTAPF4jLdedLsae9MBnlZqDa5Rg=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9HEWVj0sw3TOVm53z8KAf5D2w1gzCCzfHy/U5c/oCwb9eUlS1H
	koGvJ3q85AGoiJXXuK9hlzJX0FecPBJjDcFZ2PEvXYRcZdFykz1bMOl5jP/nhT4LQQ==
X-Gm-Gg: AZFdTZexA46QRPWmR4SFD7vehjelyQ22f7DvYhe6bwLwwqmvNlyhgBMV7fiOJ1HtHtH
	pSFTAK/Lkh2lZ54VJ4iid19Xb/IkwKJedQMi+aB+cEH6khOfCK69RoP9aK3yIHrX8mDU+8QLrQi
	5FP7tKKg2bDe11rVeBuCA0zfZRi0YZmR2zcx6pI246PyZpFUk5mbvweGEX7tt/Sn7UfSVz447O5
	JdRSKHjcIIf/T6bYeE1zl1ruWeEaNBA/Bo428QSSZJODoIesguBl6nlhhzcx0ZLCfaNzBDQAbFm
	VT/NeYWllRiGi7aTJXTFcbyPVtMCKeR3nhHVX89S4bvZTJWpR7K1aIH7MXSF79zxaeZMZcSrx7z
	3/ZdlDR9sEwYrr1rkgYPU5Vu7Pee3xx2vEJBN5J2pSBzul5UxzEC/Gg/c8SPtYbfLiumvBDG+96
	mFhPN3wx79uDGxE4odyYA8z8P7QpkmBuBshZXmqEkFAji9PAYVMr7n9/3R7GC9x1RSytwrlchTC
	FfEbQgLGjDx7uLRZI8Rw0uRaWsfsOBgTacpThX5e+CIi40O1UCFyOzh0S2Cg5eJy6iQ1cMhsGQ9
	1L3QkQ4NjGd/nQKCoOZjWwgAEFwYZ6LYz5r7QDumQUeMj7eGGGCPY+RImo86alEl6cYk6BvM5bG
	BwhhYzbPCLUtub9AP
X-Received: by 2002:a05:600c:4f0f:b0:4bb:87f4:3674 with SMTP id 5b1f17b1804b1-4bb8880ef40mr821982805e9.15.1796028405774;
        Mon, 30 Nov 2026 00:46:45 -0800 (PST)
Message-ID: <97b8a006-e5b0-4b4b-9cbc-b806132cc6e6@suse.com>
Date: Mon, 30 Nov 2026 09:46:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/nested-vmx: Report capabilities required by Hyper-V
 as L1
To: chunjie.zhu@citrix.com
Cc: andrew.cooper3@citrix.com, roger@xenproject.org, teddy.astie@vates.tech,
 paul@xen.org, xen-devel@lists.xenproject.org
References: <20261130083556.25391-1-chunjie.zhu@citrix.com>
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
In-Reply-To: <20261130083556.25391-1-chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-16d1c6/1796028406-F5A0C77B-3B06EFB9/0/0
X-purgate-type: clean
X-purgate-size: 1223
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30.11.2026 09:35, chunjie.zhu@citrix.com wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> Hyper-V validates the VMX capability MSRs and CPUID of its host before
> launching, and aborts when they are not consistent or lack features it
> expects.  Adjust what nested VMX reports to an L1 guest:
> 
>     * VMX_BASIC: always report a 4k VMCS region and clear dual-monitor
>       treatment, not only when VMCS shadowing is unavailable.
>     * Secondary controls: advertise RDTSCP, WBINVD exiting and INVPCID, and
>       forward WBINVD exits to L1 when it requests them.
>     * TRUE_EXIT/ENTRY_CTLS: treat SAVE_DEBUG_CNTRLS as a free control
>       rather than default1.
>     * CR0_FIXED0: require CR0.NE in VMX operation.
>     * MISC: advertise HLT and wait-for-SIPI activity states.
>     * CPUID: report ARAT in leaf 6.
>     * MCG_CAP: report MCG_CTL_P and MCG_SER_P to nested VMX guests.

At least for these two, I don't see why exposure should be tied to having
nested enabled. Either we can support the features for guest, or we can't.

>     * Viridian: do not offer APIC register virtualisation or APIC
>       virtualisation to a nested VMX guest.

Why would this be?

Jan

