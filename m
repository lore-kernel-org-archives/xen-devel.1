Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372A7606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 15:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=rz0o2+Vg
Received: from list by lists.xenproject.org with outflank-mailman.1553710.1724961 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjINR-0004Ju-P0; Thu, 31 Dec 2026 15:47:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553710.1724961; Thu, 31 Dec 2026 15:47:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjINR-0004Jn-L9; Thu, 31 Dec 2026 15:47:41 +0000
Received: by outflank-mailman (input) for mailman id 1553710;
 Thu, 31 Dec 2026 15:47:40 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xjINQ-0004JH-Fe
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 15:47:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjINP-005smV-SU
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 16:47:39 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b367917-8faa-0a2a0a5109dd-0a2a4502b352-8
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 16:47:39 +0100
Received: from [74.6.134.41] (helo=sonic307-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b36791a-4900-0a2a45020019-4a068629957f-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 16:47:39 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic307.consmr.mail.bf2.yahoo.com with HTTP; Thu, 31 Dec 2026 15:47:38 +0000
Received: by hermes--production-ir2-7c4859dc89-nqpvs (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID e6fcc0287e3b3f5e3ed361d1078a6c8d; 
 Thu, 31 Dec 2026 15:47:33 +0000 (UTC)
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
 t=1798732058; bh=i2ke88ThcyDlnNqLamCTgcgCV8j4VUS3wCnkmfwYLEQ=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=rz0o2+VgxTuaiYGRJwR0OyoAGa4cwqdWRWY94x2+73lkmqlpQ4M0DHQHPgTnxqSyFpyoJhnatKc
 YQaqP2veKh2NzjQLrceprZWy5fWySZJDEbn1SARMxbuZL4fY0oWb9JEFdiub96zixweKRM6iRRiU1
 /JJMXSq4X2xoG8B3LLv/W/OEmRqGdq49wCAXdeP84AP44OBUKa2552DVwB5QK/Z+pMqoqF/8LUNhJ
 r2AhkpmMUzwFNfED/dmqhQmE80QLE/tLtWtNJ0lmeNnQ29Q7z3uKAWtIl155buL/NJF0DJjExEoxH
 XXJVp3fx+8URQNqKiyfb4WJ7JfATBbkxqR4g==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798732058; bh=ALJPLzZr+SJtrYVOdIt2ESO6Eb9JeSjJHh2a+KT9Yo7=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=ES8kHkdJaNztptXJJNfNKPyt/Rt
 jKcL2K4HaZvkpVfsWxkXJ+andOmVsCRTUOH2Kk/UA18bf4hoMegNsv8aVcSTYMo15ClTn+NQb9moy
 4f4jtB98VGfgzSNeBlqmnf81bfjFJqs+OTX3qhx09oi71e+h/Q6gmMIX8gPf0KFkqXvxP5GEBpl1e
 0cM2voGgAqFbFuNJRy3KqdJfPH/CnXLmESbUDnq2UVV6FG/MK/WT1132iE/Dbh8X48CUY+muJuXSI
 wWe24+8PuLmapqw0fQv55ci+7K16gnDc8bogZY6uxWkkFv9HMiShxKr6Y7q53aitbY40Q2l4EQQSd
 ewcEDnQ==
X-YMail-OSG: povzNIMVM1kh1JEWWHR9vHJUPgvy0hjA1vT.mdVUE87R93gEOnp_H3IW4_zRLqG
 8Q55JlOaUpxMGsEZMMjm08zH92e8PmQI6UxXTK1awMhPQbLBoPE25eyWcjuTq4kHrfkmvQ.QsFV4
 0zMLoZEhafiec0Q_1XfBT6NVYmCZrlRfK0uklItMME.TkxW05UkryKJk1KkKPfEkoq5v8dfxgbS9
 2KO7supa6Fhv8Zk3_u_mkLCDOtCxeiNRDBH3FVZ2RqoInw1rfA6uSR2knoSKB.FoETdPAzsyt.GN
 EFXksaJz501MEDOWbbdCPk2dhWKdAY2M5X3dZwZh8RBhIWLxOVt8QjM.xmWza3M3TFh0759iJzwz
 nT9lcc6MACwTxkBJH6GBZpZ.3nKNKBfDC6qtX2TDUUSRc.63uDpjLeBmn1Zse6Kqhuo53XGSKKhT
 5.ou.CwucQo.eRJcLLFarw7ghbvqOUQZ4E13Pmc__ZeGmL7aZUtb36bY4Z2uBqyFAxQy14h15y6o
 gFf3yx2hunmKKZCqiS92oeew2iFR84zHQYmogCpJT9rdkfSpefvzzg9OMKGyu3BwMunLuRAkvkeG
 mHSZ8rHG5Wjpy5iSDygkyVBeFcQ1FAI_4Zccabgi9hLRGz9bZtqlCVd_d7P.26.YexmPpJZHOU3I
 7OMd5_aaQjAFz_0_0g8eIkDqtN.r0X13OTzLExdNhTfDrVnEvoZ3j2GkMY5heAbJnCiebAWYXmf0
 9egOqi2MV8jElYXpVM0jz2fTvdPIfa.khoeTJxFtpQDCDoxNcyDFbb67_tSXYYXMV6m9_rEWTm8e
 nOra9_GAQZar3w2hJ3mrbfea_7Qx43WR0jYhF7r7ImvbxhuLHOYRxuRYuCaB_wMJlJ3i5fxoZWtx
 o1Gq8R0f3_5UbwJru9Cz6cvXVUTLI.tPzXHDTYgp1X7au66EzrCnIAkNaT5aoT2e5oNe10zpGpR8
 50kR8UjaMYv9QVI8pjxjKmzsZmEdzTbw8.whToF35k.bxbW912qF2M7.Mpfl8A0api0fFv440LF1
 uNjw2E18oxoWA3ml7ng.hNuB07hZy_xzcvtas1sMej1tuQrzJGYlAPlxJelvOiWt._Q_BheFuWu_
 RMAkYdRupF7pzIWJKBs3iO.sV7ERoE0Op67_rNyfC1ozSBYUCIkrvUnb2LMPKc1L0qRYiTRreZno
 JieXHdTmDPS2BQp8sNaQweGm2yI3XiNwXFJlJijgC5QTwb54K1H_MdWnTdcctabkMBebfJmLC2gH
 5Ix7pELLoVnlCyvl1M3hV_Y6B.zJ0BH5VKbA.xkwWJuAQh5bmhC984f0URgA3SHuoxuGHdvgmvIR
 Zn.KPryFDgM5GQnFP1jHtqumcAA2dvW7xH949yotbH3pde4RnKBi1g.veifH3EzBTaK1eSoAAI7O
 Ik7tOq_NdyJRpaCGvPvdIt5XQOR8aqDGI6KY1Z2q2F7DRynrEuFJ3l6iE6k5z3pMwRkg_sMu3vJZ
 1cAo2j3XyUgY7tklG1vbiiBSMoaAcNFT90S8FbC3r9XzozDPJHjQwyDsWhHUsBAwbbhPzUA4C556
 BbkQ_g7jN0fV3SFHH5CJ0zZ_YPksxLg35R8BZTHTAX64CZTkbqOnk3_CyyCNl5yGfUFJvfDkWadv
 LM5LrrhSBYxXUrNhBMLcKNQHcI8mQxbSNKrcmxqrwr2Y4kHIqm1m3_qX6lw4KS5kfF9lv9k7I5yw
 JheKDfqIOdcNnNigxx2I9QK0cLXEIszWJ16h0zJHjHWLHY_xB2sBJ91bncGB2b3v8XB6jRD1v1wG
 sd0XBV_WRHHg5reZYCY1_4dgo_Qkf3nsXgQmJPGBNk5uUk_y1On92f1uLNLu1u4OXHVp.s9kLYcX
 ajbBeKw3WUdR4nbHtNhFLZvFbNnPL4JnuYhfud9AcQLHzZ9iSVXDLXRrgVhMeT4QhrlhwFkOp4jB
 uFeCoU7WqAkCXRcUwq3GRqFlQkXJaR9tBO45ZGWV7LcLz3_ZB7.ytTLT6YSj9DyvddPcy3wzxZbe
 29IKXLz9VYC28hT_e66zvxFei0u31goBLpDwLzAqGwqJVpsGHlkGfRajUh5GyVVnLMr29jnMh9nF
 Q1aWJ1VAQbVykN7aMT1dLBzNVYVIq.ev1zuoWkMiRXRZmSr.zVTGrh1Un2KflUm2IcPqy6XE5Mun
 BjSf0u6.aLOB6OXOXrwm_ETpCIkRRrJaZLZqQcqfudrn4nDA.Xqr6T0dqBNgzxp7.H5hjqphA.cn
 TQU1owHn2NNu87SVyAq5IhrDP6DnVW9.qjLOnKc_p6yAC0kTov1FzRGqbZzifIfYtFtkR3g--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 6609d361-cd2c-4c62-b145-42c3acbabb1a
Message-ID: <4621108d-546a-4a37-87d2-05dcf4902916@aol.com>
Date: Thu, 31 Dec 2026 16:47:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] xen/riscv: check that riscv,num-ids is 64 * n - 1
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <1798723177.8631fc262581453bbf619ec5b2062170.1a2cc418db6000f201@vates.tech>
 <1798723357.8631fc262581453bbf619ec5b2062170.1a2cc444a78000f201@vates.tech>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <1798723357.8631fc262581453bbf619ec5b2062170.1a2cc444a78000f201@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-720697/1798732059-F0B876C6-A319AF9C/0/0
X-purgate-type: clean
X-purgate-size: 1105
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31.12.2026 14:22, Baptiste Le Duc wrote:
> From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> 
> According to the AIA spec, the number of identities an interrupt file
> implements is one less than a multiple of 64, from 63 to 2047. Only the
> range of riscv,num-ids is checked though, so a host IMSIC node with e.g.
> 100 there is accepted, although no such interrupt file can exist.
> 
> Introduce imsic_nr_ids_valid(), which checks both the range and the form of
> the number, and use it to reject such a node.
> 
> Fixes: c9bd8b322ecb ("xen/riscv: imsic_init() implementation")
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> [Baptiste: leave the riscv,num-guest-ids check to a separate patch]

Imo this shouldn't be here, but ...

> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> ---
>  xen/arch/riscv/imsic.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
... somewhere here in the revlog. Same for the other patch. Can of course
easily take out while committing, if the two of you now agree on this
shape.

Jan

