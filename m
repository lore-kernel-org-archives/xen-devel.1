Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E022F606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QxbgqZSI
Received: from list by lists.xenproject.org with outflank-mailman.1520906.1708440 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZI9-0003II-4s; Thu, 10 Dec 2026 08:14:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520906.1708440; Thu, 10 Dec 2026 08:14:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZI9-0003IB-2F; Thu, 10 Dec 2026 08:14:17 +0000
Received: by outflank-mailman (input) for mailman id 1520906;
 Thu, 10 Dec 2026 08:14:16 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbZI8-0003I3-4F
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:14:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbZI7-00GtxW-A8
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:14:15 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a5f57-2eae-0a2a0a5409dd-0a2a4504d8d6-2
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:14:15 +0100
Received: from [209.85.221.48] (helo=mail-wr1-f48.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a5f56-b57f-0a2a45040019-d155dd30e0b8-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:14:14 +0100
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so246521f8f.2
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 00:14:14 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc20ff327fsm15764665e9.0.2026.12.10.00.14.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 00:14:14 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:From:Cc:Content-Language:References:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796890454; x=1797495254; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :cc:content-language:references:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1kE/K3P0LmscAkygFGNCi+KVMlLWcZwjgIdbct2DbUE=;
        b=QxbgqZSIbJQhanB7F4NFL3/LLOmdXcurtGVRQuVxmf9rXY+jY7enDvKaTPYHxqkuId
         23pcyINBwd12ANqr2QfapHZ7/dyExdl1IK40lk23a/TrwZbomb21l7+Y9ZHIyFaqEAh+
         vxtEeaOcYHsF0IeHzuXEpcid+/+JrL8BIMDnB29VRWW59pVmrI0nzrGkQWxguOYRaZS8
         Rah2TSHXLbXtbGZh017oQh9/kgkkMFKB/4QnFR+upto/YR6A9VWwf1A6HPK+RZlviQc4
         Sbt2Sy1XCO1MJ/u2dgEHHTidS+JQSZk8fhOjYYLV2pzSeB2csy/phbGvC7B2AfjVRxjU
         YpiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890454; x=1797495254;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :cc:content-language:references:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1kE/K3P0LmscAkygFGNCi+KVMlLWcZwjgIdbct2DbUE=;
        b=vSe7QibXGByu6KFJEK2wGa5jsfa4xXa/xu5JhcpJCihO/0ENjM8xt6UAdf7Au2BJQi
         kFEcntry82AMQtwLajhQHQ642bAh1ioHiWg81EIoj+GsaDXglTFjZ+57yPKYfB3JKxVg
         xx55fZnH5p4BOrT+1ZikGYOigQ2AzRffTnlR0KSOOyhydIZsU1sng2Ol5Nuew0dZx10f
         1mJxAf1JpQ4+z5qlGP3xGQxN4dZT5zdV0/LuQwpOf+PEwxrt4NIVox/iCSAAn5Efa/6f
         V7AJmuV9vN0zRc94NmXw0mQb+5Q/jfRZxpxLLGIujnirC/1fzlw2ZoUWaKzGEU+dk7+p
         ZStw==
X-Gm-Message-State: APuU4Z853+scd9sPvAEh8yymE/TQmi4AemOsLrsdusJTYPq47Xd1N2qS
	AeCE3Epl/bDAcQVU6nIOCDY3I5xwVO+JRW091dEC9j4Lu1QJJElYXJSgG0ndldhiuA==
X-Gm-Gg: AZFdTZcwrRNRpG9Sdk57l+snLQDAU4xKoctVKNAAXGhvpVEyQnhFjhwR4btzOtUt0YB
	+rX/r+QwcK2XyGiK2P9XhLMn9eToVmJ5LBFjhspL5j5979BXEbaUi8nSbkw8sh3tDTKD2o1Ijg2
	EyQ3rP4fInIzMrAU+wTZuCFtJ7dJBCeAs0GLHNA2dQHKZfxHoBYjaigWEfAfvPEX+I2yYOQu38c
	LZdaAnGjktLzwshJD68tgQCa68PTumTm6+6fjOX0ThUSVsj89KCJNhZqsfzyuQF9AJxONj60Svs
	xhEPux/KryNpKmyuNGq0yT5JHZ6rbsTclGNt3Pxh/IP0O57g70MR523M9m+KHRg8FY0jPijNlHY
	PdajhX7Q3GSR1pJTcIq4iey2vweSiaN3H5rPlyx+ZYl0MtfaUdnQ1RwWBwz9enIhK/5v5Nz8kT/
	MCA3nI/t8vL5bBVQC3M3RuEoK/PHXc2QpGR9P5+8CzdTFYQerrGmvbp11gMKWxxWlxdDQqc0fh1
	1AUg1/S2ZFS10vfXaZQoUntZdb/HANhFMW5hzQKCVPlf4AFKxzJw0KQ/k9qBKXw9R+reBTGspLQ
	ZX06rP1t/Y2JYIozhWWI4hc70VEQ5cH/sXYG8HzGsLq/PWp8qd3GJZyeCropdwcSbzmzRmkY6gB
	NzFKVXBOOJT/R03hjmg==
X-Received: by 2002:a05:600c:3489:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bc0ecc5628mr79772135e9.2.1796890454313;
        Thu, 10 Dec 2026 00:14:14 -0800 (PST)
Message-ID: <110998ae-4f74-424b-9eb5-cb31e0c3276f@suse.com>
Date: Thu, 10 Dec 2026 09:14:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] x86/mce: host panic - BUG() in mc_ec2type() on AMD Zen 3
 (Ryzen 9 5950X) during non-fatal MCA polling
To: "mkdugi@gmail.com" <mkdugi@gmail.com>
References: <5d71cf7a46db8c567566719e367d051a2feef42c.camel@gmail.com>
Content-Language: en-US
Cc: xen-devel@lists.xenproject.org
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
In-Reply-To: <5d71cf7a46db8c567566719e367d051a2feef42c.camel@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ebf023/1796890454-530CDB50-95EE4DC9/0/0
X-purgate-type: clean
X-purgate-size: 6969
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10.12.2026 08:49, mkdugi@gmail.com wrote:
> I am seeing repeated host panics on an AMD Ryzen 9 5950X host. The
> panic is triggered by the BUG() in mc_ec2type()
> (xen/arch/x86/cpu/mcheck/mce_amd.c)
> while the periodic non-fatal MCA poll (amd_nonfatal.c,
> mce_amd_checkregs) finds an uncorrected error in one of the MCA banks.

Right - see the thread rooted at
https://lists.xen.org/archives/html/xen-devel/2026-10/msg01346.html.

Jan

> As far as I can tell, the same code is still present on the current
> staging branch:
> 
>     static enum mc_ec_type
>     mc_ec2type(uint16_t errorcode)
>     {
>         if ( errorcode & MC_EC_BUS_TYPE ) ...
>         if ( errorcode & MC_EC_MEM_TYPE ) ...
>         if ( errorcode & MC_EC_TLB_TYPE ) ...
>         /* Unreached */
>         BUG();
>         ...
> 
> The AMD MCA error code format also defines other classes (e.g. internal
> unclassified errors, 0000 01UU 0000 0000), so this path seems reachable
> on real hardware. I would expect Xen to log such an error and treat it
> as non-recoverable, instead of panicking the whole host.
> 
> Environment
> -----------
> - CPU:         AMD Ryzen 9 5950X (Zen 3)
> - Mainboard:   Manufacturer: ASUSTeK COMPUTER INC. Product Name: Pro WS
> 		565-ACE
> - BIOS:        Version: 3702 Release Date: 09/04/2024
>                (provided by the hosting company, Hetzner; I cannot
> 		update it)
> - Microcode:   (XEN) microcode: CPUXX updated from revision 0xa20102b
> 		to 0xa20102d, date = 2024-08-27
> - RAM:         128 GB DDR4 ECC
> - Xen:         4.20.5-pre (Debian 13 package 4.20.4+63-g7abfd2bce2-
> 0+deb13u1)
> - Dom0:        Debian 13, 6 domUs (Ubuntu 22.04)
> - Xen cmdline: dom0_mem=8G,max:8G dom0_max_vcpus=4-8
> 		xpti=dom0=false,domu=true ucode=scan cpuidle 		max_cstate=1 watchdog=1watchdog_timeout=10loglvl=all		guest_loglvl=all
> 
> Observations
> ------------
> - The host hangs/panics randomly, roughly every 1-2 days, always while
>   the system is mostly idle 
> - The hosting provider ran a full hardware test (no errors) and then
>   replaced all hardware except the disks.
>   The problem persists on the new hardware.
> - The most recent panic was captured by forwarding the Xen console ring
>   to a remote log host (log below).
> - The "Reboot in five seconds..." did not result in a reboot; the host
>   stayed hung until a hardware reset.
> - The hypervisor is tainted with 'S' (CPU out of spec).
> 
> Unfortunately the raw MCi_STATUS value is not printed, because the
> BUG() is hit before the bank is logged. I am happy to provide more
> information or to test a patch.
> 
> Panic log
> ---------
> (XEN) Xen BUG at arch/x86/cpu/mcheck/mce_amd.c:100
> (XEN) ----[ Xen-4.20.5-pre  x86_64  debug=n  Tainted:      S ]----
> (XEN) CPU:    2
> (XEN) RIP:    e008:[<ffff82d04028a6f0>]
> arch/x86/cpu/mcheck/mce_amd.c#mc_ec2type.part.0+0/0x10
> (XEN) RFLAGS: 0000000000010046   CONTEXT: hypervisor
> (XEN) rax: 0000000000000001   rbx: 0000000000000441   rcx:
> 0000000000000000
> (XEN) rdx: 0000000000000000   rsi: 0000000000000001   rdi:
> 0000000000000000
> (XEN) rbp: 0000000000000001   rsp: ffff831fe6cf7c38   r8: 
> ffff82d04059af00
> (XEN) r9:  0000000000000000   r10: ffff831fe6cfd000   r11:
> 0000000000000000
> (XEN) r12: 0000000000000010   r13: ffff831fd6744048   r14:
> ffff831fd6707b70
> (XEN) r15: 0000000000000442   cr0: 0000000080050033   cr4:
> 0000000000b50660
> (XEN) cr3: 00000014504f4000   cr2: 00007f8871a560c8
> (XEN) fsb: 0000000000000000   gsb: ffff8881b7080000   gss:
> 0000000000000000
> (XEN) ds: 002b   es: 002b   fs: 0000   gs: 0000   ss: e010   cs: e008
> (XEN) Xen code around <ffff82d04028a6f0>
> (arch/x86/cpu/mcheck/mce_amd.c#mc_ec2type.part.0):
> (XEN)  90 90 90 90 90 90 90 90 <0f> 0b 90 90 90 90 90 90 90 90 90 90 90
> 90 90 90
> (XEN) Xen stack trace from rsp=ffff831fe6cf7c38:
> (XEN)    ffff82d04028a739 ffff82d04028d05d ffff82d0405832d0
> ffff831fe6d91ea0
> (XEN)    00000441efea4a01 0000000140582301 ffff831fd6707d70
> ffff831fe6d91ea8
> (XEN)    0001010100000000 0000000000000000 0000000000000000
> ffff831fe6cf7ce0
> (XEN)    0000000800000001 ffff831fe6cfd000 ffff82d040588f80
> 0000000000000002
> (XEN)    00000000000000fb 0000000000000000 ffff82d040588f80
> 0000000000000000
> (XEN)    ffff82d04028a3fc ffff831fe6cf7d48 ffff831fd62e9c70
> ffff82d040588f80
> (XEN)    ffff82d040240ecc 00000000000000fb 0000000000000000
> ffff82d040312455
> (XEN)    ffff831fd62d0130 0000000000000000 80000000efea5558
> ffff831fe6cf7d98
> (XEN)    ffff831fd62e9c70 ffff82d040256f1f 00001bd4efeac0e4
> 0000000000000000
> (XEN)    0000000000000000 0000000000000000 0000000000000000
> ffff831fe6cf7fff
> (XEN)    0000000000000000 ffff82d040201915 ffff82d040466760
> ffff82d040588f80
> (XEN)    00001bd4efeace8c 0000000000000002 ffff831fd6718d90
> ffff831fd6718de8
> (XEN)    ffff831fd62cfcf8 ffff82d040588f80 0000000000000002
> 0000000000000002
> (XEN)    0000000000000000 0000000000000048 0000000000000000
> ffff831fe6cf7ef8
> (XEN)    0000000000000048 000000fb00000000 ffff82d04028844a
> 000000000000e008
> (XEN)    0000000000000246 ffff831fe6cf7e38 000000000000e010
> 00001bd4efeace8c
> (XEN)    ffff82d04028884f 0000000000000000 0000000000000000
> 0000000000000000
> (XEN)    00000000000000ff ffff831fd6718a10 ffff82d04025e884
> 0000000000000002
> (XEN)    0000000000000002 ffff82d04046bda0 0000000000007fff
> ffff82d040588f80
> (XEN)    ffff82d040466760 ffff82d040302d71 ffff82d040589080
> ffff82d040582210
> (XEN) Xen call trace:
> (XEN)    [<ffff82d04028a6f0>] R
> arch/x86/cpu/mcheck/mce_amd.c#mc_ec2type.part.0+0/0x10
> (XEN)    [<ffff82d04028a739>] S mc_amd_recoverable_scan+0x39/0x40
> (XEN)    [<ffff82d04028d05d>] S mcheck_mca_logout+0x42d/0x840
> (XEN)    [<ffff82d04028a3fc>] S
> arch/x86/cpu/mcheck/amd_nonfatal.c#mce_amd_checkregs+0x1c/0x100
> (XEN)    [<ffff82d040240ecc>] S smp_call_function_interrupt+0x4c/0x90
> (XEN)    [<ffff82d040312455>] S do_IRQ+0x2a5/0x650
> (XEN)    [<ffff82d040256f1f>] S
> common/sched/credit2.c#csched2_schedule+0x45f/0x1740
> (XEN)    [<ffff82d040201915>] S common_interrupt+0x135/0x150
> (XEN)    [<ffff82d04028844a>] S
> arch/x86/acpi/cpu_idle.c#acpi_idle_do_entry+0x8a/0x140
> (XEN)    [<ffff82d04028884f>] S
> arch/x86/acpi/cpu_idle.c#acpi_processor_idle+0x1ef/0x650
> (XEN)    [<ffff82d04025e884>] S
> common/sched/core.c#schedule+0x1c4/0x260
> (XEN)    [<ffff82d040302d71>] S arch/x86/domain.c#idle_loop+0xc1/0x130
> (XEN)    [<ffff82d040302cb0>] S arch/x86/domain.c#idle_loop+0/0x130
> (XEN)    [<ffff82d040304f5c>] S context_switch+0x1ec/0x900
> (XEN)
> (XEN) ****************************************
> (XEN) Panic on CPU 2:
> (XEN) Xen BUG at arch/x86/cpu/mcheck/mce_amd.c:100
> (XEN) ****************************************
> (XEN)
> (XEN) Reboot in five seconds...
> 
> Thank you,
> Marian Krause


