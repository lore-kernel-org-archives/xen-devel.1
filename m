Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F011E606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 07:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=rqPBN3wj
Received: from list by lists.xenproject.org with outflank-mailman.1552479.1724034 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xinxv-0000tY-PE; Wed, 30 Dec 2026 07:19:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552479.1724034; Wed, 30 Dec 2026 07:19:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xinxv-0000tR-M4; Wed, 30 Dec 2026 07:19:19 +0000
Received: by outflank-mailman (input) for mailman id 1552479;
 Wed, 30 Dec 2026 07:19:17 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xinxt-0000tL-IW
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 07:19:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xinxs-00BpVb-NB
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 08:19:16 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b34b054-8faa-0a2a0a5109dd-0a2a4504994e-44
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 08:19:16 +0100
Received: from [74.6.135.40] (helo=sonic302-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b34b073-b57f-0a2a45040019-4a068728938d-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 08:19:15 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic302.consmr.mail.bf2.yahoo.com with HTTP; Wed, 30 Dec 2026 07:19:14 +0000
Received: by hermes--production-ir2-7c4859dc89-526xz (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID b1c7f2623a87149c4c942532aa2c504d; 
 Wed, 30 Dec 2026 07:19:09 +0000 (UTC)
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
 t=1798615154; bh=+tFZAtlYv8zUWKJN41gPLpsVJntIWiu4K3DAwb5PvKY=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=rqPBN3wjj8+XNAXN623UouwduIxwdLEKgTN1jotQ3ECIAe5vJbkcXyPemOM2a5jJd7L1NsVytTG
 JToC5V7y+T+TuDpb5DxH1M9sjFIyhVRPgh72uIl2ETKAx151s+GVnl57p1BqXr09qCcT8g0muIXnZ
 6KS3WVJ7JyQDXKMIEynIv4yIYu0KA4stCI46taWK/LjizAbtz6Pox2y/BGm3ULoS97kFZeKTiquPo
 avFoLKytaWQNtIzRM5eFaas69DcQ9+NeD6r+icEkFbZafJi6wKsjNjaSoEMcwcm8X1Xx9677xAjWJ
 d6gXOSk3tO7Tx/ZRskivq5WC/cEUjgFr3TAQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798615154; bh=4n8EoXyq8RQZKOFgntHlqIe0f4Tjjo9T6D3lPkFBeZc=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=rYysMq9H7Nj0bwEjpsHNlqewtm/
 Jcqy5pDH8gX4ldAddWj42TDhPGKit0JgiY8jBqB987zBsTbuENRoUCoF4APEVLAO2i4p+deASwQ6i
 l03DyxeTdh3LiPgE6owFHtWgobbEgr7sRD8E1/KbDDnIOr+7Pkg3kUhROwwuy1ZIHnCrZVL69FW9B
 R74+yK/9TdEhQXWI1vVpB4i/JN0MO7Cq+zyNfVRW2w/gAj6uXzP3haZhzBbBtgdjrqdzqKfQcGinC
 NJVDRv+ITd1DIkrbDbfpYNDrnxZuI03e0b7SXvREDjJjDRo3KRCwH8evbNSMoWjIEZ0gXtet1JZr2
 DrVX8fA==
X-YMail-OSG: v7z9FN8VM1mjC7Nsrp2TsufGZCAP7IZ8dYOAgz5F.YBDYvtNEO4cA1YDLH5Yrb3
 PPG8zHSQFpwktmqm4A6MB3y3SvWPzNs7.gZc3b73nNMi5B.rWOcLNDtlmfvrXd78Kxg8oSS5MILx
 eS.xblgcp1u5n0nuURSJzPcbgmiDGt.W5.0Y0xOyWPoQQTw_uYfHeO1owvgo6.y6VXKSjlB.6brQ
 e6v4DZeWo1_0_kzmJpFkVkJ9FTjISuxBkE17bEfmhOJVgXx39pMqpPkAJt37CbibtweWz_BI6aYQ
 _yQWudIpLTyTiFGyBtMfesYijiDg9itO.iytNlMAc76HdDnKxHzsug8tDWhqo0Ya_ZEfCx0HlHMV
 Si9HtnqJAgvU7XfdmUy43_L.F5q.200xXHKWADf.IOM9S1MZutVOLg5dfGBFZo5I3.zfCZ562FJN
 RDNp47cYKOtWngP.X97tlZXq61mrNcGcG8pqhEA2VC2PVrwFIImjKk_txH6UidHhg1r7CQyqB3tI
 WDt92XvxglZg_bRt132mjL.rJS0IY2_s49l74LkdFBNSGTSvDFgJgZoJAK1ENmQfJuxo2rrlf6RW
 NwlL17ydXZkBFaRihNkANaKoFgq5x0YXLmQlBwKthg0V7h3cYKHgEbCM4J.ZFfQuqQD.Xd57xknZ
 kuLLqgDVYX1ys.v2FL1TCoyBU5lDjw.v2M9OxlWWAkXuUdHJgQ5DQlgT_RJd.BIYaENvOHb6v21Z
 Mw7kc.luFiAFNFY07At43TJmcE7R_VXbwf5nTF1QOSlwcRF4d5SgRuRV0_8ZI2vOwihh6VpYd6A6
 7qmXS6nwO6c0wJd.PLoX9ux.UazzLNjdFb4tybpPhbz5GPvMYW.ObVHD6oWleZ7_q64lgJezAEPB
 I47ZoN9VV2lrxqyFzncLLNReznqNuH_5TJLSbMrHrkTE5T9Lrfq30fqxG3T7cmncOcvCzDhm938_
 pTQSdxjCDAQr2UUKIh92yF5mLs20Bf927lZee9YRTRy4prVousObOw1CVlsnsKUODf_rdAPwoGG3
 ILaSssYQIapM6HetHN5U4W4Ym_3PaWNs.pa6tSWUB_o.5s5pibehYZfP8WL3RxEw99swJc0ZNuQA
 LISRLUsBf1w2pz2gWPOCroOjOtehWcwZfVHU9OFXPMVrTrOWJx8PL0qysE.kKcgEwjlHpK.A0dME
 c_HdxBYyTgCg9fwTmGi81uxWHPy.G2gTB_v2kETwsphWiv1atscxgbhhIrmIRTYNFYyZxWkpPyXY
 yNEsdIkoTteaK1LmETUUpmD8j.UvahJSIdYw4ngi5IloANeDBSEs5pTbYnzyT5NPXxz3IKE6Sruz
 xqxg8PgwHv_1lVThKB2kNtYfp8Zzt5PnieTNERtLrmp6BYzzgYgJQdKuZ6LAI1ZOPnceDsPrrb1l
 4iMXMD9Qv8whVHk8ndGSAZ3j3VnOhC6Kc7Dhld2un5MNpj.gyVRkOmIYrFrmVTZ6y5dxRvR_y.ut
 xoRtCW.YGVBJqxk_xzBHKX0cFRicNHcCFq9IDrFVJuio3Ai8VbhoKD4_fiVZOifBSwoOaAtyBOc6
 kFvTgos0zRZXx2Ahqv0vyWE_Riv6R_bnDaUyG.1Y53fnOQy7X2hhzLw3x1kgwpkxUycnvg0Xsy0O
 5UpdIXnwAazS8DZG0i86SC0n24Vb8f0T0MK5f5SA0OjuruVtvHci4tOMRSJHlRA97m_.zQbVmFno
 s5NJrnbg.b_gFycp.6EQOWRCX_Vm_p5h.hd1zdjEa2otkwLPF7utvuz7jgtyQwlML8TGFXd7smKh
 LBRNNPrzdf7vnhkxIEkcAwgmpFykDch3BSRsUDS9s37NrIkea33nLy_NFcdg1jez7ON2f0pCqsYG
 7ApoVL3v9cmADzO8otTVROIMZZRQ7DiBQUGmwFyBdCmNEsQD2GgjBZYRwpA25SCcujIpOSgwRSFI
 k7LPEIN8goc9Bn0HJ6t3puIoCjCzlYpHWjJUdg9Z2.qSCyQYC5frk9bjltnMwZYSWrWKOTxgxVBF
 1xwWSIzD7mthKZNrRkKuTgvjOa4WicIOEH8z_xhzBaT1QzT0p905c4PSDeYq1vALVK9SiPFzKkpQ
 No4r5l4liR_zAhyszxqLNx.ZVIWEpKf68sICmXinTftw1VUUCHnXa0wtzxfErUTS9jzL_ciXQNkO
 Jt7rwwxm5mU1rYFv2IWMcc49KwLul10x._DJvFx0OEQgfYmLs8dBgVVTxbBsSbTozPCQkmMokJu7
 lnkuoHSEy2sVC81b6R37NcMEdXFUFrYbThLw9xWY8Q8PEgoZNLqKEg_3meMCxes1GaQ--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: b65b866b-b353-4d7c-8106-a6c181e6b701
Message-ID: <bae4fa07-ad8c-4f25-bb1c-94aeb5a2922b@aol.com>
Date: Wed, 30 Dec 2026 08:19:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 14/14] XSM: avoid fragile assumptions in
 xsm_fixup_ops()
To: "Daniel P. Smith" <dpsmith@apertussolutions.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <0511f8a7-7790-44c3-addd-67a969f4f5c1@suse.com>
 <42d5c24d-eb8c-4834-948a-17314834634b@apertussolutions.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <42d5c24d-eb8c-4834-948a-17314834634b@apertussolutions.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ebf023/1798615156-50EDEB50-C00867D2/0/0
X-purgate-type: clean
X-purgate-size: 6573
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29.12.2026 19:53, Daniel P. Smith wrote:
> On 8/17/26 4:58 AM, Jan Beulich wrote:
>> Using the recently introduced hook machinery, the assumptions made can be
>> avoided, at the expense of a significant code size increase.
>>
>> Signed-off-by: Jan Beulich <jbeulich@suse.com>
>> ---
>> RFC: Of course the significantly increased code size isn't nice. Yet then
>>       it's all .init.text bloat only.
>>
>> RFC: The asm() is somewhat like RELOC_HIDE(), with an offset of 0. It
>>       didn't feel quite right to use that macro here, though.
>>
>> The generated code I've looked at (both for x86 and Arm64) it is clear
>> that a similar weakness in codegen exists for the recurring accesses to
>> _{s,e}text[] by is_kernel_text(): A register variable each would shrink
>> code size significantly, yet that doesn't appear to happen at -O1. Yet
>> open-coding isn't an option, imo.
> 
> To be pedantic, there is a small increase in .rodata from this commit.
> 
> With `CONFIG_XSM=y`, `.rodata` grows by 624 bytes from this commit, in this case gcc 14.2.0 and binutils 2.44 was used. The before is patch 13 and after is with this patch, patch 14.
> 
> | Build                                  | Before | After  | Increase |
> | -------------------------------------- | ------ | ------ | -------- |
> | `x86_64_defconfig`, `CONFIG_XSM` unset | 516408 | 516408 | 0        |
> | `x86_64_defconfig`, `CONFIG_XSM=y`     | 540888 | 541512 | 624      |
> 
> 
> The `BUG` frame table accounts for 608 of those 624 bytes:
> 
> |                                      | Before | After | Increase |
> | ------------------------------------ | ------ | ----- | -------- |
> | `.bug_frames.2` span in `xen-syms`   | 8720   | 9328  | 608      |
> | `.bug_frames.2` in `xen/xsm/dummy.o` | 8      | 616   | 608      |

Naturally, with there now being a BUG_ON() per hook.

>> --- a/xen/include/xsm/xsm.h
>> +++ b/xen/include/xsm/xsm.h
>> @@ -51,15 +51,6 @@ typedef enum xsm_default xsm_default_t;
>>   #define XSM_MMU_MACHPHYS_UPDATE  8
>>   #endif /* CONFIG_X86 */
>>   -/*
>> - * !!! WARNING !!!
>> - *
>> - * For simplicity, xsm_fixup_ops() expects that this structure is made
>> - * exclusively of function pointers to non-init functions.  Think carefully
>> - * before deviating from the pattern.
>> - *
>> - * !!! WARNING !!!
>> - */
> 
> IMHO I don't think this should just be dropped. I don't think the dramatic warning is necessary but a simple doc comment that a new field requires a corresponding entry in hooks.h. Future contributors shouldn't have to divine the macro system just to add a new hook.

It is being dropped here. Are you suggesting you'd like to see it
dropped independent of the rest of this change? If so, I'm afraid I
don't agree. There is a fair risk if this isn't properly followed
(in the current way things work).

>> --- a/xen/xsm/dummy.c
>> +++ b/xen/xsm/dummy.c
>> @@ -28,29 +28,35 @@ static const struct xsm_ops __initconst_
>>     void __init xsm_fixup_ops(struct xsm_ops *ops)
>>   {
>> +    const struct xsm_ops *dops = &dummy_ops;
>> +
>>       /*
>> -     * We make some simplifying assumptions about struct xsm_ops; that it is
>> -     * made exclusively of function pointers to non-init text.
>> -     *
>> -     * This allows us to walk over struct xsm_ops as if it were an array of
>> -     * unsigned longs.
>> +     * To limit the size of generated code (by avoiding the compiler using
>> +     * dummy_ops directly for every access), hide the relationship between
>> +     * dops and dummy_ops.
>>        */
>> -    unsigned long *dst = _p(ops);
>> -    const unsigned long *src = _p(&dummy_ops);
>> +    asm ( "" : "+r" (dops) );
>>   -    for ( ; dst < (unsigned long *)(ops + 1); src++, dst++ )
>> -    {
>> -        /*
>> -         * If you encounter this BUG(), then you've most likely added a new
>> -         * XSM hook but failed to provide the default implementation in
>> -         * dummy_ops.
>> -         *
>> -         * If not, then perhaps a function pointer to an init function, or
>> -         * something which isn't a function pointer at all.
>> -         */
>> -        BUG_ON(!is_kernel_text(*src));
>> +    /*
>> +     * If you encounter the BUG() below, then you've most likely added a
>> +     * new XSM hook but failed to provide the default implementation in
>> +     * dummy_ops.
>> +     *
>> +     * If not, then perhaps a function pointer to an init function, or
>> +     * (less likely) something which isn't a function pointer at all.
>> +     */
>> +#define XSM_HOOK0(rtype, name)                    \
>> +    do {                                          \
>> +        typeof(xsm_ ## name) *dummy = dops->name; \
>> +        BUG_ON(!is_kernel_text(dummy));           \
> 
> I don't recall if it was mentioned before, was there any consideration that when this is hit, it will report ./include/xsm/hooks.h and not xsm/dummy.c?

I don't think this was mentioned, first and foremost because I don't think
I had any comments on the patch at all. But yes, that's a natural
consequence from how macros work, and I can't see a neat way of having
xsm_dummy.c reported instead. In fact, that might be unhelpful, as then ...

>> +        if ( !ops->name )                         \
>> +            ops->name = dummy;                    \
>> +    } while ( false );
>> +#define XSM_HOOK1(rtype, name, ...) XSM_HOOK0(rtype, name)
>> +#define XSM_HOOK2(rtype, name, ...) XSM_HOOK0(rtype, name)
>> +#define XSM_HOOK3(rtype, name, ...) XSM_HOOK0(rtype, name)
>> +#define XSM_HOOK4(rtype, name, ...) XSM_HOOK0(rtype, name)
>> +#define XSM_HOOK5(rtype, name, ...) XSM_HOOK0(rtype, name)
>>   -        if ( !*dst )
>> -            *dst = *src;
>> -    }
>> +#include <xsm/hooks.h>
... it would be uniformly this line appearing in the log, leaving unclear
which of the hooks triggered the issue. I think context is going to be
sufficiently clear (in the presented form) from the address being reported
as inside xsm_fixup_ops().

Jan

