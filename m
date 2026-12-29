Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E01606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=tNGs1vA2
Received: from list by lists.xenproject.org with outflank-mailman.1552200.1723880 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiZM8-000243-7z; Tue, 29 Dec 2026 15:43:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552200.1723880; Tue, 29 Dec 2026 15:43:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiZM8-00023w-5N; Tue, 29 Dec 2026 15:43:20 +0000
Received: by outflank-mailman (input) for mailman id 1552200;
 Tue, 29 Dec 2026 15:43:18 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xiZM6-00023p-Qf
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 15:43:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiZM5-00EzB7-2X
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 16:43:17 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b33d4ff-02d0-0a2a0a5309dd-0a2a4501830e-42
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 16:43:16 +0100
Received: from [74.6.128.32] (helo=sonic304-9.consmr.mail.bf2.yahoo.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b33d513-5bcc-0a2a45010019-4a068020b3b1-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 16:43:16 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic304.consmr.mail.bf2.yahoo.com with HTTP; Tue, 29 Dec 2026 15:43:15 +0000
Received: by hermes--production-ir2-7c4859dc89-55s69 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID f881437440133d2407369f706884f742; 
 Tue, 29 Dec 2026 15:43:14 +0000 (UTC)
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
 t=1798558995; bh=jzHbTQGo6NHO/JZcmDUg/MWYMzXmHajuWbutLx/XfXY=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=tNGs1vA2R8iJhOgGNvp/ooWRqxJoPVTiTk/jFkDcozauWd24plFmEx+mcJFID5kxnq4YJD893cC
 Bn8RO+Vyfe9crpSvRxS/2VeB+emYPMdWrymMtwYl1SqATftpWCO+5mMPLgT99OwK5J6EhLa7BpvBV
 5R5HRImbM+XDU8uIKkv0Ikpmrcp2fYp7SboPef1mDt29Ys4YtgnPnEczcuunyCd/+hXn8xgd7xsRG
 5R+DAuVINQbk9q1q7HogSSTrYwm80VglDB62lzlg0pk82Yhsxr+LuO0S8GP5VafF9PNkwdgtVZ8TD
 Jle59+6H8Oh4IiOQpty2PXlcJUnv4L6u77+Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798558995; bh=4AHouKQI+z2ontzjaO3+iQGN9SCunXUUV4Mh4zVWAPQ=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=m59+nXfXLBpHexXwOnAB8ieqw7S
 6ric1pBLOFgdgoZqeuXqpAuHGvmHaMrf9qudkVNVypB96VCdDcNzF+elgmAc59IjyF8WwG4GZcFv5
 NbWGcBmvEKjz+JWppoxUSNfuhipCC8OGdixEfTQ94WQ3M7VOU2XMGgk4nljEn8J0+PNBnrQSGXJyT
 /CbzOaR+vAV9dYtzHCdcjFuxzonXirMG94YCn9nk9YXu3dVJ9mw2JXjZMNtzIdpIXZ/92FTnTYEhm
 dTGkC+HyEi40zzL3cNEY46SswVY7tKDZd+6ioTAp56rHGE2IdzYuNBJB1wVpYr9qhie0dbjQvWo7z
 43gEEWg==
X-YMail-OSG: LwR4Q0oVM1k8oEQ2Xa9z72ClDymyiMRFouFa5LMDzm3pur_C9D2hwkXpOeWRUFn
 lJofa97hFD_tS5uhISvP4Vgdra7_fQ3oeCEj3SbDycq7Sc6hBaGBbkCYe6XoikcpJ98uctiYKlr6
 bRo93T0Y2sdXDQHGCYq82XTh3wr.EFdaiNV5j7ZTogJ9A4oEpkR_RgViSGoHCsWeXM1KH8I6bLx0
 TRNpqGVQ8HIOfaDLBE5ZvkyKq3YC8qvB6mtbsP76BUHpeIQN0evrP1r3kB.P1VDyqTuSDvid7Hbv
 DlUvm1xxw3QUWIDckIT4EBIu6wJIpeGlzMdeid3Bc4bAG0H_pqL3IuqZik.fDeu8oVXrTki2Cp5E
 xtOho2aRNUmcBvWuIZGZEJ6dGHcV4skczNb6LT8I6WPf6FmCzEul.g8d3Lo_iRl9UHX2w_7iaVVr
 FisRgnxl8_4DHNxeSJiXDf1AOyYzzY3rZqKYgoY_WW7JwAI4jSauBD1vxUs03rxDC3U0fpyjWyYi
 HFVJcunKqs558ZItp8JkbHcZy0hibXJQxUeWW3OLVnc0tOWMx6IKTaJHv11OL1E4EKnaquc5S7R.
 Nu0wvC5xwzRsr1Y_BuktEZbcsKJbJyRHp4hsr8Ctk0Lz7YL2G5.gEgGKo_URZCgey3XWpe9wp4nY
 A0Rlv9VzdTFkCfk2yimDtkgynyiIPn.P_VJ2H4jfsZtPPhjIFukB.UEgMCh2PkaKCK1.3fcd4keB
 3UE7jJ0K_9JgZUVjgx8dw7N01uiddZU.VnyteilgAEt9B6AOHS1tbRlIAg6azdbMK7fKmuyq44io
 TkDqrNzZ5OjG7gVv0ygOMUKw9q_cMSDRYAQWFGilSrmsfVeY32r9vbFvN3kJYmfTm_gbFV15eern
 Me0oS3mRusc5zTS_JRYNlNLGjuS.2AfT_POhbWiI7O_2OwlW676RBvXOTVAYQc8SBcH3KDMZ7GHX
 jLMdXMvpSeS1ngZuAYIIZOzGZUjaaDi.hgBu_ENWoEwmkflG7kPW4Qh8ZubSj7N04lsmo6VlvHDv
 YQrNg6.Hh4RFkEA7v_OVfWt8HYNCx5QRsw8JQavc6Ir36F5nap3b8PtuUFqgz34Qzwq8y7UIrs.W
 UmAfqR6g1wCoAWR393RSzikKkbnk8eBTsBmhMHIBAgpeS3GgyvSYOqmQdw1DDJz2bhsUGO_wrL9H
 7QVWiRVagc3sRYoQvEUSJ2CcDrT6JwXcsrreHzyyxK5AoJjsVls8fXkRvYxETSPe_8dEzZxEPjG_
 GF4zUIvivqx6nUvOiKdlg6ZLzJyH4JAfZUr4ilKkJCTIzEdNQPAGQtSojsWaDx5TR1H.CkhpH6bU
 pSkJVTbPAGtRLWVTplXxMYlDanYgXPk._J8GhbjveyU8Bovy4Te9_IN5AvautNJSKRQzOrKTT_Sg
 VFDrjRZENCAQR9zBk4fQrfoRvsT55BS5VdKGrhWSowy0NUyG2n0qXHM.YMXVlCv1FfCSqZy5WUJb
 hzYgJBXnLckffynwclSP2rV0F2vrdo6OlHCX1iM8YMLTYS1XlHQofZodW5ErHyL1IJahMgJHh7SH
 aLpiM9HaX6eCyirp03oCPvMVWHXIZrW73gBq3hegjv9IblHw3f.oO9NRBl5QKIPp0FfYGrFlU09W
 IAK2tl9EvrUKlM7TQ2oAPKCd72nFlIcMQhNkMvnN0mFSHRlMNnMk7KtyDpphM8WFvbY2rKCEPyMI
 Lm29pr3EfHT8WPRyqoUQdMXqeKzL7_wSnuoGGU7MjIbiZ0qrQvv5ipAOIwpZgdfi4jCm_NY0s7VN
 _qJJUVaDB_EcZ6q_hs0P6Tqm3UvllPIeLcksCBPT2y81tyy0bPQ5iSKInVUsDWxBZhOg0wcYpM0E
 b94ZdsJFPoArk.tjTOZVQyU3tLq7w_II4nG4.wJjVSnqN42MyBfDNg5LlDzqZITdQ82VwbIz0tFm
 SAggamP3aeCmrgCWbdjgSGMpd7WwgGNePAVNMDS0KnhZKyvs2Z1IxxQL3khpxvzk4SPuYqF3LjX8
 JojAasuMRHH0FtXH3NOELj7iFEu_YyVDX4ctsWBATnDsTVRkthIrewfP5tDo9zfpjVABgQI89ehy
 WTXn9c.xdF0CG1Z3_K1.v6NbAEpqZJvx77JBPTWywI6i6pEfJU792cjm2Q3qKquma1B63waJ6cVA
 fCCpz.PI629cOMhPs1hQRtiJDmeQ2KLBa3XI1zVsv0McsEOAt4CUCE.CtLIqQYWbIIk9D6WN7Hg2
 E6iKf5eQ7Gl8lXicrsh9TackYPcP1t_yg6hCGsaOxBqPUvO4mNkjFYwGCc.cIpQ--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 6016bbd7-7666-4831-aba0-0b3930b378e5
Message-ID: <f3a5754c-2aee-430e-a9f9-269baabe4d77@aol.com>
Date: Tue, 29 Dec 2026 16:43:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] x86/vvmx: offer RDRAND, RDSEED exiting to L1
To: chunjie.zhu@citrix.com
Cc: teddy.astie@vates.tech, andrew.cooper3@citrix.com, jbeulich@suse.com,
 roger@xenproject.org, xen-devel@lists.xenproject.org
References: <20261210032118.465950-1-chunjie.zhu@citrix.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261210032118.465950-1-chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d62444/1798558996-4F3425FD-A56BE166/0/0
X-purgate-type: clean
X-purgate-size: 711
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10.12.2026 04:21, chunjie.zhu@citrix.com wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> Hyper-V as an L1 guest fails to launch if CPUID reports a feature whose
> matching secondary VM-execution control is missing from
> IA32_VMX_PROCBASED_CTLS2.
> 
> Offer the RDRAND and RDSEED exiting controls (limited by host support via
> gen_vmx_msr()), and reflect the resulting exits to L1 when L1 enables them.
> 
> The controls are nested-virt capabilities, not native features, so they are
> not filtered by the guest's CPUID policy.
> 
> Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
> Reviewed-by: Teddy Astie <teddy.astie@vates.tech>
Acked-by: Jan Beulich <jan@xenproject.org>


