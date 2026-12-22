Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D46D606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=Y/4dsii+
Received: from list by lists.xenproject.org with outflank-mailman.1544846.1719971 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfvEB-0000ln-Nu; Tue, 22 Dec 2026 08:28:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544846.1719971; Tue, 22 Dec 2026 08:28:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfvEB-0000lg-LF; Tue, 22 Dec 2026 08:28:11 +0000
Received: by outflank-mailman (input) for mailman id 1544846;
 Tue, 22 Dec 2026 08:28:09 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfvE9-0000la-O1
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 08:28:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfvE8-00FT8r-Mb
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 09:28:08 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a348f-e002-0a2a0a5209dd-0a2a4505ae5c-24
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:28:08 +0100
Received: from [74.6.133.40] (helo=sonic305-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a3497-4cb1-0a2a45050019-4a068528843d-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:28:07 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic305.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 08:28:06 +0000
Received: by hermes--production-ir2-7c4859dc89-4wlgf (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID ca1b655c8bb99bc6cca5be7f1c044f77; 
 Tue, 22 Dec 2026 08:28:02 +0000 (UTC)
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
 t=1797928086; bh=02JfzMHQJUUw+5/m01wERYn3Vt8LnL7QAXB3FUR21rM=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Y/4dsii+vYgtkF9ZZsjjor0LHbY3gjNlRSMj61FUX4gjutb29dSepiq99yix1h0TeyNFac6ch7K
 F6E8s4Hy6csP4L+Wtl7ylhT8RQmLfNU5mBvPOJQvwGso70pFszMAWKfAfRqu3cN4Z8ixEGeaOKcZG
 IYxXcI5yC/mr2htrrMvq2inK15LFuK14/PAnf1BUioSa/lIzpxJXfk4T24oR5J4RJAvwUrWrnL8va
 M8k9x7hJ9xfFSmPikIJlVaWqxZI9U29Hu6krwLvAJhplRYGrn01Mu2++s8TusDTImFcW8O8vVLvw8
 9RdbbtkXZ5s1IMK5MGyimPJE0u6VHhmgi8oQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797928086; bh=LbItCgeVeTrT9bqJeHZi9GKzZGGbxCUwXBlRCTQxId3=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=ULXIHTi0sbb1MF9cmDaotCJ55AS
 VwxR3DSNpyQWCFwIwTt1lhROjzBu9LuiBBYfC6DqmZjqFNVj66ylv26dtoH0TC5LVvtGX5IqCKaup
 D83nnDb4mtkA9NusktqCNFVIVfBszRW12DA8CLalezwWZMbv/OJ8ORWjYFkUz+g19PkaUJDM2ny4j
 Atqw8fn/x3hptt7wQQaK7DiWAF/NSLgHnBOLVQ/Rx6MDEU/eyRqgteY5tdbzcO/xQsL9l7GkeR0b8
 X9ZvPrX1r6tMDRa2CObO/NwG/Pb+eqj/qs/NXm4ik74YjO42fVsFxVjrWQVDWgNMV2H1WE9IfiIQM
 T9o2fHw==
X-YMail-OSG: 2uYULAsVM1nEC34t6nJMtSdXKruUVqCF4qDyESISE5ZtkoOLD5NdlxxW6K7wYC3
 1H_wpW3B5z5.2GtUe04LWq_ec_VwxLayZbyw0_niLm5eI.fgrzhg1k1fS.MsgQenI99U524fHS0O
 X94aLQ_mPl0IhqLVOW1s0_GP3GD8pA7Kj.AxDa8XMT8xQZq.DYW01JM3RCN4Yj9gRfBGl3AHFauf
 jP3q5Qm5RuvK20XLP4wqWzeqms8zw8nuagXBaUnYXaWqDb.jpQS9R7QL4SQLC19T1xPMhSGbcQ.i
 uau1bZipEArn07_hgJe4uLw8t3k4UhzsiBhq4n3Fw2vmZvJjmVJNkL4IkErQ7cm9QckxNW6PzkDv
 RarKCunFs7Zm2xKJn0B_8kCZb0Lz.INKUuifmaxk.8r94oZIuM_TrC_0bAsSK0G.D30z1PLsydlt
 Xj3FmEUCMs5t0erCxSA8DcSTE0tDOzZiY7Z9dyS5Kr1HAk015.VH2zyl9rKNjtay.trRENxiuYyC
 BKf6LFeLspEskwFkel.8kO6Wpr03cQyR.bJ2b6yeppte_oxNjJq4E0CrxCM0iNLFcNu9zVnwfNFD
 7nVcSS092cRRto_tRxFVZuk2u90hT5HW8EQPuFzcRcEPIc3ESbDfO2dfVbU5ypTJXDZ3bXv72AK4
 P5CdiQE9oL0mhTmasJuELA72mqR2IDxOCrSMX9kpjNpra1kiM_.B63Ur46uXDCYQJcpZgQZxVZhF
 UYHzLqaQyzZIgFSeMfE5C9tlznS5IVQvF8SNQpRXq.kINQ_5hTWtaXZuBRpgypJDzbJSjtreHLUj
 fHDnrHN.HzteJTnbCHTYatmCh8LQMwCYFMtZMZEu.NgfFovDlrOcB40S86yGuZMZLPWdv6eGDL7P
 hqYYQgH2hMTjpFxzWqJDhR2vasq8yxteXQn43oYF8MbeZnoA4BMaD3cN15ERp.5pILsp5m.Aru7z
 OPyF.J3BzPnfm4hjrHsXpO1NKnxDuB4ICJLbQia7rSr0moIbwVsmNaxkG6bnWtm0vsYWLMs5Wr7e
 mYV2bWPxbCx7GXEOODHSpErNq9Q0exD4YkJHKlRNrP6NAhwvwDeC9urtahF0C8MXGOD8gt4IsGO.
 0Ot5OXGr3DQMZajpjuQcA2kHwJDQqGCFlyDT7B8NoPeFFNQk.mKexsq37S2We5OSPy89szRnL0sc
 mIOBbjW0ZfG9W4qgYPVpjHsMbcPaUMWto.EnxF6c9n.JgIvrMSf.I4pw.MxP3qaukJINaMhoinmr
 Q799DCvaAq1C4WUbeapFVwqOFWOcQuwbM0KbNdMNYJf2ni7wDAUgRGHhkqM5MCS2s_W4S7WKVXBG
 43CF4qHwMeAeEEzIO3v4z21ZF_TFRP0qilAp6sYnTIOdDdcK1WepEujKMccq0VYjQ_o97eiAmFLG
 T6Zws6DMiByultv3UVjGFnVa3UAI_GEZtwJNFbbn4uKny5VCCrD51jfy7OoEynzwIZoJhO.93SSQ
 flcFBfHj9GbM.r8UVrR6S4E32fSbsjAMDDYXopx9NNfh_r6.qkExwTlX3I3k4F1vnTMbrdvWF.f4
 1yUKvu1gjslalycEopuXGUgxharK3wI_mI7g5V8X4tJo71MFQgGm_CQM12ErkmZPhT1F0RxbWgZy
 ZCFsRq0FBcHNaNs8RBLfSDOm_AK546iAHkd4TvXNWXFr769S2q2zQxvmVfsaRgNJDQGtrVkrhENt
 f5RoA3IFR.M3mWdVxT5yPWmRVjEks0Larkizii0ZpL_9NtbyUglH8h_SE_2Ixk9z6rH7mWh_I5ED
 vZXGu_w71diZYT9i7fWBlaso4f3EQvOcttLINWWCuFoXkK1wgPw_7797jt84qXgh6Q18tLGc7DcU
 iIHXExsrqde9WKxsNjLSjqMIpZpp1dCJl08RiNm4tIrvlJsmDHbyXHL1Injq5X0961jxKdTd9WG6
 S1._252zuu2t5.ARr_hzwYik3Ys2O_5Hhcpk_Oqyc8a3Gbqf9KJG0F6rta_1pAq6qjbROfrooSMC
 YMKFSktYY5J5QYfukOGh0iEhPFC2B4_DrPjhgFDHsSxZJH1HcghPhMmyYdGUmvxjrWPgDdJZdNml
 pa3ePoZf85H4GCyhAvkThRxRqIThbRu65wjXTXjQbDLihAsA1c5znL9X0tV48fT6O7bhzwb.4t4z
 bYMx4jkzFhILHrkjKChqjdINNkZJs1MiBTZDqYWz6SjrS6lV6LevWLEaPjWpHWPTr9l50xmZx7mz
 WB_iamKLNFeC6Au8tgw9bmTKpSFmWfulEmthYpU7GRN9DqQ--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 552c3947-9b75-4cf6-a4b8-0af784246838
Message-ID: <b09c3a99-650d-4b21-8b1a-490fbf737141@aol.com>
Date: Tue, 22 Dec 2026 09:28:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86emul: arrange for proper backout of 80-bit stores
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <5bed482a-0ea8-4957-a07e-06027fb705ea.ref@aol.com>
 <5bed482a-0ea8-4957-a07e-06027fb705ea@aol.com>
 <cb225d99-5b01-4ddd-9d2c-53bd41f04982@citrix.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <cb225d99-5b01-4ddd-9d2c-53bd41f04982@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c201ff/1797928087-F56AD2A1-7B7962FD/0/0
X-purgate-type: clean
X-purgate-size: 1609
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21.12.2026 22:01, Andrew Cooper wrote:
> On 21/12/2026 4:11 pm, Jan Beulich wrote:
>> Their custom handling leaves dst.type set to OP_NONE, but the put_fpu()
>> invocation to back out FPU state updates after a failed memory write
>> requires it to be set to OP_MEM.
>>
>> Fixes: 3f9b01d651c1 ("x86emul: make all FPU emulation use the stub")
>> Reported-by: Teddy Astie <teddy.astie@vates.tech>
>> Signed-off-by: Jan Beulich <jan@xenproject.org>
>>
>> --- a/xen/arch/x86/x86_emulate/fpu.c
>> +++ b/xen/arch/x86/x86_emulate/fpu.c
>> @@ -293,11 +293,13 @@ int x86emul_fpu(struct x86_emulate_state
>>              case 7: /* fstp m80fp */
>>              fpu_memdst80:
>>                  fail_if(!ops->write);
>> +                dst->type = OP_MEM; /* For put_fpu() in case of fault. */
>>                  emulate_fpu_insn_memdst(b, s->modrm_reg & 7, *mmvalp);
>>                  if ( fpu_check_write() &&
>>                       (rc = ops->write(s->ea.mem.seg, s->ea.mem.off, mmvalp,
>>                                        10, ctxt)) != X86EMUL_OKAY )
>>                      goto done;
>> +                dst->type = OP_NONE;
>>                  break;
>>              default:
>>                  generate_exception(X86_EXC_UD);
> 
> Custom handling where?  I can't see a path ending in fpu_memdst80 which
> is doing weird things with dst->type.
The custom handling is well in sight here: It's the explicit call to
->write(), i.e. not using the general write-back at the bottom of
x86_emulate(). (Which is also why dst->type needs setting back to
OP_NONE.)

Jan

