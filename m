Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A96606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=ewUWDFv8
Received: from list by lists.xenproject.org with outflank-mailman.1546385.1721354 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJHW-0001qv-9o; Wed, 23 Dec 2026 10:09:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546385.1721354; Wed, 23 Dec 2026 10:09:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJHW-0001qo-6w; Wed, 23 Dec 2026 10:09:14 +0000
Received: by outflank-mailman (input) for mailman id 1546385;
 Wed, 23 Dec 2026 10:09:13 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgJHV-0001qi-Gu
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:09:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgJHU-009koE-CE
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 11:09:12 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b9da7-8faa-0a2a0a5109dd-0a2a450ca4d0-40
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:09:11 +0100
Received: from [74.6.131.123] (helo=sonic311-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b9dc6-f479-0a2a450c0019-4a06837b97e5-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:09:11 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic311.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 10:09:10 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 6080546e3ddfccb0a033426f66a9f38a; 
 Wed, 23 Dec 2026 10:09:05 +0000 (UTC)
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
 t=1798020550; bh=6RNbhv41OzC+HiGyDDNkvROZ3uoHkzBP75c4DIjQwOA=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=ewUWDFv85tKD80NmQjPd6xdNVXyotCR5NArQmYjock1FnAyCxjkt94CSpHhI48UBB6BhWy5+tMd
 eeXh8v+IGDDvX5XsKi/tehj9iIiwqv1XiNKmw8EIQfxKL01/v0HD0CY4sLl27M7YGoyoF9XkYNoD9
 Y2pxcYEyA6SzyLi/So2OQv2B+bbfF7sSFAXjJSdJ4gXBr2dnrW8s1H7IcIZWDRba8FKfAGNP6aqlw
 YStqiy4slhXPgsxHkCAyhPgWs7U27K2SFRpzvTCKkIDIHRqnBnhuutre7PUu6S8o5jg6OPMIQz0IK
 gqTaEJ67/DL1bqmRCokXRIzGFl3bJ5RlBXqA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798020550; bh=LqsYstcV3W7BCThnEv/sWtml+T6CPvcu0jeFoO+hhfa=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=jRWbZRn3IekV4PiLfn8nmYDvI9E
 OxYxAxlnWm92GJO221SKlrAxNvFdj4u3F4H4uajY634x/XHo4A8HqZB1pIAK5ktgqTGdtT/asul65
 FYC3iJjg1vPfteZqFzyNQGF5sruCwGKSfqiBUj9sX+WslO15lBcGHGCk/C8uspdUBX3Eei2cdkGoe
 0eo5uDN0QOg8Ok6lzEr0lQ/EhIc1VlXKdmLzo1xeYM3vHsT9NbCczObmCDiH+JgIb+JeIT21RHksw
 4Jr5MLkRk6Ni4umDUkjcO/CeK/7FDVOuToFdFm/6Eh3gD0Scm9vUBGSyo2wX0+nBjnA88OYYQeK7E
 IcYvjAw==
X-YMail-OSG: bzj24XIVM1lulR2p8Q3FEMaAyqtP42pBohiLHqVcYwjxmkDLLzKr1i2FexdVR4d
 34Kipi4K7Zvi1omvapX6mOyHQoYPoSyIu5F8WuySaVHYe6ks7IMAPRdK5_YGrwOXZWcFQl7ZruGT
 7ek0LboIl1VIrLPUGKekpKHNsRA5s3R4gwXyGArL5F0_Zd7brWRqL62nAYpj6KJ4O8EViWU598ZA
 apP7_WnEMgiuOrDsd2KwQ3Eti.8m8gzcAR_hycafKevuhj6aSNTt1rkk8GwGAgvZJuNuWMt39nrV
 1AcP2.UtZ8c1vBQThv7G_Bff_i0JVUEsuuPO_c6UdgcUlRpczlCdBKPR2ULO53af.dXpXDMsMsI0
 RZCQsRZ1dKJMeRehO8I84r8c7nsLRU5s51gAhtVBc2TIi8XRqBjQgQvJrM_ze794KXpwI1n3oz9J
 MCby0BuyEMJ_XcG0MrW6P0quH1py.leL0DyPchs2mpYZJvxySdZKJ_YPKMOCLlUe.sVrh7Mq4hej
 v1E3l39yW27DUDdM1RnF1J6Hhq1emjTkrxqtizF39yNEnpZSoydKO61ZS.M2.u2GMiCcHa73.vav
 dNVppkAO2rTxW39H_EP_oNlh_tCJgBxxGGBaylwhCE9M4H.PcKNhPJ1V6qPvdtLuSemsWNqgvyxo
 UePT.PfgofkYFBwQUsF4st3qHZ8.Pk7g.WqrlNldlncgPhoZPKm6BVYA7OqF3T.kbsLFmH4kRbQI
 Mg2oP47NMMkaiw3lY3XbhtXjQRLGJ6byxXB72v_SNgPFO7qOPPEkhU7pu37.6gwSBJyzBmFaIwl9
 .tgM5HQXPnkSYbY4TH75H3lC65F9pEdEoaT38LNy20aWw17zsbtymCHuu19jUKVx5c592c2lNXKN
 ko231IaC3P0BQNYu3pOB72uduWNXBRBhgsh72Ukr8g7VSYZj9DFy6Mb76m4voEg6HW67pmkEA7GV
 xq2100z..sAzllOFq1bZ5pazkW6mmAFDyyqLYmj.rFyn68g498Ci9dSEKcfVIDg5sDJ_YZKC0Bx.
 VVeVaaNd.GlZ00RnTkmUkXYiHnfhVqnRgZ7uqzE_27C19WknPXJcoswqkiSDceE7SCQ2AghdV6kF
 ehk.ZAAo0G.hoKgymk4b5oi5euSRkXQabBZg3fd4zTa1mZPmueTDAkDWMMgNasdz3MKgrNG.qNqj
 gzb5o1CZDwgrUfe4ejwi0Ts_SNwVCa.uWIl3h4.JPlYDFO9HU9jJDwPKsqqzX_K0CeOA2cdmtSkU
 gT9.1kWWVQlLEjA.RpYAiLflLg6nu6PXeBNlFRTKoL68WCWfcBRDAIxS_EoPf1nBr6sbFfFnMHnP
 bwMbjWqs6l3y9MP3e6XRa.pReEA35mDVnpGBQw_5urDuFAT__MQ61lX83u1rDynh4NuON91DJ_LQ
 BpiaQ0F0FI4W.KhtbxEzEVguVeNBS6mWZS.xhvdHPmls816NoLjSHy1vP_UamEGSjgrQNtLItyFh
 9mkkQ8aIXWOjrcZYpE_vK.0uyH5wM9LXwsahLaXFdCuyk1Lxf1w_o3Y5B1ElhB7las.hUUtZuVmG
 i2TnrmmkVSEWPQAeBcEoJoTsRIFyyWDRS5BVR.TPSdEXAAyR7Yxf1Pm9d_.TNvAmH4OauusdyjRq
 1.pNrb_fE1gXAy_R9Gdxqe7j71mSn5eU0FJRHrSvxLozT3LwBFEqFPpQJNK3HN_oOE6fT.blpy5i
 okoGCi4IB.CEtsI68IiBobpH_pkloqTjDITMKZBSx_fb1moi5ja6pT.amzol7D0y3pvWgT1dBKfn
 clj3NJlFPKyiKFCaL71bahjBCvBVKfebdcrSvBmhVzdiC0VPwfsoGR8UfYzXBrQqOINF0YupfIvU
 SH_pXH0kp01gMjCjWWDcZoQo6aD_un6EJmjCUovLIJ95ZakLPsrUitxWAC92Y2Wrgsb2YscO60TO
 3ZT266TLqYCsB9OfLcbvqKLvvwpsNiaLsrgxJ0paaPWGi5mcq3laqY0cbLPJbi9P5y2ajjo93BU6
 CPyV22NNQwnY7P2XoKy7cg8CZL75Ek3VrpxmYjR5Hqgao2kL655B5FKj1zL.VamAVc0hmGWKbLmf
 Say36hrzk.YF5JocdmtcnHoaHy5FcQ6utbEU8_miBnvogkiBqJXY3mjz7Tla9G.33lYBtSEP9Jcb
 8RYmcPSeDVZ2Pzak4Y1BJ0InTASiOFM9zoQZ12KBBQP__YkbuDNLkt_8TdX81zTXiQVfS19yL4xu
 TD8Ocg10K2axj_w1fPDMQsqqizr5GKNQsKhKR4IqY6EgyGQb3N3JnPUvbwpAbyFYRiQ--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 285784ce-6767-4386-be60-2b33418452ef
Message-ID: <179a77d8-c3bc-4928-962f-93754f969ac0@aol.com>
Date: Wed, 23 Dec 2026 11:09:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 01/30] xen/arm: Introduce minimal NUMA helper functions
To: Hirokazu Takahashi <taka@valinux.co.jp>
Cc: michal.orzel@amd.com, Stefano Stabellini <sstabellini@kernel.org>,
 Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-2-taka@valinux.co.jp>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261221112107.338468-2-taka@valinux.co.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d25034/1798020551-5073FA5B-EFBC26B2/0/0
X-purgate-type: clean
X-purgate-size: 1062
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21.12.2026 12:20, Hirokazu Takahashi wrote:
> --- a/xen/arch/x86/include/asm/numa.h
> +++ b/xen/arch/x86/include/asm/numa.h
> @@ -8,11 +8,9 @@ typedef u8 nodeid_t;
>  extern int srat_rev;
>  
>  extern nodeid_t pxm_to_node(unsigned int pxm);
> -extern unsigned int numa_node_to_arch_nid(nodeid_t n);
>  
>  #define ZONE_ALIGN (1UL << (MAX_ORDER+PAGE_SHIFT))
>  
> -extern bool numa_disabled(void);
>  extern nodeid_t setup_node(unsigned int pxm);
>  extern void srat_detect_node(int cpu);
>  
> @@ -22,7 +20,6 @@ extern void init_cpu_to_node(void);
>  #define arch_want_default_dmazone() (num_online_nodes() > 1)

Why is this left here, when ...

> --- a/xen/include/xen/numa.h
> +++ b/xen/include/xen/numa.h
> @@ -38,6 +38,10 @@ extern cpumask_t     node_to_cpumask[];
>  #define parent_node(node)       (node)
>  #define node_to_cpumask(node)   node_to_cpumask[node]
>  
> +#if !defined(arch_want_default_dmazone)
> +#define arch_want_default_dmazone() (num_online_nodes() > 1)
> +#endif
... this fits (matches) x86'es?

Jan

