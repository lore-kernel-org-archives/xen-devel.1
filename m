Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3013C606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 15:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=MrkiUlrX
Received: from list by lists.xenproject.org with outflank-mailman.1553676.1724930 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjHtY-0007YU-Tw; Thu, 31 Dec 2026 15:16:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553676.1724930; Thu, 31 Dec 2026 15:16:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjHtY-0007YN-R3; Thu, 31 Dec 2026 15:16:48 +0000
Received: by outflank-mailman (input) for mailman id 1553676;
 Thu, 31 Dec 2026 15:16:47 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xjHtX-0007YH-ES
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 15:16:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjHtV-00FCeu-Gd
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 16:16:45 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3671d0-e002-0a2a0a5209dd-0a2a4508d910-8
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 16:16:44 +0100
Received: from [74.6.129.123] (helo=sonic309-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3671db-f659-0a2a45080019-4a06817b9441-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 16:16:44 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic309.consmr.mail.bf2.yahoo.com with HTTP; Thu, 31 Dec 2026 15:16:43 +0000
Received: by hermes--production-ir2-7c4859dc89-4mhg8 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 372fe9cad946ac935aa74dac6e71b38d; 
 Thu, 31 Dec 2026 15:16:41 +0000 (UTC)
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
 t=1798730203; bh=78fuZif9sfz2IE+RVdmO1hQwrlMRuHnV987f5g5KEYs=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=MrkiUlrXfpsofOsqQz+7dWFToHS8dnPvrp/W29TbfOeTtmJvlZwO+Czm0E/Nzf14Gmn/LZnutkO
 j7cVjSTFrzwV3EdDAF1mtABMAs3pxHAt0hu3TUpOuZHBt+I1wetlQZnwUFP21pu/0oK2LtdZTDX+H
 tA6iDzIAznTMwYHDdSEwff9duQO5fZPTWUCggW/RD9ZrhzipYy9ShPYjviAhEq04LMFB4D8cY9nEZ
 C+RH8oc9rw/XWppfFqyruVKY1JFtAxPmAjZJgQjx6s4oeHDHHoPStsbVIa5een0GhVU7VW9ADs96H
 IwC396iqrbcPF94HjWrlY3Yp3JZ6uDov8shQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798730203; bh=z3l+w1g0wKEBMvgp1yqLBdpnqvJ9K3DGKiM491g2ItG=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=J6MbtceaWv8i4pMwrHsbrB/I9Uu
 9qMZZdM2JQVKhroDYOtwPL9kyN55GVMI4I/7+CgG+ivvFY/90AqXPZjwtr8dby5abAb4+wa4oD5yP
 1NJJRtT8UGFU+mX5MtZ6Gmmr2MPbfgF1iXbAnW9p/1FwcblDll90Cix4tEUSmYO+M5GeoMW3pP+kZ
 fnuVgzIYCnZ9fT1LEQ06rM129HzK9hg0ywHygxr922CLhl+AHV8odXeF0NQev0fWmaDHeAWdfHDwT
 1fQDFixOi4CVMQ4+dWvaDyLE6gH+5VcxnAtkixDRqqVboPZyPYF8dwFX8HXTNLOspEJPy06LPN5kB
 irPNBaQ==
X-YMail-OSG: v._TdukVM1mjEltmTBqq6sSOT2IV0DSKIYn0DckU80JlltWzhCGBQRapJjQSevp
 EmK.DKIik_eLxVslDTQPK534QrvXq4oRdTad5giHoBGUssHkOPCw1XInHwON7T7Q8rDeJYEUmOQj
 8FncQXEtxqhgxJ0BBN551dmWFDzEiDUSi1bfQ9dpItVDLAcnm5rL9hexEfrv_laZ.yBu28UGiSWY
 9TFLAj6QGkgInIPYnLENFUhhcY5sZ8xz5gUmsJp7wFmKZ2Ogz7Ve7pdpVkXzD6Uox9luueVxz0mU
 hyoH5C6t7Kav68HlKnvtgzp._NwBzo8YBAEM0L_g6P2Q57dB5VnbbMCq1UZ6SIlG5SlbhLfq98cx
 .xnyoNWJlVkLW54FW64XEJZkvexw8AKJd2WqEqj8C3IgQQXqymUlxuWFJj38REFHq._IU6PIWanc
 k.lVIHPb3EdD2J9wUwWTzR48YKOLByTwAR1x5cjUh4pLa4lgTX3QGeBDLL854gvVx651Shszd5mG
 vSc7R_OdkiA30H297rIFUPF_UhGZuEEppfenq83mLn9lVGexMrYsovRGCEC9V6dfPSy31QkI9yhz
 w9AgQ8RHK5ICedxJDKS0R3Cv2KV4YgtlVhHbG.yTVIBO67z3YYXfl7PliE4ZbmaEFXV8H4UXrKoK
 uTgu1vxkK2CaevNkrv4VFf2eUbJdbfU0_hqFPGWB4XhEgqlHgJI68I0xpk3JQw6ns1s59WRSKyi8
 03jxSl2eA_Y8agZ4S2jcelD57UNYgTQ5mkduHyh_7Ubpav6UToKeomfwDfIA0EWes4M7EUitjxqX
 DyB66_oHW2okQPPPfQBHPOjDQ4iJWKkv4jUDnyAlZT2tITjMS1fiYGDUgn8SI4sEsocDKHCWrPqx
 doHMTGg12PH.YsvgWzms44I6n7F7Ttpe1pSQpCdAyZ8m8w3sKkPjfBp4BLncQYXPpbXU1kctDC9d
 kQoYHNqZfKd2N.aJy6M2G5t9a775o9KeZpSnJy2pfGaWP4dHQXabVyHG4f5oYHk4THXD74ECu.mq
 dYUpx0pWN16KYY006TnEJLITE510Ag8QWsnPF.ljFXf7haD_vCQkIRpTYlmxPNe9ZVO9.nL96j2S
 JPFI928sSEnD4GiqHLwMp2hKwQEHGsptJOBRbIh1ae_1bytr.mhRNZD8kswia1PKgKzKQklnJiGN
 X.33Fuw9ti5Fsw8zxFY9_KvPn_JCpLwW2cNeNAtBHKnCmM_3ud5KN0zMWBJv0fZxLbJbIyllaZ9P
 8el5argCgtoH_EgbDPflNcCmTwBe.0o6SKfNEnnDu069ySvcxjESOz27JrSwo0EvLV7VUmw2aLTl
 ejrfNje3Tkap6fP5C_owBOwP9MIs1EOALhxSztD_FpmqkFMdWyIdT2zi71kstsBe8w4TovnWcLCb
 iCyggpZTQnkcvReyLObvKrZV2fwJZ0fLL2TCdIz4ICDjf5Oyxv6IeWP5o0CNb.nfHXYuK7IcXmyz
 AuS93cBxJuRM.3a7JrzHvX8BJT7gpurVB23HtsxjlHIX__UQkZmVdFBuLS0JlDkNtfO8md.HP80Z
 .jq0_T6ZyCLUVYgrsLv5Cd_TgjqrCrWN5KqTbGDJma03CHbqAEaL.QgjjJs1NCI3jR1ppc3W_fMR
 2AmUsgAaHlzhAfRiopcMQDkmYT2OIcUF28haumk2jeaNwITAJJGu8i6WMjjlVDj61M_AS0cA3HI9
 sUSQqipgPdE07S2e3OPClBnnxMXA9bUW2jLg5wqzOxjjv7JnjmOLhNVaBV4uxgeYYwAQbGqo5sbh
 S2ACnrwVQ4atb5u6ZRDc7QXJNQKxUSp1CiaPQLqg8nYlmX9mBSHO2ATkyZjPPVyWEGwozOc5d7H8
 XDC0w21iyF4okAgBFcmIMiFRZ64oR0bFwnTxPS6QAmDfxzTBpLxw51it_dNfknVzp.c6pjBx1cFR
 uKIKt43UnV1RmFQV_XPeq.5mht5lW_Bi1H2Q7WFU0kNHFTaUMCKcQZxmfbyQ7_OjDstqYGdHTMMd
 ye4RafhEOM8WGC365UPP6ZJO.RV3tchD6udUTESb_ppqafVogZND9FxgQuy5kCIsF70nrxa5T4OG
 hVNXpoOsK6c9dCjv3g0t0lOaBtK5a_T1nan4jx3qcW6utYdNQyCWTvD_n8rmUtH6mLqkSWiS7GLO
 TMvC9DL1E9FUaTSzEjmLi0EGYCoif.5LAOkYZVOG6kcfF8rUUge3uV6PHMKNSlOGoDv5n4c2oC7f
 t51RmA0mKbsFb6AewPVhs.qKR.jOMVyZG9mzoXdZl5yctNrku.L2__mHbu_d4d71j9G8y6g--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: a525ebb8-35d9-4d21-9db9-dc45d6b19a38
Message-ID: <f175ca70-336d-40da-9d93-70318893b82d@aol.com>
Date: Thu, 31 Dec 2026 16:16:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 10/30] xen/arm: acpi: Initial framework for ACPI NUMA
 support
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
 <20261221112107.338468-11-taka@valinux.co.jp>
 <83a433a1-eaa5-4d51-8690-218c92a27fb6@aol.com>
 <OS9P286MB722250889217E42FE0E4D544822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
 <cb4a4755-5539-492e-875b-d78723b6c5e3@aol.com>
 <OS9P286MB72228B16C6BF7E046A564022822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <OS9P286MB72228B16C6BF7E046A564022822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c1860d/1798730204-D6B4187B-93E627FB/0/0
X-purgate-type: clean
X-purgate-size: 2125
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31.12.2026 13:20, Hirokazu Takahashi wrote:
> Hi Jan,
> 
>>>>> +void __init
>>>>> +acpi_numa_memory_affinity_init(const struct acpi_srat_mem_affinity *ma)
>>>>> +{
>>>>> +}
>>>>> +
>>>>> +void __init acpi_numa_arch_fixup(void) {}
>>>>> +
>>>>> +void __init
>>>>> +acpi_numa_processor_affinity_init(const struct acpi_srat_cpu_affinity *pa)
>>>>> +{
>>>>> +}
>>>>
>>>> These are all generic, yes, but ...
>>>>
>>>>> +void __init
>>>>> +acpi_numa_x2apic_affinity_init(const struct acpi_srat_x2apic_cpu_affinity *pa)
>>>>> +{
>>>>> +}
>>>>
>>>> ... this one's clearly an x86-only one.
>>>
>>> acpi_numa_processor_affinity_init is also x86 specific.
>>
>> Right, the names simply don't make this clear. When making this
>> (or its use) conditional (see below), a brief comment may want adding,
>> to indicate that the overly generic naming is an artifact (of how ACPI
>> has grown).
> 
> Ok.
> 
>>> I noticed that the CONFIG_ACPI_NUMA framework has x86-specific parts,
>>> but for this series I avoided modifying the existing framework. Would it
>>> be better to refactor the CONFIG_ACPI_NUMA framework at this point to
>>> move the x86-specific code out of the common code?
>> I think it wants to be rather the other way around. The new srat.c that
>> you introduce here shouldn't be needed. What you need to add parsing-
>> wise wants to go into numa.c, with existing x86-specific logic as well as
>> new non-x86 logic suitably conditionalized. Preferably without a lot of
>> #ifdef-ary, but rather with as few as possible IS_ENABLED() (perhaps all
>> that's needed is having such in acpi_numa_init(). At least from an
>> abstract pov all of that should continue to be tied to only ACPI_NUMA
>> (i.e. as far as drivers/acpi/Makefile goes).
> 
> Merging drivers/acpi/srat.c into drivers/acpi/numa.c would require
> #ifdefs to separate the architectures, so I would like to avoid that if
> possible. I will think about a cleaner way to write it.
I don't think many (if any) #ifdef-s would be needed, it looks to me it's
(mainly) a few IS_ENABLED() in acpi_numa_init().

Jan

