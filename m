Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C11D6606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=eUXgXUD4
Received: from list by lists.xenproject.org with outflank-mailman.1546361.1721310 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgItF-0004nE-J3; Wed, 23 Dec 2026 09:44:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546361.1721310; Wed, 23 Dec 2026 09:44:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgItF-0004n7-Et; Wed, 23 Dec 2026 09:44:09 +0000
Received: by outflank-mailman (input) for mailman id 1546361;
 Wed, 23 Dec 2026 09:44:08 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgItE-0004lw-EN
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 09:44:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgItD-00FjvN-7J
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:44:07 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b97dd-2eae-0a2a0a5409dd-0a2a4508ca4a-10
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:44:06 +0100
Received: from [74.6.129.123] (helo=sonic309-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b97e5-f659-0a2a45080019-4a06817bb629-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:44:06 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic309.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 09:44:05 +0000
Received: by hermes--production-ir2-7c4859dc89-55s69 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID dd0becf29f71805d9ea80997fd4a1866; 
 Wed, 23 Dec 2026 09:44:00 +0000 (UTC)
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
 t=1798019045; bh=8G1KcPwY9nEhwHSPM0T3RsQcsgwsiLiBeEshlPsPzMc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=eUXgXUD4kTqX3nqULUUaQ6jdbNAzf34daDBSUK4FsQ/cKghLRqiONTkH1fGIt8tg9IMOCcAbZOp
 YbahnUL7trX5MW9zwnduGAzcREivLNpWBwdAJydEO0TIXeaaSpNBfycFMLT511jGr7tbvCfNdV/ts
 cNFz+ynk18O45qj2e7dedISBLkoqvS/DXyeJEyyhn8WzYFdPQLS8Qbj4a1zKjOHi8F5cAQoOmBAaY
 MUusPNAK4RtuJVysG8h2jE08pX9QwQSX+6aRaBX8TXg56H+k6++i74LoJioUK+jooelpU55PV36UR
 WM7/AVsFr0HSz4LupN9+y3q5G7V8/1mhlSzA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798019045; bh=dtNHE+QKHoJXCPEUNtiEtLe1yJHXNyVhysFckXjpcSg=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=phs7exc44ZT7h9+PcZzxKOQJIXd
 PvmUM72Ps0mjyZhgKVDjQ6WeRePrqmkhlRWdS8nj2vuQbTrpvquILWP5w0rVWYSwhyP7/R6ch84v5
 AsqKRQZH8ypfngCxnRR9mXEnV8/zbM+w0VlFHeP3nFouVBfUQlkPJDvLXHyqeiYtKqAj4M4mmfEI/
 o9v5c9Oxcjz5gnGZKfX312DYQVI41GXAP0wxvGSThN2ij8G85GxTDtzLbNkA3tVkdg1UeJktMB1NN
 JsGrRGGF66S1uBU1B2EhN4S+oBIhh90Avsa2pLmd4c0FMb98C/0WHUUxxRRnzJ5/XExRe0eB4RvMh
 Slwnj/Q==
X-YMail-OSG: oEUuhbUVM1l4.gP_qzxBSn3uDwI1OnDf9ofszgoHOf8RFhNYsHVIOfz..fpg4dn
 270hA8pi6M_vEQ0TPgUJXXNjYiO_7dYk6chr_PAPaZ2rdgFxVlM_w8ukwZ0_RPB4bxTmavJyx0xA
 NqEiFylcEb7p1N7ABR0bGjOhYHjna3cy32FDNXT6kOao54v6iYnUC3UdACqwvpKS3DAlyAWv4C0t
 DFtlTsEOU61k8u8VoKXxmwc7Rxwj6mgWCGeI1OJW32Ef6VtbJpY7y9LL9ALkVnA5LXSOAFKkvC0.
 hm3JWjnOe16a3xybVXNLTg0SBEDCbujmMXhwDanBs7rdQnj_eBqEek2YcM8ixAJ1wNztJBlsRTCI
 usJ9MRsKFI6uOe8KYyCd49Xg6k.5PzSZG3sMJirBwcd2p4SZjYfIA4i5RWtfb6oXfBckhdPw1jXm
 A.tZPVVgUdZ0LLW69depR5FsaHJTZEGjFC91qY2Ikk4Md2nCQMYY.9IyORMxwGOBmPS8SEn598FA
 QeXfISsnD8mRxjl3.YRBKlxPp5kvvkOylucAWSt7EkSfJmV1llZtVn40S3p8Zz1_d8p4MMRSchac
 12Y7qbYagXqawE6wF8clhfmkYY7q0cyRrmjaz00uQc.e9nrcNW3NWe9vIXRC85kL58Irg9cF0SK7
 i6juAxre6lk3QbBDXlYZWQBqzHxIn_DTTF.11dqCXHPec6uevTGGaEqjhIcTsA4OqmDzl7uWb1wS
 TftuuZ60ErfUS3nln.vH3Cm9EtgxvgS0Y5p0CmQW3XNa9jk91WkLovS54NaGkgItGd2HC.vk..o.
 Hh0kHkBpIh9BrgiHTjbe5IfuWtae5PMitRlb6OzAQki8FVJ6uv4WfpNL0hDnuVTC6DWIeJ.f7CTp
 U1aaXRLsCHThhDYPl.xziwAd17PQGHV9y5cL7mXozE9bPxdxlmZ0_9iA.pf1K6kZP1OKtR4faB1o
 uStk3Inu7dGaEQitL.jlWLBFZrClCOZuL0N0qCPTFbgUdTIIp.lEGpFOSjBrBtEWhrr0VWFoetLg
 88YA1kdstFsBpIUxbp7TqzRTqf4IeIgW.G_zq41ByJsMvfQiMCtjubIZ0mH_Hg_VNdCv_4LREDIv
 rM2i9.8WM7TMW2mnQQJvA03OQNwSVkDeJd0IkA3fehqDo0kFK46Iw1GN.9tuX1dIkY_YCstASqS1
 BK.WUGIsiK6jUse1Ceulb.x05jYlhzeGGBbQbxwTpAinJwVzVsqDjPmZH6x8vG03mOpZlegQmVqc
 J8hP3c5hNFCiNVGHX2G6Zx6wtD0bspVVAkoufzd0a5wvPSy2aZr2BxWP1_eL9.x.xEjvzpNruLC1
 9nUFPxzkl._YKB0kcmn6SCLKng70mUZz5FCQDr21pHlxjbKFw_K7czXhbd964.nx6__lhwOYH3Wi
 HYd87Qpgq0HmNHoFbwSNtdhmmKtT.h0nhnE6is7eZoZnKs.DjsuebTC2But6r15zJCcMrpIYO7a5
 mVO4rvl0rfbYQO.QAzCU6C6TmxXC16AR9YHKLvkNw68YS7.C5qx4kDZQXVoogxhU5JMdM1jkSuQF
 YmXDyrTj732JNunB60PguIY4eaYxJ3VouySWrDoVaey0rcTJea5VrOw8uCy2fWBNditOViOpHmyT
 TMBSTPjRR.k41mXfhjNEfxCcn6MORl.NJC7iGFJsnZ5gbtvpNG9APCcJi6yLT22LOBkIqGsiRYmS
 TVGpfqQAnrXLUnt6BRkSUTT2YSmV2Jo6UbdsmFOLGh_nxtC.T3tHDVtnTfgHXbjxx1vt_QzfbRxt
 AFLQq5gN8JaDqHq492h_KmuvHG.ghAMGVaVzvqMLPaRfyMMPTt9JatEhbdmRG2RiKp5BVZ8seUSb
 azkrMclYGiJRn1iN683kwLtW3ZtoLLZfmb5fpg78Vgerh52ZkZpo31UW7CEjCr6uMTcqcFxFcKkN
 V7TakW3oRqig0DO3fOg38YGeTMWC0tbcbu61yvCf2B3VRr1q4B1EtIigL4YEVuRBInoF_7.h1UHK
 9X0lTcjX.DfJVv8un9H8JxVGlOXhGhkvxf2rQ68x6Mgvd7wjbtkqSrZp1OLbylovvzEMkR3frmge
 VJOTkv0V_Bv6ddkDHufyPFdUVsP8MwmUpeBBocRrmsAraGS5hc4V1ncN2.fmouTuOpC7U3RsS6y2
 U8RcxooP0QMc70Dl1yBMaql4pL9mDdLuDwslt3Ajf4Se2zcdY.1gEJyROEJBQ7xcNinQAVAHykuY
 bTwuup4XYT9g2EDCwZoPCTQYtB31XctfPua0asn0Qv4vCaKiBVP9gUhk-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 2cd7d0c1-c601-4ff8-89b5-d675e6b6495d
Message-ID: <69ab1e39-87bd-4d06-9cad-db050051904f@aol.com>
Date: Wed, 23 Dec 2026 10:43:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] x86/xstate: Rework XSAVE/XRSTOR given a newer
 toolchain baseline
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <20261222222913.99730-1-andrew.cooper3@citrix.com>
 <20261222222913.99730-3-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261222222913.99730-3-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c1860d/1798019046-CF75B87B-4FDB635F/0/0
X-purgate-type: clean
X-purgate-size: 2875
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22.12.2026 23:29, Andrew Cooper wrote:
> The new toolchain baseline knows all the mnemonics, so a plain memory operand
> can be used, rather than needing to hard-code the ModRM byte as (%rdi).
> 
> The existing "0x48" cannot be swapped for "rex64", as Clang-IAS/LLVM produces
> a corrupt instruction stream if any part of the memory operand is encoded
> using %r8-15.  Swap to using a suffix instead, which does get assembled
> correctly.
> 
> For xrstor(), use asm goto rather than hiding the increment of the faults
> variable inside the .fixup section.  Remove the loop and replace it with a
> goto retry pattern.

And why exactly is a pseudo-loop (using goto) better here? I can understand
that there are cases where goto may help overall. I'm not sure though that
here we're dealing with such a case. And more "normal" language constructs
are generally easier to follow. With the "return" that you add, can't the
original loop simply be changed to "for ( unsigned int faults = 0; ; )"
(dropping patch 1)?

>  Put the domain_crash() into the default case for fault
> handling, and provide a concrete error message rather than leaving it as an
> exercise for extra code diving.

As indicated before, a crucial part missing is why you change from crashing
the domain providing the bad data to crashing the (innocent) target. A
possible reason may be that its state may have been partially modified
(depending on how well XRSTOR* do wrt all faults being checked ahead of any
state being updated).

With this ...

> No functional change.

... I also don't think this is true.

> --- a/xen/arch/x86/xstate.c
> +++ b/xen/arch/x86/xstate.c
> @@ -310,21 +310,21 @@ void xsave(struct vcpu *v, uint64_t mask)
>      uint32_t hmask = mask >> 32;
>      uint32_t lmask = mask;
>      unsigned int fip_width = v->domain->arch.x87_fip_width;
> -#define XSAVE(pfx) \
> -        if ( v->arch.xcr0_accum & XSTATE_XSAVES_ONLY ) \
> -            asm volatile ( ".byte " pfx "0x0f,0xc7,0x2f\n" /* xsaves */ \
> -                           : "=m" (*ptr) \
> -                           : "a" (lmask), "d" (hmask), "D" (ptr) ); \
> -        else \
> -            alternative_io(".byte " pfx "0x0f,0xae,0x27\n", /* xsave */ \
> -                           ".byte " pfx "0x0f,0xae,0x37\n", /* xsaveopt */ \
> -                           X86_FEATURE_XSAVEOPT, \
> -                           "=m" (*ptr), \
> -                           "a" (lmask), "d" (hmask), "D" (ptr))
> +
> +#define XSAVE(suf)                                                      \

I'm not going to insist, but much like it was "pfx" before, I think "sfx"
would be the better name, as it's less ambiguous as to what it stands for
(when looking at just this line; the body of the macro of course clarifies
what it is). Same in xrstor() then, of course.

Jan

