Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B842A606A333
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=Lx3a9ICW
Received: from list by lists.xenproject.org with outflank-mailman.1545023.1720142 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfya0-0005pw-VI; Tue, 22 Dec 2026 12:02:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545023.1720142; Tue, 22 Dec 2026 12:02:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfya0-0005pp-SP; Tue, 22 Dec 2026 12:02:56 +0000
Received: by outflank-mailman (input) for mailman id 1545023;
 Tue, 22 Dec 2026 12:02:55 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfyZz-0005pQ-7j
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:02:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfyZy-002nAi-Kd
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 13:02:54 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a66eb-bab6-0a2a0a5309dd-0a2a450c886a-12
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:02:53 +0100
Received: from [74.6.133.123] (helo=sonic313-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a66ec-f479-0a2a450c0019-4a06857b83cf-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:02:53 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic313.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 12:02:52 +0000
Received: by hermes--production-ir2-7c4859dc89-7fxqz (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID a782fb9e3fc25cf8f83e577db49b9310; 
 Tue, 22 Dec 2026 12:02:48 +0000 (UTC)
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
 t=1797940972; bh=k9m03DMBQ6AoteRKeXJnrekdBZ+H1oRZSQ/umNzDyIc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Lx3a9ICWFxsGHj/l24XCfp1xngBdb+AZRueiKWX2JsQRbuFn+PR0fc/gFgKOy9MdSheiFbKzorY
 6y3dSe8VLhU59yEu6fnoiJm4rS0ws50YXeX6cdKl9kaS5QxYT1nZEK3IZyAtpsPDgJ84U78Dlp48f
 IBWYXubAuQwW9qqeeKmfsnBwcULagsDMZt8EbsVzeOg05GAmCIeITUQQVPutMwEg5e4o5h1dQgXK5
 fRvhxJUCgugXZ7fWYbiYC/BTeewzMgwZk7RaaSN8vHdtk6t6uAwa1jX1zhdAIDOZIw+9BJfpbZj5Y
 VKf6MLx0rwJAbhVVBzrWnUfZRh27kY0sQgWQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797940972; bh=VDQZzRuy0QJ0vvrYxs9puL+3TNIb7z7jWOtxivBulaI=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=C98RDdAQlUIDld/e7wskYMwdFCh
 vXWQrHhGx73WPTssZzK4D1vaQbZO5v4/0XjlRpn1d+wIkqX0jJB1/5j4rA7J5oB2Fmf05Vz4NBLCJ
 gv6lWxlCNFalyZgBJ5judteeM3lBBfvdS6LBhms6JalOxpjSQCR3kYFgZvAqtwuvADazacS3i7kAc
 S1DSZZFUT2vsozOchCHtMT7BIpDfzUmceFSLrqeXnRH/rYBGf9X8o9AAlnWMaG3lnr04ZfFCv8CUx
 HcaOViXf92ZTFDxInvQZibmlz4fA5VLSoO+T4AuwMcfJgAvdVtWFeYDyZ6U5occaYiOiSDcvbA2cS
 vEmfq9Q==
X-YMail-OSG: V3kxIQcVM1mhqaz_7XybRTADPCTbfC09fMG8EzOp5W9lSz6v6ngHOP4xomeuRzh
 UAJqylOu0Mk0ijbYRrvuXfRGZOmXmfj0x9tZQdmpFZDQdCcX5dFH_baiid7qx2scdy7YBcrvxEcn
 Cr3WQUN30dCW0GbJdYaud4ww35vAsh_cKh04uZcasIuvB.IsIqRhvi3gU0eROxpTQe4ElJPj73Kt
 EOZIj.I6qjmbFVBwfSafDDI5YGbypf2bdozEkgtln8zw.YJM1CbVZkN9fuZkjDNq_1nb6R_Y6t_B
 n1eIHHlSV8Njaxpgi0llozKq5TmcI3G6EzWFAPBQfUQ6TsRtjrQVrkxb8SvYG4ntwqsGvWTPXLIb
 MjQkVZqyseq7fhkcRNnaCnnmEDEnbVswXocWcJzKz4x1eOk1cOGOSE4RKsQfgN26aEdE3FWts4yc
 X2OXcF284E_OKTOtqcwMfCujNv85z2crKGgv3uZKwZWU._Qt.r4lAO2c9fpaIzv56OtL8Iql0heX
 zcVXw_.RIAyhi.gEdZYE8bdeD1qgfTsDFTGi1FEXj6cGYYzyTTztMfiI4y7jGxAZX4mzKFdWNzDt
 H2.VgkX2_Y2Zbum4VgKhAROU8Dq1a_PbrJwuImvzFHf51bNZMoq7LyzIsyDOw62.o_d4EcjFYdhd
 9qoAt4OFYTLctIL09V9HrS7JSJDokN9bIfLryMw04qLg1e7Aajg3neBEuCj9egmX9xLFmTsYjLE3
 ww.X_Mw3HUPa93r1NuH.eMJxNzDk3hBVIXOfa6Cdh3YS_rXDhNJ7Yaoez_t.DOLbslcOF5LtyS_F
 p_VbbczDcbwry8FOBRS9gKnPBS_.JxWFyHR0qqGVHoiys_R5vb3_nDRMbOcG4duq_iXaiar5.bS8
 I5AJYckG3xRPWjV3Zw0kcfw5DiG7QTLkDfTyJ4t9qbl_U52.B04l7mhH5KxAtGABG4VJ3oedR9qR
 ZgtxR2VqNAWI4JjDOpBnAMolc_LHVObA_7ldk9Mwh2BZu6MbMhjWt33VAevcaoDjChJhfxuJOUfK
 WhWpTWzZ6zZq_jsvvkGr2WnoG4RRmFU55nrEhhkU7s6h07u565D7BtMHdNNHas_xtnFrs5_L.8g9
 QgGiGJPF7RrPklCs5I9M_zCtK2oBCu4_S6X0bXjhAByT000E_GtNI.HfXQZWMyQi.zVPmlHmWc.R
 RsC1xHZH280Jb5NJWUTD.ndIOY2p_YVFv1nNXclVmnKGb5Afiv7wMqq7QiejMFS1eQYAPjvT0b6c
 .NHtBP50XrLk9UM2PPFzxd3L4Lj2sZnmb8KRxli2Llz8u9gQl2eqOaWXS_W4p087RLKAX3BgfqCG
 7KnVHghm1rBNCJ6te2OGVXY8semysB_Fy.nHhzugvNHLLq2CNOhQ6YfV9w9WT3wp4ttkTpwy1zKS
 RU60eeMwuNBdLMn62oMOfoxtX7bFLl9vF1xd3l7ELmIbVOa3AzpdCFkAgN9QgYLySxBvYLpFbc5p
 PulVeJIf7I9xL9WgUOe6x5gmwyv6vcCFWbQ6uH_nEYh4sKmjzqhEu45nhdUWqAQxNAHmjCZmWIfz
 UduAlZnLON6lIvcsMzqBOWF2NpzcBIxn.aWOkpvdV5Dxq1JiVU_vzIxJClob01FbMwJuulTftQ72
 JQcPNgqHzRf9boKFCkqbldMk.iFQuLlHzYEgYNtQnZGR3NlW54ybTLFm3wiZDBEpePWmVhiP91Us
 NaAg4cVUjGuYrRyMnxYH0.GKR_ZkcI4eWo1teHVkeumI09_13ePJhoneMbVHL0D0pZEej4Yk3ZI6
 gaEIoJns3Nvo3wIdJBwHelGVoskUmZSmPFnpptiBgWRA6We9Tw.6i2_KaN0zmEHwndRTBbPrAEzn
 LEwM4qV.IRIJPUthrj.zekd0Rmx0sDxEmoKEI5RPySP5Qa0DTUdJrEYN8GFw83iByUn7udG84kcq
 CSnSzakrMcaXLx9fOcu6_6_x6_WX8og2lKBfqWWfQaoSYwLZUiggB.96RRCEqdzkKY8npeV_WIP2
 axjiqmfCAIXCT00Mfs2PwXMcd40RWsKLgEHgM0XOAdA7XiMQSvq21UgB5XGymAx1TlU3RKxnBC_T
 GgXICkDjncAta5oNqZnmcZnuS1afGE_UDVbLy3D1ueCKfhYClYZarq5gDSFsXGFtDQlD.L1aOeDQ
 zwoBmcRt8wSIHIqNV8OvV4poWmOeRAH3v8vMkZO66PeiJhhI1UeClkBktsQoLxQLPcAperzCDIhM
 Ed6KmYoBLPWqakUM0lNNhXCBzUW3D_N2BnwV1IOmZu.GWY4kP7phODeA-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: a4dbbaf5-5de4-416a-9cbb-2b82f33a62ff
Message-ID: <cd6abb18-d110-45e5-bfd4-b5a6fb5e1ebb@aol.com>
Date: Tue, 22 Dec 2026 13:02:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/4] xen/pdx: handle an empty region as the page at its
 base
To: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
Cc: Anthony PERARD <anthony.perard@vates.tech>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1797869501.git.roger.pau@amd.com>
 <8467288b33f7ae9d197351fa175c72079f345d7e.1797869501.git.roger.pau@amd.com>
 <02df8eed-6356-47b2-8f34-545edbfdd62b@aol.com> <aype-xdrxvkBWGCY@Mac.lan>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <aype-xdrxvkBWGCY@Mac.lan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d25034/1797940973-03CD3A5B-6CA3223C/0/0
X-purgate-type: clean
X-purgate-size: 1052
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22.12.2026 12:28, Roger Pau Monné wrote:
> On Tue, Dec 22, 2026 at 09:48:45AM +0100, Jan Beulich wrote:
>> On 21.12.2026 17:26, Roger Pau Monne wrote:
>>> --- a/xen/common/pdx.c
>>> +++ b/xen/common/pdx.c
>>> @@ -231,8 +231,9 @@ bool pdx_is_region_compressible(paddr_t base, unsigned long npages)
>>>  {
>>>      unsigned long pfn = paddr_to_pfn(base);
>>>  
>>> +    /* Handle an empty region as the page at its base. */
>>>      return !(pfn & pfn_hole_mask) &&
>>> -           !(pdx_region_mask(pfn, npages) & ~pfn_pdx_bottom_mask);
>>> +           !(pdx_region_mask(pfn, npages ?: 1) & ~pfn_pdx_bottom_mask);
>>>  }
>>
>> Hmm, wouldn't we better change pdx_region_mask():
>>
>>     return fill_mask(base ^ (base + len - !!len));
> 
> I don't have a strong opinion, I can switch to that form if that's
> your preference.
While I like the !! slightly better than the use of the conditional
operator here, that was only a minor secondary aspect. The main point
was whether to make the change in that other function.

Jan

