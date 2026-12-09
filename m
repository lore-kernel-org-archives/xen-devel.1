Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94321606A6A9
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Prjx3G3D
Received: from list by lists.xenproject.org with outflank-mailman.1519521.1707882 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbIPX-00044Z-Dm; Wed, 09 Dec 2026 14:12:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519521.1707882; Wed, 09 Dec 2026 14:12:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbIPX-00044S-Ap; Wed, 09 Dec 2026 14:12:47 +0000
Received: by outflank-mailman (input) for mailman id 1519521;
 Wed, 09 Dec 2026 14:12:46 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbIPW-00044H-0F
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 14:12:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbIPV-00HTwv-2R
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 15:12:45 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1961d0-e002-0a2a0a5209dd-0a2a4502c6e6-18
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 15:12:45 +0100
Received: from [209.85.128.44] (helo=mail-wm1-f44.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1961dc-4900-0a2a45020019-d155802cf0ee-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 15:12:44 +0100
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so7646355e9.2
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 06:12:44 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11cea80fsm34241835e9.7.2026.12.09.06.12.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 06:12:44 -0800 (PST)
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
        d=suse.com; s=google; t=1796825564; x=1797430364; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fMQLmudzqyMyXnLyEW73sdqNHsqBqk8SkBX86EvdzpU=;
        b=Prjx3G3D6oNlPdnazDq2ZBbX1rs+5qUJS7r/GJNXn2/Y1sYucBxicL5kDaP/1ui+jn
         KbUhV+Xk/B5dA8zPnFkxDiVcyDB9JG4nnJvzu1s9HnRFrGxLBfL9a5ZB/m1tEL/iTh9g
         VnCXoFpLuo6KKEe3DQM+zDt83iJG69KE6+CrPfpOM2+tDH2QesH+iM2sMRtsFdR9wjhU
         R/FvdkyPuhv7WZ11t0rPpHDs2604m7fGajkPbWDbZqYh9kvKeMbgTRFpudNBjRkGwFMP
         x2t6AX3R1BG7WdeMW8EMIB37bZ5boM5VbSuW95lq5Eh8Z4EnLY81mX6UeN6JqKFidKmp
         VfQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825564; x=1797430364;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fMQLmudzqyMyXnLyEW73sdqNHsqBqk8SkBX86EvdzpU=;
        b=H+LViqxrM0QUQOhpj2RGb6B8Zx4Cf9dI7K4QbtXEPP+tXwbyUrh4YA0PAX9F92StxY
         /8peLxvBTDhWAl7kBsbiZw+qaDWR2DCoCt60q55xX0RorUiQs7H8zO70VqPA4HAasEGZ
         vhIw4EAxHDCESyTn7A1wxSHa+76uikfYT+D9o14lrZVtA+Y8dCpczUB37n0QtGH1by2D
         ZOAhaZCqrueYadg4Ib6U25dW91ZQTpbseKOrGf4nuYkiMejfbdeYn4mkQ2F4MaWspDj8
         BqwbADU2IdAHE0Jhvw3gF7BKyb9xxtLTYOhn7e1i/TejqS6cywWU7ejQM9j6U66yumeu
         SKZA==
X-Gm-Message-State: APuU4Z+CYTYQ/6S81l+bNq1lzUFxJSpdk2msmgRStTpaRJYC1fG/ldEG
	L+pO4kfazDxdPUxMBP319f9XPWZwoLodQU8ob0JZFOZ9MwXAt/N6XEKDxuwQdGDF3Q==
X-Gm-Gg: AZFdTZe+qajq1NZDjIrZveao4BnHlwLx5wZoasF5Wc8P2IcP/igprghcG+89JlZPTAg
	yhiI9zrEsGpUAx8mGYagx65W4FDsnvCyKG+41atq3fKoJ62MmrkEgFm98ZgR6UPrQSoFIC9RP71
	aLJ94vuRcpX+lqJJgP7qCsJNDXy6ypPkJYwQL4LNy32lZ3hyBEDAUzrxot5LOHlQfsr1CvYkyN6
	lW2+3nXbxn1QciH4MstPG7lTRbGAN9MabOuZ5DVH74ePwvFqlQ2ixRDvgF59NXPC+K9CB48Am3Y
	9PPEZtGgwEDnTPfdjk4ENo6JFVMnIu83zXPKHvLg6HCsbpIKsKKCOyvAzlDelBiRq0G5ZK/6aGl
	Em4KzTsVAX+FBG2ebEUJO6UcVvb/W72mnPGTU0w4CdZbcnCmsmLdsieuqLCel4KG/WJzFDlVmTa
	FJWXhAVa53p1ty9AjhgnjdqDMhM1Pu5Em9hX5zbR24XtAdaGm7T0g0I7zw6Mn6/TtrBSswfQEoj
	68OHHIgvKhIOQPO2toPUcoMkYMDHGlGbDTaC7jDFAQYR/GiTg4AXxoOFnnTpdzY5XJ3br+PZTZ9
	D5Xod+XkTuR6ASTzUa17taiDgZSIC32o/1mdew60PEC6+B3vN2ieTGqCgWCyjDK3gxvMlqDfVI5
	D7+6UF1OMBSPgiHc=
X-Received: by 2002:a05:600c:e546:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bc0ed409edmr43366905e9.19.1796825564378;
        Wed, 09 Dec 2026 06:12:44 -0800 (PST)
Message-ID: <05b0348e-094d-4004-b283-0337cede0c2d@suse.com>
Date: Wed, 9 Dec 2026 15:12:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] xen/riscv: use the SBI SRST extension to reboot in
 machine_restart()
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, andrew.cooper3@citrix.com,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 roger@xenproject.org, Stefano Stabellini <sstabellini@kernel.org>,
 Doug Goldstein <cardoe@cardoe.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
References: <MA0PR01MB9217AE7681AC2277736451B9FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB9217181D1C694FCEFEBF3793FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <1796380798.8631fc262581453bbf619ec5b2062170.1a240a3acad0003875@vates.tech>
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
In-Reply-To: <1796380798.8631fc262581453bbf619ec5b2062170.1a240a3acad0003875@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1796825565-F31926C6-AAED0270/0/0
X-purgate-type: clean
X-purgate-size: 1501
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04.12.2026 11:39, Baptiste Le Duc wrote:
>> machine_restart() just calls machine_halt(), which uses the legacy SBI
>> v0.1 SHUTDOWN call, so every reboot request, including the one after a
>> panic ("Reboot in five seconds..."), powers the system off instead of
>> rebooting it. Commit 6471badeeec9 ("RISCV/shutdown: Implement
>> machine_{halt,restart}()") left SRST support for later.
>>
>> Probe for the SBI System Reset (SRST) extension in sbi_init() and add
>> sbi_system_reset(). Use it in machine_restart() to request a cold
>> reboot. If SRST isn't available or the call returns, fall back to
>> machine_halt() as before. A failed reset request is logged.
>>
>> Now that udelay() exists, also honour delay_millisecs before resetting
>> or falling back.
>>
>> As Arm and x86 do, call console_start_sync() first, so that pending
>> console output is flushed before the reset. panic() already does this,
>> but other callers, such as the 'R' debug key, don't.
>>
>> A panic after sbi_init() but before preinit_xen_time() gets no delay,
>> so it now reboots straight away, and one that happens on every boot
>> becomes a reboot loop. With "noreboot", Xen powers off at the panic,
>> as before.
>>
>> Assisted-by: Claude
>> Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
> I think my reviewed-by from v2 could have been kept. But anyway:
> 
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

Acked-by: Jan Beulich <jbeulich@suse.com>


