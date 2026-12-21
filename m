Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03451606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=AfHVIRk3
Received: from list by lists.xenproject.org with outflank-mailman.1543702.1718978 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfYb0-0001ay-VO; Mon, 21 Dec 2026 08:18:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543702.1718978; Mon, 21 Dec 2026 08:18:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfYb0-0001aq-SU; Mon, 21 Dec 2026 08:18:14 +0000
Received: by outflank-mailman (input) for mailman id 1543702;
 Mon, 21 Dec 2026 08:18:12 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfYay-0001ak-Pq
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 08:18:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfYax-002hEW-Da
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 09:18:11 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28e0bf-e002-0a2a0a5209dd-0a2a450bc6b8-12
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 09:18:11 +0100
Received: from [74.6.128.82] (helo=sonic312-20.consmr.mail.bf2.yahoo.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28e0c1-b7e8-0a2a450b0019-4a068052a2f5-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 09:18:10 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic312.consmr.mail.bf2.yahoo.com with HTTP; Mon, 21 Dec 2026 08:18:09 +0000
Received: by hermes--production-ir2-7c4859dc89-jpc6b (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID dc824f8b69f0f01ec60d28deda333c4e; 
 Mon, 21 Dec 2026 08:18:05 +0000 (UTC)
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
 t=1797841089; bh=WDaWr0KR7cJ3en7zXHo/HusfDdRmCKfe4a2AEpK0vAw=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=AfHVIRk3bVUKGWhPA8D217phFMETlGvU84WQFu4Ys3cSW3IMMhhr51FfaC6+gDLkatrjMB7BTyz
 50ZGj0MiIAx9pFtJEYMM6/O6CqEgyDkW/FVSvQO0P92gupwWMYNSYvQwskXAmVLigtwMJAaIFyFWV
 IQw0wFl1mGRX80pA/YO9vDsM6p+HJFaQwG11qBYj0o5jPQ1pA3x54WYdhrLPUgQ7wo435beMjK0Ax
 33hluc1sZg6GH6yqcA0uwJZc1jeG/WtL7yoENJ9dU128DPmpRhhx3d/ZrRef8FAReNyUibcTImEFp
 BYT387m8M28rear09S/tPetOleeIxDE6sm1g==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797841089; bh=3yqQ2jtGfbM/nXINwM/MaYWJdw8vzDmMykd3x43aSgq=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=NKz8AkB1UOxa+w2s3kmIAo1SZun
 c2nrMEYgYfiRitFOL1t3fnXMsVZMDTM3Ilz5adWzXzlzRuaEz0rXX6c95eT6eVExEHSsmhLax+n6C
 u8TXLnOIziKZjksMSR6OAAuCX2bDH3HpxJWgBIN/PsYnsUMFi+eCMpwGUqD/TGUNMZBjt/UGX441n
 1tRnSPWXKKZmQ1pkYknPnnwNErWQ2YZ5Lnqf76F8GHGS+2ccLeetzBHr0GvknKYwJVJzGzJDgepmt
 R+ygTXDRVNDO9NIx/9Mfla72R+2GbtJyVMyVZ6we6okHpLA6sejLTPPlPgzf+KucKPlxDemYosa1S
 8LSpMEQ==
X-YMail-OSG: Obz_eKoVM1kgCU8Z.1Lut.qoGxZMdtuq6jNf2CH4rRw3JzFJPpJ0S9o5aSxp3lh
 l4mnk0MZTk.cwBEoCKQ8zrhQHcOHv3UIoE.nJ79peqfec5Vu9oq3xT1nFO9OiK_6Ck2qsWJI5O5w
 bhrJJVvkc1TBITS7pXs0iiUC67l0vKmSuctS1Inb8FcQ4wtZ8FKfAR6R5SQJPAIKnAc775Xvrw1H
 0G_E0CdtZvCTqS.bcLwuz7klQeNBuDm71Of0rRibAET_bQ8JK6nIOv94Z3es5TnVrcBYTW5KBfPk
 lQlAoe.G332bpBEb5KL5wQXLRdvD72.3gvM6JhJAleZCAf7JwgDmfalrivCvZzkCImQAzGgMY.Ga
 rmkwPvG9Y7.8BaF1n.GswRocoewvk0Cv4ZE5SYd03M2027terRb7oGdNqnMrj1nvUXSnBk1zyWEF
 ZKmLAfUymhU_P2s.ZIL11R6RX8jsVZ8trGrxIJJr8XSM4GU89PsstQaE5mLVJTmTfwr7zi2e9BiU
 qJGn.wa.K215TQXGJfkeRN77ctdNBi.Kr6u6XWQfuN658q7REfgNwP8VcNHBbvGlNAMTCstRck_C
 LND42NaGGAfEFxEwAfjha2OwzpSn.ptnKbpvuZOeCXKYaagjwYOQ8x0rdb17917eCSlDDTdEj2B5
 m8YXYzLzlbNFCgo6z6aFih5poKXx.6LhdhL1.ADjvOYh6f_uuR.4gE7XCri65opu.1IjaUxlrl_P
 SBeBzsPZS355psxMFcJyIQ0MWhC4tKNspdAnLtvrB4zRTo_utgjYR8eirL5eyUyEp7HI_5y954R9
 1RcIefSRC_RLJ5jtmrB2VWpOt.qWwTyc.TfqMVVH50IjIBqCxicyb5U2vYTWLXyakGCmlENBn8qB
 2Nt1i.hBoTZKWwX_fb1wNMbtNHV_3h84ob9NHKt3gbviKIaVGNUiRLuoI3RTD1Z7v.PkZ_aEvPli
 .RKDX8WtBDbrLRB6Q2V3T8wzmW0EBiDaqrCKOoc3OfcDZh8H6YS_ES1NwcYC1VR72Jw02lDTb0Gk
 7frCv2nCKcxkMbGAGDZY_OUkQLKC2gq1GDGIMvKoyijgvBvB3339uZRBYiBLklQgmr7y9v62sBcN
 E2.8ZvmNmvKtAypRJIteIVq2hK7HNxWZ9qqQStoE.L1eIyAzDzXGJVn8JQg6NoW5o5hbhV2wZRbQ
 5kAWg_qyAmujpVUpEoyFI_fZYM56Cys9u.XptFQK2C7JcJu9w1ty5_jxw8u48vwvyTlEmNv5jPuh
 Lw07mRGNIh4MWi52V7LfQRN8nq7IqVSZFdCXiCfx0J3oamtnhutgHNFMyM0jJ9v1z5JZs_pBQ7OJ
 .qfMa9WK24eZ.gQlSjms_9XRZaGcho79MW5KM6FtLy5z3nUDVxGruhsHn7wkZsyhZUvKWNCL.0B4
 t7wNzS0MnZLG8nBZ7CoB407LcDZ1NADjo25Y6F0nWPYJp.CJyOqMYfyDlKk_hek5HfKBEPijAW4g
 8fVnFtqKLEVn69jnzTH_itCpfPeWhCtAZAEMr6Dwv_IB2VSBZ1YvxIuEm4EYRDN7E_iqH_RR4whl
 mnPs7dE63jkpicKJ4RGIHDAcGPq4ZRE7AOUWk8IK9GtVrVmOR0SD3Dbkn8ld7duEnkzKh4mdGj.n
 9pSb6uzNcCcnvmFx1sSKYUcaNWW_tk.eLGR8weYXURYfoyXLz9o_N2wKnQYhleH6phk.v_RlTlAo
 Q1_xOplXmCLGatzq8wIv7F7CVx_fhnQ5ldKdgivqcHz65ylfm_CaB7aEkfmPYPcfaHlTN_L3ylla
 cWaEKR8ni2BGUcKw58yPyQxBd8hEXSBD4aqeQC5cFp5g6a2v54DPM4ycspp3yuNIV57NdAQprcBT
 jGBPAYclqlY0KJUj41BWKYtW0Ev7yCnnt_SlNVdeBzjEAsY6Y.mNnn9D02nNRI08sTjFkJ.06RnJ
 BR4V0LnRKBtfi40VdfGSDDcuTRSld7byISoloEwPl5cML3y6m3PaA81cxFXJ1twCc_yDLrmYdvZX
 7rtQFhz14HI.O2cYk7K._23ur4iG3SOMuak0B1rHTMGvBzNofKEtyyPUrSs.GEdneJEYyNZznk1i
 HWbcXuhQUBm_inWdzkhQCEqwldvQVAozTfyhBaOrCKzwUgZq5BXs8WOrKwG2ok5076pmPPOkxQej
 soXkrkUzeQiOv8Pn8Penwy3c2DHMpNJEKoTrMnw1nbQ75dNfPa7.T_vH7t2u.lQgzlesZKDOTupa
 zNogmRzh4.GFhRAIhQWKI_nkw5l51YtfBarQJ9.eggwA2dsXW5K4kKUG7LvhZPNw-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: ac9ade5f-59a8-482b-92a0-10137004ec0e
Message-ID: <5579d38b-f8f1-40d0-a1c4-357b0c22be63@aol.com>
Date: Mon, 21 Dec 2026 09:18:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] xen/riscv: add SBI DBCN console write and report SBI
 v2.0
To: Hiago De Franco <hfranco@baylibre.com>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Ronaldo Nunez <rnunez@baylibre.com>, xen-devel@lists.xenproject.org
References: <20261217-riscv-vsbi-v02-exts-v1-0-ddaedaee14dc@baylibre.com>
 <20261217-riscv-vsbi-v02-exts-v1-2-ddaedaee14dc@baylibre.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261217-riscv-vsbi-v02-exts-v1-2-ddaedaee14dc@baylibre.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-42698a/1797841090-AA0C59EA-F59EF3B7/0/0
X-purgate-type: clean
X-purgate-size: 832
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17.12.2026 20:00, Hiago De Franco wrote:
> --- /dev/null
> +++ b/xen/arch/riscv/vsbi/dbcn-extension.c
> @@ -0,0 +1,67 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +
> +#include <xen/guest_access.h>
> +#include <xen/lib.h>
> +#include <xen/sched.h>
> +
> +#include <asm/current.h>
> +#include <asm/guest_access.h>
> +#include <asm/processor.h>
> +#include <asm/sbi.h>
> +#include <asm/vsbi.h>
> +
> +#define DBCN_CHUNK_SIZE 64
> +
> +static int dbcn_write(struct cpu_user_regs *regs)
> +{
> +    struct domain *d = current->domain;
> +    unsigned long count = regs->a0;
> +    paddr_t gpa = (paddr_t)regs->a1 | ((paddr_t)regs->a2 << 32);

In addition to what Stefano said: Seeing this split of a physical address,
don't you need to ignore bits 32 and up from the incoming register values?

Jan

