Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C26606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=l1Q5tEu9
Received: from list by lists.xenproject.org with outflank-mailman.1532802.1715028 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdUdP-0005xT-GY; Tue, 15 Dec 2026 15:40:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1532802.1715028; Tue, 15 Dec 2026 15:40:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdUdP-0005xL-D1; Tue, 15 Dec 2026 15:40:11 +0000
Received: by outflank-mailman (input) for mailman id 1532802;
 Tue, 15 Dec 2026 15:40:09 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xdUdN-0005xF-Nl
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 15:40:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdUdN-001EAi-3y
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 16:40:09 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b215f57-2eae-0a2a0a5409dd-0a2a4504db6c-10
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 16:40:08 +0100
Received: from [74.6.129.123] (helo=sonic309-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b215f57-b57f-0a2a45040019-4a06817b97e9-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 16:40:08 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic309.consmr.mail.bf2.yahoo.com with HTTP; Tue, 15 Dec 2026 15:40:07 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 0bae4946cdb054bfeafef4b1d1bce697; 
 Tue, 15 Dec 2026 15:40:05 +0000 (UTC)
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
 t=1797349207; bh=0Dosj1zHlpaHCZ/EBgtsCzGmF/AUkx4u88cmThlYhDk=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=l1Q5tEu9BNdZhdoQffZ62KHujIiQLXgLatJvXd8+0xpeK8PDvRvyNTWxO0NbrIvzaTwiVYnrn4X
 WS2bldmDgQt+wL1XRuFSSYF34bztp4GPhglmgDx8N5gNMufaCliV4uib1dWLZt35lpd/MlKnHpTxs
 feT1ovy8WMmCAPFwIxllmJEd8/4av2qxoBzA0D6MLdgkMcXYlQgsLnGu/DNIO7bltNNCyOlWCaHYl
 tByPBuCsLli8mY8PshKABi7Ay+E5lsRPuqFiiILXS+lENU1tVC80gyK39Lz5xgEog79TDT4psLrSv
 YdfjDwi7TMDn3uueHZW1BXxfNrLQaRkzeW+Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797349207; bh=1cSw3nyOaI4WOsTsABhzz4JC7XD4Z4VryunmutmnxEC=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=CMolPuL3PhmElwEHxe+up1ACOX+
 5gm5lgun60CpId+KjVGG/m5XZexU+aNP+OYDMMu4iUc5myq/BNsMR+XhRB/TB+a010w9G+VkDOuvo
 xIU9cGrkp2p/GdLHQeyxfw7kNhpMWYbqosjeHH3LHHXBck1WZiCmrV+RIYoym5qBQgj5R45GVZxAT
 YUWddDmInGS6XeTYTqIediY55skG3TETPvvH8aY829kZi7ArVnrebWl6uGKnptGKF7MCuxNWgkf4I
 m0tXALYFdH1ImovJfm2qUEZ4qOAge9jAEkz3hDx/jQs5HvWipodIKx/faR4vh5LjJ7JqPiHi2ekea
 8VE/Hhg==
X-YMail-OSG: VqMMz7IVM1kD_hhu52Oo.FfBX_BCxZsMKSwwogYKzljVXgGtySpllSIlbbyk6rg
 WqmCZgVa0KNSadFP.Yze6CjMiA9Ja3ZseaMskfC.1zR.L893LCigg93rjO3CSXFcDhg9QNy1Oajw
 ojRp50X8wn1MRu290WFTIjE9lH3uDJ.BD1uC3yffnruXDEeSLewicANSVI2rnA4h8kJfXPb8a.Tu
 uppx2FPoWhPcYkbfIYOVhLVYb.AUj6Eh5nO5oR0ZcU5GZlGzMN4GctDUK8TZ1EZR9ZtjgY4pPkJF
 Ob6adIx8XTyt198lUK9wdogHUP_AOp5hyE3hSmIe4BL1WkNU0EaSpbkUfWbeX_jXhf1GCFMCEZaD
 Sakrt4fXWrdowX0WzLnqiphEF94uhAgFMDh_KnIVjuuPGJcVKX2qp0spDoSIwBpR2Bw04IZey5DB
 JYkdyW0TbdykqY6TTPI_oXThBClEb1F4h.QFIsHnpeNtYZw2kQq4vmSuGGmFvv5a6y6c63rQstW_
 PP3ZTJmENB79hRNCtx2.fD_DJoET5fOlGX7VJFlsIYCNm0jADIBJ4.q6JEycEKYsGKAb1JQ1xQhe
 .XAJ6HqYdKzbi_m5ap4xx0weZRREyfVMlEZGVzlUMltyUpZ1araWjeg8ZnHLxVPXw7JsL_wPrtt.
 8WkabKeJmiijKmpAqPGuxEPlQD5PZOhoudABUK.70aPhjRmAFyiTrR8d1rnottXb.M2rJz0j84KK
 UQNciniyEWTg4MG8i4g_MmA8cEcEM6ZN.Jb3Ml72mno.JMvBmuOhAhgr1j1p_RzNNmnzH8X89qFG
 KaSho3f120MtUX2C7N_MYoi9RzoKZFXnEZDl9FCnfENoHPqMvxBgYyuFI31H75TdfKNqu8nbF2G5
 NbroqTggnrE9wrP5a_2K.Q3Ee_iDT6YvqxApar8WNvPh3BUbkmMS6qW1Wx9lglXOk_j5Q7TQRTKD
 6qMnUcjqjjIKKlwRCtRm3YCM3A1ZbSaeLOcdANcgojXHawAZfhBcH01yQlxgPKRKU4zUXEVG8TG9
 5u6gh4In9ZLpePMM8Yp97s0ha.nroMXu._Adwyo6xop_t3doVIga3drZ2u6levxlv36Gp1rUDng2
 iwbeqf.yXcJqnWOwKMn55vG6HjKhA2lKDDL4OgvlTGpByh1ZeKWY_UB0VeGKNaINNhC.ALjES0fH
 P78jsCkJAoS3J7Sv8CUfvMWnD9CUl4HQQXShwp8fRiYB4rWHT_jRXsHw9VEd2Ltnm4fhdMhFTJuA
 1kO8OTQj7J320aYtdO_pnFtReb3ytkUxIQeKCdw_YoxLmo0w9qHJXSz7pg2IQVAWEAKn.Oq1iRev
 WcaHj60lc8RcDGUbqtiZLnkL9vC0pAICeD9O6KBq8TEU5BZ41bUon3Ay3J4MByyzL40HhDdvqgqi
 W9Ye5K7rIoeWSC_hLme2NLwRwYkWqk2YTmYUJhy3IOUQ_dBYhuPGM7.yPjRrTP4CKVCC3aDGmPF4
 RxZHiqOgLir7PGy_CUV9SSlFwoZ1YAzE3HIymVZN4YiOJPmd8.NxSyDBB7AcWF76ojmuD9jNFMlq
 lVtmHcCUOf9pXxeQ2HXjRTrnjPQQu8df2xMJUGtu56EX_FHcw8o3dmBIEPWLXHiRUEB05MOvhyN9
 emeL6DYpOcC_PD2vptLbbrNxtVqhncuLyhCpgcMUc5ZvlQvzK.4u_D.3HC7ic8EptOMUieXrssPm
 8hTKP4Y550qZ6bWHEO_hfYYVvAZsJ07C1ysO6mcoKWAfilf14Js2GoSaXKz1L6OhHiET0_bwETi5
 CciWg2fROS7o61S.lhSBZTT2mTXDM__iwF9r0YnE1.Xtjh3pDK2tcgOm9BOUxc1vJFfOaaTau0Ga
 mI6tXy83B.Vg1MJ_4B5MV3jBMmtCMpUbkRF9XGj96Hu.j2PvOws.5FZfV3dhCS4DC8Z4I5aoenrb
 W9y7na2hj2IY6Nb.cJThSN5KeIYSp84FGAD6ZbwY8nSp82ZlMKMTk5foehPLoRzDxD5TSieO3l9p
 S30xQqj8kBwdZryXT6H2wCfM7uniO6pBpjdcrKaisC12rLVnQ2RNZy4i_o_qG5o1v8EP2yk_vg1F
 e7XfpKRjXaAAOh0d6HwF9r0ovjyww6FKEZh.7SgURnJktI60RMQL4G.Em5EW.ogrZiSTi1HuYvPm
 UbNzVp2j75qloFRtr4vaAgLfXoow8qzWVm_GuMdPhNtRHFkTaUjJcIdiLLfu1qlWX21lxYP2N9T1
 MBWK6oTbA.I.qmPuEcjfB8hZ9Gh12aF1eukezgmwq1QFfKYJQuZXkANFTv3Q-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 9ab2364a-f216-4fd7-b3d9-596fb9b31f8f
Message-ID: <792888cb-d445-490f-abfd-3960751afb6c@aol.com>
Date: Tue, 15 Dec 2026 16:40:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: vtimer: handle expires above STIME_MAX
To: Hiago De Franco <hfranco@baylibre.com>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Ronaldo Nunez <rnunez@baylibre.com>, xen-devel@lists.xenproject.org
References: <20261207-vtimer-fix-v1-1-1a0c0ba860e7@baylibre.com>
 <1e24f0c5-53b4-4228-876a-ca225a018c15@suse.com>
 <hn55p6xp77zqp6mhoyozueczlgm27kxahdiljlla7hmyeavhpg@pt4zbxnk3euy>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <hn55p6xp77zqp6mhoyozueczlgm27kxahdiljlla7hmyeavhpg@pt4zbxnk3euy>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ebf023/1797349208-516D2B50-DD4A849C/0/0
X-purgate-type: clean
X-purgate-size: 1668
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15.12.2026 14:49, Hiago De Franco wrote:
> On Tue, Dec 08, 2026 at 08:38:56AM +0100, Jan Beulich wrote:
>> On 07.12.2026 18:14, Hiago De Franco wrote:
>>> --- a/xen/arch/riscv/vtimer.c
>>> +++ b/xen/arch/riscv/vtimer.c
>>> @@ -37,7 +37,7 @@ void vcpu_timer_destroy(struct vcpu *v)
>>>  void vtimer_set_timer(struct vtimer *t, const uint64_t ticks)
>>>  {
>>>      struct vcpu *v = container_of(t, struct vcpu, arch.vtimer);
>>> -    s_time_t expires = ticks_to_ns(ticks - boot_clock_cycles);
>>> +    s_time_t expires;
>>>  
>>>      vcpu_unset_interrupt(v, IRQ_VS_TIMER);
>>>  
>>> @@ -56,6 +56,31 @@ void vtimer_set_timer(struct vtimer *t, const uint64_t ticks)
>>>          return;
>>>      }
>>>  
>>> +    if ( ticks < boot_clock_cycles )
>>
>> Isn't there another problem here: How can we have guests specify time in
>> terms of Xen ticks? If a VM is migrated to another host, its
>> boot_clock_cycles is almost certainly going to be different. The "start-
>> of-time" for a guest should be a per-domain property, and it likely would
>> want to start from 0 (i.e. latching an offset relative to Xen's ticks at
>> domain creation time).
> 
> Thanks for looking into this. From what I understood, you are right,
> however I think this patch is still valid as the the fix for the
> interrupt storm and I could send the per-domain offset as a separate
> patch on top, which would also remove the boot_clock_cycles.
> 
> Would that work or would you rather have both fixes? Any comments?
Doing things separately is likely fine. It's just that without the other
fix the one here looks, well, a little odd (to me at least).

Jan

