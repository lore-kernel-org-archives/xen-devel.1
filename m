Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D312460A381F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=AooGImpS
Received: from list by lists.xenproject.org with outflank-mailman.1553368.1724748 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBOn-0004QG-4G; Thu, 31 Dec 2026 08:20:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553368.1724748; Thu, 31 Dec 2026 08:20:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBOn-0004Q9-1N; Thu, 31 Dec 2026 08:20:37 +0000
Received: by outflank-mailman (input) for mailman id 1553368;
 Thu, 31 Dec 2026 08:20:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xjBOl-0004Q3-DU
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 08:20:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjBOk-0057pm-Qe
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 09:20:34 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b36100e-02d0-0a2a0a5309dd-0a2a450a8d90-36
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:20:34 +0100
Received: from [74.6.132.125] (helo=sonic314-15.consmr.mail.bf2.yahoo.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b361051-f2d2-0a2a450a0019-4a06847da8cb-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:20:34 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic314.consmr.mail.bf2.yahoo.com with HTTP; Thu, 31 Dec 2026 08:20:33 +0000
Received: by hermes--production-ir2-7c4859dc89-lmzdv (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID b47e838c28cd444bdbc0c4c044bf0c6e; 
 Thu, 31 Dec 2026 08:20:28 +0000 (UTC)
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
 t=1798705233; bh=KzDPqrxjgYKg5xRdnKuAaEB2XeGqi5PSMuvNaSYANMI=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=AooGImpS4AC8fR5b9o1XstRaDcqR7f+Ms5mTEYv9K7wCOhwOWEP5hqtzHp9b08PYq1oEJ35PgZ+
 EipQdZQh7xoYFWBKRTRXmjxwRVvVNswzT/I/2iw+UyPyts4Bfuk0eliHCbQ9R68cJz5BELfd1QMNS
 ztxaF57gfTSatknsjbA5kXBUSqzLO6XgiNXrJcmjNxN1nL5Xtbk2yahb2NKhwdSFAYunD5qtc3/Kf
 m0tUY4EUhvIaZF3zWdBMdfd7WLTLkkd35XRtcHCtXa1YumT2m1xIefbS0Z2ShikZVCX9VQTiv9G4Z
 UAEU6SIhlNxZAraz+/INLpzcalGzuOQOqALw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798705233; bh=29mB1Mylc5Ko0eL7IkoCpnrE9MWUKcahrcyHPgVqnQl=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=d3YLAnRmuHP31DhI8vNlPnjOjQn
 drFtlx7lze2VbzOzcPsunKjfbTxboE4IUioJKNFSP4yWdmtRUmu7usaiIjz1OSiJ66JjspwBd4Obd
 w3J4egsZn5SSLs/DeDAStZsH4ZworD4JMpBBFy2gBGbBl20Dvm67OYb1yOz6NJGxvLxr68jELS3om
 Q/veMt9SAIJWdO1qZwo7BR4s21dg34blniTbWhf4jb4Yxqys/iLynn+laCCmr0Uj3HznZ0H8t1+hj
 9pC8gnNZ3YLkT6NnkYbrwaYsL/3CSJf30PBRSL/zVSAFjoEWRNO6zvGQy/T//kgOT/hcusKOecLJ2
 2xSuWOg==
X-YMail-OSG: snZevnUVM1lytJXWKPgOeuGEJgJjA5ze5WCYZ_yary3OLJQ2NMyHFeH5frt.AKM
 ck76OgVecCS6hXNbjaoDWrOdqGtSWX0R7Emc_REOnUCvIQw5G6Y2QqAKRUJeSygz130dR5CW9ydi
 tatcYKtpQDydZMiyzhh.fnkSc66W00c986ur4MHr_mnf8oTgIMdppnHDCasX8kh1i.Bi8NjhjXkk
 EZAeREJUMZIEQpZWVW_fDqFEZyk33_wFutTDyIdw4wWWvOpcxJpDYhTQekxdDrXcHsmFevVWyOnZ
 nFAc9OGzmkv8h493u0seQWvSPXl9pE8u2tTru98w1SyB9xrBNUpX.byVq4WOZ.XW0ZLnXdM5Mbs4
 f87x0qMTdbYm0Tghg9Ij5ak5OVfKAGZepxDvWSNG22fVgoOiJTYhw.FzB.48fwMf7VyxBVIam1Gw
 SkJBzpFwTh4Y4RNWLUJX8vlp7lxywC1LjCRB6S_MZwHcg53XzBM0cAoluzn33qGcecJEySgzbsVX
 AN9AsUXP.nubD4D_KUKvPAo9PIeKSvlJEM0mdPnvd9930ShuJIWky2KOfsKdq_soa6hx40DZxVne
 vIQ2JrgUuaOfjK8u9j05cYmB8s8H7uZ7vO6xynNd697vMukHq5dQm2tUiGDg6G5XXYoF8iiaJWqa
 JHk.cekqlcsX6VRNajzbH.wV0xfPLiIcuFHInbvSy.WnP3HSHEBA1VTwCC0zrM_1Gn1Q6xPtSGmw
 R9JmXcrJfkJSgHkdm3KOngGiJDr.2.c7ZpML6WMb0MRNBkSwawmCpwRL_XofJXLRiqFBuEvKftEu
 IjWKmZwyZ9eawxSdwfJ2QyTEOExbBILP6s2wzO47t8v3w.ToKMpPZAC.MjeJu2oeIbN4C5hjn6ef
 4hatzsPEo_lO4tHqA1Hc4Nk1K2biskZqUdWiiTWTgHV5_pjnKYZ7cnVVFe0MU5M1FA8GVKJKd1Mm
 SmQUO0NERsQV44DQN6.znlD3sTAKL0HOG_5up29nSQjt3qH7Jx.wpn6uGW6UJZtZcWLKab4SJvp_
 2AyV4eigi36S2_7rpJjDmqvbqlYGgu33pYdcKXPA3y_nq0gZh_xNe7EHW5xU0YjInp51b1.uRUIE
 q8sgGGTpjNPUgFRVJSxvqhstybkJSBeI1llOE.gS4WOSBZdAvptbQbVL9I8z2f5W1Ix14VKJBpPk
 MUb9UJaRwmwaBRHi47KFxyQsAHey26oY3PDMvXB55ZnielWkj7Lqf3iBaWn5wKEer4aC22lJZjeH
 rV04Np6x5ckFV3tHrBsvL9PhXJA26nETGdiNTZ84qTfJb3FPTsyZMip1rn_mEANe25YI4GW1Man2
 hIY_6zhQ8JkloofbhZ4lbTLXAN_J9bopNraM32cj2JEtiUCypkzy651f3zIR9wByYuKhKc2zhDpK
 dAM7imJgjGXBgHHU7eMzO_zcBQgs1PWaNx7Vo19vY_Bw5V0cm4vc5lS6ITCPemd4UKPWqS6iTZP7
 hAgpWeQKbfcEfQdxYLHxKk.261abv4o0RKJ4OPx0G564xgrAO1uEO8CufsSZgA0diEilB1wmDjcI
 SINE8ZufgQzDmK._9AY9JavIDFiTWuNVLFin.HgH06vynPzRonTVqchJ9RXyn39eq7kvVPH7aITV
 k7f_iGCLpCeJ6M_akuL.1UipR1s7M6tvTcixer_vrBqKSWFYa_mjMc2A6YYcnBse7zChjvDbidyE
 rUUW8wW0dZSgH841.oCYTBAN894Phpozx0IV8SUq_6LzPqFUZbqSgEccmWVZDmh3lR8XRNBCAE.j
 bFrWF81aeuFgJcH2ln.a2aOI0_8aO8L4LHHKW2uZYgJ5Fl2GhgE0MJKtny.RPxZOrZJocg7w8l7M
 g9hjZdo9U7l02ewvDxiI97QfktEC5T7MBxXGjwEAyXB4xGAwzBUMSSjgr5xCPVm9tVOee7fLrAI6
 tWIqcEqv5KLp0hNmyA9EFJhjRHN0dTReiWEFsq21gqcSmevbykm.AxM2LQJWIwWYH5hnkFbK5..R
 73P5xyiPtH7My5wmcTr36eoaFyB3YxCvshuZKh2gVZZ1MfMQFgqazxwybRE8_h6WgJ1SBRx555ud
 KC7_yj5Ab_OAVhVlQnFCNb6trKEKczMiwoJQUlFi4Kt6R7xp.1JWDUXGT1LeWsrgn01acEhYzJ8Y
 frsHe4sZmS0nW_AEZtyUH21GHZg4R.Xd0PUTGCWR4e.I6qvodXOlwVrLm.sQjZhhKd.5nSGDBqko
 184cC9amQqpO8lZ.mWhw.zJ7MbuUqhlQ9V56TLBToeAKHFd9OAekhtg6YJ8yL3MQ-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 409af008-c253-43d3-95d8-a0ba30a44497
Message-ID: <404f80c4-300f-4cf9-8616-a22d31c8d6c6@aol.com>
Date: Thu, 31 Dec 2026 09:20:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 08/39] xen/riscv: implement vCPU context switching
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
 <279e6dfefc79b2fc7dcef387c4465524f1b209cb.1798106449.git.oleksii.kurochko@gmail.com>
 <1798565294.8631fc262581453bbf619ec5b2062170.1a2c2d871f5000ce5a@vates.tech>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <1798565294.8631fc262581453bbf619ec5b2062170.1a2c2d871f5000ce5a@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-4011c0/1798705234-5A5DBCFC-1248910C/0/0
X-purgate-type: clean
X-purgate-size: 859
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29.12.2026 18:28, Baptiste Le Duc wrote:
> On Thu, 24 Dec 2026 17:12:42 +0100, Oleksii Kurochko <oleksii.kurochko@gmail.com> wrote:
>> Implement context_switch() and the helpers it needs: save/restore of
>> H/VS CSRs, virtual timer and P2M context, and __context_switch() in
>> assembly, which switches Xen's own callee-saved state (and thereby the
>> stack) from prev to next. The virtual interrupt controller state isn't
>> switched here.
>>
>> scounteren and senvcfg have no VS copy, so a guest accesses these
>> S-level CSRs themselves. Switch them too, so that a guest neither runs
>> with nor reads back the values another one has written. A new vCPU
>> starts with both at 0, as struct vcpu is allocated zeroed.
>>
>> [...]
> 
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Acked-by: Jan Beulich <jan@xenproject.org>


