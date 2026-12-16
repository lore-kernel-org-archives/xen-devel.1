Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E169606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=fjBy4qi7
Received: from list by lists.xenproject.org with outflank-mailman.1534249.1715733 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdo2p-0003FA-8R; Wed, 16 Dec 2026 12:23:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534249.1715733; Wed, 16 Dec 2026 12:23:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdo2p-0003F1-4y; Wed, 16 Dec 2026 12:23:43 +0000
Received: by outflank-mailman (input) for mailman id 1534249;
 Wed, 16 Dec 2026 12:23:42 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xdo2o-0003Ev-95
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 12:23:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdo2n-004Osc-Lj
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 13:23:41 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2282c6-bab6-0a2a0a5309dd-0a2a4506848a-26
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 13:23:41 +0100
Received: from [74.6.132.40] (helo=sonic306-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2282cc-195a-0a2a45060019-4a068428ab35-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 13:23:41 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic306.consmr.mail.bf2.yahoo.com with HTTP; Wed, 16 Dec 2026 12:23:39 +0000
Received: by hermes--production-ir2-7c4859dc89-jbbfn (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 8b4cc9ea121a88fdb8f8ad8c11f93695; 
 Wed, 16 Dec 2026 12:23:34 +0000 (UTC)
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
 t=1797423819; bh=IXF9/NXJ2vaIaQRMJM5zmfq4nq2+zhsVJDC2NywjI2w=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=fjBy4qi7N5xZkwcsfBIOCvsbK+mXpZdxZ0HcQb/2kRmizYS2VudgcPHMeGMYyb73oZeGFmRIq3t
 atVKXOVxjipazBTsf7zeMKOI7wLoWdruNe1G16EHN+SLc8Od6shXlWga1b+25k/LAd7e8rAQrLcEh
 nDKsv71fx7/c2s0o1lzHBCf/oTZAjV28Uf6sarkmxzPeXIL2cYqQifGtCcrH0XB5ViikxQLTKOGVG
 kVkxewIiEHGonMzXBjPNqeAU80eBVL4YO1lqMBBe8kHyCmpC98ApLmHjQHg9sp0HjZhqcg5TtVBMB
 4FbAkqeN8o1MeNEE7Nyjc20eWYxKIrWv7xaQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797423819; bh=RXt+jKzP+zFabg2fsFna6Rzhgl+MUyXOPec0UWq/QOo=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=qXxeclCudBQwSxn2MFCduSbECkq
 IKrpv7JMk2oepCfhkztfifqZIiM+IHKbZ7u+5IMnHL/4i4DyMFezLFuz6skBojf0kzO7xWVHNb6uc
 MpIP9l67f81rflrR2sJqJ37FREKxp24MwQgO2WmDqNtFcezUZ9BIyovg9+Oxq6VY4Ea1RGmY1+Qs0
 WirFGbbU9ilGCmj872p1+04m+m/OzI+8IEBHpYF0VK53v6QuOhLdYL7Ft/qZGU5swq1+IZw2lalZj
 2HMxipqnvrfpDK6MoXIdxW4IEWyiAMUdBQ+RDbuVFhis/fRDwd6kp3eeU987ti7c8EooXab7Hz30N
 nGlOMFw==
X-YMail-OSG: DW9JjDYVM1lsKiS98vH_mIybX0cqZPyU_WoufE5iAtEU7uzZtF2RQbhx9cefMJ7
 yh5B88bG9ye5SSt9w2Vk1LdM1GGRAxqVMqG5RDcc_v2w1lrBEMoQqLwlPe0e9u4wMtvR4lp8emcN
 gjdLu38FR_O4QyGz0nJfumRaX0B1obEqoidN_UoFRFHW6tVHUDhQyp4DMFaUV78A8HUb_v6w9YPh
 CN2dtiAIb5ykYFZNSCNJ9I7_NuwsjhT_IpX2S.rG.knwFGOzNrQabE7FgqmSW.fZAdGTIOkdW97H
 ycgz8N7wNnpbxXCQIolvg92qCUvYx_M4erI4RUjRAes5uRTNdkh2FAlN41Qfr4YhQ_mR3lpmHNOZ
 iRbRZt2qyRBHzIj09jBr_l3ik_c7M1Cr9rbQpnf8iOKKMHD5d4i7iTZuU.5UhN_pRql4K2Kgt62N
 KO7xhKu_RHsU8wqv.svul8OyXctTj5s1Kgrnu2jG.AX48zsUWfQ.kqY8EMx40QQWiMzq_Nka_.1d
 avMCDIjpn6EQTJ.buPQ0ZA3Ox.KMvUQWMtxtXndl98KENzcSx5Wn2xOh5ronNWS98fxqKF3pj1F1
 mVJiRmquVnvU6AbRrr_hoRS_fz9VDFoJVoIsDl_DC_YYSCHcnii6xdzkzD8T2bw6X1VSHH_BEzgH
 cFv7hDbPaCLuELDYnQyJogYA3BVyS0b4ccx86h3jlDSyvYFXSAYZ7wT30.Ng_.c.VU9bJdY9eZoy
 GZ3SZuXzefLhC31qdz8ttkf.5QhLHUJxFxxC5vEEJXRFfzOU.VZtTb_dT7eab6Yoi6Q_otbf982n
 TTaUW3piyLS4AT8yEVMaKKyAH65HCmeLi.kjd_QR876bx9U5905O1HLErOkSV8bWjCPkCyE06LF9
 pL7lZgAG0M_e6wp9lG0ftnBpbRKx2pK_SK0_TR.0HG_R0poayQSTLgyX8zfKrVmvetDYJK..ldcA
 rpDqq0fKHVDyc8BMi.KL_eCZtGsQdlogywdxhVyL1BGPSDuemBzgo7lUZe9tr3uFsCGHvtPrWCW.
 NPu9P2vpVd97jechDPtS5rk1qN7qKMTCrcYwlqHrxAQk22LXCdfZXBJB.MvXhsD9edp4uvfs8Q_u
 fd6InpoOApxvYsTrJNnUv9UAFdvxyqz6ST0QHHA.yXgFwn7TgJTWgx_Mn8IwVu4z4JmYZ1lotBAB
 pHf40QIDjrwRuOgutX.8fXpa.kIc4taJzXibeh4wqgArSOsPbnOTB8z2zjQSCo6xNUJ.2j6MPYX9
 72vuPYBq5abIt3nlZa7DGpGgZsLUfe97xSQ36uzWnomOHAuAiK77M1Nr0uyXfibyY2TZiR.9GUGP
 RmRTFyvdN10aR_dV0FKbgD3Tghsv_0yAL0GLwvCk3xrxJtBoelYUkB9tcx1raBI1iX4jGXBY2bEx
 DZAlUaZ4Up10sMTPr3V0AZe7hT3E97oZZMs3QOve1vJ1VKo8jglYEQLhccG6wPrkF1sCAhyYmOkA
 UYlJcmrSrrM0.bSIICdTNAA3eYI4z3u4nWPuJLEMamiy_X4SEyZWShg8zf6_gvp_flSzxShwUX4u
 eogUkg.ypL9sSmPW_hvwuDepH843LaFFu4ccqk7t10kMvwodrS9TfrReSLGEN5VxZ_trQJe3tvbo
 MIo6haQZOGZ27TwAnDqLZ1kZGsnhu7Fnt6fXMrFzS9Mc89yLVJcncK9Fi6atN1v1aSP2.XWdULyr
 Cbzzfru26s8_Oot_Rx8BGxrPS9IydptXmtfDSUxI4D5jZ19cCE4QqcqJwnwIggYBfudC1xb.uicW
 ST7cV36l2VEiSEcbCQwfFzJWO1QpfMgN4ihmlPXiBmRqDkfIoACC9SNLp8nckdF9.Gq9RieBzusV
 TR_3oH5wtWZ8qgjCfGIrC.AJAJ0KAmCtHR7CpYYXU4NhIs4r5DZRZvFDZ1xlWCDNUmDeqNL_pgNB
 igSP0o_w70I7sL4alqErahILdRY97xZoZCruL16MOHlPq5sKdlScyxaq4occgKwpwRpaKx1ayLeg
 uDAXpp6tzV6XC779R0ep7VZR1E8.HxMoa5tsaikalqBo5ZwoBdEQTje8hXlpAYmuhOY0vpTxPUOY
 PsGOXePqDQl45lglDtCd5PO3.rx883EN8bb6pD78vihsQ5FFnkvsGnJeFsvtfxs6yD4wRCoo5Sig
 OJ1BPvwNKPNMaLQtGyeMoobcRsfIYGYf..2hDAAghi3qngdQG_SDrL1XBgeQw7KMDxAXd6UJiLmt
 mn0NeagpEEgbjOaRUguUiF1zn9o4rNk0wU.Dwrf_TWFQh3hlq8z2V5GHEvxg-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: c93fe85b-a4ed-4042-b021-ee0cab3cdb08
Message-ID: <6ff706a7-0a2b-4b62-bc73-d0e7d0bf1ebf@aol.com>
Date: Wed, 16 Dec 2026 13:23:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] xen/sched: ignore dying domains in cpupools
To: Juergen Gross <jgross@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Dario Faggioli <dfaggioli@suse.com>, George Dunlap <gwd@xenproject.org>,
 xen-devel@lists.xenproject.org
References: <20261208095100.2551476-1-jgross@suse.com>
 <20261208095100.2551476-4-jgross@suse.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261208095100.2551476-4-jgross@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-16d1c6/1797423821-F500977B-7101AFBD/0/0
X-purgate-type: clean
X-purgate-size: 655
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 10:50, Juergen Gross wrote:
> --- a/xen/common/sched/core.c
> +++ b/xen/common/sched/core.c
> @@ -726,6 +726,9 @@ int sched_move_domain(struct domain *d, struct cpupool *c)
>      unsigned int gran = cpupool_get_granularity(c);
>      unsigned int n_units = d->vcpu[0] ? DIV_ROUND_UP(d->max_vcpus, gran) : 0;
>  
> +    if ( d->is_dying )
> +        return -EINVAL;
> +
>      for_each_vcpu ( d, v )
>      {
>          if ( v->affinity_broken )

This looks to be race-free only because the sole caller holds the global CPU
pool lock. Perhaps add an assertion to this effect, then also serving as a
documenting hint?

Jan

