Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480CE606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 26 Dec 2026 10:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=F3qMqeE/
Received: from list by lists.xenproject.org with outflank-mailman.1550713.1723059 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhPFM-0005yc-4q; Sat, 26 Dec 2026 10:43:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1550713.1723059; Sat, 26 Dec 2026 10:43:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhPFL-0005yG-VS; Sat, 26 Dec 2026 10:43:31 +0000
Received: by outflank-mailman (input) for mailman id 1550713;
 Sat, 26 Dec 2026 10:43:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2b1f2b48800043e6@swg.vates.tech>)
 id 1xhPFJ-0005y7-M3
 for xen-devel@lists.xenproject.org; Sat, 26 Dec 2026 10:43:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xhPFI-006blM-9q
 for xen-devel@lists.xenproject.org; Sat, 26 Dec 2026 11:43:28 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2b1f2b48800043e6@swg.vates.tech>)
 id 6b2f9a23-8faa-0a2a0a5109dd-0a2a45019e3e-4
 for <xen-devel@lists.xenproject.org>; Sat, 26 Dec 2026 11:43:28 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2b1f2b48800043e6@swg.vates.tech>)
 id 6b2f9a4f-5bcc-0a2a45010019-b9ff1c23b1c3-3
 for <xen-devel@lists.xenproject.org>; Sat, 26 Dec 2026 11:43:28 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2b1f2b48800043e6.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 26 Dec 2026 10:43:22 +0000
Received: from [192.168.1.37] (88-167-193-111.subs.proxad.net [88.167.193.111])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id C71AA920043
 for <xen-devel@lists.xenproject.org>; Sat, 26 Dec 2026 10:43:21 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=0Oxo7gMQwpPFhW+JQiuUNzRT18krcNZxrdnHFeDSU8k=;
 h=from:subject:date:message-id:to:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=F3qMqeE/iE2tgCSsNetlxiwQHl2zUWoTihAtteI/lpMffEbDz66evORaa2xvnZrXQ7b9IMP28
 KX7DQyQVSJx/Fn+ubxFdie//K7VD/g4N4Z5TBXwoRjePhC5PyS/QmlqUOk9dgCzNI7bLwUyAmew
 8CH5EQMTjGZL68rcZVlUGjI0PUq/2Y1m/a8tOKabvjEAXYa+sf3llZN+kOoYUL6d/A/lQNww9Yi
 5zb7DFmsBrOp2yVHOuI5XwP5A001Bm4loRNpjbcFlgSgonePOZTosST3Z4Kospt22kLDGGhxCSz
 Ngi/P3PoFMarUtTpmLSZPFocm7pZpVat6iCdgcjKJplw==
X-Zone-Loop: 64bbdfb19e5e654d105d912d46bac51c367c0c6852c3
x-campaign-type: default
x-transaction-id: 2def5bdf-d859-4f7f-ac0d-8927e87bb3a5
x-swg-uid: 01-2e57daf2-4756-4890-b62a-fc5a192783ca
X-Mailer: Sweego
Message-ID:
 <1798281802.8631fc262581453bbf619ec5b2062170.1a2b1f2b48800043e6@vates.tech>
x-swg-bid: 1798281802.8631fc262581453bbf619ec5b2062170.1a2b1f2b48800043e6
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Sat, 26 Dec 2026 11:43:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH] xen/riscv: use guest_mode() in do_trap()
To: xen-devel@lists.xenproject.org
References: <20261224122541.61687-1-oleksii.kurochko@gmail.com>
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
In-Reply-To: <20261224122541.61687-1-oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798281801882
X-purgate-ID: tlsNG-d62444/1798281808-BC8E15FD-8DF4C3D2/0/0
X-purgate-type: clean
X-purgate-size: 1412
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

On 12/24/26 1:28 PM, Oleksii Kurochko wrote:
> Use guest_mode() to find out whether a trap was taken from the guest,
> instead of open-coding the check of hstatus.SPV: since commit
> 2fe07c88cda9 ("xen/riscv: implement guest_mode()") it does exactly that
> check.
> 
> Include asm/regs.h, which provides guest_mode(), rather than relying on
> getting it indirectly.
> 
> No functional change.
> 
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> ---
>   xen/arch/riscv/traps.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/xen/arch/riscv/traps.c b/xen/arch/riscv/traps.c
> index dd53454f23f4..309bdbefea51 100644
> --- a/xen/arch/riscv/traps.c
> +++ b/xen/arch/riscv/traps.c
> @@ -16,6 +16,7 @@
>   #include <asm/cpufeature.h>
>   #include <asm/intc.h>
>   #include <asm/processor.h>
> +#include <asm/regs.h>
>   #include <asm/riscv_encoding.h>
>   #include <asm/traps.h>
>   #include <asm/vsbi.h>
> @@ -195,7 +196,7 @@ void do_trap(struct cpu_user_regs *cpu_regs)
>   {
>       register_t pc = cpu_regs->sepc;
>       unsigned long cause = csr_read(CSR_SCAUSE);
> -    bool from_guest = cpu_regs->hstatus & HSTATUS_SPV;
> +    bool from_guest = guest_mode(cpu_regs);
>   
>       /*
>        * A synchronous trap taken in Xen context may come from a probing access


