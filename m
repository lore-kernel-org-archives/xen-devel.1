Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48162606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=KUxVKNX8
Received: from list by lists.xenproject.org with outflank-mailman.1553290.1724699 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjABh-0007Qd-6d; Thu, 31 Dec 2026 07:03:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553290.1724699; Thu, 31 Dec 2026 07:03:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjABh-0007QS-1r; Thu, 31 Dec 2026 07:03:01 +0000
Received: by outflank-mailman (input) for mailman id 1553290;
 Thu, 31 Dec 2026 07:02:59 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xjABe-0007QM-S6
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 07:02:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjABe-00EJ9A-8i
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 08:02:58 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b35fe0c-02d0-0a2a0a5309dd-0a2a4505e932-36
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 08:02:57 +0100
Received: from [74.6.130.123] (helo=sonic316-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b35fe20-6ecc-0a2a45050019-4a06827b86eb-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 08:02:57 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic316.consmr.mail.bf2.yahoo.com with HTTP; Thu, 31 Dec 2026 07:02:56 +0000
Received: by hermes--production-ir2-7c4859dc89-526xz (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID e6333dd32a0001a2d61f19276df59205; 
 Thu, 31 Dec 2026 07:02:52 +0000 (UTC)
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
 t=1798700576; bh=+313vB6GIUD/C0J1aHw3OiA6fWTyAaFXREYppcVybms=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=KUxVKNX8dMB/6aEJ3lSqxtAqEB1aoepVOsgmUdIUrTIZ9aCtriWcFPmSI5UmZ8a7F43aImW2Mi1
 UKJk74ex7I+KcQJxHvVmUE70SdGpeMHDtIkk3YIB5FawXuVJexWGyJDGhktQyKvni3X69owGYR4fA
 UhMlCaRn79n9OYAGFy/dBSZbZ/lngqnt6UxQ7OJBWKH+uH7qDz9/wpgQOzG+J3Usj9UqPh+aeWt/I
 g2jAXIRWAlqC0ubNCJHeJMX7dGm3Zu/HiA7BZ/9eWyfoGGTII/NTlQwOVfqmkAaKkZ8jsII4is213
 mYpLTRNRL+ziaTTBchN67UCnLjk22bD74Rfg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798700576; bh=oEHjl+3BivhcQwChokywmbUzK6SSEvvA26P0W0HWzwn=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=LHdkTyh3fcyhiOuhoQSXOEI7lfi
 MDKcYico9Ukt4c7MqWad792xds3PfEiV/lOOVBBg1XEdXVlFHpjB1W789FucDEyPsMTOUFT2p6oCr
 ldbmqROMnpka8+7OfQcaGZr/IF3V6HRUFnRH6uCwD/8TC7gLaU+ylbwQ16ygGYMkoJRBV2X2PelWu
 h3a+whR8XohMP0MIxiIMYd58rujQF1PkgSb2ujM6EEa7bh/cnoH1DBigZOa3LE21eNLlU7suD4hoF
 7hdRMdkep0i2H9tt9wFdrMrRnnGqyYBIUVWL7TGataRKhScGjjl9tF0gn4tZHmaV3vzeVTUrXzbUR
 9WXVBMA==
X-YMail-OSG: 7YrCE.wVM1nyVtY7yBjGBZqk1QQEcnsfTnqqIVBqLm82qZ9Mzp2kywPau_5BnuY
 6zeGJQX0pfvysIZyY2bAmg.fS5JdMVNn0FZyICkgqHQqsvT0lydF9Xr6FXzcrbvDH96PG9LMPIVx
 jwAT6nc5HN3V1Hx9Li7AC9wTC4SOtgFiF5SESTHGQHNXJplPmxsz6AYSrRArFQ2W7H7SsmVZYplC
 QZYzxmjfM5vCXNXLR9LGLYOdf1DLlJhiMSMWCQkkDijfjR2mH1yZsu.k1YUZCduTrIRabI6wqRVC
 Zc6LF1rpnimNRsKDodvV_4MVi5we4NjS8W9d4xdehSg_Rkaf3plp8f7iM4AJXcr__Zu6Iri6FuQL
 Ad8veu.EePbwLdNGoqVFm7Ct5e_Ma4qI0Y_33IgmxkLuEJUDeecikmBAFOztWSta17ZGEDlG0c3V
 1IACZY0B6HDD85FAdcCmS4ySX8Au.h48IPxMXEFT.QNxGqkDcbijE04T8rqPkPZIVprpZeXkkou5
 .KjkyAI7pwwlR7spU0c6P3EAe_NM5kFiZluCOpTFMjbK8X.1zNBtBCl4nabskQ66q4jYbt..OB2X
 MYfLhmUCdvzrP3qVGXBfxIdwat6XOj0NzTl4MIipl5rM44fpyQ3gNKzm8XBXVIK1BJNxOgnaxDah
 KWgfqVkmJ7589uIKIM7e.G8FrwUoeM.3D2jS_n3itnknFvYrzEOFpv3lYIeyYOPfn_XPGzKYV5ca
 kCGaUVz9hCcAYh2d9U4LMSJtORxupFiL.42k55roo1Na_uM3pm95DtLWLeYmJ.lvfMp4_9ZFmEXZ
 8imTN1nuBmE2KUh1m7HuvUDQIgVJF391m5i1omhefwHuIpok.fANmWdU_32wCd4OLJFjrzfRZvse
 RRZ_nkYpZHzTtwwt.VYvpyFY3S3Ld6gXxzTFrjPuOeEOvUfNZp3frLcdN8g7NsSNsyr9e0RKtAFU
 m46JG8bfjEQWtZ5gB63_b7gYeZ_F1jk1.PGmPYWmlBQShPdnSWi2mhjfJijhpbiEc.jiTilqYl71
 uQSUrnjMqHFOgPy3svRrT7tQ4od3q4W6qHXRNA6CI014p8OZB9ntlciAuQtcWI_Fo32TEjYxVnrC
 IsmIERZ5pK9Ef3NbrsO4pb3q7uslUDX6M4wWWhUkf8CPq1OYuhd368R9DIo6lomYsx9x8QGua7oo
 JGQO9S2Bpf5XX83y.rqRjHG5DT2OlQJfayd1JGrQxW8HqWSF.ZmALecwoV_gH9crE60EwDam.Czr
 X1PkXtHmyWrWokrv6bjAD1exNG2HcRv9cJU45uWjeOYVbFf_CaRUIMt0H6aHjeiz5hhG4f5yLk5b
 1C0kFtN2sPI9bguBHc9qlje9Bae5XM5TjHBd_7kiEkIIDij0ztFCWoxGueCjgZUs0iM23dydsacB
 ux.BS7qJLfrrNc32qXhbsXYa2thpyeKc_6pnagUGWb60zsaqrK1ewA6kK5bLE3Ki06YDKQEieZbi
 yiyZsi7hLGkbDeamZQmOVoVxV.l6Ww5ytoCbVKBd9t.I8dyUuyKt0iYg3H20x.faMw8FvUJbCI48
 _9aWad1Oh_a74wtrFyjamXf_wIcG6v6Ug4f_8R9de_hDGu574AB43481girWTtMzWt7PH7WlGIhh
 6qjYHF7R6nGIHTJuHRdIsHJW61kBogUKu0kuBWXCFB7iXOl1CYdtwmF.z1kg5P1dTlCLPlISnEaU
 QaDE5cAaL71mFPvETHQB5RVLNUX0pI4P_F2HiCqS94kab_t9pwrIC_XJ5Tak9DVylpx5piLGAofr
 zzgz4ngh3vt4CqoYhhyirw9tEmFr.I0mIZs_pSqLF1kmtMVqyUiwnDKAfGPQgUkr1F.viYN4MoF8
 MUGipsrKbc_yrgZlh435oCOZ0TaiHkFgl16hWzXUqnG2Fiq78AtKKjDWEWgCLhyDZHaw6ECZjHNt
 qDpUAVmIj3ZzhTtUQ87PbahpQ_PZaiwg79mfde6oi6Ok2O933poRRC4vHyQ.qadziPRNmZEGwOBA
 gMjthiuAJT7azUoybhvvVjPYRs7zAHXtDitggAbVhdh8YYJohLHe2VcpJKHKp4t0JSOZDh5b5446
 5HT4tWdNnu_N4mmre4SzUMQdjAPmfaxCKb1sGJkUdkDE.NalvL1IhdRvQhU1CwSJqXxc8yslsWXb
 NmLyvysCupS54x.YJWrRRxdRxFTFPSkmHE3UTJVVvzJ94ro.mkDZ7FVS7tiP_pCJJaat6wZvgbit
 ekkhVZH38whRXkYUuQfHcxSXZ4RuL.mocjNcQEjw66_FpZW0HlhY_HjGjHIKEwXFq
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 2fa117cb-9b21-49d4-8fe8-5adabd7d9699
Message-ID: <cb4a4755-5539-492e-875b-d78723b6c5e3@aol.com>
Date: Thu, 31 Dec 2026 08:02:50 +0100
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
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <OS9P286MB722250889217E42FE0E4D544822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c201ff/1798700577-0BD4A0FD-E9EA9F71/0/0
X-purgate-type: clean
X-purgate-size: 2092
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31.12.2026 03:52, Hirokazu Takahashi wrote:
>> On 21.12.2026 12:20, Hirokazu Takahashi wrote:
>>> --- /dev/null
>>> +++ b/xen/drivers/acpi/srat.c
>>> @@ -0,0 +1,38 @@
>>> +/* SPDX-License-Identifier: GPL-2.0-only */
>>> +/*
>>> + * ACPI SRAT (System Resource Affinity Table) support
>>> + */
>>> +
>>> +#include <xen/acpi.h>
>>> +#include <xen/init.h>
>>> +
>>> +void __init acpi_numa_slit_init(struct acpi_table_slit *slit)
>>> +{
>>> +}
>>> +
>>> +void __init
>>> +acpi_numa_memory_affinity_init(const struct acpi_srat_mem_affinity *ma)
>>> +{
>>> +}
>>> +
>>> +void __init acpi_numa_arch_fixup(void) {}
>>> +
>>> +void __init
>>> +acpi_numa_processor_affinity_init(const struct acpi_srat_cpu_affinity *pa)
>>> +{
>>> +}
>>
>> These are all generic, yes, but ...
>>
>>> +void __init
>>> +acpi_numa_x2apic_affinity_init(const struct acpi_srat_x2apic_cpu_affinity *pa)
>>> +{
>>> +}
>>
>> ... this one's clearly an x86-only one.
> 
> acpi_numa_processor_affinity_init is also x86 specific.

Right, the names simply don't make this clear. When making this
(or its use) conditional (see below), a brief comment may want adding,
to indicate that the overly generic naming is an artifact (of how ACPI
has grown).

> I noticed that the CONFIG_ACPI_NUMA framework has x86-specific parts,
> but for this series I avoided modifying the existing framework. Would it
> be better to refactor the CONFIG_ACPI_NUMA framework at this point to
> move the x86-specific code out of the common code?
I think it wants to be rather the other way around. The new srat.c that
you introduce here shouldn't be needed. What you need to add parsing-
wise wants to go into numa.c, with existing x86-specific logic as well as
new non-x86 logic suitably conditionalized. Preferably without a lot of
#ifdef-ary, but rather with as few as possible IS_ENABLED() (perhaps all
that's needed is having such in acpi_numa_init(). At least from an
abstract pov all of that should continue to be tied to only ACPI_NUMA
(i.e. as far as drivers/acpi/Makefile goes).

Jan

