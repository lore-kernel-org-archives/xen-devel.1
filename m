Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C2C606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=564duc4d
Received: from list by lists.xenproject.org with outflank-mailman.1546851.1721931 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgPn1-0005V2-Iw; Wed, 23 Dec 2026 17:06:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546851.1721931; Wed, 23 Dec 2026 17:06:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgPn1-0005Uu-GB; Wed, 23 Dec 2026 17:06:11 +0000
Received: by outflank-mailman (input) for mailman id 1546851;
 Wed, 23 Dec 2026 17:06:10 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <roger@xenproject.org>) id 1xgPn0-0005TU-6T
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 17:06:10 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <roger@xenproject.org>) id 1xgPmz-00000006uPj-0Qkc;
 Wed, 23 Dec 2026 17:06:09 +0000
Received: from 224.pool85-54-217.dynamic.orange.es ([85.54.217.224]
 helo=localhost) by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.98.2)
 (envelope-from <roger@xenproject.org>) id 1xgPmz-0000000GRMD-0Iq6;
 Wed, 23 Dec 2026 17:06:09 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date;
	bh=aDGth/uBIknbQjXhhEnp7h5gLgKmpWS+tsc3kEyLiFg=; b=564duc4dpNdXfuLySmMXJj+Z7S
	Q7VoMR2RH9lUVZHC+J5mULi51QK1y8aJu5YHP+v9FPs27lcg/hgSgcSrvoIgGEs5S0UZLYND8jtce
	LBcM/uHFw8Uxex1wpeRn1dNJyAJkavRcbPIotkDF31Dn689+tCDQpQfGfpIgYgkXqxow=;
Date: Wed, 23 Dec 2026 18:06:02 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger@xenproject.org>
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Xen-devel <xen-devel@lists.xenproject.org>,
	Jan Beulich <jan@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH v2 2/3] x86/xstate: Rework XSAVE/XRSTOR given a newer
 toolchain baseline
Message-ID: <ayv_ekytnIApICiZ@Mac.lan>
References: <20261222222913.99730-1-andrew.cooper3@citrix.com>
 <20261222222913.99730-3-andrew.cooper3@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222222913.99730-3-andrew.cooper3@citrix.com>
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:29:12PM +0000, Andrew Cooper wrote:
> The new toolchain baseline knows all the mnemonics, so a plain memory operand
> can be used, rather than needing to hard-code the ModRM byte as (%rdi).
> 
> The existing "0x48" cannot be swapped for "rex64", as Clang-IAS/LLVM produces
> a corrupt instruction stream if any part of the memory operand is encoded
> using %r8-15.  Swap to using a suffix instead, which does get assembled
> correctly.
> 
> For xrstor(), use asm goto rather than hiding the increment of the faults
> variable inside the .fixup section.  Remove the loop and replace it with a
> goto retry pattern.  Put the domain_crash() into the default case for fault
> handling, and provide a concrete error message rather than leaving it as an
> exercise for extra code diving.
> 
> No functional change.
> 
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>

Reviewed-by: Roger Pau Monné <roger.pau@amd.com>

I have one question below though.

> ---
> CC: Jan Beulich <jan@xenproject.org>
> CC: Roger Pau Monné <roger@xenproject.org>
> CC: Teddy Astie <teddy.astie@vates.tech>
> 
> v2:
>  * Switch to using suffixes.
> 
> https://github.com/llvm/llvm-project/issues/255449 for the IAS bug.
> ---
>  xen/arch/x86/xstate.c | 73 ++++++++++++++++++++-----------------------
>  1 file changed, 34 insertions(+), 39 deletions(-)
> 
> diff --git a/xen/arch/x86/xstate.c b/xen/arch/x86/xstate.c
> index 5219f12940e3..eb535cba5e14 100644
> --- a/xen/arch/x86/xstate.c
> +++ b/xen/arch/x86/xstate.c
> @@ -310,21 +310,21 @@ void xsave(struct vcpu *v, uint64_t mask)
>      uint32_t hmask = mask >> 32;
>      uint32_t lmask = mask;
>      unsigned int fip_width = v->domain->arch.x87_fip_width;
> -#define XSAVE(pfx) \
> -        if ( v->arch.xcr0_accum & XSTATE_XSAVES_ONLY ) \
> -            asm volatile ( ".byte " pfx "0x0f,0xc7,0x2f\n" /* xsaves */ \
> -                           : "=m" (*ptr) \
> -                           : "a" (lmask), "d" (hmask), "D" (ptr) ); \
> -        else \
> -            alternative_io(".byte " pfx "0x0f,0xae,0x27\n", /* xsave */ \
> -                           ".byte " pfx "0x0f,0xae,0x37\n", /* xsaveopt */ \
> -                           X86_FEATURE_XSAVEOPT, \
> -                           "=m" (*ptr), \
> -                           "a" (lmask), "d" (hmask), "D" (ptr))
> +
> +#define XSAVE(suf)                                                      \
> +    if ( v->arch.xcr0_accum & XSTATE_XSAVES_ONLY )                      \
> +        asm volatile ( "xsaves" suf " %0"                               \
> +                       : "=m" (*ptr)                                    \
> +                       : "a" (lmask), "d" (hmask) );                    \
> +    else                                                                \
> +        alternative_io("xsave" suf " %0",                               \
> +                       "xsaveopt" suf " %0", X86_FEATURE_XSAVEOPT,      \
> +                       "=m" (*ptr),                                     \
> +                       "a" (lmask), "d" (hmask) )

Here we use the '=' constrain modifier, which GCC states: "the
previous value is discarded and replaced by new data."

>  
>      if ( fip_width == 8 || !(mask & X86_XCR0_X87) )
>      {
> -        XSAVE("0x48,");
> +        XSAVE("64");
>      }
>      else if ( fip_width == 4 )
>      {
> @@ -349,7 +349,7 @@ void xsave(struct vcpu *v, uint64_t mask)
>  
>          ptr->fpu_sse.fip.addr = bad_fip;
>  
> -        XSAVE("0x48,");
> +        XSAVE("64");

Yet here we set fip.addr in the object before the XSAVE().  Could the
compiler remove the assign of fip.addr knowing that the inline
assembly below the operand is strictly only written to?  Does "="
make compilers imply the whole object is written to?

Thanks, Roger.

