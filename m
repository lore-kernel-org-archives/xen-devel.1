Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F5CE606A333
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=PlFm/97t
Received: from list by lists.xenproject.org with outflank-mailman.1544871.1720006 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfvYC-0005Xb-W2; Tue, 22 Dec 2026 08:48:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544871.1720006; Tue, 22 Dec 2026 08:48:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfvYC-0005XT-T8; Tue, 22 Dec 2026 08:48:52 +0000
Received: by outflank-mailman (input) for mailman id 1544871;
 Tue, 22 Dec 2026 08:48:52 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfvYC-0005XN-2i
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 08:48:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfvYA-00FXMy-TU
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 09:48:50 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a3967-bab6-0a2a0a5309dd-0a2a450ba872-14
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:48:50 +0100
Received: from [74.6.135.123] (helo=sonic310-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a3971-b7e8-0a2a450b0019-4a06877b8173-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:48:50 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic310.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 08:48:48 +0000
Received: by hermes--production-ir2-7c4859dc89-cgshs (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID e3d976e96b3cb322e88c6649af2c98b7; 
 Tue, 22 Dec 2026 08:48:47 +0000 (UTC)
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
 t=1797929328; bh=JAZuR4qoAwS0V7J6c4iTtLhsMrYXQSBrScujXfqkcYU=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=PlFm/97trc4S3eSlvvkOYhFCGt1b/f8gxCERECYpIrsBR1o1foq9MXDyJdw87fDq+6QdxAtK1vP
 hoODM1UzAR/v3uiqNQpXczKOyQZi7ZcVC21sggLBGgyKN2Li7lMPuRiZFVbKC14h4S5ZXjpygd0Jy
 Q6ILCuoghu1DN+R4snEV/cqyndySQji1KvvUIu7GIcrndpu5oiAtV8/NLUWbHa24uAXl7f2hUFEC4
 +edvc3EH19nA56XUpAN+itSV6wN2V0Ot7jlefhnQQswEFkPCf90+1/rul6nxZNeq4PzMnJ8G+EVcB
 UQZTbR2Dtz7CljXuKFzuZwWMPUU0gN4a0CJQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797929328; bh=gJ3QF/UEVa0IwSCvFyAekaEoIkKXD+fqUUDrNf2fxSr=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=XgP7bi9J6OEtB1Sst55VlYpy1Gq
 XYy3Of6W/WL9/jSP/33nIXEnSyrCRAwP6FZwL0OXU5IfraPn69QikhjwuVieso2QlhZwrduoTHgbn
 /Ul/UP0ZpRy9XL90lmLm4Nhi6CMbYz4O6/TX8jxYCjczfrCO6jlg75EqdqwTq6VI/HtSFTlm41IBc
 fHBKSIW8BfWUhJwezI7mKtJNpuvLdiEy7meHEnndYi+HumP8aRh/VYYMGzleOh92S/pm25kejcLUM
 rY6fefiPY4j3vdvXVSU6NGw2N1YFik6ysYqRZy3ul0/wHdba5++b/A2amm9x5K6kikQJ0u8upNjxQ
 sGSoFDA==
X-YMail-OSG: 9X2H7joVM1mvmPbFZcKK0ubtQy_rixTH7atmHtdTk3YaCHi97X3ezXfSdtwMDTL
 4yTetmVqIuObL4FDaEBbwIg0Pr4X24k76Ab6DHn6nthpQc6FM9xytpa8BTcVdj25YVqDzGObLK69
 YzWrhJfYIMgMxLHtPkCt_r84yH7U3_RXDivXwrngkQIGgcrxUF7a2.HSwSlnmQcbHhhHwDc.j.8l
 Om4mvMw4rdiuA_eKWHwtFp7UCVxRWezExDeeKnOjErGDY.tcL4ExyVDF0KhRBiSjhabj4AjmJCiZ
 MSoHxMkiRlvSgbZUm6C3OMh6KijCL.vi0W3VEWXGJroqzfoMB.u3qGm8PrnlPURZfJayKYdrex3t
 0hoEP5ehsRI3U70z53RnzysVXcvcJaUFDp_Ujxwop4cRX.aQejUCWRTiv4oUdnUnbDV4JnD6Lhro
 6tD8_pOVf6mWV0OctgEHGhS0AfHVu_PFgRaSCr1PfcN.nIsCfSjfazXOcL_VHhYn2zDuOF6Gyo45
 JOykY7BDfUdjmOcDJDDYYUunNPKNwZ9meSoK8rNB_VFHHfNf15IC5tCEGbYlRUzqDudn7TJO8MBI
 t9cbZmJdsS9sqnITg_uhtm1mhHTkJl5b4Mts7JwH3coqvaJ4iUYlLf2qc3XevRZ6XIGg_wpy3nEW
 ahH_H8JLv2XDRz7trduOuAGN8ocian5gvTVBrEyJiy.m9.kvSCgkQ6.unLmilEmpwlkt9Q36ZuZx
 WnBTwiHnUQfH8H7ulslPQG0Cnd7WstUcQ3H2qxgWFFGJF8Z.Tm6EojxKhIVPeQ2xoCI0HpdG1Vsy
 bDSEUGHf3uB404Qjyh68AYhhCmcS1Akxyx4GOJ1VGiB_zBwZxHzs.Bo466qMEk.wA50aaX3EvhhE
 4.XvzUQ2yBuhySf2kqenTu48mgfMnZ1knwqHWqw2ZWvDeuWmCimaJ1W11VLTx3KlSZoImJmAcvD2
 87TNKT2G9G6bucvGB_7.bntfRF9HWspXGSAAwFFt4z.NIH8wo9JNhABvRfWVb3W2aCovd9bOx2TQ
 Cg6CtR2h4ESE3LQAj1lIppmCO_zORQ0GsubJmC3JbKfPT_6fQzL8Bh74fPiY.5RifXxox_XwtGnj
 imE9a3vfrZXcheHJMAZmntyKO.LB3e.DRKrTIM8zvIr3LAc65lh_X_yMKDmbr0LxEQKeDtp7d.MP
 sZ0nndPrQdwieAfMA_L3oTjZyz_WT2CD20DVgNLsRx8u8HJy4Ervinrh.8atMmAsVCBrIsQ7D4XY
 Upmk4F89wfvJJBHtDmVSYcjP9BrqB9lKlx3CzeX_T4o68N0Tewzfg.z.Zv6ENZ1On5RSsiItKWlu
 A1Fnblo4WEQb8TlTrRSP82SF84jSnTys66XIGQb7xcFZtLh89uSsiCpcm4Hxm75IUqhAWZWN.9X8
 aPYx_.Fd55HdopVBMxqK0.TheHk5iNMzcUtuM0QTnJuXQiw_LNsRZ8TC_b7_pvC61qBG8UWXtXAK
 Yuqwy46OpGDIDXcKzkJ6kpeHiSRsnRLy11F88kDrlBVfsh0OkmXTnnI6.B0kz9jzEdUJIqwOSuF_
 gPcmdB1qfYI8vyJVIZZfUW8boEANtlLJ_oXUG1zJuJHZzWc.MoXiC3pMjUbow5Q9G3bnGk_ZBskQ
 ILCkCC8cST6LUoC1cI3QihZarVDsRRoO9OeygXAq0Go6irSEzcMnGYxEELfYAyjfVMw7kEIZGsD7
 M78p96Hnyx_Ha6lZr7iNKzfS602JGi0Jp05vT3HPukGq2WjpTfnMHXiPmKjg8RNI5NFAZODPyiai
 Hfrue93pq69d1pj6eWPP.EBxg_L0pQi_qraQVvn3YjU6wkS17yHstoYEKBGmTLZbCXeX7p8etks2
 O9Rw6Kin2qkAQ54CWZaEq1OAZTyOFM05_WnWRkNZcBfYgmtRgo3_BQruvPV1HaVdmc8CDG05jvBu
 TnrUkpekcEDSr6lmrGSZnlxnzkbWcGttWZT4j4ASKUDlA1_qsdP8EbZ8NhGzoSIrI0.yegsNoNCp
 D50SZxdDWcTCkRhQbK7pTpT4PysCfysHkIGNqv9ErsxJMIqZ.xL3n0V0nSDPWS0hWam6VBuNXgHa
 R3MYZzBHAd9OAxoccUumHoUsuZl2JXfzs1xFPao5RpCFsuptRtAM8kJmu1m425_3g3HTq2DA5Ow_
 jTuRo.jcOGbWGBp6meuBz2feLgKbwx_.DJ1jRdnrMrzdSYHfp4g.0n6Oc7_5M2Q603osn.WSd5G3
 3tyaAuggHDideL.wd6fMCwaxL1z6425DlubBw_EHcFWaAmZDHnCmuGoA-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: bd30168f-9b91-4350-83db-8063c860ff0e
Message-ID: <02df8eed-6356-47b2-8f34-545edbfdd62b@aol.com>
Date: Tue, 22 Dec 2026 09:48:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/4] xen/pdx: handle an empty region as the page at its
 base
To: Roger Pau Monne <roger.pau@amd.com>
Cc: Anthony PERARD <anthony.perard@vates.tech>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1797869501.git.roger.pau@amd.com>
 <8467288b33f7ae9d197351fa175c72079f345d7e.1797869501.git.roger.pau@amd.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <8467288b33f7ae9d197351fa175c72079f345d7e.1797869501.git.roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-42698a/1797929330-1A8D99EA-A6C1724E/0/0
X-purgate-type: clean
X-purgate-size: 617
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21.12.2026 17:26, Roger Pau Monne wrote:
> --- a/xen/common/pdx.c
> +++ b/xen/common/pdx.c
> @@ -231,8 +231,9 @@ bool pdx_is_region_compressible(paddr_t base, unsigned long npages)
>  {
>      unsigned long pfn = paddr_to_pfn(base);
>  
> +    /* Handle an empty region as the page at its base. */
>      return !(pfn & pfn_hole_mask) &&
> -           !(pdx_region_mask(pfn, npages) & ~pfn_pdx_bottom_mask);
> +           !(pdx_region_mask(pfn, npages ?: 1) & ~pfn_pdx_bottom_mask);
>  }

Hmm, wouldn't we better change pdx_region_mask():

    return fill_mask(base ^ (base + len - !!len));

Jan

