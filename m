Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A01E606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=S4/t9jRN
Received: from list by lists.xenproject.org with outflank-mailman.1544841.1719962 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfvBL-00006f-CC; Tue, 22 Dec 2026 08:25:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544841.1719962; Tue, 22 Dec 2026 08:25:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfvBL-00006X-98; Tue, 22 Dec 2026 08:25:15 +0000
Received: by outflank-mailman (input) for mailman id 1544841;
 Tue, 22 Dec 2026 08:25:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfvBJ-00006R-RN
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 08:25:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfvBJ-00FSTy-8F
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 09:25:13 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a33e0-e002-0a2a0a5209dd-0a2a4501943a-30
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:25:12 +0100
Received: from [74.6.134.40] (helo=sonic307-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a33e7-5bcc-0a2a45010019-4a06862889b9-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:25:12 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic307.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 08:25:11 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 2e366b8c090de1d656444adbca9de116; 
 Tue, 22 Dec 2026 08:25:05 +0000 (UTC)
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
 t=1797927911; bh=/nUx7pUBsZP8CpCMnKEpyNe0qg04TcEQYccRAI5oyeM=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=S4/t9jRNrW2gwJbxpjaUtq8pFukvF3phpr7PIyOIm48vA9EhQavZDqSVjdEMYJmZXLM3Qsw/ezj
 ewNyW3dcERI367iLNWAOaJlUYNBpJfe1OhSUh+9rxqU2rLBF3Gr1eaF9fLl2YDJt7dHwyk4q+00ZD
 hRi9BcbXKv3El9iqk0DURJ+RIt0LAE1iMY35Ddz9dptOmfP+nrsC4XdKVYpuXqGqGQleygMPDatNN
 hArJxYF2pui9lnt7ySFGXAPm/ltwO1rPZYU1pT3VMfSj0kZ6n/CYyEqd38c/B3H0A+fpeL1RZcUqc
 apE3hDXVQWiqwLxGnKxj82HRskmoJGZw5a+Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797927911; bh=JJa0dccBmKNPFWUStZwy9e1yUKyUjQK3T7AuLuX2JFi=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Aa/tYCmWUeKNAEnF6atu668qwq/
 Kzp0N6yQSdbGw9YjV1z4lKK7jUpewwoxQfarP7vCyfSFZoJEWMvdIjDt5XXiVNSieOKPFu2g20ckh
 pmY95dKnp0Y0ENSjI/0zG6Y7FMKtSBXUuvrXLXaDNO6oS4u4lrGHGLpmsbC8T903nmJDw86aseeRY
 aW5nG4rLhgCyjG8shMFl17X5gfZ1dwZLdEoGBeUz9SBcDUCLfFRBZVRtFJfLbiClDjY9akwj6Rdts
 X1D11Ht+g+IXyO0s6PJBs9nVYel33ueIpz3HCPuokhhrJBGUr7d53+ozErZH+imDdmvAxJNGw0nSU
 ek9aJyQ==
X-YMail-OSG: ckDXO4sVM1lkSANDaQjOdwEPn801SR1ZEnNxtzpCg.iNCRg5CkohH8dcJF3GTe2
 AopKl.xJCOKk30h00PGMjmsCgnxrg7xvrA5dNGRpRt5I2RL66i08kxeX51SeewoZd6BgIouUqJC.
 AxMAuHQXSZ8S.uK_0QzZbWHlx.j4zdOn2xbNIT0Tf0xNcWjaBG_jrB22BjP98dMBI6TI1i9Pj6ED
 .KmBkLawiJxDLJvRSgPyuJhDeSUS9nVe4DsePVv9SNzoYO68clD16NmkPe4QrgO7IcIFywTbeNeR
 WG3HfAUhzpKpU9PBidGLSFJ6jNm9XWo7G8pcBofVR6Rf80owkR9dSyX8dFzePahLW9hjT3nTp92q
 0tFCP8dV9qo.kOFZtHfxPWWsRJXuK0rxRcDnvCAIVMaAJ9KK2wF7sG5fklI4GdzN3RE7.0n.QhSc
 taF37jiRysrxhBP2eSH3xI81IBF.fM3na3W52I8bqeCChnMClPlQQAyxvxM0K56yyyWnceRWdbU3
 aeVBe.L_yu6hgyYkf3hFKyMJkr6TJ637s3zWxCJvki8j_wPZIClSbviqT_t4AQtISKcBHj_SBXQD
 uqAYZ4M58o5wL8ACRwk_aORBlyu9KPG.fsJNp9FiaZ9AF_Yizmuk2OWFI_XHkON6ygOknDcVh4SQ
 IRRFSV0VDzSKY72EIJ0tefqJ8CwCP8g.wCA5mQeUy_94azll1_FL9Ei9izwGGyyIr87Gx00xK2p3
 ompschKTvhD3ZN1WhXWDmnm9ZOdcYXrt1sH91EbR0eO4TwlSNxg0xUEAOx242WXwe9fkgSQw0fPx
 vQUevpOxk4NRQ6NfCJlRu5RYgzAp8g_tKkfko5.iD_HsZkOhAuxEcxJ2PBXsfbVH3BT9UuNLwEI1
 8mvg9kAMauADeavAY0ZzpOjen4oi_H2T40yXIEx1Quo5J45dSe1NKyFZG24xH_lfrY4kWps3nUCZ
 9EJdZetLT9d3..RVdF5RzPMzuzIJ8mmAI_hi4UVaXQNOPN6.Apbqo_4hhqYTmBsp2Sy4LClSWjEF
 lC9j9wcUWcoQw3L0aVTh6wE9vYhsNGiXVOpDDVF7rcALZvEu.YiEm.659Haag_G64_sKdOMtXSNv
 jY8bUXZFGazWAAmosgy78lS9meb3viod70zreKSDUb7Z.mbEQIrPfXI6aG7h8qkRVQjYAOJ_oDrd
 7TPMwHfXvUn96jQMcZykw9AgEt5DGGTJbioTYFATUbzKjt67H2AUzkISFJ2MDu7pnayPn51fnUBr
 z8utYHOMYlzc9KNFuY7uXForjhasWWuJGvjZXHdl4ya6.t2FLWXuYh9pweOCN0305D1rBjRWmdJv
 LIgbeuV5G3FH0gnp3SpEZpZD02uqUOu_h6I3MavXWvnsmaaz_WdNvufV4QfVO2EcbvDtGih1jMLU
 AmkEYt7wDm7hVxu7rteT1mOxM5ognLUM2iVfeSQZ8Q5V4odVkHzpFYYDRUgE0zs3CtZGQeitX3kh
 TWWLefJ5FIPZwdYtCzWlAEotgxXqWzd7sRoAaldSHtmxY4ipKu2FxYqmsw88GjpxXkVzXzlbjPBY
 Wn0ianY8T2LADw7Dazpjm9Zf4Z_zvlbIqTHeiIBr3Pw32Lh9fsyDVa3iojlhQyhwQuBOoJJDEBp7
 DJbtEsv9n9M7NKYa9ni49ulZCJfhVnqd6_eMDxxse6eIg24ta_3CQGdhKD8r8osI9zbS98VOfOVu
 .nfleW8b1dC_AUN5rABdbrzlcJLKN6MBMXYjAGQMnJNVYAz37og8v5BOJz5s8vi6ZqovdmpV9xDm
 T.ZXA8BUfin2xUuPTrEVkGuAJPVH.naeVD_Vndhd7kL3kq3iI8rXM8z_SNojp5Wxt2Evyvo_lDIk
 nBESs7lmLQEDfeT7s8jKw1g6J83UwR8m9Lvsxbfo5LQVDfqVWQalYzRibWDAAkFS5x9UdJw3tph_
 SYvhFxQypWMLluMFGrtx53nFJ9bGEakgP93pDXfNlBTJO5S3yYX5Mrpy8A02ysrzcjWBT8XtSGHN
 YcYePbUcpLk3PvTPkvLJa2aFfjZNu0eC9OnLglQVmXjBZtsh27boGNsXDOybz.llkaFcGqzGI373
 R5SISbpLI.PmU8uvZLqlMcFEZeeXi7wnkiOCgnowXe6adb2x0EkCWHQtW9UqBx4PIGaAfP86fLvh
 YPw66CSmyUDt7I7zL2yx8oh3JJZnUyNCfSYeaGkUHIEjBqp8_9DyTxxfDJnP54MKtH1Tj6jq08AX
 Fr5aBMNS6csjSd4wxg.P56phXs7sZcK7ECvc64gxyWvA8JZs-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 824b9e8e-27c9-4ec7-a345-17a4a5289072
Message-ID: <292eac51-29f0-4c51-b361-aeeb05c94779@aol.com>
Date: Tue, 22 Dec 2026 09:25:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86emul: restrict 0FAE decoding special case to
 {,V}{LD,ST}MSCSR
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <bf69cbf8-6847-49d7-961c-1745a56dfe40.ref@aol.com>
 <bf69cbf8-6847-49d7-961c-1745a56dfe40@aol.com>
 <fa1dbfeb-242a-41db-9399-d76bae52a2d4@citrix.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <fa1dbfeb-242a-41db-9399-d76bae52a2d4@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d62444/1797927912-4DF585FD-CF46C277/0/0
X-purgate-type: clean
X-purgate-size: 2750
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21.12.2026 20:15, Andrew Cooper wrote:
> On 21/12/2026 4:38 pm, Jan Beulich wrote:
>> While code comments suggest this, not taking embedded (VEX) or
>> explicit 66/F3/F2 (legacy) prefixes into account corrupts state for
>> WR{F,G}SBASE: REX.W ends up being ignored, when it controls whether a 32-
>> or full 64-bit base is written.
> 
> I'm afraid that this description is little help to figuring out what's
> going on.
> 
> From reverse engineering the code, I think you mean that WR{FS,GS}BASE
> end up falling into the {LD,ST}MXCSR special case and having their
> operand size clobbered?

Yes: REX.W is what controls operand size. And REX.W is being talked about.
So I'm not quite sure what you're missing.

>> Fixes: 9a4496a35b20 ("x86emul: support {,V}{LD,ST}MXCSR")
>> Reported-by: Roger Pau Monné <roger.pau@amd.com>
>> Signed-off-by: Jan Beulich <jan@xenproject.org>
>>
>> --- a/xen/arch/x86/x86_emulate/decode.c
>> +++ b/xen/arch/x86/x86_emulate/decode.c
>> @@ -843,6 +843,8 @@ decode_twobyte(struct x86_emulate_state
>>          ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
>>          /* fall through */
>>      case X86EMUL_OPC_VEX(0, 0xae):
>> +        if ( s->vex.pfx )
>> +            break;
>>          switch ( s->modrm_reg & 7 )
>>          {
>>          case 2: /* {,v}ldmxcsr */
> 
> I don't think this is a correct fix.  The manuals where missing
> information so I had AI write a test (attached) to look at the prefixes
> vs #UD nature of the non-mutative operations, and ran on a variety of
> hardware.
> 
> Both the mem and reg forms, for both legacy and VEX honour all 66, F2
> and F3 prefixes as opcode extensions.
> 
> Therefore, the conditions to override op_bytes for {LD,ST}MXCSR are pfx
> == 0 && mod != 3 where the latter seems to be missing in the logic even
> after this adjustment.

I can add the mod check, but it's not needed right now. Opcode extensions
2 and 3 without prefix aren't defined for register forms. It is equally
plausible for them to gain entirely different meaning, or for register
variants of {,V}{LD,ST}MXCSR (finally) becoming available.

Please clarify if you strictly demand that to be added: While, as said, I
can do so, we don't go to that extent almost everywhere else (in decode;
see also below).

> For VEX, it really is only {LD,ST}MXCSR which don't #UD, and that
> includes requiring .L=0, so I'm not sure it's wise having legacy fall
> into the VEX case.

VEX.L etc aren't dealt with in decode right now, unless strictly needed.
As said elsewhere, if we want to move to #UD strictly being raised from
decode, we'll need to make a lot of changes (and decode would become much
more heavyweight).

Jan

