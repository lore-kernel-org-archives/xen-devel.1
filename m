Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EBD606A683
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=TVLoEHcH
Received: from list by lists.xenproject.org with outflank-mailman.1553398.1724803 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBpM-0001Ff-Un; Thu, 31 Dec 2026 08:48:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553398.1724803; Thu, 31 Dec 2026 08:48:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBpM-0001FY-SA; Thu, 31 Dec 2026 08:48:04 +0000
Received: by outflank-mailman (input) for mailman id 1553398;
 Thu, 31 Dec 2026 08:48:04 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xjBpM-0001FS-05
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 08:48:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjBpL-00BUyT-DB
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 09:48:03 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3616aa-e002-0a2a0a5209dd-0a2a45099890-26
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:48:03 +0100
Received: from [74.6.131.40] (helo=sonic303-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3616c0-be1a-0a2a45090019-4a0683288527-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:48:01 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic303.consmr.mail.bf2.yahoo.com with HTTP; Thu, 31 Dec 2026 08:48:00 +0000
Received: by hermes--production-ir2-7c4859dc89-2g7rg (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 6819150e43a7b7ed2cad902302f7bc33; 
 Thu, 31 Dec 2026 08:47:59 +0000 (UTC)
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
 t=1798706880; bh=YgDU3j3270CLHtUbyoTUZkoVkKB0KNsIK4BtIejbSV4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=TVLoEHcH04xvUqg4phHzk958ftiHVbQX7L0a6veX+2NcqRl/cjuZ03ZRuGn2qJ1lxOIEi8s3/i8
 8wDEG2fte4KJkJb50s8f7AiR1PuHmFHMNDdnXGrqZ2yMm7zOMuyGULCRzNTtuC9+lZwata4+xPWbB
 oqW5QH7RxRkGNQ8q2CgKh1CbdW1IBZObYuRoXyVLu/H7DJWwqkwvcBgW9hHkE6cM6RzfcOepCYL6W
 aNUM/5TGUFpNulkkYdcY3zDmRKdJTgmupEOBSyZ4JwQDHlrfcBniSvzeqA7MbCMT/aO5sM0goLw0H
 0xDO9gJLPQbai1jtpCGVCoQlPw1pPGhkt8rg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798706880; bh=MwUGOZp6Z0/LqYWGk0Dm7i/tJrzVVTvPQJOpQQBYWWX=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=noieHclmi4h9o7SmoDhikB12dzk
 cMEu0TPwc6iFfuJxBiXJjytYVBb6mgQ+KZPMZhyXLgb4gJXDYFfiKPAlSrfSz1/Wy3/dFBu+EWHG1
 n06bZ1qDumogEPg7wO6yn2xxysU1M1NXYLHe04OCm6Qg7lTnVYRoPYJObVXU43cIJtdu9FtUmiZ6X
 afGg2xXI9cW+7/FW9CCJwaIolTiIdr3W0eF+WOVCBviKcNdh5WunNJ92gzBT2aEjqHUnVgpiwIC7h
 l1+yTsRzmy10EVU9n0qpQi1qm4A8BtqJfDWAK/5+/m2772F4ZSqaLcQxomg03uozH2Zngj2ccPGE5
 DaxrGyw==
X-YMail-OSG: v5UT3XYVM1k_3ghfex97j92zUIGUquw0pWTXye62RI_BR7pxhkEoqeXODoiig4N
 vc0oxKLSW7CoVU5odqIG_1RRxeZ044mrtXHfVOskJIiBvHrxMt4eClPTbcgBCowFCNexqshnQWmU
 f.n4ar.w34f06nhy5Efu4X5d6a5KzjccVagqRNDSqICjuT7j8sFLGt_J9C8NkKCjOgBn3oIhlYDT
 A4bbQhNK0XyMziQcRpFkgtRgZYgZr_ye38bzPAFQUK9I7OmLC9iVailNrjnxX7wux_Y3zm.SlpCY
 Jn67A34bHwh8vSs6096ROpw77t9gxOoXBIUYRMnM1EX.k8xRQnvZ7gjHZNXdiMO9gKnFurh2XEnM
 BUAG7ulBf4rZwIypgTD5N7RtOgpIMbD_Ok0W4OI29oKP.hbwYeUSqcnwSLbWdhfvX_XKACLh7ILu
 dpWLQW_CDbQ2_MDXEuLKLwU1l3OXDmnvD4is1_NbWiWApiWViTwbkoB.CuuJ7o9UPSZWR9CBabHB
 GjSvIY.9KIajjWEJ1UefgCgkt6C3EmgSgkdpbR9KoHceS9ZHdslrttT3v8HBPbeepFfwfXpQrbmN
 W1TmMgGkCc9kOJIvIZv9mrnfxcpxOHp35TB4lfevHIMcn52FwGelE3H_kx4nHk08rgDU1.YTk7Lm
 FZ1AiU9GVPJJeCBVMk13c79nkxNehqWS_G.HfQaksSR7aTFmCT7mZ80eEF_xcoyvPeOjUGt.hk_l
 sDDa9WZHpITug3ZbA_JAIhRZnjENe5ZL6ZyYIwoCNL98G8n4SxCOXuZDBk71Vc9rjxTvMrUDQhFF
 w.wWveGIhok5Mvpn_XfCBMCc_PFQxYDXPgzUscbIxlwdvnauDkVruAew1w_ZRxeNAcgHEJ7B4TTE
 l7AjQfSsqlaXqHX4Bb5GxxvUXA20sVP3AdIqbX7OCBUC6ChuRG82l00Qno75bvr4JwQTi4yvyv2U
 WVm2Uqe_pw6z3j2UD5AS2_aoc22TPOA1HnR5shBkNwPSX.tER57xPN94vEJRgALMMBfNd5mYOjEr
 iw0jGW3LHqq14of1kwWbR8zBPqNmVJ6BsWqQ8PkvlBV3cTAfklEtyDajKeBrGluqaBx9IjoTlTA7
 jWIqbNb20Xhc7gDXQ.4SmSKGrXHFSFt94S.rIUpiCSGe0zWRwWQOVntCO10GPQDlbqILKYuQU3E3
 cdsQzDDHKVFtMbaDyUaeTmdwgohnBEcwn.szZcuJjCM9aBQ9.kmNVGlsj0gw_fi2yFZkOQNH1Uox
 sYPnVb97xEzGM6gVFyQ8KpGFrHVnxV2Sg.OIe65nIjlpnCGud44pnS07t2Fb7SWRaErdz1NBu4Pv
 Z8X.A5ip8v_N2oYBl2zbGk6h7kaFmdrJUebcJYvCq2YLz93ohBJ3i4Q6JrVq34flcl_IxSuom36w
 L3weRSQguqFtAIVB0GK1SArPkPfvW99ii5Dipg6HdkG5093LQVyPZfl0pnekm6cpK4tFQJiZ1QLF
 DxxVlL_GkawR9JJEQ2vu.7iipEDRzW8nS5Kvu9UvvZKwkvI_QGyUL.08HypqkhjzsmjSNFhvO599
 K.n3uTeJ2jx3N12Vn.XnHNFPxEwf71touxkSJw_IZpTketOLw_JkQqkHGLm9cm8qAsckLgA0o5.P
 REYg2L4CA3xlqXgxljSEcxbryZElaTEXoOaF.xPBqdFLOWrRFnG4kq3wVLt0BDX0yqvBb2Zw_iVk
 FKoSHUBUQB3kLsgIhjlZHfiOOI8i9BGCi869l3VH7DrX8LrrA4hspE9fYiHwjTJCUkN8w8BhfqJ8
 OIsrFqbSrAr6qgHN3JgFy652Q.roRAIQD2ZPzPd8rDPaKuBnQOxPeTLNLYlG.sATl7Fb9t165C59
 uw0qzL_BES6esEVreCjKGSs_vLagrNTPORTBwH.7Yy3as.jyOA4ZFQHyHrt5bir9vdH8tbG0.2ZO
 1pFEeSRu_XNWtQbPrrqamV3Uz2Qi8_3rkPbUdEzSiEHu1hsn0QIoNX8EevaGkeYX.KPGzZsA0qff
 WgPQCeU4.sJ565Ndyw.iyxrbsFR_1ri.uwLlpo9EJtb3iwHYV47qkE9Pn9R5UFPI2gpSIFksoOwS
 LdQvExvvaI9Xk89FDdLpW51o90_LWg9WuLpB5ukXYnN0ER0QFBd274D_c7ZthtJ_PkQGrZE3MqDs
 ACSguJyBUIxAytG9Rrlqg8ajDXTLJrP76zbOWyh7c3v_Wp9XF9.7F81eZT2lxTLRkAivfsqcL6YK
 1qoBdgdRiFhONxBhsY1so8_krJ5N4p3Rtl410zFm8fpi6lbRW2fY2F1rf.tjq
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 381fd71f-ee15-4d72-b483-3aa5a09d07bc
Message-ID: <a5b46940-fd91-4142-b24c-8f270c7be51d@aol.com>
Date: Thu, 31 Dec 2026 09:47:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 12/39] xen/riscv: add guest page fault handling stub
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <78c0f7990d3760eb7d60f8dcb9babeafe8e3e703.1798106449.git.oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <78c0f7990d3760eb7d60f8dcb9babeafe8e3e703.1798106449.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-bad1c0/1798706881-FD668034-BF6D6820/0/0
X-purgate-type: clean
X-purgate-size: 2135
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24.12.2026 17:12, Oleksii Kurochko wrote:
> Add a handler for guest page faults and hook it into the trap path,
> providing the trap-side entry point for the MMIO dispatch.
> 
> This will be used, for example, to trap accesses to APLIC registers so
> that a guest can initialize and drive an emulated interrupt controller.
> 
> A G-stage (stage-2) fault has one of three causes, reported via scause:
> - Fetch fault: guest tried to execute from a guest-physical address
>   that is unmapped or that G-stage marks non-executable. Never
>   emulatable (nothing to emulate a fetch into). On real hardware
>   this raises an instruction access fault, so Xen reflects the same
>   fault back to the guest. Decided here.
> 
> - Load fault / Store fault: this is where MMIO emulation hooks in. Not
>   in scope of this patch.
> 
> Any of these three faults is instead reported via a pseudoinstruction
> in htinst, when both:
> 
> (a) the fault is caused by an implicit memory access for VS-stage
>     address translation, and
> (b) htval holds a nonzero value: the guest-physical address of that
>     VS-stage PTE, not of the guest's original access.
> 
> However, none of these paths consult the p2m first, and the future MMIO path
> won't either: RISC-V has no populate-on-demand, no paging, and no
> mem_access, so every guest mapping is established eagerly. A G-stage
> fault therefore never indicates a mapping Xen could lazily resolve to
> let the access complete.
> 
> resolve_faulting_gpa() is a stub which always fails for now, so any guest
> page fault other than one taken on an implicit access for VS-stage
> translation currently crashes the domain. That one is reflected to the
> guest through trap_redirect(), which is still a BUG_ON() placeholder
> though, and so takes the host down. This is no worse than before this
> patch, where these traps fell through to do_unexpected_trap() and die().
> 
> While at it, put <asm/extable.h> into alphabetical order in traps.c.
> 
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Acked-by: Jan Beulich <jan@xenproject.org>


