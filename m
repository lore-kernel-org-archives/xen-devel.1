Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8024A606A324
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QO78/evh
Received: from list by lists.xenproject.org with outflank-mailman.1531568.1714044 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOOd-0008KB-Oj; Tue, 15 Dec 2026 09:00:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531568.1714044; Tue, 15 Dec 2026 09:00:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOOd-0008K4-M0; Tue, 15 Dec 2026 09:00:31 +0000
Received: by outflank-mailman (input) for mailman id 1531568;
 Tue, 15 Dec 2026 09:00:30 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xdOOc-0008Jy-MP
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:00:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdOOb-009o09-Qx
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 10:00:29 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b2101a8-8faa-0a2a0a5109dd-0a2a4503eb40-38
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 10:00:29 +0100
Received: from [209.85.128.44] (helo=mail-wm1-f44.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b2101ac-fae8-0a2a45030019-d155802ce503-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 10:00:28 +0100
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so3993985e9.1
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 01:00:28 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28af70b3sm318444185e9.5.2026.12.15.01.00.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 01:00:27 -0800 (PST)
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
        d=suse.com; s=google; t=1797325228; x=1797930028; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BhHHf/RTnSLIIzIfDQUL0ETcINytRB+LsbfWr1blZhU=;
        b=QO78/evhG3ao2sxMHF46TELz/vD1YRtBOZNUtK3ekW70Naprp09dmt6xW4JzzeZWFt
         gOdMz98Lp4EUi6wNKKQN+WFVOpFkA27WPkQJvtMT+9fK6+R5ZDiO3AkRxKFj76vLTv+b
         2XajkMjc6wnkwWugGWiPXaCuImIxsYCP0Tn5qt7bZs5Keb96yBLmVIRp7++GYCPLPGup
         G3Xp6npC7XP1nSpqmj1HF3B4Iz2FPjVg2Rr7Q23QahU499E9AIOo2tk9JJefxCsGcJVM
         ix2igiCkCH7IbtWoBuvGMKHAyRr4df8z+m3SFS6R0EGJucxe6ArYUA8J0/JEj6VZT8Qd
         EEBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325228; x=1797930028;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BhHHf/RTnSLIIzIfDQUL0ETcINytRB+LsbfWr1blZhU=;
        b=H+Fx514OPHr53qR6Hb0RtIkyJqm7edEAzFq/WyeGrvWun9LvdyfdUGGtL2qYVZalSc
         1XUEHjz2l9LchfuzlgggbbOEaM8Y396jdCF6sUAMZj9yw8asPfyd0/ZqQsoz/Wv5Y5Rl
         ayj+igLc+ugNw+Ml9h5E+CR/hzkeI5UAbQiFz+7tzcceQoyWuehqZej7d96Al04EAWao
         W5NjhinmNZ4yXmHWU20GcpgUI3mtbIA9BOOHW7/guWe/xEvTK/qom8zQtq5rqImgxkXe
         qoSa5Lmk/Ox2kq4v7Adgm8AheOMSb8uouueHvBHZM/EcIVX84NUTVyQU6Tf68oYOUPMV
         EWTQ==
X-Forwarded-Encrypted: i=1; AL+hErEXrqESfmE1ObXbqmob0LWsHSZWaXM2akhV9RNnDSNmh7xN43U/yyRLGBbIxqgjxVxf1yO9qpHzDeQ=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+4QHpeWNv1zjZDICoAwzK27GMRLDg5qNZLzVEVKei26H2YwSlY
	20YFJGTSUSXvMuK6e+ciuwuYoDJKku1RK20VIO4qzNhGucLhik92wq1YGapAuq05qw==
X-Gm-Gg: AZFdTZdFUgyTXlm8KqQWvK/vhubl4JkFhToZ0d5txvTbQFz5QahkFfq6kk9BYv/siNn
	y/PRH+jcoLx5AYRdVt5f4SxdzoWU6vSXQFHNgVb6PAbMRB6XySGFAHZx9mTUvDzNjLFxLkJBPq7
	ME0XHNR84/OudJcC6lFZZZWqzsvCwsBy6FdYEBaAoDVLeEcEyoanMnzIMGQgCQM1YQ4iEKqqJZI
	6TNP8FzETt6fPbbjnihg+mbXv9R0G3mX0C7vHJgCIuqWkebj4xgQ1BU8TS8NHbqxr8sMdqaWqbI
	xy+hQ8N+2Hayd+TWTIOs0GCGatYrWWL2Nu3mEiELLQ7Qm5WYQK4gGhte+M5DATZUq78NwwXOWFK
	WFyXNemhUlwVnpU6Oit3/H9MoCMSjJnvrNrv/V/7QLuDmFZNDW3TGitSljYB4W+u0N6dzzby2U7
	enK7wtz/86bUEBht1zqHQTL3SUSRBC8z7LdefmI1Mb3CZ3Q1a79Oshx4XaaauLaMW9DlosL1VUK
	2nzQk3RNPP5DGx+911GVMwVkNLyiz+ioBFcZKVFipRBDxfpXgVUPjxmW5MdXgbv4X2SjWGLJdwh
	xFUB0GtnLSW47c1dmKxhOBSYvx/BT4Ma4VLl504I8bOKF2QRo1GAfBe6PwG4eHR+wPoLCww4dXI
	wo9nY6oy3pr3u2oaEGA==
X-Received: by 2002:a05:600c:c094:b0:4bc:3a74:5cd3 with SMTP id 5b1f17b1804b1-4bc3a745f6bmr108554975e9.5.1797325227476;
        Tue, 15 Dec 2026 01:00:27 -0800 (PST)
Message-ID: <b3b4ef97-0f2b-478d-bd00-7247c44d0ad2@suse.com>
Date: Tue, 15 Dec 2026 10:00:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] x86emul: Fix x86emul_read_xcr0 potentially reporting
 xcr0=0
To: Teddy Astie <teddy.astie@vates.tech>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 xen-devel@lists.xenproject.org
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
 <1797263486.8631fc262581453bbf619ec5b2062170.1a275406fcd000a182@vates.tech>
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
In-Reply-To: <1797263486.8631fc262581453bbf619ec5b2062170.1a275406fcd000a182@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-33051d/1797325228-6ECCB4E9-36E673CC/0/0
X-purgate-type: clean
X-purgate-size: 457
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14.12.2026 16:51, Teddy Astie wrote:
> --- a/xen/arch/x86/x86_emulate/util-xen.c
> +++ b/xen/arch/x86/x86_emulate/util-xen.c
> @@ -118,7 +118,7 @@ int cf_check x86emul_read_xcr(unsigned int reg, uint64_t *val,
>      switch ( reg )
>      {
>      case 0:
> -        *val = current->arch.xcr0;
> +        *val = vcpu_xcr0(current);
>          return X86EMUL_OKAY;

As per Andrew's reply to patch 1, this shouldn't really be necessary.

Jan

