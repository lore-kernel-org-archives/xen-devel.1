Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1343E606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 07:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=L/wf/gC/
Received: from list by lists.xenproject.org with outflank-mailman.1551562.1723297 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi4mS-0001Yn-0G; Mon, 28 Dec 2026 07:04:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551562.1723297; Mon, 28 Dec 2026 07:04:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi4mR-0001Yc-Qq; Mon, 28 Dec 2026 07:04:27 +0000
Received: by outflank-mailman (input) for mailman id 1551562;
 Mon, 28 Dec 2026 07:04:26 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xi4mQ-0001YW-F6
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 07:04:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi4mP-00BH7D-AE
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 08:04:25 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3209f6-8faa-0a2a0a5109dd-0a2a450baa78-6
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 08:04:24 +0100
Received: from [74.6.128.84] (helo=sonic312-22.consmr.mail.bf2.yahoo.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3209f8-c87a-0a2a450b0019-4a068054a1bf-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 08:04:24 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic312.consmr.mail.bf2.yahoo.com with HTTP; Mon, 28 Dec 2026 07:04:23 +0000
Received: by hermes--production-ir2-7c4859dc89-zw6f7 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID cd3a363df56d598bf7fcc0060f4af85d; 
 Mon, 28 Dec 2026 07:04:18 +0000 (UTC)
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
 t=1798441463; bh=AfGzXMjn5mfZhUeSV2O9Ncc54RK3oNglGkI/FEXn1fo=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=L/wf/gC/4cnvF6h1cCIvD4fPXg82jLpaPvDPvExBStrOc8JKBgMjxeiaCS6x8p+rLPQ0usQm2SU
 PX5tyRosKnwsdiFpkdKVIbWkLmWQjp/4pLCcmd3R5L6NCPDpaU2DEJqKG2cMgB/UoES3uXHSOpMld
 5kN9v1cwcpaB9LMLY936iHFuBD65SoGTGecFozX7mhfwo8J4cgXQgiHTEntF2XqD92O7/Vk+Eb5wq
 wgX/RJZbYs+M32xTmyI7ba1w+HLwZq6SJUaJJTWcbG8myT1J27ffjmF2oFHOgCORi7NOAZyF9gqYn
 DmxFi1ZArCsMWAyrbfRm5EzYATt0cQrWQhdw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798441463; bh=B96dgAHF+lUqLEtDATThqxsqBiNSovua31vRndQVXUd=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Z0p2CgQ3ZLW9PyCsljeyi+Jj/iF
 Xo1NzTmWv/rLmNPtb5S7QXg0xwVXyuuwDq1szNEmZ8HIfGGIejSzNoPrm5wEYC2U99RCrNtpIeB0F
 WpFkb3StzYaxyJeX5rELgyEJdWDg4iknUe08SFaR+dlff3quVm7s4BbBI0U8jTo326neDRAppH4qj
 xRk6gMZJH8Yz7Eo+wvyDZRZlbp+Evgy6bqfHb2dg42TMWIhczTzWU4vdZyyWoyqpc1T0LtXX9zEy7
 cZCpEpZPZZhvOaU11MOr2kxq2MZOsmR7KdtD5SU/SZVAti5+kbxuKaTVVtpWiWwFhjGoS0SJ5muou
 G2VZNPA==
X-YMail-OSG: UBSGVwQVM1m.QSBy5V4NVM6hhdzvjFket.YfiRohVG.9x1jWSw1o2JDLcCqkRvj
 Gym2yzjSxYk8hqCnadsL4sq2l6q6RPUPJq7KBGzDszu0B1TuB81IonRAXtBTyUk6BLaAWDNXfzgt
 tkKd3dv1rWRX90.6xx3HzH7CSQ5B79HioOZcKWGb3aYrBv1fear.uHeTuzz1seo6G6kATDY7aCdq
 11ESGLiroOrX_I7LYvkB_AS22alxpM7OrLfpI0jLCfvPwPXUurT_SS3aZvp3NKoccSTmlpey_Mil
 kJuEawFG0XD0BZO_eWTzEd6iT5CxDsfNvWy8vgFOBcKVHOPd_j4elTdvOfq_VO1RS4d3UDDqjmi1
 j3ymyOLhzv0KQw6pcvXOqTaaX.qBMzlNMp419Aa3.0AfdrKh.1tegFHFNt62Y.K4WI9dobvkFRzQ
 ATsLg7fuVMNZLPpTh9IMjmVI3HUesK.QACu3QAr1gHMV0NODH90qQkQwKNTcx8B5cqopryy1e4nj
 gegCoEjpsZhJs_4bsi_F4W8xJnPqZOZSgEwW71ESrNuRXnk4hUpk8L4yXGo0PBALOm7gqa4jZu9G
 vSeJlIKImgvLJMMVVy3Zlz33inTl3DxNLtVPeegozQ.kHiEdsFfd.e1f.Gw8A8G3zXPThVYbIY0S
 IYUs4WfKKGaCQieEcxkVNmzj9Rqfs88jKkhgEP_yMSiJydVufOIotCp9oTgu21OHmOoGf9Q.MiD9
 RGfvGk6TuCU2loLHN8DM1Pfa3MsickObqTqb8jzaHUahhR5a_u16ow1OGK5u8KQ0KnL2aTHpMW_2
 X5l.z6EqnbWuNyI3QlyKYqiFzN_hxk7Jmn8tYHuy99fVy3pJi1dqwwOuc2w7iJ8XLn1TELZFG7r.
 DXVA8bDVvW11HYyobM8tqHR8wf.S.ylGof4qnwBkpDQXv55HASa89Z.yjBdmrWX4OYtCEnFmPomG
 wdWo6VJw65xTYhBoimHRfm.pjOxv9VlTlbRLqjQYnh.7.ZnPzumPQcVl00d2jsiiWxYgUweQEK3x
 hWrHDmI2dM.DoDSWz1X8LPujl8VuFyCzxCE1dtwE08OJthrtpmZ6mY7ZRjAm5OmDGL857Ughros0
 AmrdSugSYAnguRzYUjLnrITVPjBy4gnrtCSpwjVetUKTF4xtDVVrkMLZWEYdO8H_.sCojgEg0usP
 R1vg3aUR3rGToOSxkAeG.6AeCzLjdVROuUfuwqwL4YcaG7PHkHLKRosDDrsK8U9HbgSglgeu5b_f
 GDqGV.HnAelmNyDNJNYAlnOIfR1FkhC1QfVgaZxeeQLkfkJ3AAfUjm69cVBM_4NjvYz.72Lbd9ZO
 p1fogDW2M8Zhc1vGY9YD4WbiqQFn37E1N8YFXEz6Cs_hRgbxq3aYgKYkmHeRuKa3GF1VO6zZkLOv
 iQJbDjiUBSFLcXlcCx6hb76M2Jt4dfDBFocExkviUvz_Qw00mAyQSjsMW3WhiR_MXGCdEKfDPdxl
 ivbOqCP1.OgvBmGuZ.m_GwXBTDUDqsuCpW34vc5hLsXV6wXrCcANc1A41nD53z39ibmSP18CMdav
 AIj297imJkf7bBUeOQ_AjkfX9iDgtOH8clPavGVPeTo9OVWlhY63fnKJbjc0PP94N6uMCRuYlNK_
 8na12hQISgIF6.jUpKORenHyq.50r4xvNQbfgRqakxNORRgRKbvrhBWHSyIQmazi0LnbdN1ORyM_
 I9CmGazI6qWQFG0TRgOt8cESdIF5vs8FLS5NYVXQaigt0JlRrVkvYk07Zumh4Vrt9Ud8wblWhLGe
 JFwfk_HNj5Bq3K.ixIwxjP4_2rtMfHX9r8DU4QOLQ.rNkn8K5DAghVTQvCPDawcgt1TvANAWBfpI
 HMehEWKe16ekMtVhCT.x.tJZOQRQqb5rCAaTZSBmasJpiY_cJYHRB21VHxpqEFf_.eN_TBIafiEA
 fuK.RiWyiSadw9H3lxmGj0ib5Jf3K0i_.Y6qjO7sx275kJhsNdLZM_Qvo7AYwJffnklXljCij5kF
 l_jB9D21NFOoOpEcSLjjQEaGuejx8kTV6DGTbmFp5r7cRvcCRO1Mm1O9Fobo9YICrN3NIyx5qhHp
 uvvi9klP7X0.3oibnUTxVg4sGU5nA7nhXfbUV.UIJvYi.zs1Mxn937cDb2rqrSwMHdy4LhldZ04p
 oFZLFCAJmKdbS14EtMo4K80aIl9Ft56.fawdj2hrqalGGL8bVw_UHrb.TBu2Nhfjxa5Tj3eiolYy
 CBxc36aokSBPD2Ye0YXgf.qRyt4lwOfoP0Z1XO.PW7XeeAfCa
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: b2b6b46f-bc12-4b9c-bca1-e6b169ce158a
Message-ID: <8f43f5cb-e389-4707-8d71-b84b384ed60a@aol.com>
Date: Mon, 28 Dec 2026 08:04:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] x86/fpu: Correct FTW initial state
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Teddy Astie <teddy.astie@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <1797511959.8631fc262581453bbf619ec5b2062170.1a2840fd317000b29b@vates.tech>
 <20261224174716.296830-1-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261224174716.296830-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-42698a/1798441464-643E764D-5F5FCF77/0/0
X-purgate-type: clean
X-purgate-size: 971
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24.12.2026 18:47, Andrew Cooper wrote:
> Architecturally FTW's reset value is 0xffff (all empty), but this is
> represented as 0x00 in the FXSAVE abridged format.  i.e. the FXSAVE_FTW_RESET
> constant is wrong.
> 
> Therefore, while the intent behind commit 639de2aafa43 ("x86/fpu: Initialise
> FTW in xstate_alloc_save_area()") was good, it actually created the difference
> in behaviour that it sought to remove.
> 
> Delete FXSAVE_FTW_RESET.  Xen should not be putting a nonzero (i.e. FTW not
> fully empty) value into fpu_sse.ftw.

Taking Christian's reply, I wonder whether vcpu_reset_fpu() and
xstate_alloc_save_area() can really be fully in sync: On one hand that's
the only consistent way to represent a vCPU's initial state. Otoh that means
it's not XSTATE's initial FPU state then. Which would look to mean that we'd
then also need to set bit 0 of XSTATE_BV (for the hypothetical(?) case where
we'd directly XRSTOR from that state).

Jan

