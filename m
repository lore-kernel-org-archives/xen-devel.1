Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A943606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=apertussolutions.com header.i=@apertussolutions.com header.a=rsa-sha256 header.s=x header.b=koF2O2Ah
Received: from list by lists.xenproject.org with outflank-mailman.1552267.1723943 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xicK4-0002zP-8e; Tue, 29 Dec 2026 18:53:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552267.1723943; Tue, 29 Dec 2026 18:53:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xicK4-0002zI-61; Tue, 29 Dec 2026 18:53:24 +0000
Received: by outflank-mailman (input) for mailman id 1552267;
 Tue, 29 Dec 2026 18:53:23 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dpsmith@apertussolutions.com>) id 1xicK2-0002z9-NN
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 18:53:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xicK1-005KOw-LE
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 19:53:21 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b34015d-2eae-0a2a0a5409dd-0a2a4507d7e4-38
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 19:53:21 +0100
Received: from [136.175.108.232] (helo=mail-108-mta232.mxroute.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b34019f-b4ea-0a2a45070019-88af6ce8a30b-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 19:53:20 +0100
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta232.mxroute.com (ZoneMTA) with ESMTPSA id
 1a2c3264987000b42b.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 18:53:16 +0000
Received: by filter007.mxroute.com (Postfix) id 4jzMm627vLzWZpn;
 Tue, 29 Dec 2026 18:53:09 +0000 (UTC)
Received: from submission.mxroute.com
 by heracles.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.2) (envelope-from <dpsmith@apertussolutions.com>)
 id 1xicJo-000000062Dx-35xi; Tue, 29 Dec 2026 18:53:08 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=x header.d=apertussolutions.com header.i="@apertussolutions.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date"
X-Zone-Loop: 49c8838c8f92ffdcea4243d18344c8b93af785071a50
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=apertussolutions.com; s=x; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=zKwZ+Kp1bYv1FxqzrA5qZ1ttjpid69zPWkjiS49gDCs=; b=koF2O2AhyBSTUSI+G2DiTUTjXu
	mB4YKuSAN41XQjef7oumbxjvQaOcGvTs5fFrGwxj/a/uno/QWMZXKJsrHWc7g5zHIzwLoMDTGea9f
	vjzK1xcGuYU8Lyi2osc71xJmWlD6aZVM30hmbmX4nMbg5hXlP8rQ1aedJOULQi62jn/JCjeDfBoYc
	W/KSDZOXig/8HUQuwnlEx+1uwJiT9HpIqXm4HbA94y+MY5TKqzPlU174OhDTqiPcQc7CtahHV62uU
	xpeWIN3O8wS8ntC5fRAcShhICayPhkPEOVJQ3PYg5PspIOXDss+yA7snrloExxkH/7GT8cwTFLmnW
	aKxVciYg==;
Message-ID: <42d5c24d-eb8c-4834-948a-17314834634b@apertussolutions.com>
Date: Tue, 29 Dec 2026 13:53:07 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 14/14] XSM: avoid fragile assumptions in
 xsm_fixup_ops()
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <0511f8a7-7790-44c3-addd-67a969f4f5c1@suse.com>
Content-Language: en-US
From: "Daniel P. Smith" <dpsmith@apertussolutions.com>
In-Reply-To: <0511f8a7-7790-44c3-addd-67a969f4f5c1@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: dpsmith@apertussolutions.com
X-purgate-ID: tlsNG-ef75cf/1798570401-37AD0AE4-04C1AD10/0/0
X-purgate-type: clean
X-purgate-size: 5257
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/17/26 4:58 AM, Jan Beulich wrote:
> Using the recently introduced hook machinery, the assumptions made can be
> avoided, at the expense of a significant code size increase.
> 
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> ---
> RFC: Of course the significantly increased code size isn't nice. Yet then
>       it's all .init.text bloat only.
> 
> RFC: The asm() is somewhat like RELOC_HIDE(), with an offset of 0. It
>       didn't feel quite right to use that macro here, though.
> 
> The generated code I've looked at (both for x86 and Arm64) it is clear
> that a similar weakness in codegen exists for the recurring accesses to
> _{s,e}text[] by is_kernel_text(): A register variable each would shrink
> code size significantly, yet that doesn't appear to happen at -O1. Yet
> open-coding isn't an option, imo.

To be pedantic, there is a small increase in .rodata from this commit.

With `CONFIG_XSM=y`, `.rodata` grows by 624 bytes from this commit, in 
this case gcc 14.2.0 and binutils 2.44 was used. The before is patch 13 
and after is with this patch, patch 14.

| Build                                  | Before | After  | Increase |
| -------------------------------------- | ------ | ------ | -------- |
| `x86_64_defconfig`, `CONFIG_XSM` unset | 516408 | 516408 | 0        |
| `x86_64_defconfig`, `CONFIG_XSM=y`     | 540888 | 541512 | 624      |


The `BUG` frame table accounts for 608 of those 624 bytes:

|                                      | Before | After | Increase |
| ------------------------------------ | ------ | ----- | -------- |
| `.bug_frames.2` span in `xen-syms`   | 8720   | 9328  | 608      |
| `.bug_frames.2` in `xen/xsm/dummy.o` | 8      | 616   | 608      |

> ---
> v2: New.
> 
> --- a/xen/include/xsm/xsm.h
> +++ b/xen/include/xsm/xsm.h
> @@ -51,15 +51,6 @@ typedef enum xsm_default xsm_default_t;
>   #define XSM_MMU_MACHPHYS_UPDATE  8
>   #endif /* CONFIG_X86 */
>   
> -/*
> - * !!! WARNING !!!
> - *
> - * For simplicity, xsm_fixup_ops() expects that this structure is made
> - * exclusively of function pointers to non-init functions.  Think carefully
> - * before deviating from the pattern.
> - *
> - * !!! WARNING !!!
> - */

IMHO I don't think this should just be dropped. I don't think the 
dramatic warning is necessary but a simple doc comment that a new field 
requires a corresponding entry in hooks.h. Future contributors shouldn't 
have to divine the macro system just to add a new hook.

>   struct xsm_ops {
>   
>   #define XSM_HOOK0(rtype, name) rtype (*name)(void);
> --- a/xen/xsm/dummy.c
> +++ b/xen/xsm/dummy.c
> @@ -28,29 +28,35 @@ static const struct xsm_ops __initconst_
>   
>   void __init xsm_fixup_ops(struct xsm_ops *ops)
>   {
> +    const struct xsm_ops *dops = &dummy_ops;
> +
>       /*
> -     * We make some simplifying assumptions about struct xsm_ops; that it is
> -     * made exclusively of function pointers to non-init text.
> -     *
> -     * This allows us to walk over struct xsm_ops as if it were an array of
> -     * unsigned longs.
> +     * To limit the size of generated code (by avoiding the compiler using
> +     * dummy_ops directly for every access), hide the relationship between
> +     * dops and dummy_ops.
>        */
> -    unsigned long *dst = _p(ops);
> -    const unsigned long *src = _p(&dummy_ops);
> +    asm ( "" : "+r" (dops) );
>   
> -    for ( ; dst < (unsigned long *)(ops + 1); src++, dst++ )
> -    {
> -        /*
> -         * If you encounter this BUG(), then you've most likely added a new
> -         * XSM hook but failed to provide the default implementation in
> -         * dummy_ops.
> -         *
> -         * If not, then perhaps a function pointer to an init function, or
> -         * something which isn't a function pointer at all.
> -         */
> -        BUG_ON(!is_kernel_text(*src));
> +    /*
> +     * If you encounter the BUG() below, then you've most likely added a
> +     * new XSM hook but failed to provide the default implementation in
> +     * dummy_ops.
> +     *
> +     * If not, then perhaps a function pointer to an init function, or
> +     * (less likely) something which isn't a function pointer at all.
> +     */
> +#define XSM_HOOK0(rtype, name)                    \
> +    do {                                          \
> +        typeof(xsm_ ## name) *dummy = dops->name; \
> +        BUG_ON(!is_kernel_text(dummy));           \

I don't recall if it was mentioned before, was there any consideration 
that when this is hit, it will report ./include/xsm/hooks.h and not 
xsm/dummy.c?

> +        if ( !ops->name )                         \
> +            ops->name = dummy;                    \
> +    } while ( false );
> +#define XSM_HOOK1(rtype, name, ...) XSM_HOOK0(rtype, name)
> +#define XSM_HOOK2(rtype, name, ...) XSM_HOOK0(rtype, name)
> +#define XSM_HOOK3(rtype, name, ...) XSM_HOOK0(rtype, name)
> +#define XSM_HOOK4(rtype, name, ...) XSM_HOOK0(rtype, name)
> +#define XSM_HOOK5(rtype, name, ...) XSM_HOOK0(rtype, name)
>   
> -        if ( !*dst )
> -            *dst = *src;
> -    }
> +#include <xsm/hooks.h>
>   }
> 
> 

v/r,
dps

