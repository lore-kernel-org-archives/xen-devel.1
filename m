Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F808606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=rBPYal0e
Received: from list by lists.xenproject.org with outflank-mailman.1546277.1721236 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgHgj-0006HT-KX; Wed, 23 Dec 2026 08:27:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546277.1721236; Wed, 23 Dec 2026 08:27:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgHgj-0006HM-Hs; Wed, 23 Dec 2026 08:27:09 +0000
Received: by outflank-mailman (input) for mailman id 1546277;
 Wed, 23 Dec 2026 08:27:08 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgHgi-0006HG-9B
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 08:27:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgHgh-006O4r-M0
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 09:27:07 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b85d6-8faa-0a2a0a5109dd-0a2a450596c4-12
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 09:27:07 +0100
Received: from [74.6.130.40] (helo=sonic308-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b85da-4cb1-0a2a45050019-4a0682289fd9-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 09:27:07 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic308.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 08:27:06 +0000
Received: by hermes--production-ir2-7c4859dc89-nqpvs (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 4e0ee3fcf76ee4eed18a6586e2c1ebaa; 
 Wed, 23 Dec 2026 08:27:00 +0000 (UTC)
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
 t=1798014426; bh=GGSVJ15ucYBgzB1LJ7n2VeN5aJ1uKkCa+W1pYj6pgyQ=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=rBPYal0eX52oPHO9CY2uyx8Eu4DG/QD89KaUXMBup1NSbRzzWC4YoxwJIB1TfLoutcg4TalhM/3
 sSKT17CnUKenyT1HW0SRhOC8nkIiw8bb5usJ6WdwY5qEAjbkHM1/94ce7L84VBf9HMlMQRGC8QTd3
 1BeBSM5bGwyPO8DiT3HiOYfZy9lslmlBzXHhl+Dpk4ytnC2xz+7aUdPEP2aCvix8ikALy0JXzJdth
 1UcPV4Lep/09tnR63XUA24zgnea27plK+w8Ms/McorkQeYbU0a77sawoKehsmMJ1dlAF5H5cl11Se
 RFpbdjQaXOpB9gdTK+42cobTflYIl5u6XPfg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798014426; bh=/LiLalyUFKCdZEo3MIxeMpgJXHoLnCRasmidWdwjoi3=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=RD/gxwLWTrkjq1g1Bzi71ES1aHF
 mCZValwN0isGF4jhB5xlsorUisk5WrqpfgwknFnNl9BKCp+P0KHS5St2nCFJ5UFAe3I1dVw8IQRpV
 CnoISmql3nUiRwUIWjmLleuLKix+WcohmILi3b9wSKrEi/NH7+IgCT2GZWmor7rpVGkQOLtX0CqO6
 1OrrHCnPNqFH1dSj1Uw3Rwkf9DA7gTAl34Jq4Qw2c0p/JAQ1WDP93vdiW9gzNjv+AJHCFOSfAhfxO
 OMULrCOhOF/vkItY46diRKavLMED3jARgdPO3PaSXdqGrranVU38U7Gwt9vEh0Agf155tMS+K4lFQ
 h2sdUJw==
X-YMail-OSG: VZZ1.V0VM1mPljlfV2w6EYCA5fVqn3lAzMVQTgoxxRG77VTGJ5MsxkaE.Vs8a2z
 CDoMzOuvE55KoMCb2HIfi6hz9sYUSxnTu2HPF_ggsCa6auAgAvqyt1Sm0taFka_ho_Decnpw0j6R
 tA9jURuigm95Jm2T00Gxz82PdhgB7wk6IH2qPgdt7.IIf4VRA4k5o9dju3umUUD8ae8CgNC4HtgM
 5TMxxpow55ChvE6J4ynvwTTBpDqYj6D41U3ihyMdgx0vX_vhgriDGp7UgjTukC36gM2wHRibkQN8
 cuM_fvQHpUTvyj2js2oJo.f372SkY35_lIJv9g6Usra.rbwS7r4eywOmvsMFDaOHHQ7NRESYsfhT
 qaX8brt6YRl1ED.usmB6pbXzZD50e42ebRLuXNDk_QLThEDGxiVyva72hGS96vYhORz1VuONVsAa
 GIQG26lJ_EZajuUFwZe.SJQF4CTzg85G1Q1JlRSeTaUkuBEFbY25bXn0RszCIwECvpCzfMmmZpFO
 z.Jelbl11m1x9B9cipQ6hSrGaGT3IiVMjtOevWML6miWd3xEYADyPZyDfb6KVGQEF8icM2cxBO4h
 V0KbYGZRVBNiv7zWKxp.vxiVnqQscqbii9G4WmUlyZabUJZk5ga41TdZGUAm.xX3aEGnaCp4IGwr
 27.eQSuiYxjBE4YDdYP3ReNsgX7o7.IBR3bT2HMpX0gJffcsGXKLUrOr5UuKVfYE.uV7xOjjViOy
 Koo4e4VBk8lcn3.GQy4728wnhFkgOR__bie6WOfcdGq482r6cuH6YrpnKc7l2jLsa3iyrmDD_EAI
 c0J5f27tG6ZMTQwuet9AP0E2OFys6ggjjQpPwtqCZlmqcf.0Q9fe.q.3TaMvEBVOmC6z1VBQFABV
 Qq.5a0i2_sEjNIRqFVshfktjLMW9s87DeX4sy9eEI2nmnx1d1gsqjlmWtVBPZaWFtTREK8NJ0UqY
 3BQMn9ni1WR9UVV60OXGKFGeQDVmv7MJd2A8xZedtrNwn7r1wV5Ntaj15wpRwbSENngZffoZDXmu
 BUhPNOfSohSGXpVjjRlEaPQSwoyIEsjLAOle6Kf6s3egm5guI4fHNDeSRgAtdXF1BGougx2D91Uk
 mErxoJL2Z8ANIwFM1c48hgm.xuiv9U814TqdbiQoc4qS_hoJbyKzdp7PVeCvdm8VGcSHPxHl0FRz
 oYD__qI1mFBbeC8yQMyUyK8JHAiPhHURtEBL0JeO5eNHvqjGdxlB69Lgri9GAlfJBBePdSyGRIHI
 HiN_MY5sgSecaa7NX4KCgqMONVzpARYuh5Td7lt6YMNX11c3poaM2h5K_zxN2MyoHq8aOwo9eb3c
 1BQ1Lt_v7PNItJFTeJjF00VyiPHpYSLwK51yadJFI7idHYj.GV49eZ5TYfus5ykeg0_5vd_cQFQu
 RCLZNafEcuet4UaKia4lH3oi5QjdMfp4xIHLQ7n877U9XvMcY5NbCwwxFkdlgTluVAy8asOIDoGK
 NsKbcvGrLeeoIJk8Pyt.2aW6fFn2RdNONhAZhVL7qTOUGKMgqX9qCjHNQQXcDF3SckhzXUuwNaZy
 7z0wkVd3_J0KBMruWMLS91XIWB8KSEd5nfwxuDU3gyR5Yh_pW1q64m3twwC8_L6_ChUeSqdqdUTg
 NcVrf9b8.rEDmAwWmqqU.WMmOzDcmRII1R2knrfMIqLKiHgQtXPuAxbKW1VCbab5vDP70NLL5dBz
 tKuCU.M1KLAvdv2Jt1V8o0TMLpEKHCLaJZuzNC04LQSwE69SVLcGBNliMRoFhn._jSW2a.lvzxut
 BN6DS1DZDU2BLn70dpMRtOULeRcwe2EPfcVxaXuT.xr.5RMOdTCwO2XeJO12BdGW3n0e03IZqxdn
 FS6NuOF2IEDUowKqV.XSD6wP36Y6jOLIPPpX9pAFa7C2xmeDHcz1.iDyhC1KriSSKtf5hOllBos_
 y.2n1qQtv_uhxf6VMGLcqTOlT9ZBlI8u4BoT0C2QK8idugKghqb8l6QTkI40eQD3K4ViqQBXBSUH
 TVKuaFORd4xP8h8F3CHRf914T8qv6DVg5GZa5wv2wTA1QqM6ecI8XiuY1Faw1cdzBFvF1Fij1KmT
 9FusbUAyH3XNfDdcj9vPPO.WfVHb9pPOgkAIvOODZULA5r51y9w4nlWZzgluU9uqDUqGAe1sVx5Y
 uXlLt3i1zIol.VjKGxX1utbJyUFBQYbkqul9S24iRZL81kpKCxfVSpPQSSyWd2ZboyX0fSxq5g5.
 skSz7TKYrRCipzzsybCMfvedItWJalDdBthTkQ1fB1QS7hyqD7D0L06b.7Cs-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 6c1527a0-759a-46ef-a6cc-8e8eeeef234c
Message-ID: <54973403-f964-436c-91de-db0f312f82fa@aol.com>
Date: Wed, 23 Dec 2026 09:26:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] xen/riscv: support riscv,isa-extensions devicetree
 property
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: xen-devel@lists.xenproject.org,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Community Manager <community.manager@xenproject.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>, Denis Mukhin <dmukhin@ford.com>,
 Cristian Andrei <cristian.andrei1423@gmail.com>
References: <20261222102626.28654-1-cristian.andrei1423@gmail.com>
 <77d1dd15-1a01-b675-e0c8-27e2696839b6@kernel.org>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <77d1dd15-1a01-b675-e0c8-27e2696839b6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c201ff/1798014427-F5AAF2A1-3560E345/0/0
X-purgate-type: clean
X-purgate-size: 3232
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22.12.2026 22:46, Stefano Stabellini wrote:
> xen/riscv: support riscv,isa-extensions devicetree property
> 
> From: Cristian Andrei <cristian.andrei1423@gmail.com>
> 
> Xen only parses the riscv,isa devicetree property, which Linux has
> deprecated in favour of riscv,isa-base plus riscv,isa-extensions [1].
> Xen panics if no CPU node has riscv,isa, so a devicetree using only
> the new properties cannot boot Xen.
> 
> Use riscv,isa-extensions when the CPU node has a valid pair:
> riscv,isa-extensions and riscv,isa-base must both be present,
> and riscv,isa-base must match the base ISA Xen is built for
> ("rv64i" or "rv32i"). Otherwise, fall back to the legacy riscv,isa,
> with a warning if the pair is present but invalid. Add a shared helper,
> riscv_isa_ext_probe(), so that cpufeature.c and smpboot.c agree on
> which property a CPU uses.
> 
> Currently, a CPU with neither property is skipped with a message.
> Make this an error instead, as a skipped CPU is left out of the ISA
> intersection and Xen could then use extensions that CPU lacks.
> 
> CPU nodes for which dt_get_cpuid_from_node() fails, i.e. without a
> valid reg property, are still skipped: without a hart ID, Xen can
> never start that hart and it never runs Xen code, so leaving it out of
> the ISA intersection is harmless. The exception is the boot hart,
> which is already running Xen; that case isn't detected yet. Add a
> comment explaining this and a debug message when such a node is
> skipped.
> 
> Add a per-CPU fallback so that any mix of new and legacy CPUs works.
> This deviates from Linux, which skips CPUs without riscv,isa-extensions
> and could assume extensions those CPUs lack.
> 
> Track the first CPU with a flag instead of testing whether the
> intersection is empty: with riscv,isa-extensions a CPU's set can be
> empty, which would make a later CPU look like the first one. This
> can't happen with the legacy riscv,isa, where 'i' is always set.
> 
> has_isa_extensions_property() only chose the text of the panic for an
> empty ISA intersection. It is no longer needed and is removed.
> 
> dt_processor_hartid(), used during interrupt-controller setup, also
> only reads riscv,isa. Make it use the new property too, with the same
> legacy fallback. riscv_isa_ext_probe() is __init, so mark
> dt_processor_hartid() __init as well; its only caller,
> imsic_get_parent_hartid(), is __init too.
> 
> [1] Linux commit aeb71e42caae ("dt-bindings: riscv: deprecate riscv,isa")
> 
> Suggested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Signed-off-by: Cristian Andrei <cristian.andrei1423@gmail.com>
> [stefano: treat "b" in riscv,isa-extensions as Zba, Zbb and Zbs;
>  style and warnings improvement]
> Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Btw, as per my understanding the latter tag doesn't add anything (except
maybe confusion, due to the mix of email addresses): By putting your
S-o-b under someone else's change, you already say you've validated the
parts that you didn't change yourself. Another person's R-b / A-b is
then necessary anyway, to cover your changes.

Jan

