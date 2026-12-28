Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90228606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 07:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=ZhE07vgO
Received: from list by lists.xenproject.org with outflank-mailman.1551567.1723304 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi4rJ-0002Gc-FA; Mon, 28 Dec 2026 07:09:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551567.1723304; Mon, 28 Dec 2026 07:09:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi4rJ-0002GU-Bk; Mon, 28 Dec 2026 07:09:29 +0000
Received: by outflank-mailman (input) for mailman id 1551567;
 Mon, 28 Dec 2026 07:09:28 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xi4rI-0002G8-0W
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 07:09:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi4rH-007OeB-De
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 08:09:27 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b320b10-2eae-0a2a0a5409dd-0a2a4507bd4e-46
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 08:09:26 +0100
Received: from [74.6.132.125] (helo=sonic314-15.consmr.mail.bf2.yahoo.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b320b25-b4ea-0a2a45070019-4a06847d9f13-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 08:09:26 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic314.consmr.mail.bf2.yahoo.com with HTTP; Mon, 28 Dec 2026 07:09:25 +0000
Received: by hermes--production-ir2-7c4859dc89-9kgzz (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID c4df9ffb5d6aceee9bd6a2c98ae54f53; 
 Mon, 28 Dec 2026 07:09:22 +0000 (UTC)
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
 t=1798441765; bh=rEhjT3Rd/24dAfwq3JWhY+QoR8r4wRCEN2oqPinCcnE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=ZhE07vgO5FebTcJPduiDHtZlP/k/GjBK36+4y3w01TXgC00Z7uC8qItV+ylnrma0WuEzI6bpQ5l
 VNDG3tFynt0mbptyA615IBfQuGfTGjPYDaaELm/d1YzQ1TZldFr/KBHkRNOloVNCwiYL4yffyUXum
 6JYrnAQzeA8N6KIyL0OEZa/GHdTUZsUkGMe8uffY+wEHxGCrt/i9/Fky/cMn+RDLezQDBTKQ5rAi2
 NpTdcUnBfzYCaA2lZPfAgYjsvuM+x/rFx5KWJzCxjeqKx6ngQrT4UbFJAZ/I+qXqQllD952Zwx0da
 cGhQlmgUQGjK9CYGkfqsQtTx6LQqovJTiBSQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798441765; bh=Vc/m0pl72lZHSK9glOZhgTitC0z9fE/0yx9k3N6S0i2=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=DE8NSF/q3lzQO0tSXUQKxWzzGOL
 n+YNKIDmh4wi/Tn0UybBI+3RpyNvVraXaZ3YH2AtloOpm7F2bSFcYC1lvywsR1lBvA0S+K1V+zxYd
 6xNvj64607mqPpCWmbbDbbsNftHL774N+4XGpvSodnqo1c9mQ4QFDXZ6VU+pbzQFQV3YOlBjzGvbU
 azRhz042VC8i544hmhB/Wj5+JxNCkj+opkUG7XUCEhaxJW/o1Ar9vvygb6DvkImRm68FbkxJG0aGN
 53fnjgWUUEah+30OH1HJBCWp9o2zfYb80FQJ8a2sucYhSgJHUnapLnNuXqW+7Y5+gHDNVNCU+2vQT
 USgAYXA==
X-YMail-OSG: YQZr.aUVM1k0_xDhtGS0hmD8V_R4DWTbOxKuhPn54XBt_LCpxYOIRF1wdj09Gs2
 7Qlz9iQAc09sZKP1.BRTOYY3WN1ioDgTY.t7tpzvkMThsj7c85r8pdudGEQ70ZowuDLsbZIPA6Hf
 41XhPnPK6lc3HNrINFqj_Whp3oeeSgDIOwNitFFah_uWp689BmZ_QpXuWcxVXEbgJ8UseN5omIdT
 ccJ6wzWx4Wl3z3QrK.EkIt474cfyI_NHrXOVke8J5aQ6Ko_fUnQRzWgX.zNXeihZztGYlR2GUt1t
 ebYVbxMryHiRY_GNilucYsFTsOuyZr9Yk0OTfqni35jIwMUw_iHqsKAbu26imOm7RNCuIyNOMDis
 hkdEjVSyBXKa17.8RiyEFIOhIInLdePe8yD7bEEjsOSDOCnu73S3zkGbakFyG83OEL5u14IA0Zja
 2AOnZ1O_4xRIH2WgQwpTjNU.V7aXrPYi_Zl2Ll0lEV03afkfT.O5lWvDT_xqXw4n_6d8E44gKwJ.
 2he.pck2K6IttlRADdLKFCHxCFmqjraojhP_HtsFtoTDxiEKPDo8C7M.cO.Gi1zOCjFaxuJBNwRr
 qbsXfRX52NMwL_Iew7HQjTHHgkguMLyoJV564LEfQerB5VFUjXeNB1D9BuXXlqmfu1g33x7PlMJ1
 Jty0Z6vwCjdk3tolllQ6oWWLmx33gHgUPhIGuG0mDIMKmlK5VYZ0p2yUDs05HW.MA82hzysIONl1
 Hja9IIIQurHaKmoypX2oSg6p.kTQYGnvnK6YSB8VMmB.db_UxcnOPYPQ5fNiHIM8ltchT_B5Xmzo
 hOD6Yc8shKx9oYMJML6QBgJvZI1u1Vla5K.AwpVJBqQE.78fkp0_PV1OdTdzlmnHB5W4GC9aUSve
 gn54j0fj15zYxo8SCmU5tPqaIfwHzng1RL7tIntqs5wq3kOzi6.twHLMkazCqLINVwMa0X13ewTh
 Q2_MOqJXqBjItSnh3tSthAyW_zqEW_8hWH4aYWjks7GpDBdD3aur5H2DzSe.bIYpqhAlSohJKBuK
 qkYKM6_Dmn3Ku0RhSnZyOwW0aduCkp3CAZhqSKZCp.5YDh86kJQJHXww7HcHHNB7zZKkRR5YwNI1
 IITZlFsGVgkRMo3E.O08IHnBGxOu0qhDQJGfDELIjAxAmipMbRkT.gpxzpIzMFBDTNlH6xlliEUb
 .WApuWSiEc22jdcrT.hep8LuVCJp7.zMDopcU1PZGEnO_7BZ958moovzUetW5CtZt8.ZuRGff3XZ
 5XP1HJ.OBTxT9gJDXLvsOUBnYPtlhN_xupddMOI7MnzznXMKNqCXpptz_x4vLZ5Mc8fIpyYGK8ZH
 SyNiYajLjtOfDzdWuzCGlUzC3PbjHvOI_M_8BD0HtWZKSma6ogGFdmn6G6pr_29.nODk91VuS9LF
 Ob3BOpqz9dixCldXvR9f8ofEdQhR8PDEqHhhx6ly4ZTmuYVKl4eIUQQ6xbvPgXRqZyTwJW8.S39z
 oeel4JL0ox0KTY3GChrwggHjFU7xNHBJqVeXhVNop.MyHe7X.cbiZHLHdrnMEMCm8vny67NswWOa
 _Sctble5qKXwWpDtuKtOuVWwNEuuRtDzsr4G0aF4EiyzGbCaLFl_xgpAZ4lNbuTe59phYdQq0wkf
 4mYb1Nmo5Pv4eumdMzKkDpEHYn1rpnwBkRjL4A_txyEpWkk5vFdK0wK4o.qo9Lc3GJNU.ga.Yn6p
 Z_JhdDtyR.O4enfc4W396pmGb95eAW90pnr595ETRQhmC0rxHNwAfUWp.FXVmveMSRq7dPxhJxAT
 CjOsOD6dtrif6nwIzjGiHvg9oKJiyzKhSRHLSoSdP.K9gF1w2nnoO_KpKL0xlhVV2AEOgnSubRUp
 N4UY6bJlWPhMMYBVEmWAXIx3iUAyJRmYI4mVNpnPrDHHMH0acoFFaIbJ0LPibGzP6vcB2xba2dYl
 dRy.QB_PKlFvJu8eeOBIkeKzOgdtkRqhM4e3wHI7EFmOK1z4xf1tPKPOeSBbcYkS9bdyEB5KbcjD
 kWxD9J23O6HQPfwZcZqox_gDcJidef4B7ukRwMxSCLG7KvBHl5cbxL1qj_NwnfsZzIQ5B9swcxzY
 o3XoJF0oaRd4K.wB0aoZPWLIQnxHi8qLtzfhnVPeMEBNW25CEsfJv2u3nq2Za07weR8ZdxrD5o6K
 7kt839neijdsJymmoIFkmrx3KFTbmVb_ngtseujLcc8pvh3EQVMR5P0gZlmeAWv1JKwz0e8wzVKM
 RQQQzxHkKqRtD4C81jA2CqsjMSDKrLRbf5DuCt79BuOxTQRWp3Q3vleb06Q--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: d6178192-d298-44cd-9b09-22c2d471440c
Message-ID: <53938b6f-7463-4b3f-bd9f-3a4dfb8049eb@aol.com>
Date: Mon, 28 Dec 2026 08:09:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] xen/riscv: fix sign-extension and masking in
 xchg/cmpxchg
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>, xen-devel@lists.xenproject.org
References: <179825804810.3098152.16090720214903151978@otcaix.iscas.ac.cn>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <179825804810.3098152.16090720214903151978@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ef75cf/1798441766-A70DDAE4-CFD6C25D/0/0
X-purgate-type: clean
X-purgate-size: 966
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26.12.2026 05:07, Yang Wang wrote:
> This v3 series incorporates Oleksii Kurochko's commit-message nit on patch
> 1/2 and carries his Reviewed-by tag on both patches. No code changes since
> v2.
> 
> Yang Wang (2):
>   xen/riscv: mask sub-word values in emulated xchg/cmpxchg
>   xen/riscv: mask old value in _generic_cmpxchg()
> 
>  xen/arch/riscv/include/asm/cmpxchg.h | 18 +++++++++---------
>  1 file changed, 9 insertions(+), 9 deletions(-)
As this looks to be a pattern (you've done so on v2 and this v3): Can you
please avoid sending multiple instances of the same version of a patch
series, and then even with slight differences (at least in the cover
letter here)? If you need to re-send, say so (and ideally also briefly as
to why), and use the same version only if the re-send is truly an exact
copy. Anything else only causes confusion.

For this one, I'm going to assume that the original v3 posting is the one
to go with.

Jan

