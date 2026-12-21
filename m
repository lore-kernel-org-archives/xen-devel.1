Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28514606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=oJ4LdMM0
Received: from list by lists.xenproject.org with outflank-mailman.1543814.1719093 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfb3n-0001zf-54; Mon, 21 Dec 2026 10:56:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543814.1719093; Mon, 21 Dec 2026 10:56:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfb3n-0001zY-1z; Mon, 21 Dec 2026 10:56:07 +0000
Received: by outflank-mailman (input) for mailman id 1543814;
 Mon, 21 Dec 2026 10:56:06 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfb3m-0001zS-AN
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 10:56:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfb3l-0036JP-Fz
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:56:05 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2905bd-e002-0a2a0a5209dd-0a2a45019a5c-14
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:56:04 +0100
Received: from [74.6.135.41] (helo=sonic302-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2905c3-5bcc-0a2a45010019-4a068729aa97-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:56:04 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic302.consmr.mail.bf2.yahoo.com with HTTP; Mon, 21 Dec 2026 10:56:03 +0000
Received: by hermes--production-ir2-7c4859dc89-8drgr (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID e624279822502b9f9097c6b08dc29415; 
 Mon, 21 Dec 2026 10:55:59 +0000 (UTC)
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
 t=1797850563; bh=GH608cTwBkc4nmN5OyeCerZ9gXWyLYb9kKFLZLIPzaA=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=oJ4LdMM0cjZc/WBNu8ZX9eBE6OfQ7K2MIaXBeuIdVbS1Ghh4IaklcdJ/2Q6LnqgzIF0fiidM0v1
 PME+SsmzaKZ0Uwn5tqHUU3rVlXfK5ye8t0HAsX2Q1OIUsf2263Fsx2ZCxSrv0+mZHHgDWv1DO6VP/
 JpdptyHLeDtAXlPLl/0Yf5HDO1UWHaMnDe+rzCmdg2Po6iSGp+u3XiUx0wAL1wCJOMjqT4h0JzVNw
 arWiGcEnHtWsA3pAq6p92u519TexBLMrKH1y8k4uGN7E8ZExEdDM/6FYODvkgCNGZdAYY0Ms2JYRM
 lTICEIaCxU5ld0D/u+kpHg6dLoKWJEYXP3pA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797850563; bh=CSM/trP9po/0rsa63uJFePnQa/dHqDjlCyU43CSgc9x=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=uNWctfKWVO/hOI61iIXqNbQ/nWy
 kS5dldOZCqw+A25iYyRmacs91wF/V51qc4tt1T1831RlijUW68AruFbq1xXArDNHeqqT3kdAGRy7L
 kdDWBNX9U1m7+EwMbpz2rzsqrXqcKuqCsYvOQoP6Nkd6RGWovtWa2Q24pWB2Q0M83mxlna6trGbYC
 NFfukl512xxhiBYMqy2yrVVlamzENs/+SZV6JaN8qi3tUaKPjrUDoQlzP7iSP1+jEbFbVEle2ztVQ
 3Pxq9iBY4YcAGtOmZODAhAv1/4q1cKsJxWrZ3Rcyv4XILKsCmxqoSfBg3CeADrXHzfKKGMsz61rJB
 ASGmxjQ==
X-YMail-OSG: t52rNNEVM1niGN5XYP4eIpq4Ljp.9fxbKDlgxFngnOhChX2nrMeXa3Yo7aejBRJ
 AZGHW_7k6MIyebIvwJvW8ZvkI5Pj7Y0dYX2QCeLW79Stl_3rO.Le.BVHd02POfBwcIzIfn.Wp9Tu
 ZIdH_7dnSUEYziIMSBj6lERl2x6lbybTdU6jG_rWHrEgZZQhXWEHUWAfCZ0ZzhXx1pRb_zrHNLil
 lW6N161DGzkbJRBUYBR1bydsE6vXLb2i1Z2fc2YwR6Y_Fg08y5Or5KStrO8Kv8qGOonEMSCGnbXb
 a4J7_hdz.Ed63TvvY2yrKMqaN6SO6ZobW33wc5Tv4q_fxj_XBCaQ5B6rueNYxpbguH04cDFM0749
 NydyExmGEdihmRgxi9W8xxzXL.l8HrpmIX1FsJgssQ9DzZbqjtJdc7vy4Sv76yTz7BEg.HjLw4Bn
 85.XNcUkAtudMegzO3Md7f__cePuJrNq6lRlSJPwSRpXgdA6nQPzxJacnKt7iMOP5fE_HWbhKS_R
 ZY6xIkNe6E0S2cXWDFiP8nPcPupkWoLNthEeI4bIY3v0B5rs.YvT0rVUV0GhmhpVJTAjRVnmZ3zK
 gaK2NE.jppRvI037roTDwDNBA6WQJTDKruJEM1yQfXYMMauWqqaSbwvEnW_MKWrWP.8vBakzXwg.
 8Y4n8J.cUnlFtiJEIYUsTRYzoNzgwTYKalBptx8TMeOju.N8w7D_DBJvlgOGkOn9DsRcKGzJTg5i
 krt9j10DNaLyBW0fGXZSrWeMyOoleGIVcpHS5yWssZkjueVKMp_GWKqpyKS7y5SuoCRdwp68vbGf
 Syp_wMKitnJFuXuG5gGzg.aRtfyTW2DybuK.KSvHn3e9m.h1yD2vgGRWJPb9nytJWJpQqYS8D.B8
 sVagvnT9qCSIXWkIqV7qq3_GGLsDihL6QSEBcijXwwYnG_Xbz3bV6oz_o14tlfw1ttBPfHTtUaKt
 pYQA.DAJBuOIsfgyYU4BwNqVSxbQ4RxXcp5s1CUDGCFDYKSCpgZV546TkabmDp0kmUozxplfnkm_
 _J1LqgixcdA8NvRgM8_axyTbeqt6jzNt0K_lh7CS93Ux60uQtRjFoKoh8dZe1IGj3LnGmNQEXU5K
 t3qZ.znVd3pjev3zz6s_r6wDIHXTN3vdHz11vNKMHWIOtFaxOZTk2pJ73IHhxpVv_PuBorK___EV
 FDk6LwO7Sn7AFOtERUTh1peTDw_ybFoo55Kipw3cd4cQb7oF52m_mjq0ioq_cRqyAOOzpana9qKN
 PkmVVHzkMOuuV5QJrBzmSVqzbN7DehUi3XjWClvMLDPjP9hPerZxjcyerr8vGs2hfKGKZrNcnMzp
 i83O7BbViDwLujZSuWj2e3cs_VXS0aB0ySg.7_rYe4aGHfnfJF.MtgudI9IItH9cmonDNqu9RD4I
 BZT4nOJBiqAkGBSanmqwDWTOBQCaSuQcalIkn1KDwf9q2MMjtduunx7YUlRcbO.hldnWSakX5oIJ
 O0Im5qyXBhIUPg6g8NHqszP4njCQa.LnC.XgQQiFiUawGJYGQ7RpKSceMlG7bQkmilsD0TjS_h3R
 njSyq4KPP5xOnufeNa.ilOvAEO_toKHou_mN0D3ik2wbznbppwCBqN9IOiOiFOPFllwQAiI4xbWJ
 FmUKrIyL2TDicbVPMJz9tZHzkroVK_dGwTYXb_ZVyJYTtyVkevArlUEXtvGrVjxiuJgZJj_VyxtD
 h_RRb1GA4SJ3i7XZNUGr3OZp9dwDLEhCBjUSKllDhBhXljrv7w9VT3hNzYNRBsoXcHr13cTVUphZ
 JprDn5CMy7AUU1OKhCYzV2dMGFXnUrYQ0_dotByWtoGrp1C_ePuXSgTK4JS_H4mgauf6mf9.N9Tc
 BgJEQYGrUQUxhW0jFYWdIwm84zb69iiRHg6JhwOgPnOdKfZwVXY9Z.JBZkyLFUwOEkTXRCt82dHP
 aHG1ewDXfR35xaYzTBGcSSjm.g7pObchOITSoYUrbOfuQ.HqRhHnNwzxCumpxBJzOOoqKiXXTNq8
 Dlj24N_5I4AVLYmxv0GAFyC3.SZQKfg5..S_LU4Y9k_2WI.UaqV36IOaLAmhMRz4nQ6r6S1IUUUC
 SrRSNF.cSCfw5Z9DGi1enI1Si88_k8qHS5ljmg5poZhvJKV_SCUtIKOtkZUbKvl8.Tg26wtu0GtS
 XO9_aFxTOgrMXjyyNgNc2j0z5AUvW4_riuZ716X2uSEedI6ZJPyemwhhgbHcYuoKaIdLD1HfnlX1
 tpTWDhTjPg2zBu.Ylg5_fk5w3jQH0fawyiEXNjFkLrrWZpxoQQjW4TlsnkUGqTuTIlw--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: e510c858-d7ba-4fc8-a0ed-affc100bad2f
Message-ID: <e96c54f3-4ef2-4942-9789-cbcefbe8b073@aol.com>
Date: Mon, 21 Dec 2026 11:55:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 21/42] xen/riscv: add guest load emulation for trapped
 MMIO accesses
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <21be4f2eb080dde50e18c4d1c948570bdd01e27a.1794562488.git.oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <21be4f2eb080dde50e18c4d1c948570bdd01e27a.1794562488.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d62444/1797850564-BF4DF5FD-A0C1EED1/0/0
X-purgate-type: clean
X-purgate-size: 1237
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13.11.2026 16:48, Oleksii Kurochko wrote:
> Implement emulate_load() on top of the decoding interface introduced by
> the previous patch: fetch the trapped instruction, decode it, dispatch
> the access to a registered MMIO handler via do_mmio(), write the result
> back into the destination register and step over the instruction.
> 
> Xen dispatches MMIO synchronously to an in-hypervisor handler, so unlike
> KVM RISC-V there is no userspace exit/return step and no equivalent of
> the kvm_io_bus_read() / KVM_EXIT_MMIO / kvm_riscv_vcpu_mmio_return()
> split; the result is consumed in place.
> 
> Sign and zero extension are done here rather than in the handlers: a
> shift pair drops whatever lies above the access width in the value read
> and, for a signed load, sign-extends it, so a handler need only report
> the value it read.
> 
> At the moment vINTC is the only backend registered with the MMIO
> dispatch, so in practice this only covers vINTC traps. An access which
> no handler claims currently crashes the domain; injecting an access
> fault into the guest instead is left for later.
> 
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Acked-by: Jan Beulich <jan@xenproject.org>


