Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E2A606A333
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=Lfg2JlT5
Received: from list by lists.xenproject.org with outflank-mailman.1545161.1720267 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg0S6-0003Py-4E; Tue, 22 Dec 2026 14:02:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545161.1720267; Tue, 22 Dec 2026 14:02:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg0S6-0003Pq-1V; Tue, 22 Dec 2026 14:02:54 +0000
Received: by outflank-mailman (input) for mailman id 1545161;
 Tue, 22 Dec 2026 14:02:53 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xg0S5-0003Pf-3c
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 14:02:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg0S4-007aCB-GY
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:02:52 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a830c-e002-0a2a0a5209dd-0a2a4507e2b8-0
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:02:52 +0100
Received: from [74.6.134.123] (helo=sonic315-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a830b-b4ea-0a2a45070019-4a06867baf3f-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:02:52 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic315.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 14:02:51 +0000
Received: by hermes--production-ir2-7c4859dc89-55s69 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 809e3b69bac3b7a5dd105fec17d1f896; 
 Tue, 22 Dec 2026 14:02:46 +0000 (UTC)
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
 t=1797948171; bh=t97dw/yuJJOeZlFt0eGHzuw/TCSi/WvZG1AsmLQn2eI=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Lfg2JlT5gRYgzR7GEDQc5kXGU3rVOE0YzCoHiJMs/Arh+0VX9Gv+EFFZAlxlz87xtVGNYY1/iM+
 IB+Bza8qp4gWhPakrp9FJpwgrFy7JT3R7EXf0eO/ZksNYb4CSbfSbNYt51rK7bUkAVDHRWZc7XP9d
 pJ3wPECKd7X+7FQYAzELoDDdrvwVcmxxOaRce9DgtRgAWrTo68NcY+Kh4JNhQQOGfUnGm7T1N0P0f
 CiVsiiWkDsIsn059pvzY9yLe0lS7hy2mmvc+084FRTLXavDAN0FsmDGaB8f74T1pMlhKE6jssSCe/
 nh8qeZWy9hOa8Jx4dDeMX+5vruxqOGbGNYQQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797948171; bh=foLM4q8YSx6+yN4Df4pbx3xuVGuIJeNPojlVNothWao=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=OIYvV5U+Ebi69rvKAzD8vkZEQsF
 zU+Nwo2A018NZH/NtU97BhNtayQzlfhoDrmXZvP1vckd+WgjZDopSkAG8EyeuLghiwx9OTXNVATju
 TtPZYTN8dGmLrvo6NBQe+Olqx2A50KPoYQwNGn+MpMiqRs29jrAGd7Yz+AcvzEBXTLIH7qBC9IMxh
 nkje8hfmtiLzuzPEi75XF5Z0uvutA1EKW3ObfBHBGnnAdy7URqSLCoj/3MeOqsjzuBxQvsgWmdEwy
 Y3hMoCtVO7j+8zRh5WfDwiuzt9YBIO8FMjokfHXqpvQYYOaPvMy66Jq+gGi4svOMjcKl/T5nYFQd6
 lrHYeug==
X-YMail-OSG: cfsnBjMVM1mczhWYnikkqBswaruJTUWd1SDENIlDSp_k1ydLGctas85p0iCwT.B
 9Z4.fm31fWHA0REpK5mVv2BFIadwV_735valG9VxBnfP_vJ.VcghUfFMR37K1NtfKa6uIb36.YSF
 VAF28KQynYaACLTNC8RCdtYBDrGkpAwcc.L1Pe7v4tk1LhRqVnw7b7HMLO6hoxET_UigQ1zakNbQ
 .n85TEu86ucRZhExu99tp0tvkkV8a6Czqqoe16rNotl6NnqM_4lcMQKLxLCZhYVDCvgRSq8YPfcT
 D9UK23GbrdwDPAgbe_owJT02OjdJJnlRTu5yj.wVdoChcLhsDvup8MnLqiPO7W4glcCyhkEGZ39J
 GxsO470BuQ0i5MXEsSEHEnwap7zJTBXpYQbJ8ZJuaQoSi2xTywR50GiTeFfhQBrybVEharhRkpcB
 j7cqchR.o0vI3Jx9oX1yQjmI5ISY.67dYWdR8lgENCQcq_GCve6aeWfRLji9vSIs3uTTcK0bqfA2
 WMstk2wHGcpe7qUjP7l_7s_hMaBR7CFSfObj_aKEDvOjfxHQu1RB2r8wAPoN5ZWp22Euhh0nwkJR
 kxRk1UQj4PAJgKeDk.kNMJ2kXI86FyTjS2pYKVeJD67_aY0Fe3FxvLADB4KBr6B6o2w3zHNWXbe3
 6TdowJHdoyKFC53e7uiq5JuBalWFFr24Kde0N1ocquhTZubukn61RJA94dIbt3Eif6yMGsPrabdC
 _Bz2boh7ghIy2lneJE4sV6..B5NtYZgNnC6ksqFIJs9BnNdl1xwh6EnCVkxORKg7hxSrvg5g4Po8
 3TiULjrw2atd_oqhUPIBymmxuydBG0d4vWSOWL97JO4vWlKxsLzcU37m.Z2q_HRBrd22RQnQLEQx
 jzz3DS_QJNXu_evSOh0gTR34UuEvlzcK3MUlyD8yLUT17RA7OktotL8OawoatQYmDZFbLmI9cesp
 60PveDdPxeibsJ58mat1L.kVXBEEf.JgZii5Sgr.MLe8gIp9S66ov1ig7HgTcKo2.pHwHyKKvKTE
 vZ5COUpv.tZQi3oS5Sq2BFeEDoPm7wxEhX3CaUAao3dRgp_2D_VOUvItR8n4nVjfxakYwaAidr3O
 H08XvVqmMXmDVrfrMaFPV9qgTvFB_IDQDtbi6nIumY7ST_Q.UCKDyTkzbjwB_m5.dG6ttHV5xqoV
 YDwmkEnYgNsrs2F2IT0AfoA67pD7FlVNdwkzI4b68f.2AUNxY78Oq3XG6Gs7lgNKTMx5U3mYwIh3
 pGHfozMW3y.Ogg8xZs7GEBSyh1Kc8NELp1pUcjelBai7iCMMwfNgEqHnkWIrjst.ZjSBxWO4sGmI
 sglsy4MwZ8HUzIggnH4YS9GX_zsEJQgD4dNsbtiqVrnDwK7b_kNzFOQDKQXicC0.3Y_lRnDxD0V6
 9qOw_2QVB8_X4utuP7pkOb.PEXnTifCQn5RGMhQGSFvvsSLAAqhdVYbi6PG6XST66OxrJu9AtDS8
 VUZ_b0qPlh99Huw1YztkIj2KLhQ3XJoHofEEiroMk4sOWkxlCL5S_hFEf_Zy9ViuWDJbyLL_KtEM
 Q4cnUTUlbXdbj5IQyz5Ae5UTSK8L41fGl2fh6uS6nt2mI_VkMkuvYfSuYbAV6Z.3M48BhM6LH4bK
 7isIW5wKuhCDBaEnR32RconvMZ7AIcfDL9QUuiW9_gIZEHRTrZiI2U_x9xPP5cbUfa5zOJPM1XRO
 XReqR2cmFOLP7qYbDAR6ZB186LhFbr.N2C_WiHuTTiySc2HG6s1zqEwfmW7R6CLkAXa.FwygLbeK
 Eg9BbhrQMqlzxIYpjodLHi5xZMKCFEU_bMt_aTHt7X.YNs.zTeTtFB_PXJ6NwMRem4PpSdNWRUGj
 sTRqvZxJddJZKgGo3HuCLXAktjAQuraZ6LKOhFT4ZJIVlfPuLZwDueD8HSUDa07GHWzJjPqwSNSs
 hwqtgbGbnyI4JNGJU_J.HttG0VfOWqbvKuKCOHQtcg29jN3qbDloimyv00IiILET44fGCpraQ2zL
 wgR851vFiBginzmswlXH6cwFCtIFCQaH8oLILZ7kfwjmZE.325IhUVhQA9U6OiDja8mZaDlDWukH
 u9fQwJdhhNHUvf7FYeyP50BkjdWRdnWUdEcsYukjiOmeMh.zX.fXbiM9T8bFgQsmCUrBvuK84g2e
 fkXcaBQld8pXVWZI_acMuDVC3iS8mY29BI46IWlLgyxik5MPmk8XU5i0BVm6F7osRuwXnyqtdos5
 COywhOAJLHJ9P8e91VpVfSiZZi165rVZuGCkIE9wm_5blaI_OzqbhwZmUuQNLn8Dt
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: dc55c328-3189-4ee9-8450-c94306bafd1d
Message-ID: <fdaf6b7a-8207-4a22-ae9d-e24752f7addf@aol.com>
Date: Tue, 22 Dec 2026 15:02:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 28/42] xen/riscv: introduce IMSIC h/w interrupt file
 attaching to vcpu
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
 <76f940e802db7ac8c4b02c3891678c3e5acb6971.1794562488.git.oleksii.kurochko@gmail.com>
 <4793d889-fbce-4aea-8d5d-2dd08c306ee5@aol.com>
 <3c670f5c-781a-4e0a-8d1b-853bac1b4c03@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <3c670f5c-781a-4e0a-8d1b-853bac1b4c03@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ef75cf/1797948172-378D1AE4-0339D1DC/0/0
X-purgate-type: clean
X-purgate-size: 2657
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22.12.2026 13:54, Oleksii Kurochko wrote:
> 
> 
> On 12/21/26 12:23 PM, Jan Beulich wrote:
>> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>>> @@ -435,6 +479,77 @@ int cf_check vcpu_imsic_init(struct vcpu *v)
>>>       return 0;
>>>   }
>>>   +/*
>>> + * Arguments of the imsic_vsfile_local_*() helpers, which work on a guest
>>> + * interrupt file of the pCPU they run on.
>>> + */
>>> +struct imsic_vsfile_data {
>>> +    /* Guest interrupt file to work on, i.e. the hstatus.VGEIN selecting it. */
>>> +    unsigned int hgei;
>>> +    /* Number of 64-bit EIx groups to cover, see imsic_cfg.nr_eix. */
>>> +    unsigned int nr_eix;
>>> +};
>>> +
>>> +/* The state of this hart imsic_vsfile_select() changes. */
>>> +struct imsic_vsfile_ctx {
>>> +    unsigned long hstatus;
>>> +    unsigned long vsiselect;
>>> +};
>>> +
>>> +/*
>>> + * vsiselect/vsireg only reach the guest interrupt file selected by
>>> + * hstatus.VGEIN, so point VGEIN at file @hgei of this hart for the accesses
>>> + * which follow. hstatus and vsiselect hold the state of the vCPU running on
>>> + * this pCPU: save them into @ctx, for imsic_vsfile_deselect() to restore.
>>> + */
>>> +static void imsic_vsfile_select(unsigned int hgei,
>>> +                                struct imsic_vsfile_ctx *ctx)
>>> +{
>>> +    unsigned long hstatus;
>>> +
>>> +    ctx->vsiselect = csr_read(CSR_VSISELECT);
>>> +    ctx->hstatus = csr_read(CSR_HSTATUS);
>>> +
>>> +    hstatus = ctx->hstatus & ~HSTATUS_VGEIN;
>>> +    hstatus |= MASK_INSR(hgei, HSTATUS_VGEIN);
>>> +    csr_write(CSR_HSTATUS, hstatus);
>>> +}
>>> +
>>> +static void imsic_vsfile_deselect(const struct imsic_vsfile_ctx *ctx)
>>> +{
>>> +    csr_write(CSR_HSTATUS, ctx->hstatus);
>>> +    csr_write(CSR_VSISELECT, ctx->vsiselect);
>>> +}
>>
>> What does "deselect" mean here? Not "nothing is selected afterwards", aiui?
>> Is "deselect" the right wording choice then? Else what guarantees that it's
>> "nothing" which is selected, when you only restore a previously saved value?
> 
> Indeed it isn't: whatever was selected before, i.e. the file of the vCPU running on this pCPU if it has one, is selected again.
> 
> Also, I have in mind the following pairs:
> A. imsic_vsfile_select() / imsic_vsfile_restore_selection()
> B. imsic_vsfile_switch() / imsic_vsfile_switch_back()
> C. imsic_vsfile_access_begin() / imsic_vsfile_access_end()
> 
> Option (C) looks good to me. What do you think? Any better suggestion?

A': imsic_vsfile_select() / imsic_vsfile_restore() ?

Jan

