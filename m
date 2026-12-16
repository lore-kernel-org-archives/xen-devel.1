Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D69606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=KzPnGItH
Received: from list by lists.xenproject.org with outflank-mailman.1533937.1715543 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdkTe-0002Jv-Fw; Wed, 16 Dec 2026 08:35:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533937.1715543; Wed, 16 Dec 2026 08:35:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdkTe-0002Jo-DD; Wed, 16 Dec 2026 08:35:10 +0000
Received: by outflank-mailman (input) for mailman id 1533937;
 Wed, 16 Dec 2026 08:35:08 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xdkTc-0002Jh-RM
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 08:35:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdkTc-003Vlx-7P
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 09:35:08 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b224d2f-8faa-0a2a0a5109dd-0a2a4506aed8-46
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 09:35:07 +0100
Received: from [74.6.134.40] (helo=sonic307-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b224d3a-195a-0a2a45060019-4a0686289c53-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 09:35:07 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic307.consmr.mail.bf2.yahoo.com with HTTP; Wed, 16 Dec 2026 08:35:06 +0000
Received: by hermes--production-ir2-7c4859dc89-nqpvs (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 9c3dd5dbd5a8e192689705cb3bba36c1; 
 Wed, 16 Dec 2026 08:35:01 +0000 (UTC)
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
 t=1797410106; bh=2CiJfkdZHCqryxzL2w+emEL+XMCsZEE7vcntzl/m5Is=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=KzPnGItHlQrHaSf2ru6AyMh6mWn/SD8Y+PqcswlvkrLRaL5iBFugjXA/UiazTwyQe6nIskb8zXr
 uXXI0NyMZj7K7biGXK7D5dTq4tvbAUxB9uuPxE01Fz5x24AbsYgK64lk8VKyBEH9LEn8hvDwMmwGG
 rMUP8eCsEJSYSiA61DI5zu1fwOkQlRSE3K2YYiSUQvVDY3fdCWS5CGWdXCsVL0pP07IfenbfXzMLZ
 HoIRRNBCOd5lwjLmfr543x60S2Jn/YzpJY0QKkCbZOYvUgsAU/Co+p2pTHRiCiesQb+XUcyxQ5XU5
 xxzgZ+CQCLKfmoaixpeu78Sx+WXLABnu90hw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797410106; bh=KyAHJ3jaroTyZsr8Pzgf9TesJdHixEw3Tt3G/YZJjaE=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=lc8C9wpjSTqYZTY1wTrxejVnfNo
 ZRBZs1kAw4Sf/e1dNLUqc1oHKrCtwxgGttBGSzFLfJlG4BkyF9rtVLbNizYZQC/DUvtL3G7gx2iry
 U0a7pj/2hLNHZLDwGHCUlOqQetcXA5fkkiEnMdKEqzk90JWZSPhjHJAzbSdx82+XNA4Oe6DGfdDgq
 inijk0Uowtj7XdUSmdMGXf7XCA6li+0gjn37Lv7Awef0L8Tbk+gnXdPG1lOdq9k2ebXfGijMM9G7E
 WDiCP6OCTXW3EvGkTCeLuUT0LuJeNWEefY8a/9K5NPkO+KPhosnsPnoJbQQ3Q0ms54X89CyRH5YCF
 gtHmIpw==
X-YMail-OSG: EIzCi5oVM1mLukfkD2H60O0SyeYuMDyPNLhTz8bn4Y7MgT9PYow_IkhyZi.r1Zz
 8GVbjbURIeJWAPus7mCwdS2kiLh8Xjc6HBM.UlIirso5ENu8pzEd17By3VUSLDAbbzeFznVh6xm5
 SR5JzZ4_EUR75BEwJX8inKJhpHKEEz..iU9duzP06qvvkt33IoGToOUgqiTaN9yHIt5PtxN3ehi5
 lII1Iyc1eB3YxULemfuhDeSy7gJcQnlqbgttgQR8wV7POjZnKIU6BwY2VzuzzLU5pXbeZqnjg6nh
 AWDTy5ONenmWpbGNQ4GnfTO88ZGzm6FIxvQQSFDP7RMnWLs_kEjX_KQDn6d9wNsJKbyyrnzrP4sR
 C1e6C0E1n3T9z_JqkU.M3NkTEWfHfp.w64VHq5xS8gSV4lj_6JHMqMSfK6BqUZrFB4Sw0eELQl_x
 3_HDzDZlGKGnj7GdM6lo6RGatGMbczdAPjOViuAqLUOr8DDnGBaFYRQ8GmVeQLf9WGKVbkfcDJTG
 j5GNEA2nmbeDrPR_433dssNitm3Dnsbvb7UqdXXyOb_.1lEVAl6hNpd9HvFzGzqF.mR2sR9usYuB
 BWPx9IXolAzRTaG64oLftVsltZvehuAMj6KQGC18ixbCoQwNVNoZpq5qwU8f4b7g9r2fQ7pUMjGv
 u5kXEcDObnWkd3LUjFuXW.e5KTMWgLlkbLYMWhbaV35fJ5ORljsulfYFw3TYAT_JXOgeqeI3R6Iu
 nIXFsjdeOaLUPm7_rxOhvPMdTJOiSXFIHDy5nkH2jQ51KYbZR5qGQU4f5XFvbNbiDdHyzxoPzwgi
 rlGLNw2DYoTVZOiK2lBNGgM3hSAfjb.9Ix0RVQ0ps28IRgYlmjj8o5BNiieRmz42DogBUB4dZbHl
 78ANA3nj2qtowmBItkathj1p0NwLNWtsF41aVEcGMuk3NkwldEHhDAMeTYvEkr.JAfnWPRh4cNAf
 NAcZr03EHFUojnnaH.kcbm9.QqL3aK5hZAFCpon7deVLLu7SlCQZHC1sZSWoRU9WJvE.S2lfM2l5
 cQk6LBicvA08mnz7M81kkjBLBFwC..8CmKiRQmeGhM7C6cGyBxL4Lxwpw8UuSyus_D4YptKuF0hz
 a_5VnhfhGOls_VgeQmhTMBFgJ_M0d0.pTqkLchTuQu1efrLHgFOI4xk.hCqew3_4MXkSVApZffTG
 nqchSHcbvvJne4gpPwsF9U6GkSzh21CLFHVoFjuF6pHcbMBlQUipDRQdezEOI3ZBIUD1bdIIFjI7
 IqIzeu21h0h_zWKAQ5iri_P6yL.aE_Cm4Pls9gSR5sQQPMjrK3bqfBesejbdnSbWVSle5bnOnZSJ
 aQpfDFq9gE31.2yRyrV08EVjB6Mf4utg9GuUF.oidI4LSVPkGQ7YcYl.6cpXd1uaIsgUeCKsheds
 sB_P9TTo6fv.Du0kPQuDEeJMs7.DZUXQy4GPRHZkctUkAX1FzmrhXfB_AHWF6Z4nVk.6ibcb5cxC
 UPoQlzgD4AMJryoNT5sVxU97vv17Y.LQM3xVdMREIqWaax11tYAw4PsTWxXqTmQNUQr2z1XPOrrR
 sInv._XgeLLj4jorarQo_EqczA.hWAssmX_bEJUvhu1RC3bC9n8rLRywQDTEFSGNU.qOs6CO0HtH
 GZnhmqjMc7yeT5Qvfc5UAyIswvdvL52xzbm5v7jkCVsDQJBatzMvSkVTLzAPqjobl8D1_fN8nubm
 xGp2.b566B3it56gBeQ87tE8L7f.v9WGtCFpP24B3PMaBJfpald_ssNTL7N_RyDXErlFD1w9rk_m
 sc9.hH8BMIgvZVJ2tQJF2ZH040mX.RQvyVvNaVKjfUuzp3JaAF5u3Y0QfV760n0v_7scyklqtwHe
 9W66Hx8t5YPcEGYlVpSjJzcRN3DbCh6XtmD8suAzJJFkEpEcCCJ9vzAusZw42gRUgJAG0BAXuyvV
 .gs7cLvzeU2QVS1c_Y3LjuisMO5.l3VQ5W5cr9544WNAL3qJI6vPd9zVlMCrK31V0T_g6_7aYsLw
 u0uqcW6ncB7xkOElPInIl2xXsfQdwA8c9G_sqHU1PdaYKwhNjXEHNl54_p7CmqkhIHa9nCVv5sfT
 n4uGX.DBhpgc3YGll0ex2hhPssaz33_F33B1FgfzC3upAqatbVSeCfwfOovS2ecjtebFqQnXglLZ
 o9kEveKw6RemguV8akj6_4_8BCbXlcuCl94F9zFCRg0qOUAin2O8Mdh1T4B47Zf.NJu9D4cuI.LB
 VDLvSAs7.sSd4djPMxj_a6uq78QvevjAGEN1E03rXshJLouukr1YfPjE2k6I-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 9c52e9c6-4e1a-4432-828b-b87a56b85348
Message-ID: <931b1ecc-86cb-4e03-96b7-424144cd036e@aol.com>
Date: Wed, 16 Dec 2026 09:34:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XEN][PATCH v7 0/2] xen/arm: batch physmap updates
To: Haseeb Ashraf <haseebashraf091@gmail.com>
Cc: haseeb.ashraf@siemens.com, sstabellini@kernel.org, julien@xen.org,
 bertrand.marquis@arm.com, michal.orzel@amd.com, Volodymyr_Babchuk@epam.com,
 andrew.cooper3@citrix.com, anthony.perard@vates.tech, jbeulich@suse.com,
 roger@xenproject.org, oleksii.kurochko@gmail.com,
 community.manager@xenproject.org, dpsmith@apertussolutions.com,
 xen-devel@lists.xenproject.org
References: <20261213141537.510757-1-haseebashraf091@gmail.com>
 <cover.1797310505.git.haseeb.ashraf@siemens.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <cover.1797310505.git.haseeb.ashraf@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-16d1c6/1797410107-F420077B-366D0917/0/0
X-purgate-type: clean
X-purgate-size: 2272
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15.12.2026 13:11, Haseeb Ashraf wrote:
> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> 
> This series adds a batched removal of guest pages for Arm, with the
> XENMEM_remove_from_physmap_batch hypercall that uses it, and a reduction
> of the guest-copy overhead of XENMEM_add_to_physmap_batch.
> 
> It is what remains of v5. Three of the v5 patches are merged:
> IPA-based invalidation (f90d1d932afb), Arm64 range TLBI (f7ae86262ea2)
> and removal of the translation-fault flush (63bf1201ae8d). The two
> FEAT_nTLBPA patches (v5 patches 2 and 3) are dropped, as FEAT_nTLBPA does
> not establish that an IPA invalidation covers combined stage-1 and stage-2
> translations (Stefano Stabellini).
> 
> Patches:
> 
>   #  Change                            Condition and bound
>   -- --------------------------------- --------------------------------
>   1  XENMEM_remove_from_physmap_batch  Opt-in for callers, Arm with an
>      hypercall and its Arm helper      MMU (HAS_PHYSMAP_REMOVE_BATCH),
>      (one p2m lock and one range      -EOPNOTSUPP elsewhere
>      flush per chunk)
>   2  Copy add_to_physmap_batch         EXPERT choice: 1-128 entries;
>      entries in chunks                 default 128 on Arm, one elsewhere
> 
> Patch 1: results, Xen as L1, creation and destruction of an L2 guest
> 
> Patch 1 continues the merged range TLBI work. A range invalidation covers
> many pages with a few instructions, but removing one page per hypercall
> hands it a one-page range each time. Batching the removals lets Xen
> invalidate the range spanned by a chunk with one call of the range helper:
> with FEAT_TLBIRANGE that is at most four range operations and one stage-1
> invalidation, whatever the chunk looks like. Without the feature the helper
> uses one IPA TLBI per page below 512 pages and a full-VMID flush beyond,
> and Arm32 always uses a full-VMID flush.
> 
> Setup: an AmpereOne host runs Linux 6.18.29-arm64 with KVM as L0. Xen
> 4.23-unstable and its Dom0 run as an L1 guest, and a DomU is the L2 guest
> (8 GiB of RAM).
Question is whether optimizing for cases like this one really warrants
(common) hypercall additions in the first place: Is this an environment
expected to be used in production?

Jan

