Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38144606A333
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=DhRCIdz7
Received: from list by lists.xenproject.org with outflank-mailman.1545244.1720357 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg1Z5-0000xx-52; Tue, 22 Dec 2026 15:14:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545244.1720357; Tue, 22 Dec 2026 15:14:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg1Z5-0000xq-2P; Tue, 22 Dec 2026 15:14:11 +0000
Received: by outflank-mailman (input) for mailman id 1545244;
 Tue, 22 Dec 2026 15:14:10 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xg1Z3-0000xk-V3
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:14:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg1Z3-00DGc2-7w
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 16:14:09 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a93bc-bab6-0a2a0a5309dd-0a2a450cdb22-12
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 16:14:09 +0100
Received: from [74.6.132.123] (helo=sonic314-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a93c0-f479-0a2a450c0019-4a06847b86d5-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 16:14:09 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic314.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 15:13:51 +0000
Received: by hermes--production-ir2-7c4859dc89-jz229 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID dc05cbd391bf4ec65ad6b830f21958cf; 
 Tue, 22 Dec 2026 15:13:48 +0000 (UTC)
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
 t=1797952431; bh=0vjT/rJUY2LUbcdYob55eGmLvj+VT1X7S2DKDiuLwqw=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=DhRCIdz7tc0LfIWVv3n+Su4oRtyTAdl+6Pdufn95KXsKu9ztAT+FQvzFREUvctnIwSwxAKGjfEq
 Gjq/KuTZa6XBGarRZ0bT3uC/4X53RVySP+Gx9bOp2VbmQJMTabRW6tw1uxxoR5I69ecvJSQyJhJWy
 ZYFtR93wq530I8tTP/wCuf4+79kwPIvkvjrmxVlnJTdVcwPRkCLAZWDIGs+2acoi6tLV+TJnKZpuv
 36vDSscKxKnI6OG72DT6lREYh2E2D2CpNIocu0Uur7/v8HJrCMxi/H/3QKeTSHbyXOnQ/NEkekmo+
 f6KBU8H2HYeAfssR6wcbKMEUP1RClNGS5i1w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797952431; bh=jMTriqLtRyDtOnymp5MMbMibhcWw+tsCE12zYvZzt/H=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=NIm/YF3JN1TkIY8tATAGYCgghqZ
 ToXrtNdF8geXspshhpOxNYdiBv8FlaJvxBZAPAheVj7au1RqJlrn0ssGci+yY5vqUERpnOQl2kr4B
 VbfGF+eq7nlCBRi07lCMk23mRLvuSWcc0ex1RbbEpFXgg5xfSJDUMfjdZfyrJdhysl/iV1n8T36sj
 TVsYlTkhB2h82vVp0gqfWIAzVsjooNy05EIQYdMmdnSgQ5WF1RzY7ph3Ghbz3QynqMtnOWamXly+T
 cIltty4bcTY4uk5sGbRu3gwsDK0griIgC3C3rY5ytlshlbXMGWC5am52HOPFI/TwQ76ucdsntrWBY
 P+JqZ5Q==
X-YMail-OSG: rTV422cVM1l5Jaiv24BwvDp0QVs_8aUNJ55Ahq3_F92OQZovoNmz_Rds8zPzqVu
 dVgHKepZE2TT8j9TdNbsHYyraVNEBrKcUGOYEpnDRCExBbZS.YoquNndnFuvgovR4jfU9zSarvkl
 OqWmgJdMps.Nd83KluutkaDHRpFfpayHgr3bj6HbVQDlg7KiCWMzzXPA1sGFZ7n.gQRPNigyPZ4S
 uv9wNBvneA8Tr0Q2vgTPyVfOdM81hZR3QXGc5h_GWVfVOPwzaAJj7bmZgJv4fxEGFIYAJeuFFtKC
 R0jsJeB1s_JRxiSW.E47JRJcHiLUb3uHDAl2gH9oCmk4tNWxcnaMlJYA9shGf9huZxyXW40i_l5E
 TrGYjiyNTgPiHsIo700mhtA0i0dKsTI45zQcngTWzU5BPdhLspCMQwvIxmrks0sMxK.XxeY5LSyT
 R8YFbY_9WU9li5vrcuwRiQZiRm6jYIed7QvhGMuzWOoB2S6SytCpDp9B1ZUStooEwz5YTHn0Ls8Y
 wFgN6rmeaPmMWa1eRsbINTbIJpJoixssM79XjoH.UUjEtEDTj0THIGN7giBBg.UxVhTf2NRlTJco
 KE.kLjr8mPFS4b2CtNZi_eudO5ZGk_UVK0gAPflQaNPssWiJR9sUlX3ZMWnj4imtCUlMher3H7K3
 fK59WporjHxIDlxYDzpdnjYIqGq45XdMZjJvB6EwBbkDOVfmHt0oPB.vFLxh21lr9GBnXa4LCjta
 6XgJ2E7gho1jjOB2q5hgWMB0XotacCUnZ5QagAzYFnzWTc8Z11ePhjmhYq2uQAl95MqkvKgkmZjO
 2rdBW8HV5zLm7VdNFgfMmxoQaugNEPcTy0qKpZfvKSe85G7ymgo7yMM3jzwkbYnk3u1A6_FXzZnC
 gcyEokt7PF2rDAXeTcfmiyw6_Lkv97Nim6zePotrtfvrpK2VOJ0X5pqc57mZpfIl7247jrNbM_XA
 OHcdlxlmQiBHIL.nrYBQkWjHPE599pGNw54OE5T5wvldn9xxCE88SZtMuKC.tygKGSG9yyxYnyD9
 rdMoADznUCygAVf68Gq1ZZQdvglUSSzbL86RvQE3qN0xmg8KMalEVw1TIl7zE9wW9fYO63dTGzT2
 YPpAa6LmjlwkYAM4qX7WOqwNBZCyYc5o1tw12OGAhzcDCKToPKeOhC4W0RBM92tTBqJP1eyrQZ31
 GjLdaYaxnxDO7o8NR7F7Vuv0OmriZDvhuO9EMQU0C6HH1CkaawMwjeMz9Cn.w092MWW16euoYFrN
 VU0JROPqFwD8a9gwce.uXVJuDwcB5Q71XkwMTZ62WqheT8fZanuecxYUuaI.HPrEjPy9kOZuNyo9
 fm6kDIYujw_Cc1S_vZD4UvI1NZjIDm.C3R4mZQX9GprkTOlKJYEt183nEkMcX1I79zpfBq_czD8g
 PF_Qs33uWJ3KjvkB515etL1OqcCSG9Y4S6gNvzdqCnoNUSNygeMOWzUVBwqTQBGW20Fciq0WEeq2
 lXVxb_nbtW4tRJfhv298Kjq34z8a1rVMQgtU1smA3GmRDokeDJypev29SKfZd0hGQGFAXUibBrkv
 DfrvK0W_Dr7vM7s145QNGCWr_0weS0ttQbYuMWKoXaibUz69narfgK_EpxIamVnK6NTWCeqNdIIL
 2j_cWhIKeQh4JL3vytDY0GME.eHiCyLLGAcDHPcfYjgXWmK2WzKsLwOk2BKtlo6pbFMW7oMcueIR
 UKNetJtQu1M4pz8wj9VprCOA1flLFiyCdXpd13QBEa5mgKsXsuhFf2ubc4Kxs.yqJyH8CuvnJb90
 d3gzwKq3oA6Sd6ixw3jDf5Z.q6otcz7xUVBX0dt2iPUWcWiMR5QIpOv3nPbgZohyuwvu7xp9XzZC
 QYqyvZu4n7QvwHKg9er4hQwST7WspmEQc5C1zWO62x_xlPHHXSyRV.ur1sBCBdsBbaeAIkxkahUy
 bHCzwK38Ia_kmqQHMtTNxg_SbG9c0L.JX5Pd24j5onhbCgURrmzuVfmFiT50lahTLDEEjdnrYGYL
 M2hMYpIcJwB4ts2NfIObUg9COsV6kKrkEq_KDHD1ADm7bEtR8TpD8bV_1PAcahpQ45TZrNLnq2hA
 pm0JpVybJCAbuFoBPT.VgcjlepCmZeeB10jum_Vkw4ht6xIykFkWAiiQKx_bTD_Hy_b7CHU8v7Tz
 IKzpFXNBKCCdJnikA5vGLnkM2gSQ9XIXqt_tZIEZsPjXyDeU6VG55CkCQN9YPabx5__IHNRiQOcw
 .CH2dcP1L2N2GEnfEUVchNvG42ctXchHcyJBKLUdHV3eqy1ngYqdhauUfq.sQNw7g7g--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 0a7d065c-51d0-47a3-a5b4-3416e0f4c489
Message-ID: <83b0f5ab-8a74-46a0-96af-bac2232a93df@aol.com>
Date: Tue, 22 Dec 2026 16:13:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 32/42] xen/riscv: remap interrupts to new IMSIC VS-file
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
 <cd42546d29e683f0aa0cab44f0ec5622f48075c0.1794562488.git.oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <cd42546d29e683f0aa0cab44f0ec5622f48075c0.1794562488.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d25034/1797952449-768DDA5B-161C30D1/0/0
X-purgate-type: clean
X-purgate-size: 854
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13.11.2026 16:48, Oleksii Kurochko wrote:
> @@ -1101,9 +1188,17 @@ static bool imsic_vsfile_needs_move(const struct vcpu *v)
>  void imsic_migrate_vcpu(struct vcpu *v)
>  {
>      ASSERT(v == current);
> +    ASSERT(!local_irq_is_enabled());
>  
>      if ( !imsic_vsfile_needs_move(v) )
>          return;
>  
> -    BUG_ON("unimplemented");
> +    /*
> +     * The move maps the new file into the guest's G-stage, which takes the
> +     * p2m lock, and sends IPIs to the pCPU owning the old file: both need
> +     * IRQs enabled.
> +     */
> +    local_irq_enable();
> +    imsic_vsfile_move(v);
> +    local_irq_disable();
>  }

The comment explains why IRQs need enabling, but neither it nor the description
(afaict) make clear why that's safe to do: The caller may expect interrupts to
be continuously disabled.

Jan

