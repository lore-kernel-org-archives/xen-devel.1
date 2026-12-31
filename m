Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A8C606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=e9mkc5YG
Received: from list by lists.xenproject.org with outflank-mailman.1553349.1724717 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBHI-0001WL-R0; Thu, 31 Dec 2026 08:12:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553349.1724717; Thu, 31 Dec 2026 08:12:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBHI-0001WE-ON; Thu, 31 Dec 2026 08:12:52 +0000
Received: by outflank-mailman (input) for mailman id 1553349;
 Thu, 31 Dec 2026 08:12:51 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xjBHH-0001W8-Et
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 08:12:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjBHG-00BRHg-Dl
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 09:12:50 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b360e72-02d0-0a2a0a5309dd-0a2a4503a326-14
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:12:49 +0100
Received: from [74.6.132.125] (helo=sonic314-15.consmr.mail.bf2.yahoo.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b360e80-b64b-0a2a45030019-4a06847daac9-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:12:49 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic314.consmr.mail.bf2.yahoo.com with HTTP; Thu, 31 Dec 2026 08:12:48 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 20eacb3251e030438767d61f1672a00d; 
 Thu, 31 Dec 2026 08:12:42 +0000 (UTC)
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
 t=1798704768; bh=qpIZ0qCSIyP3R57TRyaRDjYIYdxEKJGEqrRNqldOKns=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=e9mkc5YGdOH9ZHRTY/SrEc0cKF9afd9eyXbTjnJuYYxNJtBNejcQHsuutMYvrTxxI+Pw0atUo7V
 Kxj6u2hAC4yeEvecr0vfHjJbKU8uOZ7ydUQ7rzRklZnzWjBqU7LypxrUVe3oNXEOYpNYzkK0rdwjt
 2oRYXSM4Bytt/DZWjp+isOjhBZ8vkUmzlh9CtNDujbf+xqDGKPdh1Gg8D15BDO9HgXLaECyZcy9S/
 0JtjNOolwvGgoww0a8lGRd0bXyUJuQPvw57d+IDVAaxWXWEkdTsgbKoF/vlqreg3scEXUKgv3LDXb
 PEgXqhBCuYCp7DCd49m7uu1b8SLPw3wve6aw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798704768; bh=dE7545OMmmwD+A9b51oPnXOHi/lZF/h/ttG695CCQpl=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=CVMYqPzLwTLCU+NTmLAEBdxxPvH
 b3KT7iv0ethTbKGwKXBHtojGAD2229traHbY66+JfCd1VTdej11yVH40Ia3u9Gzfgm5UXFxEz/Cbo
 3O6HdWaghod3oXL9Bu60j42QcnFMwqnBSjc0Eni5hqWApdeEXPUzdjxto5NnVsLCW+wfiu3Ax1G/U
 v5/7muFYsYbUETcbhFpg40DkFXOuJBsWfo+Vat6RL2rgqn3wrnPFkgg6cSITFlj5UixQkjydDnpSp
 9uVIjbW6GOM4/nin52Fh+AWuvVsS0Ri25gmBQwXg/edTpP8Immu6NGA9xcYovN5r7IIlT33f1+qcw
 vNBcrrw==
X-YMail-OSG: Ip24sIYVM1kUB1zrFaP8eij9RlLuMrbb.KW3_qjIuPbodokAzOwmEQ.LaL57z6P
 1xn2OxLxeJQc7rjY6QwroQYUT83b5432RIRVHgZ.BrpOPxmvWRN2jsYDHoDv_75rmMF6aGNn8Yzr
 FHmiUUYJ6bPv7JdcMom2eeL.8lBSTztiq4iARn_E2Z9tNCGTNN4kirojrS5L_sKlpDTkJkr.ARcr
 ht_HwSt06wYEE8q2WB__FzUU0Pu4H8ifoDNEl9bl6eU5s4nR2OZOJ4wlxPrUULS3.EveZs2GruxJ
 zi3AiXFH_DN5IACCaa9VuXgfJqL6nqIv4koLfGoS309YlOcz1Z7LUx4X8EIUhH40zbYa5MocA5tG
 nUcXgJb.q6xbLwiu4sUkDvY1VHnPWY7elaYuPyeYyrOGDNAUfZy02Q0Ktyyfkky3QLTQhcF2xO0T
 wYluKD.r_pt5_6P3A6xkk4odS3Wvo0f_mkoryNWZIyeoVOza5HGYPZUSYoeVHL6GB5TkIqA5CRjw
 X6sPxGVpUuXpZOZsRikenpadkE024cdgr6KyfYZNVB6QimDTAkgnl.814UprKbR7h9JJLy6puW.k
 lg4w5dDncBifMGlFhnx.zltTsNl_I5JDQDwoZOgg.XOcD_Dvd6lk8VUGzqT_OJaqQ1eNoEOiz.5N
 wOTXmRIoeqF03xo_Pc8lFi5WaGazXD94.H6jPEotrFVsvmFFAoq1MSyzI9LYXAolvRcns2RUffZw
 Ui61AIJpevFu7ndkcyTs4.yYlpU.nK5TagzZaGA5df3U3zUIulB9Z_LvZADMSe5izSc96Ulm8t4D
 gbFfVLIo8_f_IhINIJRIK32OJrm2tlAD7ooLzS6IOigjal1mnQ3LjY7jlN_NcwTy_5CFong_NvHB
 F5ZrDLzIBl8F_CsF1vYaMa3enx5irrK56ySwrX4FBkg7LJ7lMhE40avcjL1WHxMZa4qAi66Dwb27
 rTXVtsR2BIpECQ0f2VS6WCVATLRTNVEC3AiXDZHvk8iwzI5cKKxDDpQgMJiwX2FZrTJcguLhFCYg
 22u2NX4SYoYRa5qotTnvRTk_4RxX4wxYdun5eSE5g_EpPYWF5xYRHmFPYJgWrhk1Xyg7_hCWnDtJ
 tXliE1bWlQbInBKygLNnGyxWF1EU0Oy46qI1_irgG0bF_as8iaSDFEbNhE6bdY8ayC8PRy2RAMtS
 Ba8HRy_tUdAhh6xaTwo9qKSbcTHRSEp3CYc5_7i3m7C5Qr39BANuFLoD2HiUc_U8YDJcPW2cRZ7D
 aW892LZkqBjqJp4V4wj7GrBab5krY7L7LyILq.b9ssMnZJnwZYQwRl2LXQBSSbHF9QWFsPMDblSz
 Lyl0Y4X2YerOawfRe7gvt8qVh5spCH_o0ydkJDO8BQhNaDxNmOWmLINai1Cmz41n2QAtLu.isPvA
 Ji0JxGhKOImkox.C_BPRldccB1OvhOTVkWEHhHpqU75CoyLV.rL1Tavb.hkWW8vRivNwTj7cuZLY
 BQGS6nxRLg3NSiLxMh_MkTThmchkHAagcil0VsThFReYIDAoFfj58znDHKDbb8RaMeBWxU17oXMn
 yvYjTkwFmoHpotc2LvdKtrCHUTBBgtNVqSXqz_R7VBGIagpJdhaQzC71Kam6FBX.b3YL0XATrB5j
 9homfCHS8tD17pzL0X9kZQG49RPtfj_5nQOlmZGY3yJFfvSBBA2F8e2pRM0gXFHlBMXQsWoVDcgA
 sW4Mlss93vGgeg8pxJ8N8Oat4_dKxaA5oIh9yjp5G.N3rhHeYCSGMInJkyQ1W28dtjBCgkV7fEv3
 DVWYUySxYyuL0SoYvUVC4JfiYsBggBe8_x3fKdqxY2X7hZ1XDXdAmzbYGP.waXPCE.HT1L3yoEti
 S8H2QF6llVCb8WV1NUzTZKv67cJ4QbW2fn6jGgrF2xZXNgsJVMZIOKT4T0DlMcT6m.ZczpP1EUE9
 orn9NZYEysqcO4KoimglyBgMOUE0PT.NwS7mj3C4lGyUNlK0x59NfWveSKGVVENPU.HBkQqYojHw
 zyv5h0wzZNwpDtHJxkt73mjQhydLMc_DRXJRVVcyv96XP5P4HoiJBua3rDa609Uu6sBZhg_UCJsI
 bW7lUUTWjlgj4_eB6tswEE5IeH5dD8y0ISHhAfU8NQYKHZHKv2WRsjoQBRcSrZdYCgO.9njjEMQw
 LTHl3uvhXy7Op_sEv5ItFNHL._KWGskKgN0x4xiElVDsMHBZROzJq.SbpoBd.RXmP63VXF23ZiPr
 .i4.tJt2Xuf7ugHWocMy1A5.N_jTg6wwcSPDkOdy8xP0FVNdIMyRcZQaYv2GGran.69SPPwo-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: d60265c4-7274-4ccc-b1cc-81c83a2a297d
Message-ID: <1c1e20e3-f05e-4c0f-9afc-ba28ad0ebe3f@aol.com>
Date: Thu, 31 Dec 2026 09:12:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 04/30] xen/xvmalloc: Extend xvmalloc_array() to support
 3D arrays
To: Hirokazu Takahashi <taka@valinux.co.jp>
Cc: "michal.orzel@amd.com" <michal.orzel@amd.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-5-taka@valinux.co.jp>
 <b281e603-700f-48ec-927c-2bbb693cf94b@aol.com>
 <OS9P286MB72220BB6EFBBBCCE5B651453822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <OS9P286MB72220BB6EFBBBCCE5B651453822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-33051d/1798704769-A165787D-64F1E750/0/0
X-purgate-type: clean
X-purgate-size: 2477
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31.12.2026 02:49, Hirokazu Takahashi wrote:
> Hi Jan,
> 
>>> Changes in v4:
>>> - Extend `xvmalloc_array()` to allocate 3D arrays, and use it to
>>>   allocate 8-bit-per-element memory for the NUMA distance-map table.
>>
>> You don't use the new construct here; part of this looks to apply to a
>> subsequent patch.
> 
> I will move this patch right before "xen/arm: Generate distance-map node
> for Dom0 Device Tree" patch.
>  
>>> --- a/xen/include/xen/xvmalloc.h
>>> +++ b/xen/include/xen/xvmalloc.h
>>> @@ -27,6 +27,11 @@
>>>      unsigned long res_;                                         \
>>>      __builtin_umull_overflow(n1, n2, &res_) ? ULONG_MAX : res_; \
>>>  })
>>> +#define DIM_MUL3(n1, n2, n3)
>> ({                                         \
>>> +    unsigned long res1_, res2_;
>> \
>>> +    (__builtin_umull_overflow(n1, n2, &res1_) ||                        \
>>> +     __builtin_umull_overflow(res1_, n3, &res2_)) ? ULONG_MAX : res2_;
>> \
>>> +})
>>>  #define DIM_MUL_(n, nums...) DIM_MUL##n(nums)
>>>  #define DIM_MUL(n, nums...) DIM_MUL_(n, ## nums)
>> Better (less open-coding and more compact)
>>
>> #define DIM_MUL3(n1, n2, n3) ({             \
>>      unsigned long res_ = DIM_MUL2(n1, n2); \
>>      DIM_MUL2(res_, n3);                    \
>> })
>>
>> ? The || you use avoids the 2nd multiplication in case the first one
>> overflowed, yes, but I don't think we need to optimize for the overflow
>> case.
> 
> It seems the new one doesn't work well.

Yes, but did you (try to) figure out why? The compiler told me right
away when trying it out. Please retry with

#define DIM_MUL3(n1, n2, n3) ({            \
     unsigned long r3_ = DIM_MUL2(n1, n2); \
     DIM_MUL2(r3_, n3);                    \
})

> 0xc = DIM_MUL3(0x2, 0x2, 0x3)
> 0xfffffffffffffffe = DIM_MUL3(0xffffffffffffffff, 0x2, 0x1)
> 0xfffffffffffffffc = DIM_MUL3(0xfffffffffffffffe, 0x2, 0x1)
> 0x0 = DIM_MUL3(0x8000000000000000, 0x2, 0x1)
> 0xfffffffffffffffe = DIM_MUL3(0x7fffffffffffffff, 0x2, 0x1)
> 
> The old one goes like:
> 
> 0xc = DIM_MUL3(0x2, 0x2, 0x3)
> 0xffffffffffffffff = DIM_MUL3(0xffffffffffffffff, 0x2, 0x1)
> 0xffffffffffffffff = DIM_MUL3(0xfffffffffffffffe, 0x2, 0x1)
> 0xffffffffffffffff = DIM_MUL3(0x8000000000000000, 0x2, 0x1)
> 0xfffffffffffffffe = DIM_MUL3(0x7fffffffffffffff, 0x2, 0x1)
And afaict the old one will go wrong when the first multiplication
overflows, but n3 is zero.

Jan

