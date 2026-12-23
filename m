Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0973B606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=fATDMqFo
Received: from list by lists.xenproject.org with outflank-mailman.1546396.1721371 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJWq-0005EJ-TW; Wed, 23 Dec 2026 10:25:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546396.1721371; Wed, 23 Dec 2026 10:25:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJWq-0005EC-Qp; Wed, 23 Dec 2026 10:25:04 +0000
Received: by outflank-mailman (input) for mailman id 1546396;
 Wed, 23 Dec 2026 10:25:03 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgJWo-0005E6-V1
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:25:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgJWn-00C5dc-Q1
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 11:25:01 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2ba16c-bab6-0a2a0a5309dd-0a2a450acadc-22
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:25:01 +0100
Received: from [74.6.132.40] (helo=sonic306-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2ba17c-f2d2-0a2a450a0019-4a068428970f-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:25:01 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic306.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 10:25:00 +0000
Received: by hermes--production-ir2-7c4859dc89-jbbfn (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID bc3d4fb58ae5d03b07299a8b64d58d92; 
 Wed, 23 Dec 2026 10:24:56 +0000 (UTC)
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
 t=1798021500; bh=78Aga3uAEEw+dFXd4sY99NxmbAFjV3Z7wFoYvdAk+0Q=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=fATDMqFobFKpOMKkvNKQK0YC+O1IJi8Rh+ZIxj145RyCuuKzLadenFb0AY8h7hFjyfEUpiOkPNh
 JNUjg4POgxOkoOMXDYWvodrTEncwqK0LEt7CkVmKMTcadeU5Rc5ItF87rsDN+zkjXqW8brdq7e/gB
 mTTnTqEiqCMNEAfpfaqzwtPoudlUxLp2s1YBQxTKb2uxSl5t24SdyHLAGOQtc5gqjB9hwq72VbTtL
 1bPH78HVvDILoO0zT09Lc8BP+cBZQhUruVYBJDAGIDZfLfNKwKnn53HwbSfH39/kgGUdWf7PLuqRs
 yiAk+hwyUwD0OS9gkHBW+Gy82zpHnQovPa1A==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798021500; bh=0XOjzdr40652J41bwa/Z6mfmzCIlZbJZpp+MGhqt/Rp=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=bRwW38942xo/4pgC9/fM/45bLvI
 aB7QLtE6D4uq5Ul+PFv0aWGgTG87zwZvLDpFAtw/lYXjULN3tTAnlGCNJI4bQ8y8VDnzpJl7jdt1U
 aQB1/Fd8W3lTOXLu72xNteSlQbj/lGNuiuAwk5jgQkrw4OZH+1JICxOj+khJa10g9tlDZ0DyMAQDx
 eS6O4y7+sOqHltDxO+H7IeRnYyXBajbm/qi00zPqQaHI4WCqeiUltVhjTFblsBIDKKvTf351eDZ9f
 PKlT9DdMwIXi6QaS8GeFS+S6UJ3SHjWrR6jE2AYxrAzN4Ez05fXbzE8eYIeGR/6S4VogsHa2jw7Ef
 dNSc7Tg==
X-YMail-OSG: 9ejzUg0VM1ns22LHfdtyOjmh4UfYujl1CdL_gmGtdbDBMD0i2SoIXP02A5tK0cE
 iFeyuKlNbFV4VVAL7vjkO7MLT2sZ.nXWhiucBPFz5EI_O21VuND_r4nbTZhabndkwzX2382F53Lx
 BuBc2qx.haxOEQdOdI5CgPhLJJ2fAHCGdEqlEyxk63PyEU9bs_xcllxK1eu0n.8z8If0T5gEhJFE
 Wato4UBNpwiZZdsMzL7ebcFETPFPD1IjZEiDVl_arAMt2sGct1WlNIxO_iTEB07_wtA4JgMp8YD8
 XC8oH95lIVHWws_vC0Qx1QfH2stDGG8Ft1sLjxSw.ZdmL6X4XpnxB06aQw6WqArXr360jrBLVVcN
 ij7DbJa2PTR6Nh.Uq_uLvzki7Q1xa6y5PgKJmULXJ.f9b3Os6HPTe4AKjMNVBXcVOJ4jNytlg2Uf
 nbrM6lyl1f06r2rV8nfninhD8HbzUeQZeP66ifKcCPgAncXI4OUxXtyhXbFuqVjCQbBF99whIWvF
 Cc.bNLibVaXiMnDHAO3MINRYsClkYZ5E22Gpdu8lGaPQ6fHVVxAtmIQJbQcOD9PBuu5V.tTJR0lV
 YsHQZnAxjt6L65q85.zTD4cK8lMzJ7XF0_LqnVYfEkJSytGYBqxKQhNEXbN8.71FF0W9MpoKNRQq
 cvirIZlibjc819eCTO6OgW6PYQPe8Ml2Vi9PqCUUGgFYMUcHMzlbe248gr1hZxPkEbaP9DE4SdQu
 PutMqI3lQAdkjdx5csjdptDbQ6mXZ8tAfLT_Hzlb16ayLNnf8bJs9IBySJ3xJUQite5YkamllTwy
 SU2A_Jfw.bN56qkj537JQ3Ve3CZ1YCN_1AN1SNh9UjP1ItaQmHBEiiQ15oG7VQ2TrSd_rPdTCGz1
 CDXrbYV.ItrVZ6nK8tOgoOSYBN16GJ_X0neJ3fQK.aH2ndIImxsrdaziW8RaGK1jVVuathPWAI5s
 altBkVN5j34YYgAaK6zHxpMYXP_f.oimpyV5cCyrL9IuSS.HTMOp9j.Oj6xMmwtjMv03dk4IwHWp
 vaSC4MlHRw8wTFTovIuTRWvBKCXLxkJCzpYTBmGOZUmYkCFBKAcsCC1vPFWfQ6ayKXJnVRyeRM_P
 AvCsZbSxwebiIHNrQ5oZvkj0.z5aV2YCGO87s1E1BWREhbiW2C9pBvSsz91Y_1PJfAALQ0vG3chF
 cGVVryIappJ2RteBpHDtlJfTHQJ28AiHAN.MbkuQlZ5m732MIAA.GyrhIEQo3zAp8emskoNncEGu
 O0ZRQA9363exHCZtit3yqu3hWRrs7np2kUF8ECZOliU1GDrTHRQzOMj8ldKTEvnBq4Tjec6HzSRH
 3uuN66k8REoW.DQVDOmU5k96zRHPN67MMJx92o3.DalmbR8Z5ublNBXZn6q2umRTzT3vXtipXxNj
 gy.8pesfX.0azpsbZrxEMGBCG9J0D1QKw6dTKn3BRC2r1IOveLoYNdcH9xWLGND4a0A_8WjkXEoF
 HxzbMacqYiIPENvatMzmJ_zKvxz9znsTmjeOyPoFuTJohb_leUnhroTnrWCj2RyWb5rAnt_5uI8_
 9d8iw7lRO0jZndDyuDSSeh0E90Ms8S0gHdsYn1pmxi17EUNznjsVfG_.tNzrAz1qbZ6Tkq2TN1oX
 HwOjhf1XLq6xPpoJKA3MwCsPdjJKFled3oLYvNdc6QsMD_ZCTqGtYQXb6b0Dpfkj0cPAuTWdJ6je
 H0AEXFaz8FTrZGlR1un9zmfvY9hWx0vQxsktuyjEJW3etvYcnT5n.1yaTi7nklM3kPbstB6DK8b9
 _Ia5ttG.DO4Pstqn8HLuyEtyiSb.cC2M9q4VphoSS8o7TSlW2E5aVVQ2YjRzPlXOlPfZxep5KWvS
 xnWzmModo4MISrTLTil1htXeB.uu8_SH6suWpHS_nLCOEs_MUGk_ip0I_3t6SN9RlPhSoHoquLcV
 sYsQSoxYlbnp5pnMI9DTuv6cJ.mXgPY596FuLMjks8OVNAoWBDMmvRnklziFfwYV6mprNWPhQS21
 RAR5pJjIcoqc4ft6YB9JLq4_k0a0_NW9iiMOfv8gth2XaoM7IUekMlCFyaQWYBH1qOtWM4cYa_kj
 MsJKUAixDGhCANQaVse4ouCrTXqpbrcfnNzDzypzlXvK7bKe3mRj1xrnRJN9MC5iFwX7asF7du3.
 zyMJv8HkfqZu6_ZtjXHWkVS5lendklKeRqTjoG4O78FsZVqEOYQzXY4EVHSDBg22zxIEwJuYGuNH
 QGq_S07vl95UNbrAID2m8fBQkUPSqhwDdBYH8dzamg09skCWelbCkqRwi4fqPzg--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 03c54c42-0ac0-49a1-b2c2-bf78838b9a96
Message-ID: <b281e603-700f-48ec-927c-2bbb693cf94b@aol.com>
Date: Wed, 23 Dec 2026 11:24:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 04/30] xen/xvmalloc: Extend xvmalloc_array() to support
 3D arrays
To: Hirokazu Takahashi <taka@valinux.co.jp>
Cc: michal.orzel@amd.com, Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-5-taka@valinux.co.jp>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261221112107.338468-5-taka@valinux.co.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-4011c0/1798021501-504CFCFC-744BFC3D/0/0
X-purgate-type: clean
X-purgate-size: 1487
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21.12.2026 12:20, Hirokazu Takahashi wrote:
> Extend xvmalloc_array() and xvzalloc_array() to allow memory allocation
> for 3-dimensional arrays.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v4:
> - Extend `xvmalloc_array()` to allocate 3D arrays, and use it to
>   allocate 8-bit-per-element memory for the NUMA distance-map table.

You don't use the new construct here; part of this looks to apply to a
subsequent patch.

> --- a/xen/include/xen/xvmalloc.h
> +++ b/xen/include/xen/xvmalloc.h
> @@ -27,6 +27,11 @@
>      unsigned long res_;                                         \
>      __builtin_umull_overflow(n1, n2, &res_) ? ULONG_MAX : res_; \
>  })
> +#define DIM_MUL3(n1, n2, n3) ({                                         \
> +    unsigned long res1_, res2_;                                         \
> +    (__builtin_umull_overflow(n1, n2, &res1_) ||                        \
> +     __builtin_umull_overflow(res1_, n3, &res2_)) ? ULONG_MAX : res2_;  \
> +})
>  #define DIM_MUL_(n, nums...) DIM_MUL##n(nums)
>  #define DIM_MUL(n, nums...) DIM_MUL_(n, ## nums)
Better (less open-coding and more compact)

#define DIM_MUL3(n1, n2, n3) ({             \
     unsigned long res_ = DIM_MUL2(n1, n2); \
     DIM_MUL2(res_, n3);                    \
})

? The || you use avoids the 2nd multiplication in case the first one
overflowed, yes, but I don't think we need to optimize for the overflow
case.

Jan

