Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32A4606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 11:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=r0s4mQhK
Received: from list by lists.xenproject.org with outflank-mailman.1552564.1724060 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xisEe-0003zL-1b; Wed, 30 Dec 2026 11:52:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552564.1724060; Wed, 30 Dec 2026 11:52:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xisEd-0003zE-VD; Wed, 30 Dec 2026 11:52:51 +0000
Received: by outflank-mailman (input) for mailman id 1552564;
 Wed, 30 Dec 2026 11:52:50 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xisEc-0003z8-40
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 11:52:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xisEb-007obd-9M
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 12:52:49 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b34f076-2eae-0a2a0a5409dd-0a2a4509e508-24
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 12:52:48 +0100
Received: from [74.6.133.123] (helo=sonic313-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b34f08f-be1a-0a2a45090019-4a06857b80bd-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 12:52:48 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic313.consmr.mail.bf2.yahoo.com with HTTP; Wed, 30 Dec 2026 11:52:47 +0000
Received: by hermes--production-ir2-7c4859dc89-4wlgf (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 5755a41e88419a5aff369e6877ebba6a; 
 Wed, 30 Dec 2026 11:52:42 +0000 (UTC)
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
 t=1798631567; bh=Ix1z0swKIb33aVxOa2YGpI0dEfTTXp5QLTlrDbeiEBE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=r0s4mQhKj+ae7c77PgGeRAzCG6W1sai3nblNFpze6aOp2PFMpuZLXVAA6A7Jb1/N8zBq3dGX86w
 3eaWPw2lWw0cHx2Ar4hjeWGwAjKI5WHB+V3taE6jbWbWqTkR/F8sX7WfRMjjumuwWLCQBi2wXlnGU
 wo+pXxySt7mi+CUtPWJK1M9NCim0y6itWLitRQTSNsKKLei7+ScIcmBnOn1WCSt/ekSTEkhInuM1F
 w9IWKpvoIsReg5qCCg0EMLwmR0CXr8w3reWf7qPkh29/tsv1oL2OH5aJA0wZyzpLoOrUPvDB2ghOe
 mCsgtmvS1m899VOrvPet1/6huJugX9ywL/hA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798631567; bh=nyFkYhIwhHaDmaRNYaHifi+zw7XFH7PiSS2jUqQtjxR=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Xcd7yy6LZJq2mAtFwWwPacfkWlF
 5+2NOLuLBvnOAZf7NdOpeJciX6UPAqNhpi4/XUxDvQlrcaSixtsRY1BpbCx8U97ihXkkgbOmefW/m
 NDh7JrHHUGfprqGOXO+02Gh+2tc7rtVJdXWisFlPn8wLfW/4dNxk+/03XbuxTD/Ioy/j6iVhF4eZM
 llJiB4cK0Jc+2AUiZSgdNqsW+81gSwnlbT+Venx8gkFu2e4t+eIXwt3hRA2qVNJxaNm8sPpQPvGbG
 q5S+4Lyz0wOJ/jUe5PPvt0DLB1mLnF7PjsmC60i3ynqT+vZFPvSJLBcSEggI51YOKG1Qq2qNe43Nw
 4gRHMcA==
X-YMail-OSG: N9URAuEVM1k59XsnVq9GS_aE7vWrM75_OA0MZvtg.wXVEtGsT_CK2JfSiXYfUzF
 zTVhZ4g21SM__v2m4OIZH9Nw2Io5eZqm49TLwdYNAhiQgvsdq8DWpMgd1i.iuSZvmuRRXz_LuBd_
 76xiReKhOp1k1zvAPHGMvSkm6WU..1kjxNFn4xFXmxgjv1lJJZZnmcgouXcy7QCQItrIvEe1E7oS
 46TqSdazm9VPOcsXmk1JOL7LPanT9dwX2d_TnI6mIsxrHOGpN9gEIME6Q5aXJRdBGxfRGJAOjapa
 h3lmWenDlTmG7yHXFdm_lf_VLTV.EIN8ECva2A1CTYJ.hqg6yKOAlDagObh5W8J0DckuiKBcjNYj
 h9JEO8DAUkEX25qBjuiKQpe5SrDSDUcZq8a61w9b0DBeJr5JGyAe1dznDkBNhOEt8klmsd92rK2u
 UpQ2d2es_WxkigMvzLePHhSwpVr3WbsSgVXNDOP.WJsKYqVHhbKmyn.1jnMaoea479oJltjmRH72
 FweNhpJ8WAlc719HufNOOdebHVh5E6jpySPVblONJTaLtP3PQPGSW_cp.94tkjYcU_4gNvily8_4
 hfBze5TQLNsPGcnTbqr4btlJ3VN.mOVWgsESTduVaFDaGGiwxACzpEGcE8lJHbBFy88ulGq7fkgK
 PqTdOZLqO2k8iXYdT9kOH1764Ib6J.MNi3N5.xFg40Fwej7stn_B5HNYqyFCl8hM8q6uaePm4GEN
 nJah9h9QgdmVd9ecou8s86u5.YnX1VjPypRvoCKtXgs6W8IDJPahbX9gugHsdLz5FssOivOi_yYJ
 Js25W1ivYkq9wCceHjCG_nEu5RwYKLsuGhe9zgw03mGjLdVXG9NXEALGfA9dDT.oKi2RDlbhZeZc
 ZSpRYZVpLqKAtjcmAoLLLvDuAxsJBxvbOhVSeeGSlsU2_nmKwGKjBogGDWw5uUd8twZKxk.L_B3d
 g5tSWEnRKzGPYLI8RUZfdf0weTWqPiHbS58AoI3jmXeufewFc10FSMJYT9hDW_xnIy9l0cOkIY64
 IG9GO.EV5tY2lFrDbGLHmxc1Te97muTZ91OdlXKD44WLQjO2MTyvXH82zU_IbB7Y.dK6CJPV2WcV
 mwbOQWtBz1o.VzREtkg.cXljxstPvKNlLHQ8z_cW4TdoyLRdcr_ckGfYEy8OyBUYXmB.2b0qN6KE
 YHD_HiA2nn9cQTgFTlb7EHWNDFLdrd6vRfiGgRAjx89HJ4ynJyx7FHHyWyv18oUxOUay65eLn30X
 OoCLlvueuQ9DLXLESu5JJO107y5yjUXdVkojkvO4JJUUK2l3r6Lr61oCBUvUR5.l_28jGMIVQ3nv
 JJ0HV7OEjrhJTfEcZyvAyVvygGMsTUrxA0.0ncj4lb41NyOf_1PM_Jik89uR4g1wGyDxthVGBXiq
 EP.OYjMANYrQUAsQG8sgJwikbEylNQCK5QiIAQbu5qmezB7JxlVeouMyZdT8by_o6rUaznV_Lcd4
 JUT0IZX.0WyQ8HjBx.UOS16VvV_8qGBCOl3LmpOFQVGY9Zk90AUb8F8wgWKQW_ZKwXXge6Vgc2b7
 MhwL3R4wFd.L41u89dc3rz.prmbjQsj4fs8e6zXhSkJHVFjW2Ajhd2etLYEcJiyxAaBxBqxy_3p_
 5OmhsqyLLrEag91nRjqzrl5FJnyEEf0XrDzvIWQFeesT_g_gb2tQKnGOqf_BKeSB49c8pJu.ew9q
 wN7w5DC5Zd_2xYt_G0kVdSky3uSm72BQbBQr1Rb8IiGpyxqQ0Ge.8wjtRg0N_rXqN.ojhfM5W5fw
 EvWFqKTkW2fkIccSdde7KvTUjbVXb..SD2MlCviHL_Ih6P1_TG9nvIu0y3HFRApXvA9v9z5jDRY.
 LppBo_yWvdjkcR3QRJSLC1DvdY0elQKerF64GB5DzP0ViCTT2tGDp_OO4uPBrxm6QFvKS5_pF8ig
 VXg6reki8O0Onx7Ww1XRillZI.Ij.k3cyGl.1CFP7NdHeUyqog4D3I1DbOMVXf9RP59vKh7tRTc9
 qVdPEKjAxif.v8tvizR0WcbNvTXc9y3kmT5NJbGYbQ53zzhb_pGbRQBdxrpdQ4HeNRswbLZhNVNt
 B_T16czksR8g9fGXHBOXpF5HtrizJWpaercaP7qUN30PbE9JnPeJcHB0TIBvRE2fKQuY15j8PS9Z
 UhPKohZshNb4GIBxeO_IcXhy9L1kMXmjpHcIvqEqVQfG7mf3gc7B6RoaVHB.Qp5Ja6giHQfCPvHI
 mzBfgOP8ngrEbUoJCUTSacv_7jT4MPuJ_gF1AN_GEeRkDtJq0nj5q6A--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 6c1bf25b-9856-4c0d-b0ac-89cc66b84b06
Message-ID: <04af8394-007e-4bee-bb0b-227f1e5ac16f@aol.com>
Date: Wed, 30 Dec 2026 12:52:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] xen/riscv: check that IMSIC identity counts are 64
 * n - 1
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>
References: <cover.1798539673.git.oleksii.kurochko@gmail.com>
 <8e69877e4a5c61704add7db324e55fa49c2ee863.1798539673.git.oleksii.kurochko@gmail.com>
 <1798626982.8631fc262581453bbf619ec5b2062170.1a2c685b8de0004b69@vates.tech>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <1798626982.8631fc262581453bbf619ec5b2062170.1a2c685b8de0004b69@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-bad1c0/1798631568-FC817034-0AA597F5/0/0
X-purgate-type: clean
X-purgate-size: 1044
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30.12.2026 11:36, Baptiste Le Duc wrote:
>> According to the AIA spec, the number of identities an interrupt file
>> implements is one less than a multiple of 64. Only the range of
>> riscv,num-ids and riscv,num-guest-ids is checked though, so a host IMSIC
>> node with e.g. 100 there is accepted, although no such file can exist.
>>
>> The number is also reported to guests, in riscv,num-ids of their IMSIC
>> node. A guest which does check it refuses to use its IMSIC then, while Xen
>> reports nothing. Reject such a host node at boot instead.
>>
>> GUEST_IMSIC_MAX_MSIS, which the number reported to guests is limited to,
>> is of the required form already.
> 
> Do we actually need GUEST_IMSIC_MAX_MSIS? Now that the number of
> identities is validated, couldn't it be reported to the guest as is? The
> comment only says that the value is inspired by QEMU, so is there other
> reason?
Reporting as-is means to exclude migration. I understand that isn't a
primary goal right now, but it wants keeping in mind.

Jan

