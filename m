Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51261606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=dU1IZMDr
Received: from list by lists.xenproject.org with outflank-mailman.1551552.1723279 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi4Nl-0005Sa-US; Mon, 28 Dec 2026 06:38:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551552.1723279; Mon, 28 Dec 2026 06:38:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi4Nl-0005ST-RA; Mon, 28 Dec 2026 06:38:57 +0000
Received: by outflank-mailman (input) for mailman id 1551552;
 Mon, 28 Dec 2026 06:38:56 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xi4Nk-0005SN-Eb
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 06:38:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi4Nj-001JRO-3i
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 07:38:55 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3203ab-02d0-0a2a0a5309dd-0a2a45029d0c-48
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 07:38:54 +0100
Received: from [74.6.128.84] (helo=sonic312-22.consmr.mail.bf2.yahoo.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3203fd-4900-0a2a45020019-4a0680549d3b-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 07:38:54 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic312.consmr.mail.bf2.yahoo.com with HTTP; Mon, 28 Dec 2026 06:38:53 +0000
Received: by hermes--production-ir2-7c4859dc89-2h64k (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 67e4a6d43e1b7063385333d6d7b4e594; 
 Mon, 28 Dec 2026 06:38:49 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:From:Subject:To:Cc:References:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1798439933; bh=q5+18Vby5kcm/GJ48ceWDTs28o1Q1+QbWJTuqy2foFY=;
 h=Date:From:Subject:To:Cc:References:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=dU1IZMDr7Jg/7WVf47LIiAzXMbxEMgoeMtqz00jSKzVBmCZvmXh6kO1E6aR52wcEhA6Q/JWeoUg
 0UQD3OMnHoMARrt96KM+zcm9DKkIXUmVFNgNn6MrZLNV3xGX0AsbSkwFbnf3rw01uAZRQPGUOoz5O
 maFdSTARaIgNmLpUdDS1QOLePu0Kx2suKZ86Y7zTfzXvK1c3ZOibDdXdiAYJyDBOSJxJQ4/LXfsxh
 PFpNp64FLDqNDFmrXJldsbRdteDF8epL0J62GGvcSA9jQpXr88Z4dwO3zhRdy9SZSYnJzYuVRZiR8
 8LDR7NGETC7tJMEgbq6q20rLebg5mIV84xXw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798439933; bh=Apr0itv11EWI3vzc1pVYYGt8XPmG/LiH1ySd/dK34oW=;
 h=X-Sonic-MF:Date:From:Subject:To:From:Subject; b=AfaORQk3lmdhbU1630kUt5Qkspn
 9CUTi1V03IJArzWgLjsKqCqlSjCObFsJ67Eia8d8opXB1el7DNLMzxVgPO/6zk2pEyVseVbdU9DSp
 RFFq2rZ79q627BdZONwB3N8tKz5fDgdCJJPrWSeAamHx+pKngz6SO74hRZEz6FTIdhvsDAMMBdlYK
 1vnfCnQfqwPzoGBcViwcN7ao0KtMg2/55dBppG2bEMJhjF6NOoqhzdJMsdqhiVtxSvgfxlnf9yScL
 /YXrKARcoOqCYAKuUD+0IHLfp3ioH17Ji4YPP/95s4+xucYb7Gz9z6YfVcxKl6m1Wuxb/2dz1E7Uk
 iprKU/Q==
X-YMail-OSG: GfLo79sVM1n3walVFw0ce1_smH6V3eizyRb32ysrOQmfi2dtxv6XLdiioahaxBI
 MHQI1hvTUJzfrk0bGfQtZKD.WxKdeVUt49hEYrwG5.gutZHP8q36Akz8EEnjixzRG2_PrIehpklC
 LraVEWemxQ0jBAMxbwC2_qKt.4LzQGNHWNr277AVtsGDEqtRQzoqwAzoZbmHGaoW2YB.tGWun5mT
 t4KEX7Q4yL.VZWqTpaAKSPfRu_wT_9RTIcTnvxixMReIdNuWA_ZOByV7Zoy3zr.Pt5YwKcr7rBdt
 .t_o2dMMsEhX45HI5pFFjJGR2KoLQjpWyyPjL6FCmXajSfMTXqkIRcf18Qq.q886vhYR8KDKOItV
 7mrketNes_voRdWxZt0Uk9yh_deA9giSJqo3RmR00PCx4.j1RHqiBlWRBK3ktWHhmCfWWdbncaXN
 NYvy6m5wKH.jfRLRXRVw2lJz1RI41NnsPdtehwnF0NkeUAo92O4j2QgXAvOOYclzHu3cACkKeCGZ
 wj5ilVr_jCFkGm9z5855GzagerxnNsQeDrEr6_9wvLJNee2vh9WQegaoQZ9OqKbte.9OTbWKvFCM
 yJw7aErkak88Orj7bTM7JMkgWaqO5JS3b6n22xzpcvMl_N9qFTBaJT_.zpD7U8T_tZpzMv2x.luI
 s6HYhKtNirdzOp9NDmeFxnmveZFq4mbR6yF0QwyeszHuyahXN4FcmwNhXujik.EcozPJEHDx09xs
 oWb.LE2WbJaJFNC0O3IBSJU2Zg9yFZ32u57k5bqjwomvUEZrsfpYbAiapM5aLYELvFUJFAM4FGQE
 4PPEtUkRgkaootxvD6FXEOyC8_Mio6Fz5AEnL3.ZyqyS_Oq99V.74b.lIRh_DeNTCp6AWys_czRk
 VspW4kZMlrwsuLWEZz2h5LmbG_xSdyTYuTri9zVscunKXKNS39Y8g.i7iKqQa8Av7nWa_K8mDiZU
 GTPoyVcHGdP9EWvK83Xxxn0iDFaD_TuJLy6NHHig8NwFbwRIx_MQNUvnG9RbpLVTGViJa8d0hkjQ
 _ljqz_wwVGQY7qWCkjs0Z4LwlTCBFi5PYr2x8uBrZFLrmoIbVTBGcO_mr__JxKaYyjdae1RWS8gv
 0Hq_z_kCRWrnwjSRGUKHVO7rGOzb01kgGl.rUos714jaL6K6Nj.UfDhUverBKEjRQsMhBvBVqDp_
 K.IU6bW7_EYLGU4eOAzApwDfmcFqu.msUEqpxr9DbMZhsf3pWj4hKTWi5tqaXdQUmT8Z0PqiTrbp
 PMNVcxp8XopIH2Z96nqkANM7zS1SrKbe9SJmVEnNA_I0hf86sVEGla9ghg0rPoTnQVHbAmt6n1AS
 8SKcTHUh1yy2T0sF8vbX2ev2FFJOqi8EBe.evN0Relf3X.La3olmysWA6jJVE5r7FXyc1i.8wqyJ
 mON..NAk9usTDbxBF2TsHZmU9O6AKMP7YSv6fm.Uh8wm1SHt6Y.QIQDw.YlH5eBsc_h_2492Fwlz
 UDagTIxa4LYlf4qcSiA0Me9uxjLOKi40t03M85fS9jj3.4vVqKJBjqUQP02DlElU1tKb.a_IBT34
 FdO7UbGcbGSKYbqxR8WSsb6ZMGuEbprE494gTOe2Qu4xn96TansCtXoOBoQ4yMcVP9WvsFLpYbxk
 Ypd8AjVGd7etu2AvhibAkcwa1ozS_aXDkdj5rUqRw6.HP4parcdEmAJgkeorJPgD3HE9Z9ylLuGH
 dGXoEWj_.ezwJRr1GqG6f86490_9cthLIUYTRunGjHLNe9FxyZdzpV5n0IF6Jm4jGvR3Q4ZFuD89
 jAu9UfnEpL3mJEJpX2xYFVFodqk7xNiQHSe8mm2rAjCXcvGhtPn7GahEJXu1jWNFgOtcCZ6l4MfT
 w38ogHk.BSDLkqi8rRZwYtXWxyd8DFoizmf6i09vSvQVdAU_ANCyjNA1HyH1myjygjfhMgkfs9C.
 W_qe2cu6TE1zi3JbRAGGjBUsqvJQa9XNeYXofbNY3OiK3di6MZJug6AJN70kdgk0mENjlzmm1ToW
 h2e8yJKTYK6Ro0kxTUDF5Gi_XGgmmtw9FIQK7dCUTIuJXReAmnUjSmdMIIlXhPjOvxFRZIu57jkR
 9GsFSNZAUrwfY1CpcRdhQ4kqr0z4tYCzcWT73wMJFzZBtEQKwXK_elsqhIUb4h53D6rKd.76.X4S
 .ZhDxWTno14NP1nwXveCDUTu0tRMUS.r5moHOrVENY2PY5fK.OvAgEhQpoJRhwj7ChM9fHpEhN8J
 GKMuC61H8s27gg0ikl6g5iXog2jED2u4lhe9woS3qeUoJDXb2_A4-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 516b7442-dcb0-47fa-9d98-3dbe242d5fdb
Message-ID: <3d1a715e-ea60-4891-b10c-0b0897f1c120@aol.com>
Date: Mon, 28 Dec 2026 07:38:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jan Beulich <jbeulich@aol.com>
Subject: Re: [PATCH] x86emul: PAUSE vs REX.B
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <0e7066d1-ad82-4abd-a2ae-e5c69fa7c3e8.ref@aol.com>
 <0e7066d1-ad82-4abd-a2ae-e5c69fa7c3e8@aol.com>
 <47a97341-fb1a-445a-892c-4af3c2164345@citrix.com>
Content-Language: en-US
In-Reply-To: <47a97341-fb1a-445a-892c-4af3c2164345@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-720697/1798439934-F0F816C6-D440743B/0/0
X-purgate-type: clean
X-purgate-size: 3770
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23.12.2026 22:46, Andrew Cooper wrote:
> On 23/12/2026 2:39 pm, Jan Beulich wrote:
>> On Intel the F3 prefix uniformly alters the meaning of opcode 90, like it
>> does for other major opcodes where F3/F2 alter meaning. AMD hardware,
>> otoh, considers this a normal XCHG when REX.B is set.
>>
>> While there also style-adjust the other involved fall-through.
>>
>> Reported-by: Teddy Astie <teddy.astie@vates.tech>
>> Signed-off-by: Jan Beulich <jan@xenproject.org>
>> ---
>> As (for the time being) I don't have access to AMD hardware anymore, I
>> can't check whether an operand size override also squashes the PAUSE-ness
>> of the (major) opcode.
> 
> I had my AI generate a test case (attached) exploring this.
> 
> Full summary:
> 
> Both CPUs decode opcode 90 the same way except in one case: when F3 and REX.B are both present, Intel executes PAUSE and AMD executes XCHG. I tested an Intel i7-13800H (under WSL2) and an AMD EPYC 8024P (Zen4c, Xen PV dom0).
>   Same on both CPUs
>   - 90 is always a real NOP. It never acts as XCHG %eax,%eax, which would zero-extend %rax, whatever the prefixes (66, F2, F3, 40, REX.W, REX.R or REX.X).
>   - Only REX.B makes it a real exchange: 41 90 is XCHG %r8d,%eax and 49 90 is XCHG %r8,%rax.
>   - Without REX.B, the instruction is PAUSE whenever F3 is the last of F2/F3. F2 F3 90 is PAUSE and F3 F2 90 is a NOP. 66, REX.W, REX.R and REX.X make no difference.
>   - 66 makes a REX.B exchange 16-bit (66 41 90 is XCHG %r8w,%ax), and REX.W overrides it.
>   - F2 is ignored.
>   - REX before a legacy prefix is ignored, as the architecture requires, so 41 F3 90 is PAUSE on both.
>   - No encoding faulted.
> 
>   Difference: F3 together with REX.B
>   ┌─────────────┬────────────────────┬──────────────────────────┐
>   │  Encoding   │       Intel        │           AMD            │
>   ├─────────────┼────────────────────┼──────────────────────────┤
>   │ F3 41 90    │ PAUSE, no exchange │ XCHG %r8d,%eax, no pause │
>   ├─────────────┼────────────────────┼──────────────────────────┤
>   │ F3 49 90    │ PAUSE, no exchange │ XCHG %r8,%rax, no pause  │
>   ├─────────────┼────────────────────┼──────────────────────────┤
>   │ 66 F3 41 90 │ PAUSE, no exchange │ XCHG %r8w,%ax, no pause  │
>   ├─────────────┼────────────────────┼──────────────────────────┤
>   │ F2 F3 41 90 │ PAUSE, no exchange │ XCHG %r8d,%eax, no pause │
>   └─────────────┴────────────────────┴──────────────────────────┘
> 
>   Intel checks for F3 first and ignores REX.B. AMD treats REX.B as selecting r8 and then ignores F3, like any other unused prefix.

Thanks much. For modern hardware the change proposed is therefore correct.
Whether old hardware behaves differently (imo more likely for Intel than
for AMD) continues to be unclear.

(The "no pause" in the right table column, aiui, is derived from the
average execution time measured?)

Jan

