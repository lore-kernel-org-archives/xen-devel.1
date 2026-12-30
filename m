Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5806606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=Ky9y7w8X
Received: from list by lists.xenproject.org with outflank-mailman.1552639.1724132 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiuem-0001YZ-9C; Wed, 30 Dec 2026 14:28:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552639.1724132; Wed, 30 Dec 2026 14:28:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiuem-0001YS-6I; Wed, 30 Dec 2026 14:28:00 +0000
Received: by outflank-mailman (input) for mailman id 1552639;
 Wed, 30 Dec 2026 14:27:59 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xiuel-0001YM-4L
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 14:27:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiuek-007OLG-HM
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 15:27:58 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3514eb-e002-0a2a0a5209dd-0a2a4503af74-8
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:27:57 +0100
Received: from [74.6.134.41] (helo=sonic307-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3514ec-b64b-0a2a45030019-4a0686298e2f-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:27:57 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic307.consmr.mail.bf2.yahoo.com with HTTP; Wed, 30 Dec 2026 14:27:56 +0000
Received: by hermes--production-ir2-7c4859dc89-vw2vb (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 7e665bac23513d70e10f393acbf52747; 
 Wed, 30 Dec 2026 14:27:50 +0000 (UTC)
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
 t=1798640876; bh=0e2s3/7IlSQTplzG5SLTPXWarsiFAMhH+dEp5bavkP0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Ky9y7w8XoYhUQeVe0VC21VL9ZP/x3ZZsh2Nm/pAKE/QCzFiinu63uEkr8IH+sBnHMAkciWRtbzO
 YrisZ2EtnA6jw6XW4Tew6ESv5ujwCK2+QcZ89/igjWgcXH15UwNnlVPVFUrCRhy+S7ns+h5cVZRLl
 yY8uWYJDgD7yhvFxDCXAmK0BzOZRa4qBzKOxi/0eSHnlz41GVvReKXDI607msxAV1KRaLeMA28gOO
 Vhtfm3i9SbHYyT9tW/fQZ6GuwEue9KEjFqgmVkNw9K9hpSFgeihnVtLDqEV/QLSvr1No1temQbCf3
 APcj4i553mg1qdWj6LJqGAW+gyEMG8iPpBDg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798640876; bh=reQxoGUe7nv+o2vwq465HvRldG4VQ1NK6dCPr1zz0az=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=AI0Gay7u8fijzeeKZmM+fFRO6pl
 QC+yefV98D7K0piZlWl16xd9tn0pDxChSpYMhLYOndRN/8yqv/8BhY6+3eQok7v7uKKcc2EXihiOM
 qL8oQfK4JPa5FiGzEzAEzSS2hBmNgwAaOEtlYo4/yC+CXaeGNu/SliiALV63vY82gzJ8XtvaX1Rx0
 BVV6HTy1MyCVSSZDUDIUDLkRQXTgDglxq1i6gXjTC+1kg+7vI8DqtNPHqkx/cRwH4+5jTH9zFAA2L
 1C7qUSWs0gKbzHt5eeTc0GqrINZxXQSBB4tAtPR/v8nBIRead0ASTzwlRmGr792MqU6MDFkrTZdwk
 fkAZ+9g==
X-YMail-OSG: 9zo0xLcVM1lV9S.SpNt3gWsHdPf7uzgDTBri53mrnjYnmhJQ11f4gTgEDQA1goP
 lfg58PCwGNP4r0G9NWCFJFB.AdbQmKE6ZiOatF1f7eoMQbNsLHJeYXBtOp24KTk0mgdEDzeo9ZLJ
 Cs92j2oWnmsj3OQM9Nh.6qk_6svv7NU0ATqnECYoYqH7eri75txVGPbm.Ds21ad7CT72taBju9eR
 YPZTtaIQG5hm6Z1aA20.DBaezr4vWv67PFMvIMJQFz5SYD_FIc2uwE4fsfGI67BFC7knXdWcZ9ma
 2OhY.q0znEl9jZNyrCWrf1Zi2ztcpAyLKwZBCQq.aVZzztWDzIQ8ov_e7MFpUKAEkyEq7UNomEWP
 Z8c1DwHP4ela80px5nBT42mOJaETEAA_OO.7G07va.2NkFpQr33bJ9j8ZMRHwYHYGXkvbC38nI4q
 Qoj_pgQ8BNO7vGf7NQ9.WzUfulSwKZgJ1lngOhBOfzmxzvvqM5aQTalS2yu9gZWisYRNfQFrJCQH
 YfwpgyzZ5_aQACJdF0YKlJtyZJXm1QFXyw6IeuGQhw16gXUmmm022HsPIQUGdfbIw9RfMDISovXt
 TX5e_aAzJb3WBH71imNOG0uQLTAkZOg8LZ3ra5aac.PkM06mWHeO.uq.CECbFE4I9L.1ADre8i74
 B4FkKIx5UgSRDePTsKUyxqDQGE_roGmkd7mlo7blb5nub3txnBmkGStMJbHLCE_3rBmy7MwgLK6J
 zEKMTJw9Idk.c1plfbyc.Nb4uwGsxbO1Wxyb1GhvhB58gIAyiEv1rEFmscNUrojAedHivCvSMmAW
 sL8DBPYdaX2E723zmZyzxQ6NWbMJRpRcXvC3zVfZgdMu.XBODCzaVTBHQTyPnWGNxizXVTtxnMIj
 J.n1nEUAV5EPMzSQQs69RYPTssVdU9h92Tw9JPKm1uojoSfrcAjIMeagrkhxomaWmaun1eD5ATgh
 QnEY2JRhm7XHw6WCCI5_lIHNkDjf5uOKgmKBL838QlcmdQ.m1TQNabXXoeROh8XrzrM5DN9XfrvF
 LK36j39tS7lYn_l2XsxXa7gPRcGGEqu68Zqs8YV.fAWCTc4vOvNqK6zbGGcnHlVOSJEQWNNuko9m
 .tf68c01RS_KwprU63Ff7vMq5aUzucwApoWI33n38fvoFkPKsb_CltdaCVby0_yOtCwNfQsDmOj8
 ERfgBYDMQatBvnF9t_KgHMFpgwPWuZdg3.4ekHzyUr6R54TjfhLd0RqarxYEQ8r39Z9zZ4tIBpyr
 byj1xRQ2aV1MYtLNCn5BjOSdID4r98iZGbmsKm57_Qv5BDyOQlkM6mAvx3dzXxkJzMLD5vCBPB7p
 0gXfLQLPo_jebJPtQ4PvjwJARhkuVmwS3TzzH.Dgx3kTkrfMRT4toToxSyYsIsIXZl4bjOqwpqg3
 AKFNqUIsGLTkN74VQ_QmhHoMglKuO7XlatzNpDZgFUNqEDgJtg0yESH4UZaOchjeisiMmwkzT5Zd
 OCPZ3go93DcJvNmNkA.NzUwm9mhIxVQcyMkyU5rHBywcztztG2kPd58qVIUERSwy2mxBeLRKl8o5
 Y.0g4W_M3IVrkU28ZbTpQEMhi5sQY_8N8ZZ4OodVN_qbyssN.zwClvXXvTon8z8N8nRicbr8UmdZ
 NcBozr2SPOOpKbnjME7o8R83TzM2X_IbzhDXft2oo56BvvWen5Oy3teLOt.7U.3BdjiejWrPQHcL
 fhwY5IIsCJtMhH0Fr1aYZnGnyrCmUOUKYX7jFkBzEg86cNRJ0k4cE1c4GulZOTeG0jgiDIX6tKaq
 X85VTKhcvIDg_mgG8H8.PjNxN1osospOKyqmOP.SByHgkRge8Wt5zJeoIME0jJrHQQbzz8q9u6nt
 HDKByEn0579JFoT6KH20F_8wzWgMggcAJxMvB500bsum1EOpYEwJH1pa0wWXP.UkcOvI0dXOZBi7
 fWdv5it0VdbzHnFaRFuImv0rflnImhqXMJ7xbIt2El7_pym7aFHngI4hQ5b4ZiZy7PcY1vhRAKap
 4UyQUVh1PFsFqVkVSslJQRcNHgh0R6XHvVBuOHOS26p1XlNkDMloxbEyeKeZz0Danva3F54ER92n
 7f8Hk0bHYjXX0ssprzUQjVafN7nYvN9lTQxNeW_GKhun4iGI1KPYOPdcGuWQ3tgtGPdLda.lnhat
 KlWCGzWcZl0fElWEu_Ly0x_DVOJkajVa0MBYEqkVHzcgbbX2wq9kTOnSV80w.XG65a9HwD6_81hw
 dqmDLL4fwqrtzOiel9l67g91WgZ0cQf8DDr95sTemdD7uULbUq7LA7sdObTywYy50k7Ujr_9.AzY
 -
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: f8677d6d-5e4f-458d-8349-08993b00953f
Message-ID: <7ce633fc-9818-409d-8827-0ba7d78e2acd@aol.com>
Date: Wed, 30 Dec 2026 15:27:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/public: Correct the SPDX license identifier in
 arch-riscv.h
To: TOKITA Hiroshi <tokita.hiroshi@gmail.com>
Cc: oleksii.kurochko@gmail.com, Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261230123234.236155-1-tokita.hiroshi@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261230123234.236155-1-tokita.hiroshi@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-33051d/1798640877-30F4E87D-3334E306/0/0
X-purgate-type: clean
X-purgate-size: 1058
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30.12.2026 13:32, TOKITA Hiroshi wrote:
> arch-riscv.h was introduced with a GPL-2.0-or-later SPDX identifier.
> This conflicts with the MIT license specified in CONTRIBUTING for
> Xen public headers and caused uncertainty about whether Zephyr could
> reuse the header.
> 
> The original author confirmed that the header should be licensed
> under MIT. Update the SPDX identifier accordingly.
> 
> Signed-off-by: TOKITA Hiroshi <tokita.hiroshi@gmail.com>
> ---
>  xen/include/public/arch-riscv.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

xen/include/public/arch-ppc.h looks to have the same issue, btw.

Jan

> diff --git a/xen/include/public/arch-riscv.h b/xen/include/public/arch-riscv.h
> index 1990a1eb74..bf3594cbf5 100644
> --- a/xen/include/public/arch-riscv.h
> +++ b/xen/include/public/arch-riscv.h
> @@ -1,4 +1,4 @@
> -/* SPDX-License-Identifier: GPL-2.0-or-later */
> +/* SPDX-License-Identifier: MIT */
>  /*
>   * Guest OS interface to RISC-V Xen.
>   * Initially based on the ARM implementation.


