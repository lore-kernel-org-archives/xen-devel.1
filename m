Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80941606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 09:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=BvnnU2kA
Received: from list by lists.xenproject.org with outflank-mailman.1551616.1723323 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi6mv-0002nC-JJ; Mon, 28 Dec 2026 09:13:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551616.1723323; Mon, 28 Dec 2026 09:13:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi6mv-0002n5-Gi; Mon, 28 Dec 2026 09:13:05 +0000
Received: by outflank-mailman (input) for mailman id 1551616;
 Mon, 28 Dec 2026 09:13:04 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xi6mu-0002mz-EZ
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 09:13:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi6mt-006qxk-9m
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 10:13:03 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b32281c-2eae-0a2a0a5409dd-0a2a450cc818-8
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 10:13:02 +0100
Received: from [74.6.131.40] (helo=sonic303-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b32281d-f479-0a2a450c0019-4a0683289f4d-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 10:13:02 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic303.consmr.mail.bf2.yahoo.com with HTTP; Mon, 28 Dec 2026 09:13:01 +0000
Received: by hermes--production-ir2-7c4859dc89-nqpvs (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 6996a3341d9159cd94b0557a33143183; 
 Mon, 28 Dec 2026 09:12:58 +0000 (UTC)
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
 t=1798449181; bh=NlTalCTcK3+R1i+NrJqddv7ZijncTbNXBlSvRA9wlYc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=BvnnU2kADmF7aJr/EW8ulE62AGWuG+7O1e+bK6i13Ha3nbWYPSTQ7mcbw25SJgBDgvG8u0ZFbnu
 jBLRnoJt2xiS+ldCsIFritaPCvf/ZzoO084UjshGgvKtPhE27c1delU3YI9BMMZSmoxY0FEbD+pTL
 bdR9uKzsl8NQdAFpDBv5mdnoujetbvVVLbPJpwAjz4C3BZj3cJv+qHyyIMIqzyfly3A70kju1zJSI
 J4gUVB4bERCRe9Vff5aYe7Zd3XyuDlm+lEpwerTFGEmyX7uROaG3ipJyMkCPbHe3z2VG0pV34ziD9
 5PFnOcHC4cdnUUPIL4QtxXVnk4s0m5z1/2jw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798449181; bh=EF0kaMUBfww6L9DPJ28IV9U1PsVD+lYdFQcP7Qg3T/5=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=PjreVPk3GnNMVse9bysFtDmAsYI
 tKZVPiP6ufL4PvjnUdEcbT0khLXiwaSZXHNxzO80krvN+ulQe92cnim4wfDSZi8lLYKQMCGNlhpAG
 myXJohASZP0dOiwzCm0ScM1K86APFPgZu5aiXp4EpNWULstNrVz/VMeHDj7DYkbaCIXvfB6EiwVxk
 XCEX/BzGu2OecvZyAHkmSBWDnQA4fl7jfRmB7vYgH5uoaLWzu10fLmMxrGwi2LeiXQYr7/e0FaO4M
 8T+NasJtqBllPPcIZNg1BMdKdkrW+OJf6pxpeGGm+0LaT0TrZ+/BFY79owePjyW2GSrcibjOLtPKB
 rqxNHWA==
X-YMail-OSG: dHdbbYEVM1n96NFdBSe5Tz7b91uoDrO7BjHvX2fT4_Cch9.M9EkBHdhUxpMPKWI
 sFuCMqUjqeoNFAYm6tEMaODZau_T5DWGmDd6r2dj0Iwc0KpM_HgDWtXMRdENSZxQvX5feaQB.bT6
 etS0msITiJTWtOK7vQA0wl.StLXj6TfxaGrLc6AE6pZ.DYYnS4xz3PB0HrQ98eAXOw4h96n2d5Tg
 5.wVIo3QS.izhhU_OsaCiSK7fRAu1aEGVwdtYqr.SU8SVNr8KuJE5yLpVdOnuHlc6sIVGVPZHXI5
 CQ1I0YNvjO7mSwuh6viNXmungGen36AERAQ.lNRkvdIM6hxxf8KQyn2ZYIip0VWc2X80L2Y2YdjD
 xHWUUVk0jY3WbBjH_LsoSpoMYayCCMtIgNl99VVtAn06ze.qsFdUTO09xK9xfvFMHD.PnPoT22TA
 HfSc8YW_XPSq6V69HqpG81DOgLysNCjHRzrnylUAXY4d7EXuvyHWaYT1.cambkTVsQwFLRbz11LE
 5SrWKEXoZubNOZtt298OGfmrnaKRgYfHC.7an68BJCeIG32_UOZNpaWwOHxJDYzrlk1o_ZU8Kxbx
 5OyjirE3_uGsJDFlHkEj5_Sn0lQ_AINOTMERIC2Bqjwy7jzlMH7ACxUE7Ltuad2_IMo63zyxa2x2
 sQSnSb4fA9US3bY0RcXdhTZGFvAnGorJrerwF.GVNhDW5nZ5974_wVbz_2gFJN4ctkiJJmzlbss5
 IgjHarVufLG9Zhv4V302Ug42ndpvftXkoI78.o2hwfnhE_i5A2aZneV7nI_LIWJh_XmNjRbqp084
 D_GouXeKVTzHMCC29bmnyDtXhQxoxATH8ViI4vQEeirzmXgJIEA2gECkufpTCF0fgSfswKRRPI03
 S.GpJ6rKCGv4NBZ4Z826wYHVODBp4sFjTAXiCLtPfUnq5vvQVxmvjEJ7aBR6y1cTBTdpPgj1QAAW
 gz1EnRtQcsMNxNJxr_RpRI5KwZZbpdK4T0td8d.FxQQ5.e926HvVm2TizgxrSjk7E8ea8rC95K1o
 kwzBP_PlTJd.QoGNrcxgiMbb7EEY.ijanjqVyhpqyW71i339ipa8v.gQNf579B7k8GbSU1gZ2z70
 7U2mHSfRm618mx2T3pwgSZfooVi7muC2mm4VwB.7v9VrBvxepegxF0C_qj4bnXQACwumhAeUKY_N
 PdR7087cEviqC2VhyKUF2my2fFpPwP.66SKzS5qj97zQ4OUFkjRWu6mBBrrHM4WHK17KvJn.Q1Hh
 MkxpGrRhWrFpvJkc8p2ysc9HuPCt9.0dTH383IChUPjfGKpm1xjbuaNFq8KhyAgpslMaUr86q2GV
 AuD9zEp1iY3KDTEBWnpFi20kyGQGsQDmpn0QnMvl.6gBYxAJc6KXoxV0oL7hwbuLWGzh2aQe1B1t
 TmYHjHnRYvoqsZPwX5F_OwlHvMvLr7CBQNFDJQYbVdDK_k5d.1LIsB9Qq8WzUcpNM4vdTf4WROcA
 EueX_StqxCkteej6ZB6UEiqQb_5MkLYOZ2QX3og1przG2OFBD2fpyTVBMpdnj9KGg5W_q2_OI2A2
 iARcAjIfgUWlXph1GgUUadq7stPbtWdHQH7sWRKFf9NT1O05OlmLK9JH6867tHcucwz2mzX68mYJ
 2VEekxRmq8efkKolqLg.84JW3j0UaSr0xpp.nBtOZlY0kMylFUNC00J63MS.v6ICdIpIONWN4J46
 uZoilXT5zsnIlcRGMKYp.rNLv415a1zwA0d3OryPqzSEiDIOHJCuIZSAvKwbGAoP8968Q3axKeSU
 mhitxJdkNu7xXxsBD.86IjRbd15jlIYixxA4UNjjEVYQ99wNJtzWxFErpHIjdAaRPynAEjCr4pGR
 wHaWq7jAk_3w7AEFYIoueKp_i6p8Zas3jx7nKo.TgqoAGW.g6Fw1u0D42p_2BfFoL5I.tNYehZsN
 ZhZhTbPPDoqc6.Z0F_pIQVIKsT94qghSOMUFpz7fHMx752C.sxtLRy_F2RA7O_Yjcq5GGZfe_u5Z
 Eb7sMua1dbEQnee15EPgtnb5BbRp9izNZ_joZXH7kmuD5fILffDYm7aycagWhkpFNqjievTdxo7a
 _C.5KItanzZjePhEjvMOaRS7j7QADRd_nAIJf4GOjP_nzr3DmBRKZNMdBZF8yljTuOSBiSN9j3ks
 jxGCtwK_fKcj7naX16JOgeslKbAI3.EPQIG_pJ1rRUGegD1gkc9.RIYRWAfl2cpgI.L4WoEORAvp
 SJf_swP4L2j6FTNoh7L_MljMitiBCaFGiAK1CqIi0GBIUgl9w2lJipA--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 3978a89b-6ad8-4874-88f9-a30556a77799
Message-ID: <a2f94f74-d05e-45f4-974f-03fbb151aa1a@aol.com>
Date: Mon, 28 Dec 2026 10:12:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/passthrough: validate PCI device and INTx bounds in
 pt_irq_{create,destroy}_bind
To: JAYESH V URK24CO2018 <jayeshv@karunya.edu.in>
Cc: roger.pau@amd.com, xen-devel@lists.xenproject.org
References: <CAN2dBo31KDQrwi8rFfQQg7TxjKeposTAjD8pNi0Hvr9MX4nsAA@mail.gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <CAN2dBo31KDQrwi8rFfQQg7TxjKeposTAjD8pNi0Hvr9MX4nsAA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d25034/1798449182-52530A5B-87AAEBA1/0/0
X-purgate-type: clean
X-purgate-size: 1665
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25.12.2026 18:09, JAYESH V URK24CO2018 wrote:
> pt_irq_create_bind() and pt_irq_destroy_bind() previously accepted
> device >= 32 or intx >= 4 on PT_IRQ_TYPE_PCI / PT_IRQ_TYPE_MSI_TRANSLATE
> binds when hvm_irq_dpci is set. While hvm_pci_intx_gsi() and
> hvm_pci_intx_link() mask their outputs,

With this, why would ...

> @@ -644,11 +651,19 @@ int pt_irq_destroy_bind(
>          unsigned int bus = pt_irq_bind->u.pci.bus;
>          unsigned int device = pt_irq_bind->u.pci.device;
>          unsigned int intx = pt_irq_bind->u.pci.intx;
> -        unsigned int guest_gsi = hvm_pci_intx_gsi(device, intx);
> -        unsigned int link = hvm_pci_intx_link(device, intx);
> +        unsigned int guest_gsi, link;

... this movement of the assignments be necessary? Furthermore, with the
create side change in place, ...

>          struct hvm_girq_dpci_mapping *girq;
>          struct dev_intx_gsi_link *digl, *tmp;
> 
> +        if ( device >= 32 || intx >= 4 )
> +        {
> +            write_unlock(&d->event_lock);
> +            return -EINVAL;
> +        }
> +
> +        guest_gsi = hvm_pci_intx_gsi(device, intx);
> +        link = hvm_pci_intx_link(device, intx);
> +
>          list_for_each_entry ( girq, &hvm_irq_dpci->girq[guest_gsi], list )
>          {
>              if ( girq->bus         == bus &&
... is any change needed here at all? This loop will not find a match for
out-of-bounds inputs, so -EINVAL will be returned anyway, won't it? If
you agree, I'll be happy to make adjustments while committing. I might
also change >= 32 / >= 4 to > 31 / > 3, to better match what we have
elsewhere.

Jan

