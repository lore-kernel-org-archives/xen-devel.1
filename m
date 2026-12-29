Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C0B606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o65M3C11
Received: from list by lists.xenproject.org with outflank-mailman.1552122.1723818 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiWKS-0004Zc-09; Tue, 29 Dec 2026 12:29:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552122.1723818; Tue, 29 Dec 2026 12:29:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiWKR-0004ZV-Sx; Tue, 29 Dec 2026 12:29:23 +0000
Received: by outflank-mailman (input) for mailman id 1552122;
 Tue, 29 Dec 2026 12:29:23 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiWKR-0004ZP-3L
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 12:29:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiWKQ-0072yG-98
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 13:29:22 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b33a7a0-8faa-0a2a0a5109dd-0a2a4509deae-4
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 13:29:22 +0100
Received: from [209.85.218.52] (helo=mail-ej1-f52.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b33a7a2-be1a-0a2a45090019-d155da34bcd3-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 13:29:22 +0100
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c566cf8359cso946029266b.0
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 04:29:22 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a43f6e3sm876190166b.8.2026.12.29.04.29.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 04:29:20 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798547362; x=1799152162; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u24uYxNZAbwjfJ/bg5zsOo4WYyjXlTqcqPKDLLROn5o=;
        b=o65M3C11P7K05oYHXm30aTRijJ8X9gc+QYngrd/IdP+OrXDSt+sxgN3ATERH4aGj8z
         LI+SWYlRUjvcFXWbX461Bwtof/aQyM6yLNaG1Bu7fSryPNyTdw93J3VM4+LKUXoGYOq8
         9TgM0ioGpRVjaa8LOMi+vMKaTrf9P4Gxdgnvn7LAvwqgkiCTHGV8NkT2zykeVXnSrVi9
         qJwfuPXswIu0mu+Wv8V+AI1HwEkg0+3vDkB2g2m14RM9+EozK4Efn2Y/6AStVdlmoUla
         ubZuG1CtNigztSxe/q1ltgHPZygz8rWu0AnCwA35F8q/zzJuf4B/57ZLNWCMdvCwlT3W
         yc4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547362; x=1799152162;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u24uYxNZAbwjfJ/bg5zsOo4WYyjXlTqcqPKDLLROn5o=;
        b=ReNtAibOo7gEk5zbJC4DdikrdK2q0yLY/sFI3ixpvBvIvLTapojElfeYAzaved4TKy
         7sVS8+bkkxI3FWMWpza1GQBJ0s7BBvmZUkocPg1SlzAhgPXP6546yikfVH/Cg918j5AO
         o+LdHJbQ1beva5JUNIBAX5nilZy6IL9hlbvO0CsaK51UDUuomZBaol/CKTT98QBEJKoH
         bMpZdnmVaMZCv5njdTlE+YPalRqIjFmH/k/93PQH3uFNlHOOPkaJxC+SPNii6n208n95
         +VdAP/S4YFYrQUvsvCxT5ShRHkYRUxtAmvQMGtchUY6PpwyqbwdLUcnPE633tWAWxIlk
         xERA==
X-Forwarded-Encrypted: i=1; AL+hErHRJ0ICYORp1BrybWDOzhKS7W7ro0U8hM9sKYhYuqgpo7hAnl9SWgE4prt1RG9qQrPJSB6X9WcuZRg=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGylHR4QH1qGlxPHUL0BPBJipzW2VnF0z26oFs/dhnoohyBTug2
	1DBjVzq+eKxPDQngkoRbwY/lRljnqWCYhl31o2lsN6KJjgT1WDNlMAcU
X-Gm-Gg: AZFdTZdWNQzQlDEESqp7ALs5JYJ4Yuw3fu6KKGgZmw83c7gdvOH71v3XeltnIubgE3M
	QHQoXw9qyYwTCva4zHHK+d7OdL5pw6QNC8hFqrUc7AszoAOr8ImxOH9jAMacs7d/ExjL0SWipOH
	J6lyTlz/QOcB6TMRcVKaICv8filBhDprtRr9URXAowy238nnjujxs6EWAgnqvKUIxgjOdNbGuq6
	weNE6sEjeBlRerdXX/mTdNZahVBXXJOpByemJr56utG3czW8wsbPuuI0DNtyvyn4Y6xvMa1wEnD
	GvmgEMt9etu0wgcCMEhP+SOeKvuhu+WYGQnZEJFx4482DzSFqgcRg+S48ZWjHp4EFR6/Rmi7mOC
	QyqU0qsKr5XG8OhBtl+X3hLdfiAXT9DsmG1IzfV1G4qmAxA+o90qcb/Ks9rcsupxv/5deAgr0KT
	CYirOjnrTBfTUabqVmkOoxGrkLHTr515b5LAOZGaS9vRC3JtcV0OarxBSIYRqF/WaoolDjdHz8q
	xjzhFjuVkLng24vhNFjrNjaO2lsSkdokchHts8sndKaztuiwDU5qtobwlW3Hx+TqAT2891xiNnK
	RMTpeftFg46Xo7uOjqgbr/x5tLG2BsHtIGrb5KhWa75JS6NJQAQMJHDL54TlDbj/pmh98G5a5gI
	okINHPww48O8M0e3PtFvC3ck=
X-Received: by 2002:a17:907:d310:b0:c55:8c17:379c with SMTP id a640c23a62f3a-c59ea5d56f7mr1285545866b.2.1798547361381;
        Tue, 29 Dec 2026 04:29:21 -0800 (PST)
Message-ID: <778b1843-5d10-4319-baa6-833ce0767cd7@gmail.com>
Date: Tue, 29 Dec 2026 13:29:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] xen/riscv: implement d-cache maintenance with Zicbom
To: Jan Beulich <jbeulich@aol.com>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Doug Goldstein <cardoe@cardoe.com>, Carlo Caione <ccaione@baylibre.com>,
 xen-devel@lists.xenproject.org
References: <20261229-riscv-dcache-zicbom-v1-0-cefa0632d2bf@baylibre.com>
 <20261229-riscv-dcache-zicbom-v1-1-cefa0632d2bf@baylibre.com>
 <aad6838f-5a1e-43c9-b653-dd05e8e55465@gmail.com>
 <d4e4bc5c-a89f-4851-beaa-b7cc2d1fe8f1@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <d4e4bc5c-a89f-4851-beaa-b7cc2d1fe8f1@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1798547362-3B4D3034-D522A7A8/0/0
X-purgate-type: clean
X-purgate-size: 2380
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/26 12:28 PM, Jan Beulich wrote:
> On 29.12.2026 11:05, Oleksii Kurochko wrote:
>> On 12/29/26 9:38 AM, Carlo Caione wrote:
>>> --- a/xen/arch/riscv/cpufeature.c
>>> +++ b/xen/arch/riscv/cpufeature.c
>>
>> [...]
>>
>>> +
>>> +/* cbo.clean and cbo.flush trap if M-mode has left menvcfg.CBCFE clear. */
>>> +static bool __init probe_cbo(void)
>>> +{
>>> +    asm_inline goto (
>>> +        ASM_ZICBOM("1: cbo.clean (%[va])")
>>> +        ASM_EXTABLE(1b, %l[fault])
>>> +        :
>>> +        : [va] "r" (&cbom_block_size)
>>> +        : "memory"
>>> +        : fault );
>>> +
>>> +    return true;
>>> +
>>> + fault:
>>> +    return false;
>>> +}
>>> +
>>
>> Don't we also want to check if compiler support ZICBOM instructions?
> 
> For the purpose here you mean to probe the assembler, while ...

Yes, I meant the assembler. But no check is really needed: README asks 
for binutils 2.39 or later for RISC-V, and 2.39 already supports Zicbom.

> 
>>> --- a/xen/arch/riscv/include/asm/insn-defs.h
>>> +++ b/xen/arch/riscv/include/asm/insn-defs.h
>>> @@ -7,4 +7,17 @@
>>>        asm volatile ( "hfence.vvma %z0, %z1" \
>>>                      :: "rJ" (vaddr), "rJ" (asid) : "memory" )
>>>    +/* Zicbom is probed at boot, so it can't be part of -march. */

+#define ASM_ZICBOM(insn)      \
+    ".option push\n"          \
+    ".option arch, +zicbom\n" \
+    insn "\n"                 \
+    ".option pop\n"
+

>>
>> I think it still could be part of march if compiler support it.
> 
> ... here you may or may not mean the compiler (depending on which one
> -march is meant to be passed to). I don't quite see though what the
> compiler would do with -march in this case, unless you mean to use
> built-in functions it may provide.
> 

I was thinking of check-extension in arch.mk, i.e. of adding Zicbom to
-march if the toolchain supports it, as it is done for Zihintpause. Then
the assembler would accept cbo.* as is, and ASM_ZICBOM() wouldn't be
needed.

Built-in functions could indeed be used then as well, for example
__builtin_riscv_zicbom_cbo_clean(). But gcc has them only since version
13, while README allows 12.2, and clang doesn't have them. So probably 
not using __builtin_* here would be better.

~ Oleksii

