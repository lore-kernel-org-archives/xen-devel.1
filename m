Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 030A3606A6A8
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AHf6Dkq7
Received: from list by lists.xenproject.org with outflank-mailman.1531465.1713931 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNRc-0000QB-Fc; Tue, 15 Dec 2026 07:59:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531465.1713931; Tue, 15 Dec 2026 07:59:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNRc-0000Q4-Cp; Tue, 15 Dec 2026 07:59:32 +0000
Received: by outflank-mailman (input) for mailman id 1531465;
 Tue, 15 Dec 2026 07:59:31 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xdNRb-0000Py-9F
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 07:59:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdNRa-00HARX-6f
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:59:30 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b20f35e-bab6-0a2a0a5309dd-0a2a4505a208-14
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:59:30 +0100
Received: from [209.85.128.52] (helo=mail-wm1-f52.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b20f361-4cb1-0a2a45050019-d1558034c8ef-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:59:30 +0100
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso2388835e9.2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 23:59:29 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd2898sm33548465e9.12.2026.12.14.23.59.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 23:59:29 -0800 (PST)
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
        d=suse.com; s=google; t=1797321569; x=1797926369; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ayK1rsrnjJOgENKBQMlAyGm6yu8YS9JmCiJITXBD354=;
        b=AHf6Dkq7pyhx0Ns0fR9Y7FB2fZocFlSCgQsjuSaLJcHuCt63s4s8kIS9O6pZLAwfrs
         8kAwOESEnCp3f6lbVsnJsl3B6weuRVCC0bbI+bW5/Yavgx7IPf+iDLPYVT+GnOPv6VPA
         CMaIHEfD+DAM7O2mFGl6caNTS9Qj2LXeYBHs/5gkCG0CO1m0HbO9EgFVwE5/4+SkHpNw
         jCwgiXedjg0FuX/iLC0dN4ZT9mKDlQfeJdX/KAZHIUH5T3UZ2gVYn/hIXZqzrFGRp5Sm
         qVqwT2OQQ5yngLRPSRixgQmPuMKgxF3XHwhndIJeR11LoKwFfbA/RlMeAeOsmLXErI3f
         az+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321569; x=1797926369;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ayK1rsrnjJOgENKBQMlAyGm6yu8YS9JmCiJITXBD354=;
        b=ET/wbCBm1JWpZYc1lhGzu2G4WDovsq90TPDw0FvW8n9zMBVTdtj1306TdgDvpMq+Ne
         oyBBzjb76tCwoaMzWtkB2o0nDmqjV8eZMOgo/pAXFYuD9AaSDcpHlKBypMSxWLuJBYDS
         SrgGvLN70hvmu9bWQJ2cOR1zEG8xk8EKNgJ2ok7ugSdGnAdYDY5Wv8fLtDwba8JAzset
         A9zZNSo5BcdNQPP6VOWoWVeplOVG2zEaR+aQAwBAHhe6Dc5Xdt2bcCOcVMQQOfOjSqDs
         R6C9NdXehZcj+K4eTTePDR1K2w0lvTlOX0iTMoDgeeXEn9JbMHNu8tLwzKAUzM8hyJ1b
         3pzg==
X-Forwarded-Encrypted: i=1; AL+hErH5ewQ+4HFFfBuwPIShythvBUhFlSIV195EdIGZ4gN1xN+Pms1KmhxSQzSQmIiOY5GVQgXgAzSsUV0=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9bis6yEr+ByBdrkKD9toYh5hi5LbQJ/HUhqF5DyMYCV7DBcLfT
	dzpsQXExVYWjwAm6z4eI5WSz8+YMkR2v7F9QaSaL4hs04Ps4ks4Y7efisQ+XIODxzw==
X-Gm-Gg: AZFdTZeA+ewsK5VjmOIaUNZYFwr20Aomel6l9fX4jtwkf28i1o14px/Uhji+wuBADSa
	1adL82eMmBSwYAOcq9NMfWxXNxSEQy2D9/kc2N1aFg61XyZqHLBnA+tMmv6z+2jGX8ic7FKmxv9
	+BdcH2tZSdazlc4YCMvVvpFSb76q72Xk+aMF0LvBQuTNYtSXYdLHbMNrTtstBuf8xwMQCZOTChI
	6LUqlpP1gh3ZEnjYTiUhVlt72wdh2a5Z/XAEHNm2SJfC40cmzNO18aZbsD2n3hTnNJqK4/Akf77
	EjG8QYBtC38Yq/BMmTSDNE7CpEDa4TFTHLo53/wQg+oyOdhcX0sarRnF7ZCUxRj17+kyeOsSU2f
	CRyMx2rw/o+CMDvst8VxJgInj6RVq12CaybJIf4FBvf/TActjAjfr0bVpsL50WyFtLd+V8r87Nw
	3dR2NbT6fpvOPtNDccL42EPayFtcF4TvBlIhJsuKGDntZNUNY+MWL7USUCq7WFb+foLoY8NG6t0
	KEFz1Gd/Kq0nl2JBSlHQf1I3ObSBgA94ivsgyNf9ObmqXZK75avLmfxIZMHtJhFML18bAtPTK2F
	np8EGOLveCCss8sYtFrcRi3ryPRaOiGjAXiHnYYjObjZYXduoR/5TWYO/VXWmi66CcKFqEo/rFA
	n4+QZPpYwQLM+syiwcgw=
X-Received: by 2002:a05:600c:e551:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bd8c1a4011mr15976015e9.13.1797321569458;
        Mon, 14 Dec 2026 23:59:29 -0800 (PST)
Message-ID: <ccd5988e-1c67-416d-b1c5-c557d780e5f4@suse.com>
Date: Tue, 15 Dec 2026 08:59:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 21/21] AMD/IOMMU: address Misra C:2012 rule 13.1
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
Cc: Jan Beulich <jan@xenproject.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Jason Andryuk <jason.andryuk@amd.com>, Teddy Astie <teddy.astie@vates.tech>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
 <ba7fb3c4d9bf12854a3ffbd75ad8c379501333b1.1797276215.git.dmytro_prokopchuk1@epam.com>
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
In-Reply-To: <ba7fb3c4d9bf12854a3ffbd75ad8c379501333b1.1797276215.git.dmytro_prokopchuk1@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c201ff/1797321570-724B42A1-63F0D66C/0/0
X-purgate-type: clean
X-purgate-size: 1128
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14.12.2026 21:05, Dmytro Prokopchuk1 wrote:
> get_intremap_entry() calls get_ivrs_mappings() from the
> initializer of an irte_ptr. Misra C:2012 rule 13.1 forbids
> that persistent side effect. Look up the interrupt remapping
> table first, then store the pointer.
> 
> No functional change.
> 
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>

Besides Stefano's question of why this would suddenly be needed, ...

> --- a/xen/drivers/passthrough/amd/iommu_intr.c
> +++ b/xen/drivers/passthrough/amd/iommu_intr.c
> @@ -166,9 +166,9 @@ static unsigned int alloc_intremap_entry(const struct amd_iommu *iommu,
>  static union irte_ptr get_intremap_entry(const struct amd_iommu *iommu,
>                                           unsigned int bdf, unsigned int index)
>  {
> -    union irte_ptr table = {
> -        .ptr = get_ivrs_mappings(iommu->sbdf.seg)[bdf].intremap_table
> -    };
> +    union irte_ptr table;

... dropping the initializer has further (possible) effects, and the
description of such a change needs to make clear that there's no issue
in the specific case.

Jan

