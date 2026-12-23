Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FECB606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=kDKNAqsb
Received: from list by lists.xenproject.org with outflank-mailman.1546873.1721969 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgQCB-0003VN-5v; Wed, 23 Dec 2026 17:32:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546873.1721969; Wed, 23 Dec 2026 17:32:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgQCB-0003VF-2I; Wed, 23 Dec 2026 17:32:11 +0000
Received: by outflank-mailman (input) for mailman id 1546873;
 Wed, 23 Dec 2026 17:32:09 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgQC9-0003V9-LU
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 17:32:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgQC8-007nzy-CR
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 18:32:08 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2c055a-8faa-0a2a0a5109dd-0a2a4504c09a-48
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 18:32:07 +0100
Received: from [74.6.130.121] (helo=sonic316-11.consmr.mail.bf2.yahoo.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2c0596-b57f-0a2a45040019-4a068279a0cd-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 18:32:07 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic316.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 17:32:06 +0000
Received: by hermes--production-ir2-7c4859dc89-4wlgf (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 5a8faf0d7137035141651d91d3ca8e36; 
 Wed, 23 Dec 2026 17:32:05 +0000 (UTC)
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
 t=1798047126; bh=4EY8NwZkhecqdvFqjZpKBDPsAaafsZP/NO+bANzrBv4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=kDKNAqsbLnTNqb0Zl1Rnw5QkvRk5KzCKy2T3CbquX9+yiK+gmIyIJAC9Yfl9ca8rn0bm4uSNmC8
 lb4IwaoDTYCHF5zIfxHqBEy3gmmIfTfqEGwyiK21oXPWyxroM+Rf+k60QvZhtNoNGfW6u7Iqpm5Jr
 FOGyQgVxOi4Q3cgc5LWNzF+Ym1fv1YUndrDvZ/XuWSetM/W+7OPwfAhFVOENVeZMOLdBFfjH7XtW2
 U5ePwB7bfu4Lw1HORNO17mjiSKIUEcZlrxuvZwaVtiK13PQ5kdgny/t8APl2ELLQT6wT0PQ68W8EK
 LThTFaUGBhETd5j4JSQz7/FzMZerzhLd3FWg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798047126; bh=7yYDkBQdQtPtXpFkQC3ehG48QnUjhcqjJmotzzsBrbz=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=N2QkfmJ19TRnCxAD6wCeDJgw2tm
 tXjlSDPuepVPkvM+tgDGqGucotDQFi2MjcaJ618E9E/iTSC7GSK4/8wu2ohzNivWj48ClESQgBmK7
 e0m0EIQZDyH0dtHb4k8qxlppnrRZTEhO9V626FEeh+wC5KxS9NmNHo/U4/ZV0//ZHEFRlO4J9aLzi
 XgDRE2p7r569CWrWVGWOwlID8NCKjyWOYrWm5uSWgSob99/39IHeQZ8NZ/3ZcpM4Ttv1DlzhUMYb9
 JoIzy/yYNJhtoR5GnQFb9rQkjHrbMj+D43Q+3xvC9lFZoa3QXqDW2YCT7lK9kgWzFtcDWPSIkniKN
 kG6A3Og==
X-YMail-OSG: ownLCc8VM1n3g7T1vXJs.sRoQNXMV9nVUgPmEaW3Z2iKgemVFGlGXH1ixtQ7X5Q
 zFQH8KFVYJthWnIYb0rLqg.tfoAbBd5JbGrOyJ4GdDU_j40u7V7LYQIZILJiGDrESyrV8RKOCxoi
 b80Hm0u3cpRYXzBNGX.hgbdexTt8lDK_TQER6SyneMpCZ5e5NYjKNUawj3tpbRVrhF7vAtE24p8g
 d8wPXwTD0mV6XTiFmgTOKRNPrNXwJyMiCj34wxajgjcEH2j5kW_pF6Oj5SRM1zdzUW0j_8B.od7y
 3w4fjlNEilAJDNmVlF2b2LB9zqyNg0Uuwybi_Pj7Od8GAFeef5asKz7H5DQYMU0dwWwfucyBNyu5
 zNHy0IFgUyzBHltfShUm0xqvniTNC0_v_8Fff2tgjbiiBlTC_EEvfV0ULKENTZSEGM4QGb_ZSi2t
 TIuRyRE45V89rkHLnTMYYG8LgUtrEGDe7StpxsHKUGr3jXsWkuKuKVE6L6yrA3_2PMoUqG7f_owb
 Ntk.ROgxjH4wI7APPEMFQPzLZWTM.txxrL.nZu2TYTqhFt7DLIsytmTqYKLlkBPhpEU7FYwQo7Cj
 t0gb41rHaz37HhdFTCa7JoEuMvaY5GSx74F5BknE6LTynbq5kJDWyv62frXK47UlJk6tIBc9.ES5
 DMSXEx_owGW58LJ3IuYE2wsZ68ozr4Ms3bmZ9gGvo9u8ZfsPNKAVLuUQ3yOmlWgLjygajumsOIgi
 qGP3m8lX1GsrUWFpJeZC6RqaqRvpd41zrR35gvjPRYelXAIIe6I_0iy6MO3z783OaTU3YZKYxDNb
 b_pKdeSaCVnRShVKhGKtHSszvfDKD7e.qkNH3i69tgWobbPDjFRTN9lWCCBNdJ.ohB_LTP._ER6B
 TuTkyDHyDJhZoJNecFnHeV_ufZhpAWon.uSeZ4.JaTU90_3C0wZYNyRrJJeb3IU4t_ieXKt1Krwm
 qYrMUgteuWFA4guKDgW1tdHGZadu.lKlVQPzBwsz2v6sAG38b4HBha4wJ.1W47vTlfyfsw1vW.Gg
 TlyLHHiXPC7nWmXQdtCHttLMFOeICT1e1qphMW8TpBfdVrP6IFo0DYZSboMcs.fKlpfozZ6CNLGw
 iQ1PIe6n6PJEwwx4gAQZW7kxvmn0uQOWy_GNRgrcSlfWILa2NYEkGZpdy1gLuJDivBGaHCbXMfCD
 xY1H9tzYdBKDCr3VLFCV6HxiPO7VqlP2808rtDYODErxBHN4uothaFvi5OvvkmaRWTF6HcRTevxg
 f47cYSwPvbd2SZHtb.9ZF6hweyp6_DdniY_Yvc8etx1DKNJRBYmgYb6TG6c1pIOUCAPFhG9CoAHj
 NlkVg1BLL96l1AkclvDMzn_vrk6m_gRl7BZP9LJZ4Tt1jU.QrzIIIW4iyUEboJkwJ.ZtvKqwM4Ny
 6BRTb4yhtAecgfi5S8xwT8mEPweuH0pRwsQRMg__vM0xtcxusCJGIFNbYqDFHZK9s8zR.LdYcGU0
 t2mA9mSVFya6mKwlyXdUxgZLoD8jORkITqOxHp4S.2ztH3uNM2KMgl0d4W2AAPaRqCaTlT0fxsL5
 PUWmDhQ1juqEwNbj03ASQY9YAWDu.Xb6jWD8EP2JOeL8Qp2f9SWaw6Dn3lTFdrpnzpyzhP1ABZnJ
 nBu6NhA3LsCtwGCqbDR0hns.GG_QH8AVklT0jTVPkwm0me0U9lg6PCRI0p6hFAwvv37X54JDk0HK
 WDKOO4qp7W5iNfZSrjWfPc4JhUeSdy_auJZXGKYZ5XztlTLGN8oxMNWuPRvI1VpVSB3xirJ8Vh68
 B8_cpRtqAuqqIBe4X.EzQHHwaPL1_DxgzCxU21.9hqhGGV27VH.LD1wCzUdfqHgsj2jU.IVKWyYC
 lEXxfusovyKAtPfc0lt2iosOIKKu00jFv6uvccQDMLkAjNIo2xey8QhSpBkvtrmvXdzEemRscVv5
 QteLixposofxZ0AzJ2MM4ywnAYdQYsQYoBv4qf1kR0HAKIYoBIUNsjti7MtVZTM74PcULISQGWlf
 gcUYMjAW1cqQ7X73Y8ETlkFmHLCveil1spIXqbJffbgmMFUJ5uTFFFj22xA.Tk5P5U_JJl4Q7BZo
 Ww9N5PkwnhSjoOVRB.jMsq3.GlgYu53Vwi.dZA_RgF9i8.hDme.7AYIeqVXKJITdSmYbn6Fl9P9w
 8_M6Pz1XjfxySjUHSTz77QNL8cpDRSz7AF_0ZIqvTTLS.hKKc3LNMbifIlrHEFRT4toC6_mHDq3V
 E2DGrpYA1vfj7OftxzuW4aeBYz5NtEuMse1mIuKkqFn.KnYLiq1gGd9rCE9oP1g--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: fdc7a58e-708b-4782-a4db-b49b8c90e717
Message-ID: <42c494a5-ed38-437f-8a39-b1c3af3be6da@aol.com>
Date: Wed, 23 Dec 2026 18:32:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] x86/xstate: Rework XSAVE/XRSTOR given a newer
 toolchain baseline
To: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>
Cc: Xen-devel <xen-devel@lists.xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Andrew Cooper <andrew.cooper3@citrix.com>
References: <20261222222913.99730-1-andrew.cooper3@citrix.com>
 <20261222222913.99730-3-andrew.cooper3@citrix.com> <ayv_ekytnIApICiZ@Mac.lan>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <ayv_ekytnIApICiZ@Mac.lan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ebf023/1798047127-50CDFB50-5C9C94E1/0/0
X-purgate-type: clean
X-purgate-size: 2923
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23.12.2026 18:06, Roger Pau Monné wrote:
> On Tue, Dec 22, 2026 at 10:29:12PM +0000, Andrew Cooper wrote:
>> --- a/xen/arch/x86/xstate.c
>> +++ b/xen/arch/x86/xstate.c
>> @@ -310,21 +310,21 @@ void xsave(struct vcpu *v, uint64_t mask)
>>      uint32_t hmask = mask >> 32;
>>      uint32_t lmask = mask;
>>      unsigned int fip_width = v->domain->arch.x87_fip_width;
>> -#define XSAVE(pfx) \
>> -        if ( v->arch.xcr0_accum & XSTATE_XSAVES_ONLY ) \
>> -            asm volatile ( ".byte " pfx "0x0f,0xc7,0x2f\n" /* xsaves */ \
>> -                           : "=m" (*ptr) \
>> -                           : "a" (lmask), "d" (hmask), "D" (ptr) ); \
>> -        else \
>> -            alternative_io(".byte " pfx "0x0f,0xae,0x27\n", /* xsave */ \
>> -                           ".byte " pfx "0x0f,0xae,0x37\n", /* xsaveopt */ \
>> -                           X86_FEATURE_XSAVEOPT, \
>> -                           "=m" (*ptr), \
>> -                           "a" (lmask), "d" (hmask), "D" (ptr))
>> +
>> +#define XSAVE(suf)                                                      \
>> +    if ( v->arch.xcr0_accum & XSTATE_XSAVES_ONLY )                      \
>> +        asm volatile ( "xsaves" suf " %0"                               \
>> +                       : "=m" (*ptr)                                    \
>> +                       : "a" (lmask), "d" (hmask) );                    \
>> +    else                                                                \
>> +        alternative_io("xsave" suf " %0",                               \
>> +                       "xsaveopt" suf " %0", X86_FEATURE_XSAVEOPT,      \
>> +                       "=m" (*ptr),                                     \
>> +                       "a" (lmask), "d" (hmask) )
> 
> Here we use the '=' constrain modifier, which GCC states: "the
> previous value is discarded and replaced by new data."
> 
>>  
>>      if ( fip_width == 8 || !(mask & X86_XCR0_X87) )
>>      {
>> -        XSAVE("0x48,");
>> +        XSAVE("64");
>>      }
>>      else if ( fip_width == 4 )
>>      {
>> @@ -349,7 +349,7 @@ void xsave(struct vcpu *v, uint64_t mask)
>>  
>>          ptr->fpu_sse.fip.addr = bad_fip;
>>  
>> -        XSAVE("0x48,");
>> +        XSAVE("64");
> 
> Yet here we set fip.addr in the object before the XSAVE().  Could the
> compiler remove the assign of fip.addr knowing that the inline
> assembly below the operand is strictly only written to?  Does "="
> make compilers imply the whole object is written to?
Yes and almost yes [1]. While it was "=" before, that was already wrong.
And XSAVE itself is not just a write either, it's a read-modify-write for
at least the XSTATE_BV[] bit array. I expect this was wrongly inherited
from the (otherwise similar) FXSAVE logic.

Jan

[1] Aiui it's not "the whole object is written" but "earlier contents
is irrelevant".

