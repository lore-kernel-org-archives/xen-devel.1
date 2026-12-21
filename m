Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E5C606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=Hu2e7Q3N
Received: from list by lists.xenproject.org with outflank-mailman.1543718.1718995 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfYmo-0004tP-9G; Mon, 21 Dec 2026 08:30:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543718.1718995; Mon, 21 Dec 2026 08:30:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfYmo-0004tI-6I; Mon, 21 Dec 2026 08:30:26 +0000
Received: by outflank-mailman (input) for mailman id 1543718;
 Mon, 21 Dec 2026 08:30:25 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfYmn-0004tA-IS
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 08:30:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfYmm-002jYC-V7
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 09:30:24 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28e399-e002-0a2a0a5209dd-0a2a450aa902-40
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 09:30:24 +0100
Received: from [74.6.128.31] (helo=sonic304-56.consmr.mail.bf2.yahoo.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28e39f-f2d2-0a2a450a0019-4a06801fb281-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 09:30:24 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic304.consmr.mail.bf2.yahoo.com with HTTP; Mon, 21 Dec 2026 08:30:23 +0000
Received: by hermes--production-ir2-7c4859dc89-4mhg8 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 5ec279b61fb86a6b40f508f29e25a229; 
 Mon, 21 Dec 2026 08:30:18 +0000 (UTC)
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
 t=1797841823; bh=UASM4GZlscYrD2e7DzlP17mJLFZ7BOkeIZGsTN0f3nc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Hu2e7Q3NZL1iAXM0iewSTIgN6BoZlQkhvTr6SezPDLbC3xJUsX55MRZs5WlLblbSY18AbCx/yrj
 Ti0WZ3t9xiciDUVu/Lp4ND1M/C6HzrbgzJLJbo+lfF6yp4V7i6S9Uan8ki5JODK3cqO7h1Z25Ytiz
 KAvWJSkZD0SieZdT/wcRhbnQxKD2NOzYTGaI1KyW7qincmH1VXoQOqfOjSrHbwNtg7ONasmjFr5t2
 +sPNxD4lt2Bi+G4iJu8V0sD89g0lOGQIRMikwO3MSkP/nRruTncewzDlFE24h0KTRCvVDSg3ubVCt
 ab4qduCiA4a3NJ3s9MsWetrsDmQc/a1fyBQg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797841823; bh=JpdYCM1BWnuVVkwpXXWDSpKD6uoyfoOKWA7w+w/kO1G=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Nq+F7xE/5gAE4opwPylAYBFMBBJ
 MHphBx5xLqzsRAOLWtKFCaNzEdtNlME9JJupmjheZYzpts0ImLGZCLHkfVqJUDG/JOozIKj+VoCtE
 kmMGjVZLZjICZGICGFGG4I1F3Ne3sL9pFH8XWBRK8twv6eZ/7M9zKAKE8BLmQRvXaVFdNGaWu+rlF
 z8JLaauWR2PqjGAfQGIE9G7x9j/v/2+MylZZaJtBdkiDeB6eNnvn2ZAaxT76/bV0gJ+CCHHcgne/d
 DEKhGS2BD4pA8beQzhkymj95qWc6GLpyjI2kfBDCbjAl1qciKZcjskQXrN7s09WKqhXcQ3BfhDtLS
 iW3S9Og==
X-YMail-OSG: rmKjfScVM1mw8Byzw7YwfcP6Sly2HpAKk2.J57gal.LEK.v0m8GXzp1LmQCFXN2
 JruEUPTnkJWPePT9k85rfvIhGx2GCJlOahnRLDFfwy7qdZ.eXx0gF8wCNFJFDqFSSZuv1o760kwy
 vP__pXyDFzsxL87uPBlE.25Bj0HqqvRVN0YAH5Fn6txCx3Gv0IvZeehnG9akQrVWoJFnqMhEIwyg
 xxj7l.uE6vLkbRTCAOBl4HMLK_qaLektwvI.eQdGuMCPxUDMa.o0jtCtuBqDPsS08PYDtgZXNycE
 tKXFBKMyvZPFqx3GyqyR5R0rlpQSPdrrJfsYuJHqFY3CSGeUW_ste0Pfl6UB1dNOJThe.sziJIpY
 _0C2p4hEmqPL6EMig2OMHuiz6uL2KhlelhFtGsuYTTYO40.wmJfdm.TeHcAFNyapK0.Jf1zdCviR
 X1sq7hiZQdjaVlKTzRZd3CPWRAuhUpg9Kg4xRBAU.4sAIwL6baKrPbo1gYDuWa7adDcrY6xHfisw
 4FXkdQcchNtkiankXL6mg8giq8X.YCoqp8ubWgmqgFCzNRpmGr5B5pQsz.7V0m6VDQBzkJZ0Huih
 hZZ.AJLpuYBFeSV39ZG9c8STV2ZCUYdCiOKB_MjiPYRoek2ac6RPEeuOM3fWvSjDpQmP2T4R.F0W
 9jsCg8kbQEts6KN0y8KsvC5g_4TQR0i8rVgLJ3yoc01YeOEpu10_K8LF37p5b6rxZvxJkHl32.A1
 WBMJPL.mRNE2DFq4QQAdBM4WCya6kj7xZPdWJg4BEm1bu8uiz0ztC14STPF3I6W5aYLDvoO6FUah
 4HWMcokJ3ORZTtW8ibuWuqnZWp0p5JVrwh.L9Wz8cHf75s_o1dgY5yzTLPfGU4TmlFuiAVb69yYi
 grFwpNBVVY2FjlLNHnY4no2NOTYPOjGZcpLC9xUYu2AXYmgaEyVtaWgSy_burV3jHJaaBbhCdgtE
 6lcuQ0ku340DOAl.WCxvWxi4ihjLv26LIE4YoNMpU49wg2ktxZvZIUB.MthDLCYMjW8H2d5y0clq
 m_61dXDpDQ9qbGC9M7qSIPmbx6FCrHrD_NYAxNy7uo0f7KqQC7MxFeuygTnRFi.TAwxG21AG0aFN
 7XETOiQZTcrhCR8X4fAof47kcjMcic8nFwJu.0_C8OQiUIIGzSXg7Ztt4M_uvuLigpQX1TsJlo3x
 WrwtFncHf_F31hhzEFYd4x3xp56Vc.INrpBYz0t7UVQ5LUL3C2_LoobyVa_H_MkeNBes_gsZF2DJ
 4s1iEqgF76rZjuBbsSqtRjUwXG7DaauHUZh3XIKGKFaTJUgS9ixabDzqrPgaQnI6nB29pmQGmo4J
 y21TpW2dYb9zOu_OZkDAZQnEit7aIqCyIt4gsI76ddhJGhy3sMZp7wc52GrGpZSIP91ajMGVJWl_
 QLhaVRvcDjhU749r9n8fmKiSarg.GWSXh6ZXf1vLt0gjPLF5MzxsFnbxseA6voN9JvaXeptT7x16
 C4Aw3a4f0lWI48NPhxSRGfRuNuDc005XCDrG0og6Ok6NwR98VMcBCkGwzAvDf7A7LVHY2JjqfVLX
 TL2PxEGJY5ZI4eF10b.8Vox8tNfm1KYuGU3HjrH1Hy_jgAh0v55ZJZTXpcMZ7BJ_nJJg3mocUTcq
 25yKo2mPjwx9kzWqW5noi9TppTpcrD0QJ2SmaKVPSenG_Uap4_Mr600o5Ewwi7_8gDO1KqDZUG.J
 FaLKwRPgSswUeHQ3otwS6_7TGidizjf8SToKZ.qFdSf4ILK_dXqhyJ5tZWIogJdVmNNEHlv514zV
 P1kXDOYVmcKwISfSO0LXnz5gd6eWrEGvWxvhgIF8nJt1brCIedcwnyn_tkmc7l8Rz4jeprVXkmqU
 N9kNlbYOH2kMfQgVjTB_Ig7pNilkkFCQe4c9TQSRX8JL4zLDWwKT3x.v1AyYByIoDcQ2_Hc4bI9X
 nhWA6Pr.aip6.mD8wbnBVP87u8BR57dASFYyakjXN2N48raq4Uf7KmFz_J8TCCDHTIU.IZNGxloY
 CD1AduSIsYyMJbO1sd8A7JukPl3iMvoaH1rad8ZGj_glg1D9I7GtQDApGJx.g_oYrhfhgDiLLk.P
 pEb3MxIgOjvWLm9LUXrUiGkO5zby30oqnRuAm8wcT_xxX_ZLfL2_bEQMnlhjTb_oSO9Z6DvaMMG4
 1uNG4jFJN_T6MQVFt1CGxHQIO9EQAgiHktFtJkmnI3.ub8G.WagJcoRM4Cw3SmNTlsmrJCBjMznL
 Zz4fvPSOyH.OtI8PONc0nNwGGPbzvIawNJS8jfwwsBNjB8yuTzvvyhFU-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: dc039986-af06-4fa6-b2a5-4c56b3841cc3
Message-ID: <41ca381a-421c-4335-bca9-4b371b3e5a1e@aol.com>
Date: Mon, 21 Dec 2026 09:30:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1.5/12] x86: Don't report 0 in dynamic XSTATE leaves
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <6909908c-4a0c-49b0-b6e4-523e6f558951@citrix.com>
 <20261218175255.10816-1-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261218175255.10816-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-4011c0/1797841824-510C9CFC-59459DD0/0/0
X-purgate-type: clean
X-purgate-size: 1120
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18.12.2026 18:52, Andrew Cooper wrote:
> ... when XSAVE is available to the VM.
> 
> Before a guest writes to XCR0 for the first time, Xen's record of the register
> is 0.  This is buggy.  Separately, xstate_{un,}compressed_size() both tolerate
> an input of 0 because of how they're used in the migration logic.
> 
> The combination of these two means that, prior to the first XCR0 write, an
> XSAVE-enabled VM reports 0 rather than 576 (i.e. XSTATE_AREA_MIN_SIZE) in the
> dynamic leaves.  Unikraft trips over an ASSERT() because of this.
> 
> Do the minimally invasive change to fix this, so it can be backported.
> Reworking Xen to handle XCR0 in an architecturally correct way is in progress,
> but will not be a viable backport candidate.
> 
> Reported-by: Bala Andegue François Lionnel <balaandeguefrancoislionnel@gmail.com>
> Fixes: 71cacfb035f4 ("x86/cpuid: Fix handling of XSAVE dynamic leaves")
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
> Tested-by: Bala Andegue François Lionnel <balaandeguefrancoislionnel@gmail.com>
Reviewed-by: Jan Beulich <jan@xenproject.org>


