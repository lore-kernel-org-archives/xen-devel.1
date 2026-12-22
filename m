Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B91606A333
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=qx4t9e2h
Received: from list by lists.xenproject.org with outflank-mailman.1545206.1720312 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg14e-0002iP-TQ; Tue, 22 Dec 2026 14:42:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545206.1720312; Tue, 22 Dec 2026 14:42:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg14e-0002iH-Qg; Tue, 22 Dec 2026 14:42:44 +0000
Received: by outflank-mailman (input) for mailman id 1545206;
 Tue, 22 Dec 2026 14:42:43 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xg14d-0002iB-O5
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 14:42:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg14c-007WfU-UT
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:42:42 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a8c62-bab6-0a2a0a5309dd-0a2a450cd3b0-2
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:42:42 +0100
Received: from [74.6.128.82] (helo=sonic312-20.consmr.mail.bf2.yahoo.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a8c61-f479-0a2a450c0019-4a0680528865-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:42:42 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic312.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 14:42:41 +0000
Received: by hermes--production-ir2-7c4859dc89-2h64k (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID a2ffcac73d32b6fef22f23835b4cefe3; 
 Tue, 22 Dec 2026 14:42:39 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:To:Cc:From:Subject:Content-Type:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1797950561; bh=ceHei4FAEXuvKHivR47Dzv5ec+kl2zthMn1p7iV9m5E=;
 h=Date:To:Cc:From:Subject:Content-Type:References:From:Subject:Reply-To:Content-Type;
 b=qx4t9e2h9AMkYWgeKrvmpRUdZB2yGiM393Ywh+kKSwo4Lvphw0DkmhWg5Y/C+AtunwyaDI3y6Kp
 CsYSFXb7tQWbjNQ8fUSW3cdRp5hN2yQpC/dMzZP60meEvr3GJpLIoFYiIm05ZnGm5IWY0x4NJGcRA
 WA4KZiOkDL3AGbhX2TrG3y3Sf9kuW7zwMCrbBM58fr0Ntqd4iLba2X1xZMp/93Ir4u+q+6JS0NMG7
 kHywuwd7bc/yFYyBNp5o7BvTMzYo9xA7EPxmqKIU6KZPC9JGd4z0KpG0bXceY+E86yM+6ke4hFOuV
 dNwTrJyq9hprpW3F4X9Z5dNn7Iu3+RC2MGgA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797950561; bh=bP2lbuftXvFOTA9RxJmr2UpAYstvxDPehcEEY13uVxn=;
 h=X-Sonic-MF:Date:To:From:Subject:From:Subject; b=M/S0dQOvOoVuRIHbHfs7QsFcenw
 3JGtBYL8e1rISyqH2ooVKa/HJ1D/+8Bj6PvjiEDor+q2oZK2+edBrUUpGeQp0gqyoJDGFS9rVzTa3
 8KVhoNpmvq+zvL5O7uOhDFWWuWqhoYxHPQ+gKK0B5pLCB1N1NiizMZFEI7s4o9RdOGx7X3r6hAXUi
 OL4kZyXbj0FqC2a+P6oiuKuHVozy8/hb5eaSZb0wwCFIUv10TjHw+7tcKPaa9sJ8loiuts7kGPe7+
 wVssRD7lu5ZCIn3GhXYDml8NNXVL/heyShFLTdaV2aa1913r+3y0Dh7j90HghyDV03x/cCLU4lJ7Y
 MCreuYw==
X-YMail-OSG: 3K8tmLQVM1mEjO7z5UBuZc1tEJ79A77UyL30tBHvEGLUdCU1AnIjN7wbuN9uDFd
 GNg25r1v18b81vlsaFM34xn0xlN5nTwQIco5K.YT8tpjcXvSb8qMEoRQcKCM09yb3YljGIk2BiQ7
 Z3eOOPDkSqlwJ6pANKNbP3Xn9xlOw1GVberfb1LgsQk3EVTcU0toC_2kYEK.WMwOMOxWRr1KFsYj
 F01Z5PwBysPQIYZZJI1YJzSMtmDVIojXyhC0Czikw3QeXyzRI.TjU0uZQfZygDsKkghQjLzmDEBH
 zN.aOGmkISsIaMbt8vijPo_ca16V21MgACQNqNTPRh6iG9sqq6w1Og6fhfPKx5KUG9xACqGuwxak
 I9g1cr13uMQMqC6zuN2djpsSlN2UsDLtxYQ11hZZ3UdMVZf7a.p7AZu1b.VdRDFnXETH4tnPQp.p
 n70jsZcO6g15aJDCUGTJtqB1bvsMWnebkvg3fGaU5sH0H2qXSU1Oc9AZiCnQgFJ.zFRBQH8q4teb
 lsaZYfCAgMGWTEC60yuNAWoGnJ9oKoc2wUlgbHHEhG19DZ7zJncM6j8UEMRfrY8OObVXXLkW2THl
 x9K5NXB23ztD0l.QH6_6oPsbCruuvrHsjp1r37tbm1cqtO3IEVWeMwyGzbsfmKjgM35zYKVvLRAG
 44wBMSLrCNucbPwVXUMH7TNRHpafvzGcFb9uZAxXIFfsAFm0RhpNBc3DT1guzbm0iWb9fn40KRoK
 5of4yBFmtlCcDsacT1r3PRd29zIUmMaK1h_UKAA87ufmFQUx0UMH8FApZwaRfSYpnM3HoIlm9dwY
 BRaa6iiZsRhukz9ZSsVSCFyaHpk5AO.9rcx0_xD8iZxUFre4H291Uk6VuJ10niCV._7Dxhnbn6Gi
 hFnkW8ZKlAVGIIszVnTZMiN695I7Kwvt1_r94gjrcwnkkoQlM0KWGpIXUQ.CZeYJZyAn3AdqYDkC
 pwm995qKZlMiTYRdwuQN0b3Lh02JFKQ8jF5WtT7vOt0_w71ef.ZaKKdG9Lgc6C2flR4x6hGDPuC7
 16_wUtpbjMAKAgI.Vv87d3uVQQikfXFRyqCiTxbcCHdDsX_7caUa5kb46kNe7rQaa.Qd5Is72bWd
 Cfm5E.2N.Yr.B5yoBwCg.r42ewv2V4V4QPs9TPljlZNK.aZIYqyxXiVJRm0CAQg6bgs2QaV0Gskc
 D5MrbkYWW8AVjJLDI3xvRfMFou7dbGXeB7yFXBT54FeiS0JSK_f2bXO3jmzXPp5PrBvitCZIPaFI
 g_bcvCMzfsQD5RHHWM3xKx.PXER0Hd7zWAs32EB7vKN54cwvKbI4qHIHcrfWDLJB26z8v4WLww6l
 bBYVTsMRAH8Ms8KIQZPdjnWpGeB1nEPy7pc.UGvXFNz_RuPFPQNCp2nfx9.5ovLdjBSrWMFDZxth
 RhQUMjGr1Gf_.krXra_vYcoLikF3V9ALFbIdq.i_NZCns3udxGGADpdmM85Gp7O6fI6.fpqtUOxb
 xNXAe_LvDBWLxvqkUhmB0cQokvywYyuUJKBqRJDkGIHmXEl0EtxgkouQh8ATgXSI3uFYVL5gXg2F
 dXcEKZCmsuV.6E46R1KpAO0.graHbyLowy1tmNOB9R_JcsR.0at09dfc4eCpS9_YYWxWMv5stDaO
 oHnJ6XZXiY_AICvnsKTmRgX.d3lse0jsYOx_znGPqYM436WKgJcOaaO13MRu7zyRIG37gZQ4SB9l
 cCTB3ew5w1ttQPqlOJnFOp1bH5CfzdirnRTgVAXejvr110MGHI2aDfnwZlzojeeVyYIhhFJydSEK
 jkI5JkDH.sNtrndwXBld_FdKaMqlzz2YdQ8DudVk2iktbfb_oLmsG5xf6GhRRfGoYyK5TB_PZ3lm
 sKRdZMgmx6bdWed16h34M.0OFwOLMNqsIj96kn0ZzYjwLqdBBENKMmI7W45hU095_qY2_HfnbEs0
 xm7nrF7BL2t_UprTaudwnTrcgFcPJbuyc18swD0.Xdk3khUVwt2l5R5J.ZHGLHdWJ2xQlM0avJ75
 mVn0e9asUo8bCkfDNnBG5VTTTrvXISadCH8nEVRQjyjQuuJG3bvKIhAoqjzViYdBYG4qyvX1nk3P
 rk9cdb7JAmn6G_3oo9F0jmfon79IDMWdlFmQIWD991gPQpFXpsaqVwQqgPXOI7aFStDCUaVahVtJ
 hr31YN9TZFljzgSVKaMDtolYFoc8nfOU4OrF68P8VBrC2Q9NX5d0GK3oowClocGbb1UyVUw2g105
 qGkgV5nDveyChq4MXFKcvsOqqdWp63lksen8vrJtiCWt5E28fV42a.kezw6zQQNA-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 0692904f-57c6-43d0-a226-3cb3299087cb
Message-ID: <5e89411e-8f37-4fd6-b7c6-e1195e39c587@aol.com>
Date: Tue, 22 Dec 2026 15:42:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>
From: Jan Beulich <jbeulich@aol.com>
Subject: [PATCH 0/2] x86/emul: guest FPU state corruption
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
References: <5e89411e-8f37-4fd6-b7c6-e1195e39c587.ref@aol.com>
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d25034/1797950562-51B35A5B-98059604/0/0
X-purgate-type: clean
X-purgate-size: 127
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

1: x86: cope with XSAVE{OPT,C,S} init optimization
2: x86emul: correct handling of MMX insns faulting on memory write

Jan

