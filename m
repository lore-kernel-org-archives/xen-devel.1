Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3AC606A333
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=iA+tYA6s
Received: from list by lists.xenproject.org with outflank-mailman.1546400.1721380 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJa1-0005yP-Au; Wed, 23 Dec 2026 10:28:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546400.1721380; Wed, 23 Dec 2026 10:28:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJa1-0005yI-7x; Wed, 23 Dec 2026 10:28:21 +0000
Received: by outflank-mailman (input) for mailman id 1546400;
 Wed, 23 Dec 2026 10:28:19 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgJZz-0005yB-Ev
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:28:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgJZx-008BU3-3G
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 11:28:17 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2ba236-8faa-0a2a0a5109dd-0a2a4509a9ea-34
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:28:16 +0100
Received: from [74.6.132.123] (helo=sonic314-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2ba23f-be1a-0a2a45090019-4a06847b8ceb-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:28:16 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic314.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 10:28:15 +0000
Received: by hermes--production-ir2-7c4859dc89-4b66q (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 4e833c2f8bc41a3747927f527fc7d50a; 
 Wed, 23 Dec 2026 10:28:10 +0000 (UTC)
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
 t=1798021695; bh=DsHcn1q++eGlAgGgcRH3mja7rrH9oIYm9wQ3fhqngoc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=iA+tYA6sX83NvZjLgZvXh2WYFaqZlbYsdK/4XUFgrJ2AGo3GD4SKilDcwrNsGeUsJnRE8kAE+Sx
 QPr44D4koAuHqm6pt2Ohl6m6zqnobzdghuyPvBxZ9orK5JlZB4dszGGSg3tN43u+Z+3K3mTut1HCN
 T4gm9KWmhoAyDy99g3GmAkpdx4VJkcu8e6ICaImT9kp6eiqNSc7bT4iJvAxAxOipC5dSi/IDM8Pr3
 b627r2cPNLqRM6piRD5VKvETDabX+TetyvMJk5GE50x4heOiQTF34mFYDULsLk+HdHntDh0hCgbuj
 wZPNv2yOQeyqWtxvOuX5FxiWV+S78hEBJN1w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798021695; bh=/r0zb6K2RUXURNy9D7W02iufoVwX6/0fzgtUKwxdoru=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=da8caJ05aXKPjMREXqFhl4yZ+ni
 22dCYqFHxcJaFR5oX8jX/X84Gx4s8//ghiI+duFaiZiouuTnjniH0V6Idp8ePOyAUmnE7QUY0ycB/
 JcsNJ8+6LYqPdtnYqKwZ3yMgBpD4F1yXiZeRIqarAmtVtdDNT/MPWYGo6kV8NR08dL2ot72SVUKi0
 0lAScbnzPdf87JXiELA4WeTRiuoe3chjtEtSc3YT7Un/imxMLHVqQNmo4QkU6eABpJVZe/U9xniF7
 /Ta4vtVQ1bhw/XKtGU7d7wARhkTzgyQiwqGp6uyu2ODubOSqU25S7qhg5w8p8NaeWzmCLYwKTsul0
 IPFDnaA==
X-YMail-OSG: HoXmos0VM1nTapPjzjgJoyauKibCIlRSfdvonm6DsuND1qgp_0U9hNdzeemNuyC
 oNzf66_I_3c_wW2bwZ30fArGQr2lvCxzouQv89TwAD4u.MsP.Ha_5tN0T4ZRBdVF0Zp0I9myUp9l
 ABEMlAq1xQ_vuIZ7eGs8D_Rs3ULlYPTpEDTRjeB8.r5ZLrvFY7LGaBAYz8wIXrpkewHgKvPXggki
 _4BsJs.c2E5dEDN_7byuIkHfOnwgmPOP5hFDRwvL_YRPWT6BPM_3snPfzb2.k.zSq9CNWJnq0eZt
 6krJqwUtpgE7QtfmyAF0sGJ.xXILKlpTZIcev8blC5K.Ol8eunr3R0GfXREWIz2FY8HX3mwswFf7
 pNLO_3TrpE4KhHiabbUN17idVpHZkE_igy1UmvRXlf8_QJ5LNEMnGQtq8.iiT_W7ve10UzRSnIFr
 VtxIdgHnzfoIyK_f8u71N8zbUFTgKGhUfBKG5YWmlRB1AheBBNUBRifbjZNruXbiSMFTw10UEwM7
 YE8HNPr7gyzF3l.CtuhwQgmVM9pL6ludR7GTwI.femZayemOU_O6wAJnb0Hge01rQEJ7bYz2QZof
 Lvzcu_yRvRtmJQg7BqBcFbc7Er0khR9gpakCj98VPlibFaOlIo28iMmd78jmJpCHLbx2N02ZQ7ha
 r0s2Q.Y4NJ.of52jo5sBAMTJM_QumKNvbKQJIh1jSBbyBk7M91flqrHYkYowgGunjxm.TgLLdPqT
 WFOUzhcibyEuZVAIXE5PFXPoKbtkYx0uifzFeA3kJ0YdDmp4RGAwy50vjZMA2B2Iq43tt6UP8MtX
 41Oa76lKr7gI9ZV7Xuxbvbk1WDASv31LSI_J30f42JUeO6jT9vJoUQv6Uba6sC5O7oWOCtiZtm.u
 VF8Xcu_nUmeaxyc63D5X6jMzRfxuq2cJYaAGH2zxVm_T87oMQ6BYykq0gXQ7eJZ6H.NzcOe9FGsb
 5ZxkrRP_zHHtx5cjatBcw9exRnfh6VYHHg3198ZLJBRjuUZHsf_59jEperv5.zc5s5DJ8aVSNRVo
 AYU.GoleVSwmRtXoT0FCyk8vvkXQeO6JWk0eoW_e_oq8ksaNzUoRsWY5dxIHKslECn8zYNaUOTnT
 tpepAIRDzrx8ShKJVho8FVBj__ubZmCfDksc8Ds_D439D3BZbBlzOR4h.pxPZzReno2tXSDd_wLa
 sQGJa9JUjqm2dtOMCD5zfp_b2WCov6iZZ0s_vQBuwUHiuMzrSCZ9Rrb_GLsFSIQdwomEXNiHuoZs
 oASkgsngB1gRZ8IA.apk2GOt6G0naVmULAutzSPUtc39Kf1PEqiQ19ABgtMcAYxsT2e7iQ.WUSX_
 V3u_JNl6f4fJ.5NqVBMHBKkauxfMO49a8wrAvkbMSfNvRxH.grLi7Ll42xGBYvMl1JMZlVl_kF34
 MB3oJaHNp.615VHiAraBZAP0P0LupOzFzyzkvQzAvdHXD9niuT9PfEi3HXE444pNrMHvwKOJgJ8k
 A0XEEJeOifDGueUdh8pMcZtV_v5IrcIZChgsYLgg3H4Rcj5BbjCBtAUG88K83dFPSeJ_9SwTc.u4
 moXJBCA8ucFaJKFQQmF.MFHvIJkjs59YaMW43edJRyeUwkMmFvPh3oEtxFKQf40IpsQrawuK4TT0
 6BuDMz_JCYLI..7secNqurFabT.S29OJ9Ug8eHxumLGLz9j9oUDiqg2LHyW7MWncm5Omyynpqy8p
 gsb4UI.cDzkqQAiePxHON4Zo7edCkrorkZughpMKPnNWmUI4iM8jPuXnxVetxH.1k1x7z5mHvL72
 iL41X1A5DlT.ATpdtyySBTMb1.yGDHWgnx2G6ocb_.hFpCPRrFruj4brUTb6NyTnyobMFvZkDvmF
 vXpZSf79YILBoF737DpxXp8ZSVBaO3yiBdVDSLaCkDXadXyOGYvpPuOBwPCMcXhdjZi_m_IpaW_s
 j3xs2mCGMMPpUNrZD6fVRwdbVilpd8oN7UAF6UlWk0kraTlillndLujSdVLMX1YpCNvfpwmpHCYX
 AEMKkyVOnbVGU46zVbyJpZE_NwpxGheu1L96.vuViEoNWUeCXAZKVsdZPW5MrahQx4R4fkUHDX4.
 I44nJYoc3bFWEORexKaN9pGMT9zBtMbMJw478W4YaCAIEhfuu718xJArLL9mExvvxdhj1wpFQsYT
 BphzX9m4Rdqbi_SAhlZ8UBju..iq..VQftBqSAG2ZpIp3E.C5vpeSNuoMEqDvqwziKzXkunZd2LP
 nvuY1SlXADi81V09kLr7B1l5Nz7ezVtkfUth1.ybMLMWVKl155a9jJQ5mrw9R38cx6BU-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 88bb67b8-38af-47d7-96e3-b25c55cfebd9
Message-ID: <a16d8d6a-839e-4f00-8542-546d0936d776@aol.com>
Date: Wed, 23 Dec 2026 11:28:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 19/30] xen/sched: enable dom0_nodes=relaxed option for
 ARM
To: Hirokazu Takahashi <taka@valinux.co.jp>
Cc: michal.orzel@amd.com, Stefano Stabellini <sstabellini@kernel.org>,
 Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Teddy Astie <teddy.astie@vates.tech>, Dario Faggioli <dfaggioli@suse.com>,
 Juergen Gross <jgross@suse.com>, George Dunlap <gwd@xenproject.org>,
 xen-devel@lists.xenproject.org
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-20-taka@valinux.co.jp>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261221112107.338468-20-taka@valinux.co.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-bad1c0/1798021696-FCE14034-9921DCF0/0/0
X-purgate-type: clean
X-purgate-size: 419
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21.12.2026 12:20, Hirokazu Takahashi wrote:
> --- a/xen/common/domain.c
> +++ b/xen/common/domain.c
> @@ -66,6 +66,9 @@ DEFINE_RCU_READ_LOCK(domlist_read_lock);
>  static struct domain *domain_hash[DOMAIN_HASH_SIZE];
>  struct domain *domain_list;
>  
> +cpumask_t __initdata dom0_cpus;
> +bool __initdata dom0_affinity_relaxed;
Are these variables used at all in a strictly dom0less configuration?

Jan

