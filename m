Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9381D606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 07:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=O8/zrOdh
Received: from list by lists.xenproject.org with outflank-mailman.1547602.1722234 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgdSB-0007Yu-Ij; Thu, 24 Dec 2026 07:41:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547602.1722234; Thu, 24 Dec 2026 07:41:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgdSB-0007Yn-GB; Thu, 24 Dec 2026 07:41:35 +0000
Received: by outflank-mailman (input) for mailman id 1547602;
 Thu, 24 Dec 2026 07:41:33 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgdS9-0007X6-K6
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 07:41:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgdS8-00D7Q5-Jn
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 08:41:32 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2ccc8a-bab6-0a2a0a5309dd-0a2a4501dff2-24
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:41:31 +0100
Received: from [74.6.131.123] (helo=sonic311-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2cccaa-5bcc-0a2a45010019-4a06837b9c67-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:41:31 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic311.consmr.mail.bf2.yahoo.com with HTTP; Thu, 24 Dec 2026 07:41:30 +0000
Received: by hermes--production-ir2-7c4859dc89-lmzdv (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 49a293b238e153cd9d8ad90b27e8f79e; 
 Thu, 24 Dec 2026 07:41:25 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1798098090; bh=BVi//8L4D8ZV9CtRRvfzW362GGhyb6qYfdBvoVZ4Eso=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=O8/zrOdhjuewyWohNikDF+YgOH/nT4lmGczMbtjmbbYZ6npjD0RDcJteh6TlKsso1gteH6sD7a8
 emvDziAqz2IOdw43yl+wHye04UxeaV6c9ZmbSX0Yu+ie9U+i+0ON+urSKVMassfI4qcyopF5rdjrj
 Jv5P2U5tKtfBIyf3sp7TZyg34VOUtMEYRZVZcWibdWE9vDII2TLjc9rwYAqtKXJujTgAykCiRZiFZ
 NbEfyb8JC5LBlj5WZ6CzTQ6LCu8E3LWwJvak/8151UDYNpUqqJgp6lIslPO2+cy4xhM/CmQKOLBH3
 EPrOrf/foad0BmN98oqlTnZew3tKotpOhlKA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798098090; bh=CHDRCt3CrMpYh9QcwRW2OZSUrCKDoNtgbJtbNUatt2e=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=am6L1wsZheHn3usKcvejS2UyHhE
 QNjmKW0/sT6Ej+JwErsQX7RC+GhHREu3GLhvZcVCNm6rqcpBBuMLIv1rjkY8FG9gcSD0vfs2wjEG0
 zbw7UE1vLnxER6NV4hi72KWVi54TXtGJ2ziOg43ERB4piydxaSCRCjgF5GCFYE6I7AtSwBPGN7bVE
 PpAM0F0D4qg4tzl51OwI5MxSTPMcNlWVhdw7gsh2zBv2pRyDqhC6CIe1GT2+QbPhREBi76Vdr/atp
 RptpUYQYupZvsbwe8iGmHm38E+FY/V9ewNk3LKL1j3iUxZ/c6PoT2YSMn63Zdlz8XKR435mpl82iq
 yiZJ47Q==
X-YMail-OSG: VBqibRwVM1kwhJPLyrL7gPDT8cFBj6zndu9CiQZudS5Jfuyt_BOYokXg2dwcuDd
 3fu0dO8RaBywXBX3hgpF.yWtT4DDUuhE1TL0K1BhqpLhL1tLBjT5F32di1zNdGeQespOht066NGC
 v_WAvdZ8RbXRJbJaneeiJjsYi0CcAxtEHg.pMGsqt8mU3.W_SXQLdiSgjWG4QpmdAjYzFoh6fxDw
 tK8xcbiQppFhJPLOy4w2R.V4suK4cYjb.vpNU1Tn9SS6g6X.QOm.GlkSQnTIG7yUf_yRfdD0yh8W
 yi7v_K_J07mjl.gxWuXuGB5ulcEq_QkYfR.hmbp2v1FJhaH9gVt5aZ_H64b1M5_D30BnzYC3TV28
 nK.q1rd1o7_uy7VxGJMARCacY09lL23heOfJ3jrf5BsHJQC4QWUnKWaqkL4HJpkFUzyt8_PwgErb
 bpypSPLUJUJMv0IqBhDWQeAH5SnVtYk4UiQuYMBCVnpNmDxigNWoc5m24vRuF0whUBQwbz.h05I_
 K0ddnz4ia1UomIu0kK7tcTclspC7Vd1W04DSXPXU3O3Jcs0ejDCvtueSWVzh21xyg_1ZrLvZvVgd
 hX9mlClZ_ZAYd_1EhxV9fb5QnZQqBd1maz1ObnBKR9U4zb9GMMNVL.Rb65ETZJ4tX1lbD0lOMXXD
 .nscOr3Va8wFGjn9yfb9mcLsA.eeyPne6t9e6oLj.0a_aMWTzZUgT_ZnGEAPU._m2.oJhF.7a8Tw
 Em9YIgpIY9dp4sGK1kR8Hyw_cUcFblMY8eHHz.7NBoVklkbt7K6AIIO6tV4nHhLmUBC8gGgDdd_n
 9KLFtRTMa0Q2dHJIabJPpwVZUzyJvBvbBVTYcSM0Sp.cOxpgT2JqJtQxAly0mz1JAf8HfmJXd9HT
 Eq4IG_RHYs0fEEuCcYv69IZHP6C_hycZCYK..FgBtWzvWTbR9jAvH8O_ZUO3bZs_xU7mcAfi6KSD
 9y8MvqEYOxNnusf2JqZnrCADuo4TPXNMiF1tncQh3m_MScH_ELNgyfvROvRw.aAgvlo72W7LT3Ae
 KqERSTzJF3qoUZmJ.IY9K8iaPGlTK8dbrrIAzDyS5.B2GxZTGEZYeJ.GeRJvLQOKeASLdVnxBJMl
 zsqZ_v7mcbC0S3TOoWuKWN2aa7K8FHPY4MVduL3bpEpwsQ9EXgqnI65G0HRWTcPoDvDTs0MgaHDw
 p1bYw7OyFWJ1.8Kn924NSADpCMxqFezhEx_GnmWFQ3dxluZA_aXVpDBiksFJ3Qm8ccnqhvb9K46E
 07niS__jFECFBGZzByNUEbUHAsve2az6F5qaTTLPObugVj6lSVsJ0xxyXA08.gu5.lE5X0JVmqwV
 GEYpiKG5h8v0_CV_fGjTUBckGJNnsn5S_fkUjtr46crT6VXydhqszh3CY3RoFGTGiFghPnXUZl5T
 DI0opns6xcKKqN2s8dcs4a4Pnp63USpqfUW_4FMbYY4JjAhQwXYhcWCmJ_t4SmQJwIY.2nvCzhx_
 WZXYWhlKV0mrAVCW0gCQMsDSKu8dp5PwLamoniA5v.XTJdPuaJx7amLFTUo2ebUxEiInzsGsPFDB
 uZdCZsqpeCiedL5RvLwNnuHzgqgukzwxodk8uoLS5eETA4bvb.pNLJoIkXgHDuTCuyOUQPpJnEbO
 TO.eg2cnn3pm5LJvklHo_tnfZBDzisjBS6T_iYLYC_T8Ri93TmE4yDz0MRvs1GhP_HpC.e.nDbNC
 Su7UzzYEl_mkL5nTWZIw4ucqzetHWaXFK3f66m36BHuPEvhOBGLUcKwDKbF8lEEK2JfAu2t2Wk5p
 rLTdBgQJZTW3XMsqynuRwVO4ZRkajL12m7zoI8d5cpuK0bCphEdzkK2dPjxgYAXhC2.4ip3QUo_c
 LToeT6TGTd8ckAbeiQKa8klqObDYycYP2coF95090TDNQWEFvJV.FvINLL8IhRu0UFwwYQvY23Mz
 YaNSqZG0fIaWPg6oIiuUvjsvniUiHfKVpgQ1ymg.6uvOsZ.hZm8HcHX66VPQn2ZXuisyKjNx8kVa
 m3wxnF1gRYiCTvVDU5KHQfQ_Y.3Ima4oPHSQugpP6sLLTgcyi.wUHnTDltRlH.V.3EUmABc2Wl2N
 0LNw0UHcCJ0GkiGqTre._Go8eeMq4nbuwTiVfoiAbtt2ZDcfqpTHOFUvUoFQ3lxzlY6X0sJvfgdE
 1WAQG1MgC.DkthlV__DoALcfYAotsehSbrFb2vs1u6lCSdGQ_kHKrN2Ggg0NYvfny77s2LDvUA1F
 xTczacYBxGJ22XsEk5qDrRFihX99BsRTIs6Cl9841RtYWKLKaBIgVy0xKYQ--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 9be5bada-2694-4a5b-9fe8-7de85904250a
Message-ID: <e7856603-15e8-4d68-9c3c-c3a74ccfb1a7@aol.com>
Date: Thu, 24 Dec 2026 08:41:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] x86/xstate: Rework XSAVE/XRSTOR given a newer
 toolchain baseline
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Xen-devel <xen-devel@lists.xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
References: <20261222222913.99730-1-andrew.cooper3@citrix.com>
 <20261222222913.99730-3-andrew.cooper3@citrix.com> <ayv_ekytnIApICiZ@Mac.lan>
 <42c494a5-ed38-437f-8a39-b1c3af3be6da@aol.com>
 <6cf5007d-e3df-4732-b58a-4b6fd2d5a685@citrix.com>
 <42743d6e-583c-46ad-bf71-1f640fef68c8@citrix.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <42743d6e-583c-46ad-bf71-1f640fef68c8@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d62444/1798098091-4E7445FD-DB723AB3/0/0
X-purgate-type: clean
X-purgate-size: 3554
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23.12.2026 19:02, Andrew Cooper wrote:
> On 23/12/2026 5:51 pm, Andrew Cooper wrote:
>> On 23/12/2026 5:32 pm, Jan Beulich wrote:
>>> On 23.12.2026 18:06, Roger Pau Monné wrote:
>>>> On Tue, Dec 22, 2026 at 10:29:12PM +0000, Andrew Cooper wrote:
>>>>> --- a/xen/arch/x86/xstate.c
>>>>> +++ b/xen/arch/x86/xstate.c
>>>>> @@ -310,21 +310,21 @@ void xsave(struct vcpu *v, uint64_t mask)
>>>>>      uint32_t hmask = mask >> 32;
>>>>>      uint32_t lmask = mask;
>>>>>      unsigned int fip_width = v->domain->arch.x87_fip_width;
>>>>> -#define XSAVE(pfx) \
>>>>> -        if ( v->arch.xcr0_accum & XSTATE_XSAVES_ONLY ) \
>>>>> -            asm volatile ( ".byte " pfx "0x0f,0xc7,0x2f\n" /* xsaves */ \
>>>>> -                           : "=m" (*ptr) \
>>>>> -                           : "a" (lmask), "d" (hmask), "D" (ptr) ); \
>>>>> -        else \
>>>>> -            alternative_io(".byte " pfx "0x0f,0xae,0x27\n", /* xsave */ \
>>>>> -                           ".byte " pfx "0x0f,0xae,0x37\n", /* xsaveopt */ \
>>>>> -                           X86_FEATURE_XSAVEOPT, \
>>>>> -                           "=m" (*ptr), \
>>>>> -                           "a" (lmask), "d" (hmask), "D" (ptr))
>>>>> +
>>>>> +#define XSAVE(suf)                                                      \
>>>>> +    if ( v->arch.xcr0_accum & XSTATE_XSAVES_ONLY )                      \
>>>>> +        asm volatile ( "xsaves" suf " %0"                               \
>>>>> +                       : "=m" (*ptr)                                    \
>>>>> +                       : "a" (lmask), "d" (hmask) );                    \
>>>>> +    else                                                                \
>>>>> +        alternative_io("xsave" suf " %0",                               \
>>>>> +                       "xsaveopt" suf " %0", X86_FEATURE_XSAVEOPT,      \
>>>>> +                       "=m" (*ptr),                                     \
>>>>> +                       "a" (lmask), "d" (hmask) )
>>>> Here we use the '=' constrain modifier, which GCC states: "the
>>>> previous value is discarded and replaced by new data."
>>>>
>>>>>  
>>>>>      if ( fip_width == 8 || !(mask & X86_XCR0_X87) )
>>>>>      {
>>>>> -        XSAVE("0x48,");
>>>>> +        XSAVE("64");
>>>>>      }
>>>>>      else if ( fip_width == 4 )
>>>>>      {
>>>>> @@ -349,7 +349,7 @@ void xsave(struct vcpu *v, uint64_t mask)
>>>>>  
>>>>>          ptr->fpu_sse.fip.addr = bad_fip;
>>>>>  
>>>>> -        XSAVE("0x48,");
>>>>> +        XSAVE("64");
>>>> Yet here we set fip.addr in the object before the XSAVE().  Could the
>>>> compiler remove the assign of fip.addr knowing that the inline
>>>> assembly below the operand is strictly only written to?  Does "="
>>>> make compilers imply the whole object is written to?
>>> Yes and almost yes [1]. While it was "=" before, that was already wrong.
>>> And XSAVE itself is not just a write either, it's a read-modify-write for
>>> at least the XSTATE_BV[] bit array. I expect this was wrongly inherited
>>> from the (otherwise similar) FXSAVE logic.
>> I'll split this out as a bugfix so it can be backported.
> 
> Actually no, it's only a latent bug.
> 
> Prior to this patch, the "m" was only for pseudo-correctness.  There was
> a real pointer capture via the "D" (ptr) constraint.
"D" correctly expresses the register, but says (to the compiler) nothing
about the memory region. And that, both before and after your change, is
what is being expressed wrongly.

Jan

