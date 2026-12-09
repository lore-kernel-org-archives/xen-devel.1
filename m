Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBEE606A32D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=e4n6YMDm
Received: from list by lists.xenproject.org with outflank-mailman.1519455.1707828 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbHYX-000266-EK; Wed, 09 Dec 2026 13:18:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519455.1707828; Wed, 09 Dec 2026 13:18:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbHYX-00025z-BV; Wed, 09 Dec 2026 13:18:01 +0000
Received: by outflank-mailman (input) for mailman id 1519455;
 Wed, 09 Dec 2026 13:17:59 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbHYV-00024h-O9
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 13:17:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbHYV-00HHYH-08
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 14:17:59 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b195505-8faa-0a2a0a5109dd-0a2a450c8ffc-4
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 14:17:58 +0100
Received: from [209.85.221.41] (helo=mail-wr1-f41.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b195506-f479-0a2a450c0019-d155dd29e8f1-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 14:17:58 +0100
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so586055f8f.2
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 05:17:58 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298ad849sm6213508f8f.49.2026.12.09.05.17.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 05:17:58 -0800 (PST)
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
        d=suse.com; s=google; t=1796822278; x=1797427078; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+3jLFW2FaohsPTzs3/njGOfZEJfU+O0v6u6mFvBIeM=;
        b=e4n6YMDmlwRpDKy2SzvK5Q7BnDuG1lE1nkNoKRWMlqVIvt6wqz8Ic9GHP9U1MYmkaS
         dwjpvyzWuznhAYP7oEITkU8c7tyExQ7Epfk4ij1Z0INpKkPOpiIdbUmjAmF0ByyNfj0q
         +HT5tf5WtJDHM4kqg4t+MrLmAlV9eJuxruM5RHDO8vVKzyHf3mToGvyEhfXg7zeqmcH2
         WZ0msqmqqIPMH7z6aJgI1EQhblmv2CVbDhD4HqhDkWHfGrrzmJGighwS6JfMK6CWsYd6
         r/USz2uM0BoztqyR0XqQpLC+SoJK8u1W9Y8iWr127rz9jHaUHwAYWfkrES8f3R66zvpi
         veCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822278; x=1797427078;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n+3jLFW2FaohsPTzs3/njGOfZEJfU+O0v6u6mFvBIeM=;
        b=ni3lb8TULuPgLmBOWaZpHo6DJuwsjLcZHp35noHzgat9LEfVD2teumUhJo96mOcMaV
         BpAjqJM9r+jQ1+m+QfpATiee8b+XzYlKTlV7XFgHgfszf/p7rcyybyZnyBkujTZJkydB
         k2Tw0UzKitzNYCKsCd4Qct734dh0hN8vYiCv6t5sVEsJTPbR0Ly4IfAv5V6f4yneB0hm
         348447gpgZ2mMYiWcegxGJs4LsBYoAZDNc7oooxk1JXd2IFFnetM60rBM26IljQzqAZG
         FbbtMqa8CAi7ZPuYOaMHFiLx0c4h/n9s9KAWjFIIgkxo6wcXFX4/D9RVegoHv5rON74f
         AtTQ==
X-Forwarded-Encrypted: i=1; AL+hErEmTc2W72Gb4Aec+DzLDGcm+zQXAvDzdsfu0CiTJhX2hrfKIj8DSyWURxlcWX2Q4VULLhjYmQVzT0s=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFPf2Zs1h4Nt1GcNo5M2+RLA8GTdeVypfbZC42gvaU5kZIlVdqs
	y8euuTkYrTU/CR96Dv3GF40ibKQa6WJXsumnlKf4TgXwZj5SHmkMKsrNFDfQSUiQkQ==
X-Gm-Gg: AZFdTZfBCN+fklmS+xUy/Oxslaz3l7d9GwMqJKyFKI91JFPXeqZGK7tgt+LydvtYAgz
	1csd7buQKHnDQBdntRKVeApUCrMR1hR1WaKrDd1IKUDR0iMqbSuotUOm98ViYo12LO7/06PQHuY
	kLwf0+hTRzHQh7zxbNA7+ZKV8h4+u4vwVwk10ZJJT5Q8SHPeOwo3FOpyhDgVSJMLozO+aMXsEFb
	zRIJa4+yYrfhG4BWrt/TmOrosP7xrF/kRbwbIbz/CPb+SSC67016LFKE1SrGBFTCjf01tmq1s1I
	ysrp5bA5nT59NbzDujdCuSzY7sFk5d4aEy/oHUiPMAvDqe1832O2Rcs8KYXczjpS0o0g70BulFY
	phnsTINg3EzslhqkjcbEgZkKJ9M773Jp1RaokjqtJSxfGt2sCBN2xxFIzvoJPwBGAdICb1VAWSF
	S2kHyH6NPMPIVwEzdjksvGczuYi6kXMSQi+z8zKF6BNZ6fE2ojYO52lT1GJEMa86WmIYQEDbI5K
	dunSDWA8nTeUgQ6vtipBGwyt4sbewJW8qA88rSA29ZwIyOwi5f0AHcaOsz5i/Qs3kFQATcNrpbC
	gHVaDh103YTORcD5ESh1seSotwRh85JAcOoqKrNLYqQ08rC2QtmXvOhQ7Cle5IBMH/aqB3VNPC1
	gfmVTyQ5kCfpnDPtz
X-Received: by 2002:a5d:5888:0:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4e047286791mr5276506f8f.31.1796822278420;
        Wed, 09 Dec 2026 05:17:58 -0800 (PST)
Message-ID: <97dd947b-a3c8-4be8-8e78-97da95f1aa0e@suse.com>
Date: Wed, 9 Dec 2026 14:17:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] vpci/msix: move helpers to common
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Anthony PERARD <anthony.perard@vates.tech>,
 "michal.orzel | Guest" <michal.orzel@amd.com>, Julien Grall
 <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>,
 Jason Andryuk <jason.andryuk@amd.com>,
 "stewart.hildebrand | Guest" <stewart.hildebrand@amd.com>,
 Rahul Singh <rahul.singh@arm.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <20261208-b4-vpci-msix-common-v2-0-1521b1c28756@epam.com>
 <20261208-b4-vpci-msix-common-v2-1-1521b1c28756@epam.com>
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
In-Reply-To: <20261208-b4-vpci-msix-common-v2-1-1521b1c28756@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1796822278-5073FA5B-DFC75A7D/0/0
X-purgate-type: clean
X-purgate-size: 389
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 09:20, Mykyta Poturai wrote:
> From: Rahul Singh <rahul.singh@arm.com>
> 
> vPCI MSI-X helpers to be used on Arm are moved to a common header.
> 
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Stewart Hildebrand <stewart.hildebrand@amd.com>
> Signed-off-by: Mykyta Poturai <mykyta_poturai@epam.com>

Acked-by: Jan Beulich <jbeulich@suse.com>


