Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BA2606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=ssxxivjN
Received: from list by lists.xenproject.org with outflank-mailman.1551637.1723351 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi7cw-00028S-TQ; Mon, 28 Dec 2026 10:06:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551637.1723351; Mon, 28 Dec 2026 10:06:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi7cw-00028L-Pn; Mon, 28 Dec 2026 10:06:50 +0000
Received: by outflank-mailman (input) for mailman id 1551637;
 Mon, 28 Dec 2026 10:06:49 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xi7cv-00028F-NN
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 10:06:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi7cu-001kue-Cx
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 11:06:48 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3234ac-8faa-0a2a0a5109dd-0a2a450aeca2-22
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:06:47 +0100
Received: from [74.6.133.123] (helo=sonic313-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3234b6-f2d2-0a2a450a0019-4a06857b96db-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:06:47 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic313.consmr.mail.bf2.yahoo.com with HTTP; Mon, 28 Dec 2026 10:06:46 +0000
Received: by hermes--production-ir2-7c4859dc89-jpc6b (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 20b0f8879a69706928b12559cae73844; 
 Mon, 28 Dec 2026 10:06:42 +0000 (UTC)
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
 t=1798452406; bh=tkslf4EuJZrOUYcSO3x+fSUiFZ2+FVenfZeY7CWqQNE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=ssxxivjNU6OFLitMca/hjg20x3Jz0iQVSh7lJ5uViKIo3gFPbEbTXTNGawEQORxdknbZNknQsJe
 uy71D4lE8rh3PyeVAbPvalhn62eJdJBE+gDn0DMlmj+H9EMgMZAOySHzAk1nJRBkd/nLag3044zaS
 lxGRpuJVIW1c62Oq90VoNe9hgF7otVWm8KlRI2urVYd6YLCWIyOABxXmkpeeT8KAB+jvDwxgqyJKs
 KFzUjhMDSYVHfECAiUJn02g12z57aMCEe9GU0lw8X1yGvzY0knVJhguTXc010ZEpwYq/wxMz9NRaw
 jqffrvBDapXgyghdhUFqKoWPWnU38rHkXz2Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798452406; bh=cSDmhqFv9ZIXFdUK2BCF9U514gOk7jFtyAIIE+Kq2aN=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=HfyqIB5LGx6Y4Q/GkAKijKGc68/
 SKZWGRbf2RNg3qKvckU7tewSCXbjxL0wQx476XPVUjXdJJYnWDNvFk1usMhFVNnUSYgZzjyeCr8gk
 yrj3e0Ri4tINkGgUN4+Y/ZcsnDgszVve0z55v9f8M95LT+qLpktdU4gN9cFVlGLSPhbSyBY5/8Uev
 EMFx0VU+qBjRmsoGlK6vzOFvVzRn0Z7tFRqgreJuOqeSZ3SheGJKtSnCGVvzNlgqwDHxQ4RLQ5ir6
 uiIP+M/P3CJKiGpZQKnCsgNKZrp0NQprFxxNMDbtehCrj5yErF6LNTHX4wWViPzZGpDI38x9rB1YJ
 AhYzdtw==
X-YMail-OSG: hc8Ron0VM1mt75tz9vUcRWd7F0aviUTOkxjNWb2MInJWzn_Pf3NoQSyUk7eD_ap
 Bx8wvEyRFE_rm02_8mBLWRb_.oQfsRFgQMQaK.xEvnodVXOG.9V4P0yVgRevj27CWT8cAsG1xtEd
 AFwtfCxViyGhEUBJvcx_hiO..2ouUQ_D4lcMRhQ9IVX92YdV9mJ7Xr_4hdrPUnYEvBWKm5UogVXB
 TRpEUnv.e5WJNt_S6ooztLtgl8c0.Bbuq4jaZMfAQRgy5Q7ENkCINfJE61T2ErBWlPsBwjXsLvdE
 JYZUk_w24LinlKUH.Pq1ceU2HchwXC6J62bd4HhkiqEiFk7um_tBtI0.8aNq8UMz88KKRPXzyAlF
 a6P7t0hE7w1X.PIfFLCwb_0.1W0TqIWOwmpya6svaxBNA6PbPDG1Vpnb6ZOAfR1YkimAmxA1MP3.
 MCRv_DuajcPFWYYKP3Nu2FZzGCNtXnurklJVuS6DpObjlcShDbcsH6_9LlBcWaL5N.O37DVGh5DB
 28CvitrTV4ObJhHpQ6ubpCsxSPE9HgtmSyfFzG6awoZzpZqCo.TrQ_g0SYOMIqCVjZR5xMFwG.LK
 S2GdxZ38eKYZ728esaKO0MEJRQ7kBOYW32KHpV0oG7HKR2i.aK6YsuNSSedH0NZqP6DTashA5tw0
 Lghve7OOdDH08GyVatTSe6QdsCIYTdFSQyjrBarQ3AnBVdeJ2DJ5s4cLB_7WKmJ_u3VOGuMka6YL
 uKiUZNlJfaNRvOWOoXQBkBtAGp2dke2LOjiwHI77udNlkG_hVtGu6sDE0AIusMDZw4ZJJi5D0c4e
 lHJZmQJ3LGXQln50cv2pvx6Xqxk1kptFBnS2zlzGMhZx7sQ7DZN0sgF.rzJtwDt2FUpsf9tQfFf6
 0YmGyj4H2OLG2kqU3uau5pqA2MBYlNiZJjPJsPvhbqBNy24tPEmFkDFT9JNdUTpidFAemP0EJRnT
 5J.TjnN1FeSiPNARLuMkqHGQGewUby0vo4Bl6PRaqTyY9NPqcNS0gGZoStkmKwpDu3rAggzkaxSe
 OuT4Ke9_db5H5uNRGw8B4j0DXWksrstACveLyktqZrrYmKiLGexbX8HfjvIACiYoKfVyoYO62SBy
 T.XSCyCG4JgOIjqQrbjqhC4posMj.8bJkjgOHYT4dXMhHNAWq0walH4cB1gS05_ifXLbwUSjSBqB
 XWOY8cZ9cLYFz9aGlP_ycjnPeBZDGJxROsHtC6DFqfuX8SLUUH6cFyiORoLyaja0J6Tt30C4a.zR
 wjIlq0DHSPEuLqzC_oPsYomhylPovQFOsiWIoGmgkFctQw68xdcSCdOd1_G6151s8TRLmRLGZgCc
 mqYxZkVOJetYpnshX3f2RCqPP1OcR6bp5zLNG63SMEXaBtXToXuV9QQLWdhKmAJM0WWjj_drGrAT
 liiR4yfN66IGpoPQikbMYNMuGjoSXQjsqljiuKtJgnE3LAQUkhW0rqAKpUDZpxdoaT1eqGBmTHJ3
 6W3Xn4nyzcrYkU9SFZrRDhZq6bCh0dmzHswtPYlAxRblaLPW6Ek3FlU_rETXGe0IldbCQe_0Kv0T
 LKZ2Di1qaSkwI09WJYeI8.6cUL7BMk5b8j4xdmbJNv5K9Sfy0COsC1m00hq48ooN71HP_6LpG6CF
 NWYrASEgt1RMRyljaWWCX7pPmwSxmSbAV9R3RMJYR1hYhzxd1YrmIlazxVV2xFYUbTy_TMpzG4Yt
 gaSiU68wFU7NuL2gA4d40bboNI_mz0t1IQ_hii9OuxiBS96_mGy.kbIcLJnt0GFS.VOG_idta0x_
 Uewy6dzKl5UghchDa2po17_X2aC.79o1Zq7sNJIrlqDYjBNxxWmkWoNC2BRKsz3XZMnY90dYAfuN
 .oTBYrVw_3lqdXvGbJyiNNrIiHdoRC7Op_bJLomtEHKKowHAD3DNvvWTVASQupyPIm09EsigSPD9
 izuV4JkShw8.EoXECs2yP43BoTmQNyKRxg3eqqk6dcAKmJjtpG.hNmrKG8XbyQbNA7Sy4644KzD1
 VoUuYiIsy6uPHnQvbFyfVC.rMzS_n0uBos5yAjMZihQAeMdktkha8LxdtGFePOL8dT8iv4H7MRV0
 gPhWPbvdsNXqZdXYqFb8TXUB44nA.LarKdtZAHE0nYSzPiRCRjuN2Szsd9hueU_5Kz9v81MlTG1s
 G6ZpaypacxPtS5txruujDFOvUPjn0vWzS0.RSWZfFLpsDGo4nDiGa6v1Frg7eghz9e4Yz2jIYJDG
 96Dn3f7qFB6CZ578EYADDMa2_t8eW0VSM0ibpSQFwtwoNlGHWzrIF7ZWbDs3PH3k-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 512b8ba2-737d-481b-b503-71608e7876c2
Message-ID: <9ea0726d-2e70-40b7-9cfd-d419dde8ee4b@aol.com>
Date: Mon, 28 Dec 2026 11:06:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] x86/EFI: don't let the EDD disk counter wrap
To: "marmarek@invisiblethingslab.com" <marmarek@invisiblethingslab.com>,
 "dpsmith@apertussolutions.com" <dpsmith@apertussolutions.com>
Cc: "andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
 "roger@xenproject.org" <roger@xenproject.org>,
 "teddy.astie@vates.tech" <teddy.astie@vates.tech>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Anandu Padinhare <Anandu.Padinhare@electrifex.com>
References: <MA0PR01MB92174E07C8BDF0A035AB3AF1FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <83b69959-45c5-4d1e-b234-d1503ecae152@suse.com>
 <MA0PR01MB9217C11A95B6ACBF29F9144AFD552@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <MA0PR01MB9217C11A95B6ACBF29F9144AFD552@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-4011c0/1798452407-50ECACFC-418C5734/0/0
X-purgate-type: clean
X-purgate-size: 992
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09.12.2026 12:12, Anandu Padinhare wrote:
> On 08.12.2026 16:23, Jan Beulich wrote:
>> min_t() is only marginally better than an open-coded cast. An approach I
>> commonly use in such a situation is
>>
>>     boot_edd_info_nr = min(nr, EDD_INFO_MAX + 0U);
>>
>> Alternatively we could change EDD_INFO_MAX to
>>
>> #define EDD_INFO_MAX _AC(6, U)
>>
>> The former adjustment I'd be happy to make while committing; for the latter
>> I'd prefer a v3.
> 
> Thanks!  Please go ahead with the min() change while committing.  I
> built it with gcc and clang without warnings, and the generated code is
> the same as with min_t().
As, despite pings on list [1] and on Matrix, no maintainer ack has appeared
in almost three weeks, I'm going to commit this with just my R-b, as per
clause 2 under "The meaning of nesting" in ./MAINTAINERS (what I think
Andrew likes to call "prerogative").

Jan

[1] https://lists.xenproject.org/archives/html/xen-devel/2026-12/msg00611.html

