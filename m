Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31AC606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=rG+R353K
Received: from list by lists.xenproject.org with outflank-mailman.1551556.1723287 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi4Um-0006yW-Hm; Mon, 28 Dec 2026 06:46:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551556.1723287; Mon, 28 Dec 2026 06:46:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi4Um-0006yP-Dn; Mon, 28 Dec 2026 06:46:12 +0000
Received: by outflank-mailman (input) for mailman id 1551556;
 Mon, 28 Dec 2026 06:46:11 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xi4Ul-0006yJ-Ei
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 06:46:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi4Uk-001KKZ-OA
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 07:46:10 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b32059a-2eae-0a2a0a5409dd-0a2a450bbef4-38
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 07:46:10 +0100
Received: from [74.6.131.125] (helo=sonic311-15.consmr.mail.bf2.yahoo.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3205b1-c87a-0a2a450b0019-4a06837da77b-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 07:46:10 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic311.consmr.mail.bf2.yahoo.com with HTTP; Mon, 28 Dec 2026 06:46:09 +0000
Received: by hermes--production-ir2-7c4859dc89-2g7rg (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 65cdbad14d87954acc45c803865963cf; 
 Mon, 28 Dec 2026 06:46:05 +0000 (UTC)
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
 t=1798440369; bh=DWotRnRLBUbAdzfadw413fwa+R0smsnoXlGJ3rLvBiw=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=rG+R353KRIZfqHbLW7u1fUavzziYJppBLjA8l9Xz6osZowo6uuMJ9KIOT+7dqoq5nN6XWOjdZVH
 sbITODomnf1eXmBh2t8dxEJjZNyHulXyZLC4Hoe6/qKT21dBcaolZUXvztaZ9RnJyXMQl/Ixri0/2
 DnZitpeFRHfsVAaBzFr3eBCIkbWrMB4FItPVZmw77Z0miZmYN9ZZgNrBNINQlfz7WYW241MO8IwFv
 B0v8CQ4JNttKpCdyJROWJy/u8KtLIeYLLmCaGckX4BdaEGMo8x8NQT+iYBC4DNLS2xR5xJSI1DBAZ
 0fR64k9i3uKBzO3p2XMN1PmrT4iWsMi+p6yQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798440369; bh=sqqRgoBUTnUqETTmSuJejGcDLilhamo1Ya3YkmWuaDF=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=NM6UU8d6DBRdSb4b7FYrD74uUzz
 o754CCnH1YEiSVE6vpFOOeD2cXE3jcU4CJkX/SslXMAtY7Ia2Dwy4B2jXMQOfPRlbhORNA9cFSXzt
 XLvOFm6wN2MpAxHRW1+BqRyk+KCs0/lqsHVMj3ST5uRMmcRiFU0DTjYDygyvzX4TXL7gxKLvqNXgb
 ooF58ssJjS5R2pbCQtU9Eh0QpnVKW/8Up4hxJfcjM7K167Or5Iam2hJ/nIs1tA5JTYLhfrWtBiZ/Z
 aV8mDRcu06B438OFFBtMN5kSd3BkFEJo47Z2gwROyxVgRjy0DMoQhxFDvuPOCSCB3Z+i4UUMCvPEj
 fn1cNDg==
X-YMail-OSG: MXldd14VM1k5HR9QZRQuMeXq5sFlmautK7PX069FY61.ZA0d2MEFZ85yXW.YLlQ
 x_7jUpxPylN6XY2OaA8STsI0_j9nq4gdz0ESpOCa8N0567xjVuOdmfKXV4v36V0bOm3d1vF1Osfd
 gfGz3hZkjKdvflTBUK7sp9F61zQeefdPihEErtMXHQPvXOg6qex.zocuR7sHT3K5wnI0LGATU.rC
 jqAyGRonSezjv7uMMJohPWyJR3QHisQMva4SIZzLdLwFsmSzfXWaoydolZxLt16ZsTp4hfLfRmGb
 ITUmDnIxERU0gRc0eef6uh1Qm_QRtT1j811TGvAzLj9MyG90EM3Ce36MLPofILlXhMLVn_7uSojk
 eM..JBljwMOxTbt2uniiA_nbT6hi89mG8LrBXng0Z2PY391d.jHLRN2K4ID1aRO._ueqHh7NO48b
 0bBJkicSI3YdUSnqMumudfIXzSgHYFiNIZuIaqGs7MTGPGgy8h5bMG1BnPgHPhM78bwwRUmwYyu0
 ukT7tKrJgICynjXe3QCYZsdE_8xRFOy5xZ48T26FVDtYtP.svQR.cc3bCNFBO5Ck9LFg01hwonCu
 FvgPp_0A1mtHIYx_k_hqkvSLiguSf.whO0ZchN5uBqNyrNxe4O9y3CjL2V2P4Y9O5Tbxl5yWXgaW
 8sdtH_Oo1rmhnDU2WbD3jIl6O7WGW9213od3QhOI7Q2PyqP8PWlFnHjF11axED9sh4B6kqpCf4XG
 SqPB4_ta5rD.Dxt1ubdG4xKna1TOtOS01i6JjfM.x6eJuUCUMuR91XMYYAD7VQhlrdlUceQKBc.f
 kn38NhO.SlPgTbbnCEXCwjqTLECcURjV6wXipZsdefNWm25CR3yOOa1DHSTLstTZwd6z7lnENRdW
 EqFCE2_RIvFvS1CfEzlFY_F0qMo6WLqIHvJuYdj.PloOun8tQipPhpVvexAwUvFFkfzyeal4eDnr
 JEpmB1U7FbVVAkueJHZSVoAyfgK8pH_44DYqILQ4KRu_uPnlqm_jx.cZqcYyAbQBuShVwEfa5qNS
 IaJXvzHlnvjpxUI2X2XJLi9DWl10JgM_.NGH7KPgPszkCmaeFVwUjpiDxwwvKEbMUHZBK8L_wklp
 Q6yzZedGggl4naWjJ0HO3OQn1bK4n0cCudJlctrukqIVw4Jt6Nr3K2JhcTMxlKvCZZKnkwy_0YIv
 2Z1C6TW9gx0Bg15amaLznkaWsTWQPYToY0Sf8xmLR5kVrEE3YXkln3F85SUR6naCn_cBvXh49B6w
 gbhJqjJLstMbIKH.qsz8NWzyT6Mgf71Sk1uNSic6R5RdL5QYxSTUIZteJi0caV53P9ULduogmaZm
 pStTPeBj7vaPvinWMREAtInHRjgIV7wOD3wmjjAYjlnpddlMFyWcuHLvNLwP8xGjQNdo.lZXiwjA
 ylMXxVfBVFDVfSDUf5tOfm7UgeuYtbXDyNFAloB0_J3RzHp9ib2seqF_rrOf0NxQYRg0g2Z_kcXA
 gKNYHvlit1AekIoJdVVDBuWJ6cnDlcwG9SPtDpgVTLkQqao8kYlvogXko6P8YWnMKuVZmqmwNkpE
 1GB63uHnPnFe126OQIzM90wNPf4YoPaqNMcSGDalw.yRoPkbyOlWZKylEIiZo4FCFV6UDOY9.K46
 rbk0627ys6o.89Ivvt1FGaqHi6baNg5Z7VYMAnDM4Fd9w_NzfS.aXZEXCKTsls7Gm9t7XLZevq6.
 2dlVX0hwumuOizY9CIYFa6g3ED5JIzvrBnJV8B6zHDJpTeogspleucvoYvEjhE6SQi3iHEDZObCZ
 IFZvmhDwJtyh.A7ECpk.2ucGCfwwl2BSy3xxFkVIDgoaxhQjXU_w.yFPh12bk_thCpsEwFl5S4FG
 X3.CnGHrejIuadQ1BwVBxGhykp3NpRSY7eE77mGtYzO98NUMQSBals1nAGjP6eVC50UAHmEhnDg9
 Y9iQ7IDyCXJGbaEMgRUwcfqW6aZNwUhsB__3TmCbrR_OkZ3.Kqu2KqVZJGJgEgNqvAi5skfFP73N
 hya4xbqwVMSwdpk3zfWJyc6wXjPuMwBWeATBp8UYwFLCq0QHhJxWPvGxvXfaqBpRPK0U.EHnqYTw
 7S8HRQjJgMXJ3aOuAJM9ioDSMlhVLj2o3W6d0pF23ptKzVSjsH_uRQM3l6rnsiiWGwGvo1frH_TL
 1EbdeJWe6dfVjhrYxM7kGoo7xpCLrv5i62wMEacWiFaj_vcSUH2y9D0fVIJRWgCNyG.Oaxw6m_Vp
 7R.VDR2CwHgFEgWVTIrSV_HBs8xpewJcFUZnpWQVUKR4FreRnpA--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: d67d23b4-a16a-416a-b1b6-977465c41885
Message-ID: <1a52cba6-dccc-4995-92f7-4db316685837@aol.com>
Date: Mon, 28 Dec 2026 07:46:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/livepatch: Reject duplicate old_addr within a payload
To: Ryo Takakura <takakura@valinux.co.jp>
Cc: roger.pau@amd.com, ross.lagerwall@citrix.com,
 xen-devel@lists.xenproject.org
References: <20261228003909.16873-1-takakura@valinux.co.jp>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261228003909.16873-1-takakura@valinux.co.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-42698a/1798440370-73D6064D-AFBA36B4/0/0
X-purgate-type: clean
X-purgate-size: 1140
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 28.12.2026 01:39, Ryo Takakura wrote:
> @@ -728,6 +728,16 @@ static int prepare_payload(struct payload *payload,
>              if ( rc )
>                  return rc;
>  
> +            for ( j = 0; j < i; j++ )
> +            {
> +                if ( f->old_addr == funcs[j].old_addr )
> +                {
> +                    printk(XENLOG_ERR LIVEPATCH "%s: The payload contains duplicating address\n",
> +                           elf->name);
This is checking a special case, while leaving the more general one
(overlap without exactly matching address) alone. I'm not sure this
is overly helpful.

Further, for this kind of error message I think it would help if some
indication as to the specific conflict (address and/or name) would
also be logged.

Finally, nit: Formatting-wise imo this would be better as

                   printk(XENLOG_ERR LIVEPATCH
                          "%s: payload contains duplicate address ...\n",
                          elf->name, ...);

Yes, we allow format strings to go past the 80-cols limit, but what
can be done to avoid that should (imo) be done.

Jan

