Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7484606A334
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=tJCfdDRM
Received: from list by lists.xenproject.org with outflank-mailman.1532424.1714603 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRjn-00040P-QD; Tue, 15 Dec 2026 12:34:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1532424.1714603; Tue, 15 Dec 2026 12:34:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRjn-00040I-Mw; Tue, 15 Dec 2026 12:34:35 +0000
Received: by outflank-mailman (input) for mailman id 1532424;
 Tue, 15 Dec 2026 12:34:35 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a279b27e12000ad00@swg.vates.tech>)
 id 1xdRjm-00040C-81
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 12:34:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdRjl-003QfO-L4
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 13:34:33 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a279b27e12000ad00@swg.vates.tech>)
 id 6b2133cc-2eae-0a2a0a5409dd-0a2a4506af4e-12
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 13:34:33 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a279b27e12000ad00@swg.vates.tech>)
 id 6b2133d9-195a-0a2a45060019-b9ff1c2283a3-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 13:34:33 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a279b27e12000ad00.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 15 Dec 2026 12:34:30 +0000
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id BADC69208ED
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 12:34:29 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=YGPge0EhSlQm24T3YlyxOtheQTOo2l3JifuBuD80o/g=;
 h=from:subject:date:message-id:to:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=tJCfdDRM4ILFgTyVDeS2bNYvR9dgyiJM9uL7Kl4F/sDxCokqAX5DxVFMZw4+b3bL6cvBLbBOe
 CuZImaUl8PAr39bIlBqyhiyyXwrjSL3LODmQKAApMkiX8pkxDMVjmgW9khGwN4laoDGCb351ubz
 SgBfcXDFYupYVkMDMDFSVBOk+dRBFXOr9NYJ0yJ6UQew3jJUilfuQjF6sekmORcwAu+EhkliGTp
 jcm9V6Nmrp3/yUbz7aqYmb2eI8veYdcsoYB66FU+zmJDa6FeBHO0ax3Sz74YV0JJpM76jmpMNAN
 axIxKeEmEwSlCtRKrZEcBlnBlV15RFdVerOLvJNDpfuQ==
X-Zone-Loop: 051fc92d3e4264c233acd6163c1e9521d3a591ba4ef7
x-campaign-type: default
x-transaction-id: 2aff5160-37dc-4206-8c19-226cd269d7e9
x-swg-uid: 01-31228443-ef14-4207-9cd3-ec25ab9d4c76
X-Mailer: Sweego
Message-ID:
 <1797338070.8631fc262581453bbf619ec5b2062170.1a279b27e12000ad00@vates.tech>
x-swg-bid: 1797338070.8631fc262581453bbf619ec5b2062170.1a279b27e12000ad00
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Tue, 15 Dec 2026 13:34:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v4 1/2] xen/riscv: implement udelay()
To: xen-devel@lists.xenproject.org
References: <MA0PR01MB92178019BB1BF6D05BB8C812FD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB9217A323B64DED3F56CCE22CFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <c50b0cb4-87f6-78ff-6dde-b4033eb5d7c2@kernel.org>
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Content-Language: en-US
Autocrypt: addr=baptiste.le-duc@vates.tech; keydata=
 xsBNBGoPSX8BCADSuTikqW3FD4mscQugY1thRaKlIhcJ2G9YCWYXAlp+xosvTlzfIftOZZim
 750MLvyKtLPkQzB6TZtFZBiexSraaF/MdDKRTT5DcVa3r7ZnHgqMclWlPa4ioysS4yFcJanL
 cyNOT7HUFvIdirMMqiViedfYtS0GORPBBPVISD6ClMz3ecHIxqllfq9CHYQn4amKEfHmh6tm
 Rufo4Gjl6x8cUFZZlRQf+aCmUzdSPA0P5u3sueYH1uEz4w/jbD53MlKqzCvxUeOsfS2swTQA
 6mS9jIgOjNadpUTOzKfDHMgFirtG+HFpm45Nwp6KQizxgDVOfTnOfVHm5Gwqm3ETl9y5ABEB
 AAHNPEJhcHRpc3RlIExlIER1YyAoVmF0ZXMgWXViaWtleSkgPGJhcHRpc3RlLmxlLWR1Y0B2
 YXRlcy50ZWNoPsLAjgQTAQoAOBYhBGiSJ6HgW88MgT/gfu2Cu2XL9M6QBQJqD0l/AhsDBQsJ
 CAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEO2Cu2XL9M6QuMcH/ihiy/Nrxp919AmY0ENnc0NK
 r/2LDvW/hrX4FfbpxAmrGmQ7MU1aQTk0JDbfcsG8OYH6wO5sqnXb1gz50YrEdpfVSbHz5YTZ
 EhDIxE4g7NrvJZh3Qc0m0CAyjYTNHen7J6olVaCMjrOH7uRHUYZ7Pl3am9mZosfLmez/aWJO
 a6ihQxBXHI75brlk1teIURkep2kP7P0Flmfl4cA//saREoTF7GXCtjOSQk/xg8PP0Sswqp5G
 TdJptn3FQn6lAzfz0eFSYqkaoX2c2k1MDa7o+UX9cfGPL8ybMKnYkasLxck6eOWGJWf+YTrm
 ga/r0kBaftmqNDgt5nI2jNTDwZcT9g3OwE0Eag9JfwEIAM6IWbuBSvz+erv27oGDDpo8M6Fp
 dGUvft7v+WceHUfxiXpYFx9qgIU6XGy6y+3lJMAvNcltS8DuhioqMlfKRSYGKZlpliY65dNP
 557IuM4ctVJ+I9CVclvv9eahARQKgF5auLJAAlvGSmU+ufNvlwTUmLIRcrPviTmB6X5jJYc+
 fiNeyI0HcsgcN21C0r62tUCypuZ+vgEJXw2bx1V8mVGZKxdGJPh58QF6kRK+xmd4kEComLGV
 BeM6BcVOtEjDcGNC0tLhXb0p9g1Ys55iA8sd6s4WacyolW2J6rwmcOkjiWexWw1caYgIWAV1
 004M3gwUaOz0dGq2i7HQ0AiVfVkAEQEAAcLAdgQYAQoAIBYhBGiSJ6HgW88MgT/gfu2Cu2XL
 9M6QBQJqD0l/AhsMAAoJEO2Cu2XL9M6QovYH/RjstyL5o/V5K74ylBtz0j5t3pLX5JKbwApi
 656rGgDdqElImyvvZppNMl/mgHNzvxmfFAhJXnSX9f1fqVEQKOGEhLUastnl/ssBiE5x7btM
 V0GAffxXbXJZbVv4b/DI+gVrOPc2YXlVwruapvTZNtD3hqPrkjrmq5WTtGR2loIVSe62hmh0
 BGD2Fy79b/hYWyBqhayPBEjwGW75u4/yn+Yqy1PgG3hIcvg7GSuT3akhHZSB2Mbguzcoyf9Q
 DJl6t33JxPRkkNrEdkPPmRlQCTSiUkVjKqMDF3jlINWsJ5t4jKFsNF91ksdw7aQgiX+tQIpE
 ugMC1NuNi5dDGip66bw=
In-Reply-To: <c50b0cb4-87f6-78ff-6dde-b4033eb5d7c2@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797338069822
X-purgate-ID: tlsNG-16d1c6/1797338073-FC60277B-C762E64A/0/0
X-purgate-type: clean
X-purgate-size: 7380
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/26 12:48 AM, Stefano Stabellini wrote:
> On Mon, 14 Dec 2026, Anandu Padinhare wrote:
>> udelay() is still a stub that hits BUG_ON(), so mdelay() can't be used
>> on RISC-V, for example to honour the delay in machine_restart().
>>
>> Implement udelay() by busy-waiting on the time CSR, as Linux's RISC-V
>> __delay() does. Convert the delay to timer ticks once, dividing cpu_khz
>> by 1000 first, as x86 does, to avoid overflow in the multiplication.
>> Round the division up, so that a timebase below 1 MHz doesn't turn
>> every delay into zero ticks, then spin until that many ticks have
>> passed.
>>
>> cpu_khz is only set by preinit_xen_time(). Before that it is 0, and
>> udelay() returns without waiting.
>>
>> Assisted-by: Claude
>> Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
>> ---
>> Changes in v4:
>> - Divide cpu_khz by 1000 before multiplying, rounding up, to avoid
>>    overflow in the tick calculation, and use do/while so that
>>    cpu_relax() runs between any two get_cycles() calls, as x86 does
>>    (Jan).
>> - Baptiste's v3 Reviewed-by isn't carried over, as the code changed.
>>
>> Changes in v3:
>> - Move udelay() into time.c (Baptiste).
>>
>> Changes in v2:
>> - Reword the commit message and return early when cpu_khz is
>>    0 (Baptiste).
>>
>>   xen/arch/riscv/stubs.c |  7 -------
>>   xen/arch/riscv/time.c  | 17 +++++++++++++++++
>>   2 files changed, 17 insertions(+), 7 deletions(-)
>>
>> diff --git a/xen/arch/riscv/stubs.c b/xen/arch/riscv/stubs.c
>> index 3a7953593d..98231e39cc 100644
>> --- a/xen/arch/riscv/stubs.c
>> +++ b/xen/arch/riscv/stubs.c
>> @@ -240,13 +240,6 @@ int guest_physmap_remove_page(struct domain *d, gfn_t gfn, mfn_t mfn,
>>       BUG_ON("unimplemented");
>>   }
>>   
>> -/* delay.c */
>> -
>> -void udelay(unsigned long usecs)
>> -{
>> -    BUG_ON("unimplemented");
>> -}
>> -
>>   /* guest_access.h */
>>   
>>   static inline unsigned long raw_clear_guest(void *to, unsigned int len)
>> diff --git a/xen/arch/riscv/time.c b/xen/arch/riscv/time.c
>> index 97ebe402ae..1d0ba41fd8 100644
>> --- a/xen/arch/riscv/time.c
>> +++ b/xen/arch/riscv/time.c
>> @@ -1,5 +1,6 @@
>>   /* SPDX-License-Identifier: GPL-2.0-only */
>>   #include <xen/acpi.h>
>> +#include <xen/delay.h>
>>   #include <xen/device_tree.h>
>>   #include <xen/init.h>
>>   #include <xen/lib.h>
>> @@ -9,6 +10,7 @@
>>   
>>   #include <asm/cpufeature.h>
>>   #include <asm/csr.h>
>> +#include <asm/processor.h>
>>   
>>   unsigned long __ro_after_init cpu_khz; /* CPU clock frequency in kHz. */
>>   uint64_t __ro_after_init boot_clock_cycles;
>> @@ -29,6 +31,21 @@ s_time_t get_s_time(void)
>>       return ticks_to_ns(ticks);
>>   }
>>   
>> +void udelay(unsigned long usecs)
>> +{
>> +    cycles_t ticks, start;
>> +
>> +    if ( !cpu_khz )
>> +        return;
> 
> As Jan wrote, this can go
> 
> 
>> +    ticks = usecs * DIV_ROUND_UP(cpu_khz, 1000);
> 
> This rounds up the ticks per microsecond, not the total. Round up only
> the remainder:
> 
>    ticks = (cycles_t)usecs * (cpu_khz / 1000) +
>            DIV_ROUND_UP((cycles_t)usecs * (cpu_khz % 1000), 1000);
>              
> 
>> +    start = get_cycles();
>> +
>> +    do {
>> +        cpu_relax();
>> +    } while ( get_cycles() - start < ticks );
>> +}
>> +
>>   /* Set up the timer on the boot CPU (early init function) */
>>   static void __init preinit_dt_xen_time(void)
> 
> 
> This is what I have in mind, let me know what you think.
> 
> 
> ---
> xen/riscv: implement udelay()
> 
> From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
> 
> udelay() is still a stub that hits BUG_ON(), so mdelay() can't be used
> on RISC-V, for example to honour the delay in machine_restart().
> 
> Implement udelay() by busy-waiting on the time CSR, as Linux's RISC-V
> __delay() does. Convert the delay to timer ticks once, then spin until
> that many ticks have passed.
> 
> The conversion rounds up the total, ceil(usecs * cpu_khz / 1000), so
> that a short delay on a slow timebase doesn't become zero ticks and a
> timebase below 1 MHz doesn't wait a whole tick per microsecond. As x86
> does, cpu_khz is split into whole MHz and the remaining kHz to keep the
> products small, and the multiplications are done in cycles_t, so they
> are 64-bit on RV32 too.
> 
> cpu_khz is only set by preinit_xen_time(). Before that it is 0, so the
> tick count is 0 and udelay() returns without waiting, as on Arm and
> x86.
> 
> Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Link: https://lore.kernel.org/r/MA0PR01MB9217A323B64DED3F56CCE22CFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
> [stefano: round up the total rather than the ticks per microsecond,
>   multiply in cycles_t, drop the cpu_khz == 0 early return, drop
>   Assisted-by, reword commit message]
> Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
> ---
>   xen/arch/riscv/stubs.c |  7 -------
>   xen/arch/riscv/time.c  | 19 +++++++++++++++++++
>   2 files changed, 19 insertions(+), 7 deletions(-)
> 
> diff --git a/xen/arch/riscv/stubs.c b/xen/arch/riscv/stubs.c
> index 3a7953593d93..98231e39cc49 100644
> --- a/xen/arch/riscv/stubs.c
> +++ b/xen/arch/riscv/stubs.c
> @@ -240,13 +240,6 @@ int guest_physmap_remove_page(struct domain *d, gfn_t gfn, mfn_t mfn,
>       BUG_ON("unimplemented");
>   }
>   
> -/* delay.c */
> -
> -void udelay(unsigned long usecs)
> -{
> -    BUG_ON("unimplemented");
> -}
> -
>   /* guest_access.h */
>   
>   static inline unsigned long raw_clear_guest(void *to, unsigned int len)
> diff --git a/xen/arch/riscv/time.c b/xen/arch/riscv/time.c
> index 97ebe402ae41..dfa2dac8c67b 100644
> --- a/xen/arch/riscv/time.c
> +++ b/xen/arch/riscv/time.c
> @@ -1,5 +1,6 @@
>   /* SPDX-License-Identifier: GPL-2.0-only */
>   #include <xen/acpi.h>
> +#include <xen/delay.h>
>   #include <xen/device_tree.h>
>   #include <xen/init.h>
>   #include <xen/lib.h>
> @@ -9,6 +10,7 @@
>   
>   #include <asm/cpufeature.h>
>   #include <asm/csr.h>
> +#include <asm/processor.h>
>   
>   unsigned long __ro_after_init cpu_khz; /* CPU clock frequency in kHz. */
>   uint64_t __ro_after_init boot_clock_cycles;
> @@ -29,6 +31,23 @@ s_time_t get_s_time(void)
>       return ticks_to_ns(ticks);
>   }
>   
> +void udelay(unsigned long usecs)
> +{
> +    cycles_t ticks, start;
> +
> +    /*
> +     * ceil(usecs * cpu_khz / 1000), with cpu_khz split into MHz and the
> +     * remaining kHz to keep the products small, as x86 does.
> +     */
> +    ticks = (cycles_t)usecs * (cpu_khz / 1000) +
> +            DIV_ROUND_UP((cycles_t)usecs * (cpu_khz % 1000), 1000);

Nit: x86 doesn't keep the remaining part of the division so the comment 
is not very true. Btw, isn't a problem as we could wait less than expected?

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> +    start = get_cycles();
> +
> +    do {
> +        cpu_relax();
> +    } while ( get_cycles() - start < ticks );
> +}
> +
>   /* Set up the timer on the boot CPU (early init function) */
>   static void __init preinit_dt_xen_time(void)
>   {
> 
> base-commit: fd1959f8f6f5c9a7cb056eaae65884d9fa4824e4


