Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBE5606A32D
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RbUKYZpu
Received: from list by lists.xenproject.org with outflank-mailman.1511994.1704311 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ3fD-0005gB-FD; Thu, 03 Dec 2026 10:03:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511994.1704311; Thu, 03 Dec 2026 10:03:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ3fD-0005g2-Ch; Thu, 03 Dec 2026 10:03:43 +0000
Received: by outflank-mailman (input) for mailman id 1511994;
 Thu, 03 Dec 2026 10:03:42 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ3fC-0005fw-EL
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:03:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ3fB-00DP8T-Qy
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 11:03:41 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b113e73-8faa-0a2a0a5109dd-0a2a450ccbe2-46
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:03:41 +0100
Received: from [209.85.221.53] (helo=mail-wr1-f53.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b113e7d-f479-0a2a450c0019-d155dd35ad0a-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:03:41 +0100
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so9032860f8f.1
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 02:03:41 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61f558sm84902411f8f.58.2026.12.03.02.03.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:03:40 -0800 (PST)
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
        d=suse.com; s=google; t=1796292221; x=1796897021; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bIAzyqAoW5BJu6iogSqLKVTkrIYQZa4EddDTKvwfB/Q=;
        b=RbUKYZpuEvJXioRVpFMo4KDgmDfXFEXY9wMvqOjlz3rLxaLsUZnLihRw1/RvSvyta5
         8T9FKy1Zyda4Mi5OrbXg7etl91hB4VuqsblyoXgbgiBrL6aTLQY7NoslozPx+WAgH8eO
         ibJZkpch9chnYoP3HmVkwb+smPuKDXR8GuiTCggqJdYHGqFyhlGIt33qMV0fy/AMNWE/
         VQqqmVVlQt5audWata/5gg5V6DNn4MCLcST5zJYaCWy/xRAzV2VR13AnXhytyngNEW3B
         LcO3exAvUeGeK/AKfK6C76ZLceNvdNaRYBabXMUAOxdx0yXwPyZuM4Nf9hZYk2FvvQ6n
         /VJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292221; x=1796897021;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bIAzyqAoW5BJu6iogSqLKVTkrIYQZa4EddDTKvwfB/Q=;
        b=N4ggClL7mvZRKc9P0wSddjkon5fsx+YVdzbVL82LsFxnZq4Am/S81PyByXGd8IrygL
         kGwkNkwM8O6uJW7PRBidGilTEZlfwBvVNupW7hhUwExHPQaXX2r3/Hub0e9djhfzf0U9
         RwIbKOSKMNl9oTmzUY+lYgpi3vL0M61zz00pzVGtqND1Lc4m+AmpxM9mYy9cdCg4zXri
         n+wGJkgIffZOKWjmZbdudFeTZ/kz9LVYlk2sd/4okM7AZVxevrdrE7RIcGd22nl8ooGP
         l/T4FRiAfOZpjm3jTouFX9V9X4sGWzfheUE/BmbPmccJQfVLoFUDSkbrdKE1OxQ6rcFN
         E/BA==
X-Forwarded-Encrypted: i=1; AL+hErHmr+tN0coGelsiKyqgTrUnJ4aVPtWPKioG2mBihFf9ib/ec98UvD5JITfPyYyTy8jsYncZRBvwrrE=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+pQdxIem8TU9hS1R4i3o6+XiblBKGD3NcBKRpM9JJGZNw81Tix
	Gsxdlj8LizoHVE8Wpu1IJoPVHjKLpEvBtU/7gMBtLUwWuZzmweCEuzRRm+rNo6UK5g==
X-Gm-Gg: AZFdTZdPL5uwKEZv61liUAAVdoi3Z3T0cBgL8M1OBPA9bsK29lfG+vofsdGB0F29Qu2
	YPCKSMB/EevZ8AKDuqzWd4uEvsvvHmKtM3eeNWOzSB+2fZd1hIRTZKXAFvYSUKxoazgUgHpGZ8V
	ElFDxdEtbS7kl4eXbmiAeY++5J/ae5CZih4rji6RAeDNpquAbzdkjYi69hnGOSzNkBNSXgyLZaJ
	OHAR9eaEiwOkXI4FGY+2Lat68KwyWC8cFJisoghl/xAfjdE0AQdqh5OZwTlJKF3ev7uN17nEYSo
	IOogBM7I/9yivxk1jN1ZnUYMdmTzHLBGLil4vZVxJDQ8lVTRAJsQQQGYuaP7dFdIYjjSYdOkUpi
	Vy3N5+THqmqI9h5ivzNOAEdka2wj4MLocYrMSlAhXJipVdL5wt8A8yaTRGQs+kEdOf1Bmb1qK2q
	zWRMXTi2jfCvmHZtOAaxFIeDjg1umQmanakyiMF+AjR17i8gToZqas/qiwdZv4bGeNUY7EAKprj
	2tv11pxA36h0gs0fkmVbKry/BVGM+v/5iR8tY8vaiELmQq5ugOaBPpm8AcRGsVXr6QnWo8d8Opq
	Gs8em956N3zmPkkz0kWXZrBIsdHH7m0bzjgcqy2EhLXc9Wfdz9snrveUR83eqwv00Q1ACLlD3yo
	l14e662P7E6IM4MoG
X-Received: by 2002:a05:6000:25ca:b0:4ac:7595:6f67 with SMTP id ffacd0b85a97d-4ac7595721cmr79277800f8f.40.1796292221104;
        Thu, 03 Dec 2026 02:03:41 -0800 (PST)
Message-ID: <4ae21510-6fb4-49e9-ac04-2b112d8f3e3e@suse.com>
Date: Thu, 3 Dec 2026 11:03:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86: Fully remove MPX support
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, George Dunlap <gwd@xenproject.org>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <20261202164759.1007512-1-andrew.cooper3@citrix.com>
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
In-Reply-To: <20261202164759.1007512-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1796292221-002F0A5B-DFF6E5D7/0/0
X-purgate-type: clean
X-purgate-size: 954
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 17:47, Andrew Cooper wrote:
> Intel dropped MPX from hardware starting in 2019.  GCC 9.1 (the same year)
> dropped support, as did Linux 5.6 (2020).  Xen ceased offering MPX to VMs by
> default in 4.14 (also 2020).
> 
> Aside from the substantial performance hit when turned on, and the hardware
> spilling mechanism being incompatible with C (i.e. the primary target for
> additional bounds checking), one problem with MPX is that the BNDCFGU register
> cannot be accessed by anything except XSAVE instructions.
> 
> The emulator needing to adjust BNDCFGU places a burden on Xen's XSAVE code,
> and on the forthcoming ASI series.  The time has come to get rid of it fully,
> which also allows us to stop allocating an XSTATE buffer for the idle vCPUs,
> for which the emulator's MPX handling was the only user.
> 
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>

Reviewed-by: Jan Beulich <jbeulich@suse.com>


