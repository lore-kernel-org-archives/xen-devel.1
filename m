Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A85E606A684
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=J7RV8mWT
Received: from list by lists.xenproject.org with outflank-mailman.1552075.1723791 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiVPr-0004cr-0C; Tue, 29 Dec 2026 11:30:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552075.1723791; Tue, 29 Dec 2026 11:30:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiVPq-0004ck-Tt; Tue, 29 Dec 2026 11:30:54 +0000
Received: by outflank-mailman (input) for mailman id 1552075;
 Tue, 29 Dec 2026 11:30:53 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xiVPp-0004ce-Fs
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 11:30:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiVPo-009or0-Hs
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 12:30:52 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3399d4-8faa-0a2a0a5109dd-0a2a4502a5ce-32
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 12:30:51 +0100
Received: from [74.6.131.123] (helo=sonic311-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3399ea-4900-0a2a45020019-4a06837b8255-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 12:30:51 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic311.consmr.mail.bf2.yahoo.com with HTTP; Tue, 29 Dec 2026 11:30:50 +0000
Received: by hermes--production-ir2-7c4859dc89-qhgqd (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 7fe061a8b5fe734dcbb468205f6bd7b6; 
 Tue, 29 Dec 2026 11:30:44 +0000 (UTC)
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
 t=1798543850; bh=csjSKVqRyqyYKhqzBQM+Wf1HhKhTQmCykVc3/uwUyMU=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=J7RV8mWTMjhCIV3HOzZcVrNpg7QfjhXM8/XwdKGhoYNKw+0rn2z0rr/14F/hy2VAmOjqt7JtRBt
 1Js1JeaV8wLEB8kEkPdFlu02ZURg0h6S1JT4ATtGm3ACYjndJ18rbKgCHrAYPHK+F3Q6ntDmvK/WU
 jEy246+hU+oz1Hj91vbRKmWIoflhkOCwRaSGA8LdlhSV5N7PVrl4VAQIOQuGYWMbqClZiixcx/0ak
 /SSYKPogoY7w9zo7m8Nf7WZvceikJDy8HS62An6YYEH8zp8XzCDHSHpaEhG8SKiomDt/XTHCciY6J
 2DEBsqb+7iRoXqMKyRmFo9UZMp00BxpQmH8w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798543850; bh=C/VuB3dKDlFgtVKlELOurjF2LxNgwCMxRWD9RXA/njN=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=BpUr38M1wPOBryK/Mo8kwwmaoFC
 mc68ej2WC1BVMZQZDRfZqZe1LlfIM8KgIEQ9aYvw24siodfBcgQfzmkMEj4bU/oYy17m8eGxTnrBY
 3rwIY6krscKE68tbX1+RbWHNNQaAx6AOT6TglFeaMinV44fQmU4nhBrv/YtqlDzNG2QMO3QW+JSv3
 B5sCk2Q3Fg9q/vwkMn+07mor6U3+LMQ5O/e/oWTVkfWEucbYHWPvYWCt3y3wIA2JOe1jiYpJNj+yh
 6kQjHdrtgcg/cBYy/CWtUf7kH0Ydy3lPpvgbtvg4ToxHGRx+wraBmRgLsO85gkPvF8WmtfHFykv0M
 RAF92EQ==
X-YMail-OSG: 7MYkN5UVM1nOQncPZEC7J2mpTFvpIm4vzmBrS.qmkt_EGRRmM77b7CxbES.HWQ2
 l_HRgFaHvyyrojdXmdMqudAO16zBoRqBpWsUMuTR9FbjkBEf5bzbzPkC.xowj4Zwe02rnI78PdI6
 DjzUK9CKTHrNwSx2MSjHDkdRFvqP8RLDWsKgcvev1M.Jrp.a03n.ooRWYoQ8Thd3pFHm4TZJZCPu
 UzaT30pEPA0jfJsOKt2_w8RxEXw_x3t4Zx1Y4hrDhXsOibRY290_fuT2_eCPgeRSbHowywMwPf5.
 72WxhdEHzY.0UdyCf5q7gNnTbTyLl3NbNcs1vLof112OjzNDntsypPWM2HvH2ys3ludlLZsj9T8_
 IIf2OqkL6h.HiVZ6NsafKNivpqvxZfHOyMZ5GgF7dd8N5O26RlgJd4BI9qz_QuRZgZmfoxu8yK.z
 dzuEy4EQzfb.U7bXUJwvZwS1HDluKrKEqV_S2udypyf1W6YnBiOGdfuyvRSnf1gKRzYifBlTVY_p
 YgOYRJGFyfXcdXb9IaxJqMNrtRKV82jsFBpaEDSvFlri7AIGjd0KGceYRV3EIhdQGXhTdRIQPxiI
 VLpY3ML6WZTZNDTvZ283VEMW3d3N.PeoGWDl6KmbbfaAQDKseIoXpwW32q9rKB_pzE_Ezgdo5rgJ
 p1ZQhNL7Y4aDjJRNoqOgCjteGaK11lTpuUBV9WDE2RN.jskGjOlGxZ7nK4zSScDwPTe3aGaTkTJP
 e3VTYmAwQfgpLwZe66SftFQqeuzdlVrE.RCcXTc_poua18OIRt2pilTnnPhMGMLGQltB8TMCL5FP
 VHC8vueLY5ud8Nu7BxFJ3GjvXqfRiCwTfx3pcVE4OwS8l77sGDspti6JSST.DwqABZQWroQZRgEd
 h469R08cEO13H8nETLl_RmVjiY9kbdx0Yp5tajkwNnyAo7cLY4tUyB_Y1jsH5UxsPC48_1.aB94R
 Ev0y65bmAxosRDD8m.Vsu3yefHKv4xn9_AD1sh8liWvIJsvTMxTYUBzxB1vdnlzxVqKulAOSyZdB
 dXrDvkyJcuElF9sger.i4beRv4sMHXg9IirDEWeM8L6e2L6DDxr_YabbWbu487Cvs3cLc_nu_8Pp
 mKDy9p3W1AO_UwAg0kbSQ8o840BRt720a8V_mebzqiKPrQ2BafAQRm7TYg35cNR3_Xgs3j6bIGpL
 8qZsE0TcZB.fvzf8_0BOMo9cmcCKlijT.mBHm2uZualA0FtOiQLitJEtTRJ4CETfnuhTf9P6k4BH
 bE3y055UcbZGQJhao7pDcRp6owJD6RPewxYIoJ8K7bbnw6R9JG6WVXCTNCDAtuWClvQRqfNW52.S
 TUi7vMLzgvXlddNNB83Ywuz.4Xm6_mitS.0CMfZZr30.IiySQ9KWjJFC5TWpzopY_ENB8g5brHnb
 P83O.dHzFw7BwZh7wt0sl0Gab773Nt5UpgpcX_z1xrJU07Qhm5Dy7aECvy59HszkGB3XaEj8jX6s
 iTnmQ6NXz4hNth5PiRQQ0vqu8BMpXcJVi7Ey1FBsBj6sTpKkzyKTu2PSfYH.r9KlT23dVYAVpfZm
 0Qms04YozVRSa2lgTs0YYvXSzpzA1AHOtpaVVojIOQeCIEzkfwQW_kNa.t6hodKhrZIAbGf2pINX
 P0llEPrt2n15aFQjiGy7q.NaybKKQZE5srWdSLb0Wp2MpL9iZ39yQ1ZDrtnaF830V4oiB7jG9DNi
 VpuqQvw5N8vXCLUedPwpI0aeAa8TL.uf9iBxJFgBOMSz5JKSjn5hRzetKxV21mio471s7LfnLXn3
 FOGhXe9XN7CLF.YH4mQwMSRaAUKT1uTk8IiB1q08FqvTDktFXcJvMTslI_Wai97kUCxlaFo.H.jn
 KynpedORQcTzk5NDu6pFEAIKel04r0nH14PA2APXEsBYrwHMqiv804sFwgHR2.EEuT_OeriLMX1h
 Oj0zXGqNm4rQ4BT1bGlZapZQgqAK06Hj4cGCmu2MBeclrESPkV4pFj2vzrqmKx6uZuM76m51haTQ
 uT52dEBWm94xQzBk2qoTvnf4Oo11EQ51nVxUM8xeMfXYwbivbLuRgzcPqQBxm8bM.IRE7cONYxu5
 ixM7MzxKYCpAMeSqhmJFiRP4dtY1ZzivMy41vBie2WxZey9xNylKzpwjT9bxnGeZyJDLGnri0DSa
 MAkTFHqHN4aOLVM9WfYSPzeWlx4A.OTpJe1kqZS2U4HWfD3_aj0LVKL5.bRRpYrA5Vb3uPLedaEf
 O.RuXrUi.B5N5N2HQdS7TnxgUBHLW4XwPkQgI30dGmjybyxLWuduXhNGl1NMXsfNr
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: a5f28971-c5f6-473b-9f40-d62b3d4006a6
Message-ID: <578d3482-cdca-4a00-a6c5-dd841f36bf67@aol.com>
Date: Tue, 29 Dec 2026 12:30:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 01/39] xen/riscv: don't advertise IDC structures in the
 vAPLIC DT node
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <cf3ceb7499c6a4ae9c606d3aa60d30a327c7c55b.1798106449.git.oleksii.kurochko@gmail.com>
 <1798466666.8631fc262581453bbf619ec5b2062170.1a2bcf7817d0005ffa@vates.tech>
 <904da44c-406c-4212-bfcf-8006e25f90ce@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <904da44c-406c-4212-bfcf-8006e25f90ce@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-720697/1798543851-F218A6C6-365A0DE0/0/0
X-purgate-type: clean
X-purgate-size: 2149
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29.12.2026 11:34, Oleksii Kurochko wrote:
> 
> 
> On 12/28/26 3:04 PM, Baptiste Le Duc wrote:
>>> vaplic_make_domu_dt_node() sizes the reg property of the guest's APLIC
>>> node as APLIC_SIZE(d->max_vcpus), i.e. with an IDC structure per vCPU.
>>> IDC structures are used only in direct delivery mode, which vAPLIC in't
>>> planned to be supported: it is to emulate MSI delivery mode only, so the
>> Typo: which vAPLIC isn't planned to support.
>>
>>> interrupt domain of a guest holds none, and the region the guest is told
>>> about is larger than the one there is.
>>>
>>> Advertise APLIC_SIZE(0), the domain control region alone, and rename
>>> the parameter of APLIC_SIZE() to nr_idcs, as it is the number of IDC
>>> structures rather than of CPUs. Drop the BUILD_BUG_ON() checking that
>>> the size fits in a cell, as APLIC_SIZE(0) is a constant.
>>>
>>> Fixes: 3ecc6da8d633 ("xen/riscv: create APLIC DT node for guest domains")
>>> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>> Nit: overall reword suggestion:
>>
>>      vaplic_make_domu_dt_node() sizes the reg property of the guest's APLIC
>>      node as APLIC_SIZE(d->max_vcpus), i.e. with one IDC structure per vCPU.
>>      IDC structures are used only in direct delivery mode, whereas vAPLIC
>>      emulates only MSI delivery mode and isn't planned to support direct mode.
>>      The guest's interrupt domain therefore has no IDC structures, and the
>>      region advertised to the guest is larger than the one actually emulated.
>>
>>      Advertise only the domain control region, i.e. APLIC_SIZE(0). Rename the
>>      parameter of APLIC_SIZE() to nr_idcs, as it counts IDC structures, not
>>      vCPUs. Drop the BUILD_BUG_ON() checking that the size fits in a cell, as
>>      APLIC_SIZE(0) is a small constant which always does.
> 
> I will take that into account in v6.
If taking the replacement text is all that's wanted, I could swap it in while
committing. If edits or other adjustments are intended, then either indicate
which one(s) or indeed it'll need to be v6.

Jan

