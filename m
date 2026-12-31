Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B61606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=eZXebbtP
Received: from list by lists.xenproject.org with outflank-mailman.1553298.1724709 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjAEP-00083x-Mw; Thu, 31 Dec 2026 07:05:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553298.1724709; Thu, 31 Dec 2026 07:05:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjAEP-00083p-Ij; Thu, 31 Dec 2026 07:05:49 +0000
Received: by outflank-mailman (input) for mailman id 1553298;
 Thu, 31 Dec 2026 07:05:48 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xjAEO-00083j-Cc
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 07:05:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjAEN-00DAZ3-Pj
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 08:05:47 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b35fea1-2eae-0a2a0a5409dd-0a2a4507e900-42
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 08:05:47 +0100
Received: from [74.6.132.40] (helo=sonic306-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b35feca-b4ea-0a2a45070019-4a068428b3c3-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 08:05:46 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic306.consmr.mail.bf2.yahoo.com with HTTP; Thu, 31 Dec 2026 07:05:45 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 054a79d78c85bc05605fbc0a14b9264e; 
 Thu, 31 Dec 2026 07:05:42 +0000 (UTC)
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
 t=1798700745; bh=kNqm3cyoqSftiEc1cnYIeP8fhj4w3nw1L96/R3grUeA=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=eZXebbtPN41aWojtpAk/fyTAhTBOlQQWVwBw/C7ngxDi3wN7uPQ7MvQdSBkvOuNrNykNngXSU2X
 SdJ997suwpIDWXRgEowJF2LLbikT5arjs1aTFD8t12Wsgk6R24NGf4hBaNjzlksXMBsTJIXhcHHnl
 1geKOukbci05HboELES0V+kJ4EhNoyALlljVkQRNhkDcjM2wBrcyf/ZKwD43rwz/tM8ua+G3zgLkI
 t3zOm2x7IX8O1LBNtdjHR2W+4qgJv8szcoTGzBvrOTPtLKp5moJ91CgVb3w+UH9azWgKTycSnQLj8
 gaJOAjVqCr6S6L4cWqluwzcStTUkdi5OY16w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798700745; bh=MmsnSC6MDSqywoyt+7k9s+hhgGX0wxQh2GjSUtrutXv=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Vk4HAGxAYVZ+sgsM/xIdgqeClq0
 3hzB4u9LlxS6Wakzq5CWRZs/63/nk3/Z2mTlX787y6ppuSU6nZB+jeh9g92dfUF30ySgmGfXcgnHi
 VI7pH0KcU5nWt8npTJ7Vpv9gzo1sRdi0qdTSe3tkVOmxBsZRglsXsSrsWFEZe/cBjmVnybqgmAtVc
 34igbsdL6if51eVzrPy5cqVHNIinOS0/a1jIKLDfCHP0Rb/8qdMcIJxqQ+STYmF/gpR/oLP4mXT/w
 B2S3BfN4HRJaXD7BGfdtFx7axwuyVYkim/JPNhq4+ujB+myv7+S1aEDKCoYtxVC+y7qUOWDpQCoCI
 XjukC+g==
X-YMail-OSG: hgzWtNQVM1l6vDu01RvTGJlH.q28OBrfJkFUQ61pXqJ.CYxULjyRoiEl_gXl2zq
 Fj3YzD02LdnXZM28xCviVeq1E340fwCD10dnDld3WLwFkTBy9REbrBdofzuvI_MOlejKzRgmhc5P
 HvMSSB82X1uOKB4OquohUEPV.ZnGuC.cCQ5H8fFg3ZQFIor2dfWSthvclbe2W8Pe4lSRkmj1vnY7
 8xgtHg5.Sri_PAgozHxZ7Se98cYB.eaAn9M68T7QQatUq5SOTyX.6aMG4xdQT.md3dsMcN4c6oeZ
 mVdqyzyt.YtUS6CH7ru9zlFNh8df34iB6zkyqzXdvFRcWD75swBAI_ZE5ranfHZRvVbKvGWJq4ad
 Bmal7ds_QfEoReW9gxr2mTOuH8p96_vai8AID6.r2xi43GvtxaF9m8XMymBkQeoeUlC52Mhk_UgG
 PJavwGFumifKDvjtOXhJ8naWGBcSQwDQDsBwPC2M19U_ucIylsQ2ZcOnaQ_Z9I0bSArbUZHB8YlT
 4TVBDSy3d1FVk6pte_ESrYY6sBxueJ4496Bvh2sEMG2SaPchYOnWV3I3V3WOyXwdyJZewtb.iiSg
 0mAiioXlJJP11R8oPPMRN7eiMxCYvVoiLg7wYfv.ftdiWtOuhKfStED_cnZI2u4TMAERwd2.fH2A
 S2l9exDn1F4glbmOcGQwPTLdzM2npRBStY.2di_xggqxWDEfEzI.GqE6WWI1htAxC2hy16IS.S_.
 6_.jvsOphssD0WJZ8VZOWPxCaemMzm.HdBVXK1ftH_OiEjMhD9iG34igejwRzab6baU8jOgI7tdu
 4FY12VGiriT8EioSufzw1IJ_pZjHkJHpbAMV6cZHB7aPjHTcKXVARxF2kmdXa09_lJzFmhj_gQe6
 pIq6lQGygjxY_YKWO3OeQeEla8Fw64BvyqkEOVg0nWAyaB12txwsHUEkWy9UDwov2XtsANvopy.e
 ol3ZlwTYX1g3NBtMjk7h3L.1yVHdccIS9Y9iEuLwSF6U4gtlf8uT9.XMyeZUcC03XzuLyKHwhOTY
 gzDZZHc7bunKJvJfnNAuQlQWzOIEBjG6WEwTifgE_SRGaLMsIGDrLoLld2JLoWEl9ovkKau4neOe
 OmUQDPmKgM5VxR.lSfbYHeqoU2Kc3DzHQqMqLhQU5viAcfwfowKRDk.LAla4Q5_TTq8xg1ICKTFl
 HHFhopc7WWx3G70BzgAmZK52ZDsvwbsB8QAqM9W0xqA_U8rm4NHBrR.NRCuGUVA1cfr0oO8LH3Ln
 yDE1wzIthooudZuBT7mdTy7BtPBdQtbSMr6ZXQSGBDy2bi4pB2qDqV3jEgTP3r6dvHZKhw7G_jsx
 WyuJFCruUtc7Mg7pkPiaSOp4r7OolM58cswmyToZvJ6pnqjOMoyCnhqOadE_LYlsxlBy.hk3bTRE
 jNzAoRZ7JBKC8YrpcPeBeUvboDM8Wi01eQTkd_TP1cvQ0Codw0xVj8lvMT6A2Mpo5eylI2Bim3FT
 CqFs1LN3q.mcbEGnG9uRftXWkZhYU69E4ojF27C6eNjMK_pC3oZ9W.12OzTvO_BR7D7YctvGUV6b
 W17NmRJIkgTSqMrpHbjEJ_zB86hQ3bnk8cxO1_jmhLgs6kmyc6NTzuk4Tfz4nFQkt0MJCskFqvYJ
 n_1kvcVPLsccMUwCqupljnHeeA6hZFtwNypa_x_Aur73nvOqYHan.ASIuFtHsIl27nv.hiB7DPSF
 9jWrhmQaR1YM5aFbhQL9wmrjS2EGIQUd1tIusaJ2SomJDCW64r5cntA.knEBHAceNLADTy9b4qFn
 9GvBE9r541GgpY3xiLxXbpFK_oMgOpE4Ibl9.jKS5ZMkvTaukRNBF6GgVkavh5erZ2yDUTpw8EqV
 rNckiGfJnkSoeg_LfytlrKTTxgcow6lzgxjIQT0eI6aQv56JBrd__0t1drn9LE8YUiDEq07LJt23
 zVXM41YxGkDaZ6IEowFhPkSwdLs3UWJVf5UrJHVJjw7BeuAeo5K.oQWDUPxdnQmUodRskBLhr76_
 qm_eMlqbK.17wpjMlxqssR8sOCWKXzyeqR7DF3Pc1kqEeXf0GKi0qKMvkl3Zc8JrtsDh2xBI7M7H
 I.1KuqyVlpLf.Vqki3oX.ZXTh2IfYmWN3wuD2_s8TBH90uQPJYMuSiUH8gUxF1_IBaASnpcuG0zH
 s6UqjB8ckJPb2rFjGsO.kgxIefry.e1TCYUPMMf6m4NK.G_xqDuLp.OWe2R6dWHHcr8NcVb.BUKk
 EdZOoHS_Hr9CGgrtCEV5xlPOjgpgZy6EPry9rPJZKXh.J_eIG6wJ4bOWX7OQChQ--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: c2b7c344-5168-4ecf-8508-b0ac2120abfa
Message-ID: <ece80996-0b68-4bc7-8fb5-7f690079306b@aol.com>
Date: Thu, 31 Dec 2026 08:05:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 11/30] xen/arm: acpi: Apply SRAT memory affinity
 information to membanks
To: Hirokazu Takahashi <taka@valinux.co.jp>
Cc: "michal.orzel@amd.com" <michal.orzel@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Teddy Astie <teddy.astie@vates.tech>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-12-taka@valinux.co.jp>
 <5f872816-4ce8-4954-9d8c-0a137b5f15ad@aol.com>
 <OS9P286MB722269E185AE23A7245057E2822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <OS9P286MB722269E185AE23A7245057E2822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ef75cf/1798700747-35CC7AE4-3B34D3A5/0/0
X-purgate-type: clean
X-purgate-size: 1480
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31.12.2026 05:16, Hirokazu Takahashi wrote:
>>> +static int __init membank_assign_numa_node(struct membanks *mem,
>>
>> membanks aren't a "generic" concept, I'm afraid.
> 
> membanks is used by Arm and RISC-V and can be used by PPC as well.
> Since there is nothing specific to a particular CPU architecture in it,
> it feels generic to me.

I'm not aware of membanks as a concept in x86, for example. And we don't
know what other architectures Xen may be ported to in the future.

>>> @@ -20,11 +208,15 @@ void __init acpi_numa_arch_fixup(void) {}
>>>  void __init
>>>  acpi_numa_processor_affinity_init(const struct acpi_srat_cpu_affinity *pa)
>>>  {
>>> +    printk(XENLOG_WARNING
>>> +           "This architecture doesn't have Processor Local APIC/SAPIC affinity");
>>>  }
>>>
>>>  void __init
>>>  acpi_numa_x2apic_affinity_init(const struct acpi_srat_x2apic_cpu_affinity *pa)
>>>  {
>>> +    printk(XENLOG_WARNING
>>> +           "This architecture doesn't have Processor Local x2APIC affinity");
>>>  }
>>
>> How do you know the architecture has no APIC of any of the possible variants?
>> (As indicated before, I'm concerned of something called "generic" having
>> architecture specifics right from the start.)
> 
> True, systems with APIC-derived interrupt controllers could still appear
> in the future. Should we refactor the existing CONFIG_ACPI_NUMA
> framework after all?
See my reply (from a few minutes ago) to 10/30.

Jan

