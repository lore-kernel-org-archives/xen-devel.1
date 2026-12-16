Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F57E606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=VNCZCK8E
Received: from list by lists.xenproject.org with outflank-mailman.1534043.1715607 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdllc-00032a-HD; Wed, 16 Dec 2026 09:57:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534043.1715607; Wed, 16 Dec 2026 09:57:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdllc-00032T-Dr; Wed, 16 Dec 2026 09:57:48 +0000
Received: by outflank-mailman (input) for mailman id 1534043;
 Wed, 16 Dec 2026 09:57:46 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xdlla-00032N-Ni
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 09:57:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdllZ-000fjr-P4
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 10:57:45 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b226090-bab6-0a2a0a5309dd-0a2a450286a4-32
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:57:45 +0100
Received: from [74.6.134.40] (helo=sonic307-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b226098-4900-0a2a45020019-4a068628ad5d-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:57:45 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic307.consmr.mail.bf2.yahoo.com with HTTP; Wed, 16 Dec 2026 09:57:44 +0000
Received: by hermes--production-ir2-7c4859dc89-w8xzb (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 6ed0b615064f97d72b72aec1adafdf27; 
 Wed, 16 Dec 2026 09:57:42 +0000 (UTC)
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
 t=1797415064; bh=F3y6OU0lkZhIjUSsOYbutGqmdEw5XfKIl2lh3XRXFLc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=VNCZCK8EOgcOHwakrpfodXZQe4VBpVzycai/bVWvmZMN5nqfJXVmVMzZYGmYRrR37aWHHejfYQ7
 K6/D3Pfi2FI8nmzd270sb64alHrFT/qMiXX2a9oSIjFT2+3IZMpJfxfTfjtTS2Lac+h0RZrLPP9fb
 UsqJnqcgcYTvYRZVEK43Cqx/3JR2HvTv/Iyiubpll+iwcPicvCVgJc0sPkBGOU049aRy3ZiaioF2l
 0NZyZkLfcQU11EUWiPktqw4WBBfhmoO3Byd8HMOCoqYD49GrkPnM9EyeQu/PjgXzJ3Lm6FbcKy1OE
 EBbUUjI0J8v8vuxdsrT3T6KPKKZyYihH3h/Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797415064; bh=uOZYtPoW9j9+UdX4T6GTiNl2pUSirVBe4a7akxaD5Rz=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=EDCWgPLwxj059WJrgiEh8CUZWVP
 wyTh5de8eUoZiut+pQm1OdDYK48FK6W3a3PtWtQABAxoAfsU3DgK4bWHeOWUOCH7aH80ojp6//ne2
 q0b8w26Z6qMtPfwB/4Pjotf/AAlF9sGGflWbIc8d3+jydqAje3uriXDXDLTbXHs+QK8KR41vhDI3U
 RYnsufP2bym5dkmaxSmQ5icCQqyDG4dnZv09XEzePVrxcnUgf1mAM8L4iF1YsBjm/cPM+ob1+oiAj
 liun+NVWn2KxVY2/RLoYwdR17R9MN6jE+uqJH1xL8wVJhDtf2/tgcyIgyGQVG/jSdEM6rbG5A4QtG
 Qxzf1qw==
X-YMail-OSG: OVTUk24VM1kgPaikZapxuEIlV6mE4_859WcIoafxmgWbsgGMhsNQOYU8y5i.gYD
 qOsIfbI6JeV2rUEjvQEXZPLl0zyWnTk.pJoVZlrCplbYVoBe9n6Q34UPFXhxEie19.4ZJGreglw1
 qvcHCUO_7WMnmXqfVcUqH4go84yNMt.R5g6mdSTc0i.p_DHGSbc41yzEJWtgKyAMqrOCZN6gFndE
 TjzvaLJJGpW3v7_YYxLnNsoFoSwh_rrhfBV.6K8JB3RYpjgSdzz3dOqR63gg.g1nS7nwLas_VCaN
 X4bgm8fA84CJ52uKdFTmDAEFUTezsDErPJubX_5rkbZlfpp3.3Hq.whotwTwmcsOe.OiHlVb7HDl
 OJ5D8i.X924HfXc1Z5qU7VMF97pmn_zb0qP7Tz2cNfq7PDbQWoSA.JpavBCG.L96lCb7zm7FxzAc
 Lh1DXYQmZCx3cVS7tFTKf4FG_kiFEe8Ep0We02Ph5S.IBoAfgK9lE3mE1f6fU6lZVy0PnQ14uJiI
 9zPEQYAvUrFE4CcL0qV9WNoEhEe.zdWIiW0Kv2gLvwPChrNsAfCBnB6irjjyyAqMrq3pkqgXagTB
 dEPK6zhtlBgiRYTxhGaAhmP0P2LJAt.iOqLxDkELiOIGNWnXHlAWAzzpcydz8DGaXO5SEZkdOHDZ
 8xsFo2nQ7ovQ35TEeZhsrp7JtyHejvC.loPgtRq9HAiieGOeaLsr7Hr69zSWW69_z0oOYrIdI0DO
 A2Ofm2tImOMXgEgmZYeoI3ndPCuSKBE6KBqX63guf1SE8f0ffS2G2LhudLbRZZqWX7OD_WqhjjTX
 6W.7S9DMOByHkKq6ud32FJvvWzJo_FmYFRNApV6EaXZBQWHYvDtzJE6gZrgsBBcd6h53hlt6T6Le
 ozR7cb7qSwmnGOR2v_wmlczMi8ybj.lddpmNP2Bzc3wtXwCz5d5plzjjmrnCoaCfsUqe9oL8Ajr9
 Dydo0s8sYLV2UzJGpgF9YKTW3gRtwnBHis1bV7t4IN92dUUqBBcrC5t6jOKQnhRt5s9qLmOysGxt
 pWyMrgs.OY8V4hj3MyyaL4oJX1uGnsHURMisgeTKOLZZLsmVU5Z5aAAo3HmCg662zQBN__wBlUFJ
 Pu9G62xQkUm6Lka1znssaG0J0qBMYZgoYWTV0TD_Rai2o96E2UWFagmXdlqH9kM2Hxc5Hf5Fhj7w
 12sPbru9aubN26gaimTk4x3XdDTyVRDnLGanbddNfY2OYe7NImDub6zenTTeX1I0vGS4rrkvq6sF
 MjXas_Mp_Lvpg9uwqLPtSOMDpEl.mANjSMvuFL01IrEy0CVaNYvZ7.ZigUgP_KOfvvNzdJ9n8N2T
 Tzu4.XbcfOplo1JnWZ8jOgyU2g0BfwYmXvK_W_HxwB8VtRRQ0qkNgHUOvjd.XGS_RjfTJZZ_qfba
 uZu9aExwfTkqWUOhSTDSGL83N2I2Sd26JUnN.Uii0zfNh1KQTTG3N7ztv_TyRcxRy1CdjUjbF3_1
 slR8tVnUyLeQFS.XlFQxETH90Ad1S3Jk_cmsRHXO.OLHKc3WNkGSOkgBVQathpV05tGpe0pr30Rr
 NUqQKcYfHZNLGOM.oJ0FQFqP0G6wMA4f9bMh1uyuzqR6niz.m8_KRMPY1JK30ydeSRUz.CEeC0wZ
 G.JUzeVXe79ijoX7SDuY_n9.pUFRbsad2qY4d0i2co2W9vecj699qVXr9Fxfh9zddvuwPtTkVkgp
 Y8fNUz6riN33XdwT1NQaZUp2nA8OYUhxhesRHMpzsvGs93ptXDzUuKFMTOb552y9.ne3wHkO9qjk
 T0yjyOphAZsA_nfY76WnC_WqWFcjG3VZ30oUF3aGHGhzoKZ4e.vul_r_gkqKKtiuyP0sjO5011_L
 qXCLtSYUX2jLZeo_8zBwe5UjTv6uJXDh7glzCJfpCk.dcgFD3MMFNG58wO5Hz9AfWz_FJ2Un_jeT
 daJErJM8S24LeB8Rb0j8nHuPak6XJN9S5yspyVxiutMROixLOsWYpLqg4deE9am7kuYUv7xdPiOL
 sxxHJ7.DTtxewW1FERd4GBTkwsMNe8y1FAIQuVPfJ3DHku_qynm2NKhCRz0UWQePXT2TkVHpM2zC
 6_AiwVPQ1IGe2lJG2hBu8rChKu7sVD9ly3TDm_YHD.vpOm5ezrw4WgoofDB3jQKV.KUuqc0.ErzJ
 lONZyzyz_dTCghOd1JwdfbsnQVw0kaud5G5h4zNbSSDC04Ixh7QGh5BFqOgOOWZdvFF.4SP_.a4J
 6HLlayUdpd6i7SeKwTyjvX47i1wopd2fp2ohzg7V..OuGnB0HMIL70Q--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 5e0cf3a1-cc6b-400f-8dd4-6583d5c262e0
Message-ID: <f8d8562b-17c1-49ea-82aa-9f06eb676248@aol.com>
Date: Wed, 16 Dec 2026 10:57:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/6] x86/svm: Update V_TPR on APIC TPR write
To: Stephen Cheng <stephen.cheng@citrix.com>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, Jason Andryuk <jason.andryuk@amd.com>,
 George Dunlap <gwd@xenproject.org>, xen-devel@lists.xenproject.org
References: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
 <20261210091428.1754368-4-ross.lagerwall@citrix.com>
 <20261216095415.186009-1-stephen.cheng@citrix.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261216095415.186009-1-stephen.cheng@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-720697/1797415065-F972E6C6-95034926/0/0
X-purgate-type: clean
X-purgate-size: 952
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16.12.2026 10:54, Stephen Cheng wrote:
> On 10/12/2026 09:14, Ross Lagerwall wrote:
>> +static void cf_check svm_update_tpr(struct vcpu *v)
>> +{
>> +    struct vlapic *vlapic = vcpu_vlapic(v);
>> +    struct vmcb *n1_vmcb = vcpu_nestedhvm(v).nv_n1vmcx;
>> +    vintr_t intr;
>> +
>> +    if ( !n1_vmcb )
>> +        return;
>> +
>> +    intr = vmcb_get_vintr(n1_vmcb);
>> +    intr.tpr = (vlapic_get_reg(vlapic, APIC_TASKPRI) & 0xFF) >> 4;
>> +    vmcb_set_vintr(n1_vmcb, intr);
>> +}
> 
> I noticed this uses nv_n1vmcx directly, but it can also run for a
> paused vCPU from another context. With George's ASI series moving the
> VMCBs behind the per-vCPU mapping, I think it would need
> SVM_MAP_VMCB_ONE(), as svm_set_tsc_offset() does since e28c4eaa13. It
> is fine today, so it could be fixed either in this patch or after
> George's change.

George's change went in already, so this wants addressing right here.

Jan

