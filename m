Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4A1606A686
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 06:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=OQfRh7Bq
Received: from list by lists.xenproject.org with outflank-mailman.1553251.1724688 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj9si-0004N3-LH; Thu, 31 Dec 2026 06:43:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553251.1724688; Thu, 31 Dec 2026 06:43:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj9si-0004Mv-IY; Thu, 31 Dec 2026 06:43:24 +0000
Received: by outflank-mailman (input) for mailman id 1553251;
 Thu, 31 Dec 2026 06:43:23 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xj9sh-0004Mp-4d
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 06:43:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xj9sg-00EGpb-Hj
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 07:43:22 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b35f979-8faa-0a2a0a5109dd-0a2a45099b06-10
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 07:43:22 +0100
Received: from [74.6.128.31] (helo=sonic304-56.consmr.mail.bf2.yahoo.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b35f989-be1a-0a2a45090019-4a06801f950f-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 07:43:22 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic304.consmr.mail.bf2.yahoo.com with HTTP; Thu, 31 Dec 2026 06:43:20 +0000
Received: by hermes--production-ir2-7c4859dc89-hgxcv (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID be8860f0a3b8ba0ab4a5464e51241ffe; 
 Thu, 31 Dec 2026 06:43:14 +0000 (UTC)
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
 t=1798699400; bh=9ZxSXgMswPXHJsAgP9JLdyyaCRWwk9lY4tOW/o1DEQ8=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=OQfRh7BqaZlGeZ0lJFpfa2Ex0P40VkjPGOHc5lsBx0sXALbQNF+XrdJP+iTVOzb3aS/Pjd7uJ1K
 lvmesqhK01EAUNGgguRZrJPfK7UNNa98jnqeUFLq0lxdHI/9GZRAUr2dZBVQ+F0W1f8G53taJEzlt
 I2uCybLGpMUEnewULNf0MvORZp9pd0zmGIiFFgoCWNLYxZpkRPIIBZOCZlEIzazu37PiA/0cg8DLk
 QMhRVJPQSWC1EnFh8QUzQWOYy797X8LqjCgu5TGzEzxmEk0nMqvPmUverVPAb3Mf3k+6Ib6jcaq4O
 VusfOPVqaRMJNdm69/luMcfaAXcs8P+F6/yg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798699400; bh=9YMHysJS+VXNSTUJ04xNOOZCOLqwIQCEPp6TWk4IyrF=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=RWZMKy+jVHjPnEfj5byxyGOc9/t
 6nPiy67TTZ69JiI7iEDMEMPl3mm3+S3sFv7L7qv3/HZjk/6qJKhAhlWLihpxCnLDzrKFBinNUx+66
 a+ggTtJoNV0sQvQ9RvFzG5aqO6uGj7DOOjTfv0iRydF7mudSg4gLuSzr0BsFtOfgva4duJrgE2K+n
 /LAi4NpM6NecB6d1lNhGX92ws0P0U0XnJoX6CYXuDDvhp4kJNBD/ZPz++rL16lK8WfCeAx8zsab+9
 3oGoRoNmcybNvHktBzAuUDkD598zgCEwT987uJhoIeL+cdblVv6NliYtkx8ph+CDdu2GVbP4gOOIn
 6g1Dxpg==
X-YMail-OSG: DTb4ouAVM1n1V1DpzlwSbJkaBVfY_zDQjf5hbsov1yuO3z4.ZFArzUIEaHawewI
 uxxvqkEeoBlhvqoSedO_NnRS970fNwR1OvTQ9_Na9s4_zzJmVwVaiwj8BK5LoJD6MM5v042uYL.r
 uTOAsWfiboM7MsOWqs_n5LzTOT.ffAh4KD0Bw8XOQxrregDzcU7gqioFGTiDkjbG0if8O1AiFTnK
 wnZyUS_5KdVSh9pk1t3UhCOZcnlkRlGDDoUcJkQ8LWVtLuclO9S5qxkMJWo.Ehn5qHSiGeTQ6h9D
 KqoSioUQslufBKs0y.zCBFxsFqgOtUqNJSB1wD.9aYQm.WfKubGdieEhKac17GyMcD2wgA_ksvYr
 nUB7mhYDHfNhVrJLhqkTvTxgmyk.JcQl.e927uQRb1eRgmOgMRRkmGf3cyXcQVZzZ143h7BMGNiL
 xf.5RDGBb2hd44gcWSMNlmFxtRL8.TW7BbjtybiqxT5HfY1KX2SlhmhlrLEeb75e_d.nonrAVKiX
 s_4eCsIjgZByzGcrAHJlGZ3fW3xXU1yZENjDgMDD4W95hrrS5t8RSJIaj8VwfUiNQFVPpRxtdoDy
 JnHAchf6sKdjyt.qQbuicXwGRLoG7cyI7l757kWtX32y69DPp4v0.1u7sF82386OoHbIXRlFYW7L
 CGxT31JSM.i5DTNUMPMHxFWgNG_0_f68BMeLZwomuIawX7TbdWU.GTykilceNAd3PwvZ040nslFi
 cuaeWJ4XUxhwI6xVo5o7m6fbjVdpj24t_1TXf7kY293jV8F5_kPwBKZryPn.XASY7ypFYz_m5.99
 NNHCj6OJy94gCjukT38Wt_BPGfzxBKG8Y_xjuVSPgeWLML9EOZqbb1XdkcXJ2HhN2xmsf9LlG0Xg
 O6M2vPB.M8zc2qjwnJ0w8sxp61M.vxkmba6qeg5DKwbFYD8Tp9fl0uYwGfjO.tBbIKltd6f.5tFJ
 HPjzHs3FnECuW1MZdmvdZpYrz3CWsu5DConwHjjnwvTe8uhtXVIFAgafelEwAAU3sMaqQ42POPif
 KpC6llZa7vn252sj_SMZ_hijZ1CE59Y7XiBhhfdKmaO7FOfC6lO5029MexAzIdZf7EGiYRKsfjIw
 tFhYRnOPm1u4QCpuo7919znmMIsiGPBZQIud5FAH7N3cq.z0TLnzP.acp1WZ_2G7r98V.Vmu6XmM
 Sqq9v20yz3.KvPcx4TyT5VfKfZaWvINTzR6Zed4YFLNHKKZapte07C74feUT7nol87WCQCrK_SFi
 ziHR.B7lsAXvuXLn64Ge4BL7PWjajzN2ZQPYhl.V.XOeN2MM8UCvgiBfx40G0ReAB.FIjoJPc4Sy
 fq719rBHUea5geBRbTYan3kLfiC7mqa63jI6q9aBxRX8.ZaTJ44RJVm0XaBEueN9ftA8VWdEQbEq
 Kxm1JVVm2SIn7cNpnMeurYXjmnLG9YVGP478gYMFs3C8zb3_4Y1AoORFCRxa9ixQWXWeePf5wYd3
 AUHLDZdRYrKpBSXTDM2LQIkFUrWRYIPLBe82Cuzhu8EXFJp3HhFx0vMiXrHwXHslnS6cAH8MndLe
 veidSGcBgxynfPX29iDtXpcX194oVFnfhXw0L8_dvmAncrCEncmkAgBYp8IMPD.vUrSPvFvS732J
 BfviU3tZUBWLsPb2KbskTuS3qZ6dYrhrdrKR.j6ve9._E0N6cBgt0oMaYawAdwuLqQzLNQQs6u8I
 y09HB_jaQ1AcQMz1QDSCxSp_XgtPdRBoAIfILvL6wzcVYq7lHSJmUZRxyzKNQyyBlO8D4ndYhLFP
 D7BxxB6xNw2lENRjQNnF7QRn1zUSUYq5m1DGqza1k6Dx8klmHhLlrObswmubIJ_7vmBYBY9Izbi2
 S9GOEz0sSo15DnY1x.zH5sXAIKvtlal8zFeVj3zS_o2Rge.Rd6GoObgKmZNFK21zG1VO_7Te3FCD
 j_L29hMBG_ATGS.akWJJ5KTrjLCKnLAs5QUGNcFe_LXPN595Dc4yMO0Kpnmxq4.lrXKAt13z1Oxr
 J8YK_0ktYWoHOIM4BXbeNBuTKx6uHy1He6QU.6yTqjtdu2NMe.qL9iirUVKeiCUYssoJR68hz6.0
 PrU8aakHic0k8zFz2nd9wlyrU3SKC1BoygGzQ5Hm8TTARQrTlA0SRijINdYV1vCq_SdS3XHJuBvU
 C_R7YxSRcvcE6QYeTwUFBomiTY82V0WiUYhD69hS4E87269gPjjJsX3T1Z3CIcFzJjqZyRi_W1YB
 f0If560u4D7mC07Sq44YIgapckmwXYN0MiM6lYzAIYTzVqx7qEgBhRUq7xHQDb7k-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: b3cc13fb-e28d-4716-bf04-db03bee02798
Message-ID: <0925c2c4-c98e-49c2-a441-438128853365@aol.com>
Date: Thu, 31 Dec 2026 07:43:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 02/30] xen/arm: Introduce CONFIG_DEVICE_TREE_NUMA
 config option
To: Hirokazu Takahashi <taka@valinux.co.jp>
Cc: "michal.orzel@amd.com" <michal.orzel@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-3-taka@valinux.co.jp>
 <22e47098-2b24-42d2-8284-0a24281b3649@aol.com>
 <OS9P286MB7222F14ECD1AB56126369461822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <OS9P286MB7222F14ECD1AB56126369461822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-bad1c0/1798699402-BE2C4034-64291F1E/0/0
X-purgate-type: clean
X-purgate-size: 1754
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31.12.2026 01:33, Hirokazu Takahashi wrote:
>>> --- a/xen/common/Kconfig
>>> +++ b/xen/common/Kconfig
>>> @@ -149,6 +149,9 @@ config HAS_FAST_MULTIPLY
>>>  config HAS_GENERIC_CPU_TOPOLOGY
>>>  	bool
>>>
>>> +config HAS_GENERIC_NUMA
>>> +	bool
>>> +
>>>  config HAS_HWDOM_SYSTEM_SUSPEND
>>>  	bool
>>>
>>> @@ -228,6 +231,22 @@ config ACPI_CPU_TOPOLOGY
>>>  config NUMA
>>>  	bool
>>>
>>> +config GENERIC_NUMA
>>> +	bool
>>> +	select NUMA
>>
>> What's the (logical) difference between NUMA and GENERIC_NUMA? I.e., as
>> you have only Arm select HAS_GENERIC_NUMA, what's "non-generic" about
>> x86'es (ACPI-based) support?
> 
> CONFIG_GENERIC_NUMA is intended as a common NUMA infrastructure for
> Arm, RISC-V, and PPC that works with both Device Tree and ACPI.
> x86 Xen depends on x86-specific mechanisms, so sharing the code
> with it is not straightforward.

Taking this together with e.g. ...

>>> +#ifdef CONFIG_GENERIC_NUMA
>>> +
>>> +static inline nodeid_t get_numa_nodeid(const struct membank *bank)
>>> +{
>>> +    return numa_disabled() ? 0 : bank->numa_id;
>>> +}
>>> +
>>> +static inline void set_numa_nodeid(struct membank *bank, nodeid_t nid)
>>> +{
>>> +    bank->numa_id = numa_disabled() ? 0 : nid;
>>> +}
>>
>> The names of these functions need to be less generic. The "memory bank"
>> aspect must be in their names. Perhaps s/_numa_/_membank_/, as the _nodeid
>> suffix already carries the NUMA relationship?
... this, it seems pretty clear to me that "generic" isn't quite as
generic then. I have no good idea how to name it, but like with these
function names, imo the Kconfig option also wants to reflect the
particular aspect(s) which Arm, RISC-V, and PPC have in common.

Jan

