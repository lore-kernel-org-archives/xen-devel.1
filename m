Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15315606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=TRk2WNY7
Received: from list by lists.xenproject.org with outflank-mailman.1552070.1723783 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiVO0-0003Bz-NU; Tue, 29 Dec 2026 11:29:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552070.1723783; Tue, 29 Dec 2026 11:29:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiVO0-0003Bs-Jo; Tue, 29 Dec 2026 11:29:00 +0000
Received: by outflank-mailman (input) for mailman id 1552070;
 Tue, 29 Dec 2026 11:29:00 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xiVNz-0003Bl-Ts
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 11:28:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiVNy-000Qmv-Vw
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 12:28:58 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b339950-e002-0a2a0a5209dd-0a2a45028416-36
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 12:28:58 +0100
Received: from [74.6.131.41] (helo=sonic303-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b339979-4900-0a2a45020019-4a0683298507-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 12:28:58 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic303.consmr.mail.bf2.yahoo.com with HTTP; Tue, 29 Dec 2026 11:28:57 +0000
Received: by hermes--production-ir2-7c4859dc89-jpc6b (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 2958fa68efa2f196c89fbc7d5083f108; 
 Tue, 29 Dec 2026 11:28:51 +0000 (UTC)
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
 t=1798543737; bh=lFOIgtQ5fEYrqjeNSKSL6DEVkiyLTOEUK2OoAz1lGBs=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=TRk2WNY7rhvoZwmIZdy8GTnl3djFf714I9esI0OnRGLPH0t+ylN9LcGJoWS+PyFeKtpLXj8353a
 2/7JGcIz2/4BoevnRi+uhKy7LebLBiqHdUaAKUvAnI1Rg/ZPR9kjAgAAY+QQ4eiFBiPPPx043KCx5
 mJRsO84k31OF8quGZbQ+busTzDuK7hQ+nSE4MOp29+wDFG7hgP0GbNfVWWEaRs+K+ql/NIuw8JQhC
 Yw2GbVbi9wb1GIt1L6XUFvaPQNPE8ZglJC4oTs8ssxESZ0B03Qzt8YiWSqEY71d17mhkkqdRkvVGf
 pJO2y3EqRAuOlrd1FFMYY38+i6lCNP4HSpIQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798543737; bh=ioLUi2kIAh3c5y6EtcuzsH2GPNgWWvLejzWz54B/jDP=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=DCOqe3PWemlNGz51vPsl5xdgDD5
 7QZRog77qSnmZszKWNiZrR/Qth6h5U33CZgi+Z4rNychhpPW2+GKTt0mAmwj5Ban2q26uMy4gCuJ/
 ak9JVbLlJzXz7sIV2pIIWZHVmRV0IcuWatWWBCjUF6Jq4q44qDrphY2It0vTWxKDzoPuSRYyMtvB0
 4gTScXv+KKRsu6PlkhEF6CWNjHA+05SRwkcpqabYb4pmLqTq5Jk7uZkRZnRJvI52b57GTmjDrqJVC
 hVKjI1WorE75c5HTZSHnNPb5yvlly6jsdCChe0qbm0PqYXW6KOjvg4JHZae94NS3bWMFTdUSx5onP
 DQRjytQ==
X-YMail-OSG: LObLv5IVM1koGogEfnb72k4kBfZT.KwFBzamUDzo0Ekp8s.KaWJjGM02i2PXg_B
 BEgx_u2j0Lha.oGe7d.dt8kZsmlTlE7VNKQXsxH8VS.NCC_Cm7nJyeSDvB_srKdR0XkD7gu95LiL
 kTqCMBZdFp3JcMeiBhc2uGcp0bygPXZ0ZMd0Ek9fUEn0yoBB3s4pFS6MImbKUHwAjJh3s_o37kxf
 dRr6863IzHjSIpLN50UsbKhJa9xYlQc10hXF607YgewR_YfvSG3WHOnVD2pR_ZX0N1aARclc6zBF
 hCDdF2vQjV_M7gcFogfj3xFhp_C8qGQXrY8zc7.HFC3BgeFp44s6_Z5qJoljc3b.iZQiCpNjxicH
 C_FxiMUWVeWLlewHms5KeqUvxA0idXQnWBKR2glHLzZGpbZB_xgkQmzh4Kiwqbbfm0Bm5zjC3pMW
 G2dikU0Ect_J0w26VSDCETSYsoAHa67r.hcIX3wkGZdlgRXcHfE4U.FwtHgauBnbbvHsuwg7GgF6
 asNJzpjkYuF6E3FEWDuHKltN8B5TeKo5wDq63QDfEVOLoQxB3rTnW4Z070OQfSJjfYoW5i6EBl1U
 AHUbtsVvjwuu77QvFinAgcAfyr6Ryh9US0NlkIjwEb_6UBg6K32Swr5ToCEO6CUcHkOLQ6LOIKxl
 6tAt.T8J7.vcEclkKLwtjStvQAIhuld071rAVnVZiB.GaW4D3tOYRu.a9PexHRAy_87zZ4lvdMb4
 6WqgfQU4kUty4Yoj4.kx1Di3r6xcWa6GHp59KXNjj86n3vAZA3U1ZTf5_IadI3i8F_7tGg1_8f7.
 tZfPCWIpU_2uu8H2iRkOFPbfAjVFN0QhL3LwDK_p.3i0C3grKS1aJXI3UGVhrMWcKZ91UrYmexUQ
 pfxZKLP_EpebVxzb46e_cN15YX4CHqvZVc2UZekhmhZ59j6cgdlvh2cv40vs4KusS0owM9Qe61pY
 iK9bvcwC8AHzMhF3nzXncRkrbNwXufiKbAsKBivB8jvl1mH9YuKVBi63glQRKuYkOFZ_UTdcV0VI
 CCsGIDIVTeKxCyXUjFbFT_627p7OnhaBqZ27ODEYb2Pfdd_0VHs4KFWyLl1bPU3p7Gix6mRRsuOa
 e7gAybBlgrN78dahOYNPZsrsZ2NZFHtUvPey6Mls6VuNbwUZBkDRjnszhmBNfaewhlDuXZLP7wbH
 hBxZYKkhNY73aPKaikGnQNzTsoUqZkpA6ruy96eaDkrPCHJjtRr434aGwv1QApSSX_axLmUsng1d
 ESdIJbtTy9K5oCbHHyt7.elbSycIBc3bFz5uP6pr8pR92nhN8u_7rhUpmfnjSJZdcAIxZs8rydoO
 8yzTeRRdnj7YX.b6aX4WLPL46N32h2_6Y8Bzy8IDq8gn2Es2n678vSU0snEqHvclUe8._NuOAPqN
 GI1Yos0nIsUAZWgqT07cFziMk0BmxhgaDULZTjeBVlJj5OYj0ai96wLfZOfHWzWooaZmKcBwTY_I
 DeQ3T3h86f.06qxUupsh6OGtYgmOhsD.T0FqCaPs.r.lwMWlerEzo_awoCpKHTdezRzHVYW1t.uP
 9Ee6ybfzYzo1vzngCliBUJz_7xGtqjCRh1ArsKW5bnzRNP0aYDbawRRG3fOrr1wnvnBUE3nDn.N2
 RCbcIVWYxo.pdxjX0cm2YAh4y2D.U8AwcV_pORiTWCuZuD.xfw90hemWKYw476Wn68M0I6iQ15aV
 APpewajXvFtJar4f64o7eanobfk7OpLkEqz6qkz63QEkWKn0nHaqvcSpZwB0LNuizNmOsrGKRbWG
 3y_mOKl8CPd8T1pYGejUiKBwpgs2ecfC1cB1MeFSaElz1IhxmFRb9Q4k4PCsrLmX0CH9bsZJUybM
 JJnF08cMWr2MlbV9XsE8UzLCsABZUMqRarQyKFp0De7fw5zE7x5FBUn2rCAFKKnSlDL9Lj.8lKbU
 Tdx3vQucPE03ejwHcqYPsnbbAXReW0k0hAtRQbrt72rXZVy.vkSfYzahTD2NHccdxvFujQhM69Tj
 0PB4.4YD0b6wSdLrKTW599yI5CFMBROMbG5dZZAc4NL7qeWCOaAhibhtt7AKTZXFPdLzfntB6qzH
 CWBPphwoW3Y_elfLhgYqLxY_hl1ZSB8S9vpGvAmKrtZC.PAOQHEEYKzMRkBkhIM_U8.0O5EQse_m
 kEV0fKFYNEk6kvU4j_5Ztju4DY30Oujao5XqAtQ9c84FxwDk7ogcTT3CLqjZO7Ck6b3aZ0ObyHYG
 rTzGPt8Ldmwwz1JDkc6kTdPFCt_d1o9zWt1gQlFhDxTNs1IOYc.58wq8AKhro
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 5b59f6ad-ceb1-4d01-8aee-703d7740abe3
Message-ID: <d4e4bc5c-a89f-4851-beaa-b7cc2d1fe8f1@aol.com>
Date: Tue, 29 Dec 2026 12:28:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] xen/riscv: implement d-cache maintenance with Zicbom
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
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
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <aad6838f-5a1e-43c9-b653-dd05e8e55465@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-720697/1798543738-329966C6-D2E37810/0/0
X-purgate-type: clean
X-purgate-size: 1470
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29.12.2026 11:05, Oleksii Kurochko wrote:
> On 12/29/26 9:38 AM, Carlo Caione wrote:
>> --- a/xen/arch/riscv/cpufeature.c
>> +++ b/xen/arch/riscv/cpufeature.c
> 
> [...]
> 
>> +
>> +/* cbo.clean and cbo.flush trap if M-mode has left menvcfg.CBCFE clear. */
>> +static bool __init probe_cbo(void)
>> +{
>> +    asm_inline goto (
>> +        ASM_ZICBOM("1: cbo.clean (%[va])")
>> +        ASM_EXTABLE(1b, %l[fault])
>> +        :
>> +        : [va] "r" (&cbom_block_size)
>> +        : "memory"
>> +        : fault );
>> +
>> +    return true;
>> +
>> + fault:
>> +    return false;
>> +}
>> +
> 
> Don't we also want to check if compiler support ZICBOM instructions?

For the purpose here you mean to probe the assembler, while ...

>> --- a/xen/arch/riscv/include/asm/insn-defs.h
>> +++ b/xen/arch/riscv/include/asm/insn-defs.h
>> @@ -7,4 +7,17 @@
>>       asm volatile ( "hfence.vvma %z0, %z1" \
>>                     :: "rJ" (vaddr), "rJ" (asid) : "memory" )
>>   +/* Zicbom is probed at boot, so it can't be part of -march. */
> 
> I think it still could be part of march if compiler support it.

... here you may or may not mean the compiler (depending on which one
-march is meant to be passed to). I don't quite see though what the
compiler would do with -march in this case, unless you mean to use
built-in functions it may provide.

Jan

