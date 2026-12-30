Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF5E606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=a8VPVWIY
Received: from list by lists.xenproject.org with outflank-mailman.1552661.1724168 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiune-0004YF-Pd; Wed, 30 Dec 2026 14:37:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552661.1724168; Wed, 30 Dec 2026 14:37:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiune-0004Y8-Mp; Wed, 30 Dec 2026 14:37:10 +0000
Received: by outflank-mailman (input) for mailman id 1552661;
 Wed, 30 Dec 2026 14:37:09 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xiund-0004Y2-9Z
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 14:37:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiunc-0089pe-IE
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 15:37:08 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3516fe-2eae-0a2a0a5409dd-0a2a4501b970-44
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:37:07 +0100
Received: from [74.6.131.123] (helo=sonic311-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b351713-5bcc-0a2a45010019-4a06837b910d-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:37:07 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic311.consmr.mail.bf2.yahoo.com with HTTP; Wed, 30 Dec 2026 14:37:06 +0000
Received: by hermes--production-ir2-7c4859dc89-622bg (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID d32dfb17814f56b61f6fb6f931229bc0; 
 Wed, 30 Dec 2026 14:37:04 +0000 (UTC)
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
 t=1798641426; bh=y5aW/qrZWzYAUqVwM7onpQj3qPC6YBy9kEB1SWbdzQo=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=a8VPVWIYgn7RA5luXY5PX4SGCenLDECn+UVnHOtjocy0jHliAcB8urJplDpeCY2mOCSZnbIDen8
 uBmn7AWzwlOkBRlQydCkx+dtQzk0X3fjgMYvhFMVMr1nVZvf+SjjMW/8571Hc0ZhB6K1tlrWsDbSu
 +4Nt0D5yltCQNsm23tcucQbadVupaKFYalmJs38FGF+OkW0qzCPWispIgtY4Q7zbyuKzV1f1VOvYk
 OhaBhMbyYg9zQCBpXYjgBhMl7zRJHpDM+CiCpM6RmFudipZrjuqGUO1Kup1jrFSjmzD2PT9PsDOKE
 tpbKrz5LvjbqPtCwvZvo9FvkW85MmwIYsoMA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798641426; bh=Ub93dxMtCN1iJPro4Wu82Tig8b1n78Oh8BVLPx/fIZM=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=UqguSC/Wxm87V9QeGLGf1IFEuZ3
 eVU5EOlgcMfBIV99PRFHh/Ijc4HLbhSO3vs9Jw2ySiaUY4AOu9wu0uzognRyGw61OSuKPtujJ/wVa
 gNRQvTcDKKybkls0KvgINuhxl47H8ykFmUUI+9IqtvxkUxwZU6Mbn5BYY6DfhNVsmfNGtXUhrGsEP
 9nT5Xk0n3dAxstwHX1nHNDeBX9YQ+Vu2WCWSLPxDxU7j1L9mNnooO8wnbKTj+QGnc2IfHbYISeLqz
 kILoO9gMdwJz0EotTMj56lC1TGZdZLZ7fWmzhXPnTwJ02dqE6Q5pUhi+TYRzETBYFn6FsBqvbgFgt
 38+t0iQ==
X-YMail-OSG: N2PCYwsVM1mjMtbTgChPBlH4v.qq0gH9k.xeTT1EuCHj3LNv62bfT4NcDPC4QLf
 Bj1odfV6vvWVegkYLEQglROr3Z1wK2V2CpQB5O8Tt2vD4yzEXGO9ikSh5zldO_q5wcFGr_0DKtfH
 UaGzgEwInaTdPqFYZoICXle9619mG_XwqWVQRfAkGgE34DU9kxfXNsHmQgplmuZN0KJA3CRe0dOo
 cbPz0Nx2aW7EYrzQpfan9II3zhUuhOl4t9MhE5Bfq3mJIYkBjXtrGDgcXgBZ0mkKk_tP6Ppg6g4_
 waRF5PSGRgWpgj_5ofbIV7mi_NjOeruwUSI8T621bIrVBXMJMJHSDrBIuVCATFyyAkrfyHnpFBQm
 iRPaV9WnaO19nGXPAlAFGkOq9D2Zzvr4NY9wXL7nhAhaDMA2qPxmcuAcl1lLUJ4BHucU9GUrOFAC
 cbfSZyGcK._gbQb_WZkMxtKQgirDC3qZZodBwlKI1dY4UdmlJzPTSirYnhV.QYDgw2ZmBtB17j4c
 MqFtrGCa6ND6cbhoNK9_sEVxBYHklMG3T0CJGma5WGsTHItqJqjsAzdrSGXUnUZcaZ66ts_UNlgZ
 AipykN4PbFzCeZs0sKyNy3WKYu6EyafSOeN.uCSawl48Nmg4If2rIzWW0NhJLQ5OgFKsOaf509eD
 2qS_w7pju_9OguCeKm508rvPaBtSnkfQkjAGC4DvV3NEdUjShcmJTXPLL0qX92gFh6Nh5Y8CMCHE
 0CnIEo4mbfA4w4HCOxduD47pdXRqsDg2T8UQb07.d2WWLJhpbX2wxxrtKbrUF4x5LUSsHvVuDqrd
 n2ghB_LoMg9BUZ653P5RkTIm10ymMvX4SgGu0vg2O9lpU6.ZQKXzs_NyPtXmZrHHXCoBuwRWdk0L
 mHcwDUsa7dH8ULXQj__jeVGes5HoFkAVaoQW80cLQ4SwD2k.o3AR1EifwARpQUjmq.1BzXLReJa7
 QnUlP.DzTPFvGSiNDp64FXAZzE0On38so5Q3AiaXoYvaARkpeGXbMY8LImzLCgq0IWyhfQM5_fjz
 P8Sif_.lrfhxpkoexi4pSikjSDmvywpg9FH8y_ogpX6glpgo5PxC4N4ee0JzGaWgySbvVI38UVQK
 cMUjQCc8C_WvX1OJ7qFOqDmZzqQbyE2SbB.6xyRXSn9AiI9yGMjVUnceY0H6EqSxboBM_F8PkgwV
 OmSwZ1tNxKhgY7vRjgvGEPfW69UaTuLdtUeYSR_Xt0.VZBOws3TTHxQSeeWp2macKDWzlr5wvNUF
 LjMR5CaCWNLesYDMMTpoFsgpVNtnbF_6fwAn6HfkhArdtKtnT2UUgFgxPjRO8a.pBnkkLsCsKiET
 tLLqagC52KhvKyxosb4u9KbVTp6XQ6QUmks6PbTthEAOO6_rUfzUHf7llMIIm_XxaNrKfSKQbaEQ
 wV738IctSav99HGktF5vTugVocAKo97Q5B4NtfqLD4u7TkHHgr6AFBuvJf5Eara3kqktREHz79RG
 .Wxvt7K2IsbDc0N7c8Fbt36_pe_wAkqKkHPRLsPNsLoy0nyhOjFE9vRsqWhNYDNkSW_D2jtBeFl6
 dczSYSR5_0WV4a4Jw0IejLwUGLHlhid9g4KrIr0En5SqZ7bo3S4wR1dFYPXlnAZlBzekD.8Dy1jC
 Fyw5tqCebL4F.B8bFf5mtGlRHFdZ4QqqwWZpNMzimAGLDL2d5p4yyiJyHrtSnqX4wh2slwPe.47Q
 xzanSzUvB9ypSb31SvZmHgvQqAJJ.3Zj5skXv5HjpjtaPmFubaT7XiKa2So6zz9QItprKvdeZ2vA
 c6dQsz1lke2Bi.14sYwWZgUSNv_z6XVAUfloh8t_0BZvdn3Hxr1C5GSl0Gj6IH_7asYsfMBpa3yq
 6ijBvf3fgXbGlRV4bD86qcIlOhhTx_mE8CbyND3PPgpO3aUwQPZscoMNzfZo99VXUkS4Fk7QOPGi
 RF4mhWRsyrQfv1VvTLkKTYoEnn9P5IEQU6xaCOgJATN4DTp6MKAY64Pz1yvc1r0vroeH5ykH44ll
 u9Fs5.6zLN3M_cckq7MJA2_YS9J1nxICfmXaTfqZH.uaaOaYch9h1nJiOiTdsuWUG8Y1HRQDwnC7
 vG3Rd6DD0FzSVgSdy94MMJ_uqLWSWyclHDhdlQl3lpS8EhAssqps_8V.Bv.hUnY_BGuotlIIlEBj
 BtdviVtVO0lWsJKWb6nJ97xGjb0MNMqFEQSsgbBXge2NaxKz9fhgz2tkTEtWWmhMD_MhPczC4Idz
 pGDdrHrqisws4g6Lg6nGVOpEiIy9Z9mCuwWh__sAUwfCFvHL3p6uZeX36eQ--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: a2c99596-be1b-4065-a7ea-7c4fe4440de4
Message-ID: <e71a3877-a80f-4ed5-b20e-d14575dde17f@aol.com>
Date: Wed, 30 Dec 2026 15:37:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/public: Correct the SPDX license identifier in
 arch-riscv.h
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 TOKITA Hiroshi <tokita.hiroshi@gmail.com>
References: <20261230123234.236155-1-tokita.hiroshi@gmail.com>
 <7ce633fc-9818-409d-8827-0ba7d78e2acd@aol.com>
 <6f3618a9-963e-4524-99cb-b64e97b2b92b@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <6f3618a9-963e-4524-99cb-b64e97b2b92b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d62444/1798641427-4D95F5FD-274A657F/0/0
X-purgate-type: clean
X-purgate-size: 957
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30.12.2026 15:31, Oleksii Kurochko wrote:
> On 12/30/26 3:27 PM, Jan Beulich wrote:
>> On 30.12.2026 13:32, TOKITA Hiroshi wrote:
>>> arch-riscv.h was introduced with a GPL-2.0-or-later SPDX identifier.
>>> This conflicts with the MIT license specified in CONTRIBUTING for
>>> Xen public headers and caused uncertainty about whether Zephyr could
>>> reuse the header.
>>>
>>> The original author confirmed that the header should be licensed
>>> under MIT. Update the SPDX identifier accordingly.
>>>
>>> Signed-off-by: TOKITA Hiroshi <tokita.hiroshi@gmail.com>
>>> ---
>>>   xen/include/public/arch-riscv.h | 2 +-
>>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> xen/include/public/arch-ppc.h looks to have the same issue, btw.
>>
> 
> Likely it was copied from RISC-V.
> 
> Do you want me to send a patch to fix that or you will do that by yourself?
To adjust this, we first need to contact the original author.

Jan

