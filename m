Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F13606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=V8u8I/to
Received: from list by lists.xenproject.org with outflank-mailman.1551723.1723500 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiA4g-0004DB-7v; Mon, 28 Dec 2026 12:43:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551723.1723500; Mon, 28 Dec 2026 12:43:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiA4g-0004D4-59; Mon, 28 Dec 2026 12:43:38 +0000
Received: by outflank-mailman (input) for mailman id 1551723;
 Mon, 28 Dec 2026 12:43:37 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xiA4e-0004Cv-UT
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 12:43:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiA4d-007MEB-M5
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 13:43:35 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b325972-02d0-0a2a0a5309dd-0a2a4507eb2a-6
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 13:43:35 +0100
Received: from [74.6.134.40] (helo=sonic307-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b325976-b4ea-0a2a45070019-4a068628a24b-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 13:43:35 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic307.consmr.mail.bf2.yahoo.com with HTTP; Mon, 28 Dec 2026 12:43:33 +0000
Received: by hermes--production-ir2-7c4859dc89-lptdq (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID e4ec230ae8532e7e1a39bfeb0b0aecab; 
 Mon, 28 Dec 2026 12:43:31 +0000 (UTC)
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
 t=1798461813; bh=i5yUL6vlck5ijir2cEHTl8uG4y8HaEhNbE0Jy4Hi454=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=V8u8I/toAV/PusThz4iYt9vR58ALUn/K33zI7KFTbCcTUetIGjD0VLQGVc6AmAKseTQLOK5zvB3
 WzfNLiHanYFdHweCZKB8k5QC3DusTpE4QAmxteSNG4ZGLb0WKQt8svXVwVUWQK94c2VUMmln+wTif
 EP6uynuygCEoVuZw52bTU9s61O0jvZvtlL725KiOn9NUy1GrKt9xWr7hEe+qJqQyMrIFGTtj3Z4dV
 5Ektt04A2mkKEXV5dOy34y/F4BEQ3Jd5Dn32RHO3XwZQcRzy9jDYPmJ7nfW2cDoeDaZKMZjBgqXl8
 Q6BP+GtyFzHgUtt7mjtTj6ewCv1rYhH+UHqg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798461813; bh=4GBHDCW7Tq7vwtajQFKDFSRKVqeT44YK2mmpdP+6Q3w=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=UoBl5h2Jt9Spo92b2sFH78xVTyN
 8ZXm9gPm4XNjwz3c5mQTGvEKr9WYRJBk9T/AJW08ArG9OijLk3CBdFaO/EqwwghrkN6m2mD8KPa4d
 4h+S9z0oV0LKFJT4NPnGv3vh+e4IP1Cdx6hM6S1fQ95OqwjfhDL7xR3QAgECO8gQ0hRMd5aBvBBOt
 KekKX24M+b3oIM3VVnqE/y9/6Q1HjElU6Sk9e/izKqxByMykK0akGuO0htEoQ5VufzqptL/0etlh+
 wKWJDm/Sg6ImZJoBXMONp2Eng56ZcksEU4IKTSyhQVpBC1Tm3rfsDirZ1oY3ZLdoewMbAY1VbT97M
 ONOoVWg==
X-YMail-OSG: tSDT9_0VM1nGDZqkVD9u8c3PreRE5YFwPBKQVKv6oMbGN03KnM5QxdMoME6xyTR
 88BQMaonaqMug5pjoSkJaSsL7oi6B0XnvD7SodTFBocL_dkoTLrJqjHQRrEoIKnqpX8YGvCEyiIl
 Pk9y61T6jVcGxxD1_kByUC0yYiAGmbmp2m_gmCzVweuEM2h4nH3iks1Ua5xvLAtBLCvsQN.H0nPf
 W0IiANSiX1j1SnvGkbP0gN2wcNij79CiwBt1BGozrI0hRey.GF_etr_nZIjyJKvNX6eezQvbc.Rf
 qQ9MT5GXWfsmEGV_HXXfw9yfT1tPlqsxS8N9zcTw7Kk1WJXdKF.Ojqo_qpAs23y3TrNKPUzuYMfj
 VZiCK6wKGnh3GuF4nkRaSbH1frkkKqMVKX9S0uu2_gENaw1E8TaradTc7sbuLXWxhMHDpJOeN3Bh
 kbh3_4kk0p3xSI8uQ84tSFlrN5whsrPw7HFxjF5vN3bhHNfW4IYdb8fpidzlhz8WQFA1ua464riO
 PTWXm_oATBS1lpyM2xZXU.Ov8t4R5_K6yVbeK7X3B8CgGdzewKCQn0RkUQ6MkimMLo0h4EW6X_J.
 enqaOsoxha0i5uWUvd4RrPNrlVNnV7drN0rV4MorGEfXbgTRDsSJZ.8Q2o.okWUD_OuCrvaUUnt9
 A8yqXpOYlnScOxkpKpJkB1I7KBVOgI2jI5MFwI8TuQEKnFf_3bZVjETGOFaHsXhinTrhY8GscnQ0
 ZB_fkNisEZM6tqwpyrDhmlDq4APNXiE9pRH5eYJJmWxXc9OVA2ql4t1RGBQIrrD_pgutGUNyRQ5F
 EirU00pYlWhCMMs7uR1QURof8ENnfO9Am6wUs1d9M5pTWBoRm4_Ot806lIlFJRxJdGfPwovX6DM8
 74owj3fnSm4G8D0fm0HXbvuq09oWgz3NfHCcw17vD86VVniTKjC8Qx8QUNFPDHZSev_MyItI2dJ2
 2bNzoEvbfnlv8Iz.ZseZ63grG09Xvu1.yojiEnIL8C4iJ9hbZrR3SEIFxDlLf2aIkJUn29tOECZj
 uZv_NxMOvjEvzFToHv7ib8wQ6roywWd0GAksXMSysBIWNM6Hg53FJu5Npn8mkEkCuKjjmc4735Yi
 JeORoFA2J7XdoOJYH7KySmQmgR5mOAHz.81mlNnRwyumpXU1A6SIRGai15eyrVyBbGT6Djj_MgCc
 _bvI0egfMueAvQPu6fK3u3z_yJPl.Rj0ciVzq9LhEDPrah6EmpcHNttJ2_2plhq_MB1DqrHRreY9
 S9ublLI_SUaTFGzwOcsaI9G6_5ywXSjr3RrAR7cl2Flkg3YEChMAf1abAnETHeKJfIF_sxCp.bDD
 NG1U7dzeOLA2O1278BaAgR9Ioo6hj1y_lYfGFNHHz71ygaZsJuBRYhnFawioCD0E0yNIybNuDncS
 qdu025hwfy8ax2dApkvKvUp1bvPTAk5OlSXnZ8AprM8U8hWfBvK9GbQSBK6iatHVrP1oCm_4GDZT
 ihMgZLMbIM_zpZ3Ql.EsT6wtmMBy2gxRHiyCAAOFZ7KPLx11LeXQF.NWNfeMibcCXTWBXw9ooL8F
 XQ..jV_XETH_N6cpdlnJtvggvtvdkXCX9gVX.XZv62_MEsMADnlzS8fRGtchz380Q4Yyh_jnZpxK
 Hx9r8w2dF2cuElyUFFchRaV1E31a61CGhru3tFnwUNKBduGbc.dtUaUuc79doo7WjeVpDJd1kabM
 0VMPKDy6NEPWDCJuXW8Y5pd3H2nd1p09.82GwS22LNlHKr1oDDySXWWADeJsqkifPavaRaO0eBAC
 gHQsKQ5ExUAOVOjvyOu9DhrapsSTgl4IK.IJx2wk0ZKjfC4xackAvv_4wU9suLoET4cwdlQskXkk
 OaNuk9MiomavuIXQrMkn6T8jIPV_kCro6iGq6ceDbt6Xv.PBM4GhihIZDOqUK.nZgctxolr5NzJA
 OSBxNWLorA2.B.xzOSHMEnX3ijCT0LaDprOdREZ5oqQhffNyhoguigInM31IFWsGKK0768J5kifc
 _R09ndw0i2z15s95HurkCFsKzgslGLLTfVk_7JO.WWmMIdOK4Y8umIaFGSri5Bbbx4L6ZNabu.Kv
 Mr1LfU0p..YVPQ8MQNAQsFIqC1MVMHaQNEjKuZPFM1h6iWerk_Xedr8mW8eWzji7ULQWC5x6QmOR
 hIg2ZmGBPCpODi2ln3S5CE9mbpD7MW5AK3E6Cibgz9z_6HUG1lQZJA2EwjYUGWrTM9hXii5QSSDY
 qWyguE6FbddUBjAMVT4q_8viCiP8eEdQfwGOQnibDxiqZtR2OoSdhZhc-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 97d42dea-3a5c-4af3-9aa1-e13b998abd23
Message-ID: <fedb36ec-c584-4474-bb97-6f987eae0080@aol.com>
Date: Mon, 28 Dec 2026 13:43:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/cpuid: Fix XSAVES to depend on XSAVEC
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: roger.pau@amd.com, roger@xenproject.org, teddy.astie@vates.tech,
 xen-devel@lists.xenproject.org, chunjie.zhu@citrix.com
References: <20261226163709.304285-1-andrew.cooper3@citrix.com>
 <20261228041659.11027-1-chunjie.zhu@citrix.com>
 <ca29d551-3a39-46db-9fc7-a07174e343ed@citrix.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <ca29d551-3a39-46db-9fc7-a07174e343ed@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ef75cf/1798461815-A7CD7AE4-A66542B8/0/0
X-purgate-type: clean
X-purgate-size: 842
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 28.12.2026 13:29, Andrew Cooper wrote:
> On 28/12/2026 4:16 am, chunjie.zhu@citrix.com wrote:
>> On 26.12.2026 16:37, Andrew Cooper wrote:
>>> XSAVEC indicates support for the compressed xsave format, and supervisor
>>> states do not exist in the uncompressed format.
>> Is there an architectural requirement that XSAVES implies XSAVEC?
>> I couldn't find an explicit statement to that effect in the SDM.
> 
> See the top comment of this dictionary in gen-cpuid.py.  Most of what is
> expressed here comes from unwritten rules.

Which suggests that ...

> These dependencies are present to give guests a coherent view, and to
> simplify Xen's logic.  e.g. in this case it means we can check
> cp->xstate.xsavec instead of "|| xsaves" in some places.
... this reasoning may want be at least in the commit message?

Jan

