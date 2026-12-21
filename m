Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2768606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=Zfj1yktg
Received: from list by lists.xenproject.org with outflank-mailman.1543773.1719032 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfaO9-0002ko-6G; Mon, 21 Dec 2026 10:13:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543773.1719032; Mon, 21 Dec 2026 10:13:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfaO9-0002kh-3b; Mon, 21 Dec 2026 10:13:05 +0000
Received: by outflank-mailman (input) for mailman id 1543773;
 Mon, 21 Dec 2026 10:13:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfaO7-0002kb-JB
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 10:13:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfaO7-001BGF-02
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:13:03 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28fba1-2eae-0a2a0a5409dd-0a2a4507d06a-28
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:13:02 +0100
Received: from [74.6.129.123] (helo=sonic309-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28fbad-b4ea-0a2a45070019-4a06817bab39-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:13:02 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic309.consmr.mail.bf2.yahoo.com with HTTP; Mon, 21 Dec 2026 10:13:01 +0000
Received: by hermes--production-ir2-7c4859dc89-v5pln (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID cdb1f13dc8009ee7f6d483df9e2a589c; 
 Mon, 21 Dec 2026 10:12:56 +0000 (UTC)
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
 t=1797847981; bh=mjnvy6O/Ow8CtwbnZSG8GiCjAelF3Bqwfssfb5VjDXA=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Zfj1yktgH21yEIGpd6iN6Hl12zzg1RbK+NZd01N8WlWkdPX0h7y+ft/hClEFRsxv0mA9pEXhJzH
 m++bY8FJ5pyD+WDi7vllgUNBhRJbXQlRa8weidPBD780+ib+XmrXqxHZPUqMBDIQykxfWmBm6y3OC
 WEEhQbrakUd2xPNmSUUAfWPs+QMcRc456lTxCjeWj3yWBs91Q9Ygf9OW1hg9GuRGv3ZJhvdbFrUP4
 3KDQ4RQQPuuo/WklkNM9g83rnI1/dt6hixnBuRFQAoxHlGEMysAq06zhKaibR/WyU1DI1zKKJeCDK
 +KvljFwz6TS/4hejU5ZKxlYPIUqrRCtgROtQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797847981; bh=NZ388ZkVZ69MQAl6uz/2qUELFbZCHTG1GTkIpaUf1J2=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=l0pnbWAf9ckvPuIqyLUrl5LdCZx
 OC3Cn6CRHw09X2RM+UUcgDCHZcMDWBRZUua630Oe98V8R7bFXJzcwgoi2+IDLBsSOhI+Zh6u6sY/e
 jThXQD+2eBskG8rwu2I8xaAOr8mnsHnstp39f/9vRLdTDBNIIvXYDxuxVWrOmaEnQkoGhwp+AT0NC
 XVvx7uxmgHuDEu2LuOchcyLWue6B7vO9F3+UBdbMMPkFsbYz1wj6kPTxKbY4oS8mk2GyvnJTB6JPu
 En/i75JOh4rXnZHK2HYxb+S8Gns3HLsSqq9tnmoyB39kjHqW2VqEFdyok560ic5M4Av1yEElUoXdg
 sc8JnFw==
X-YMail-OSG: BBonNaIVM1kn2ucH.tWDfbLxxdhL3I5fQuv3k8DudTioeO9_OMpGBXO0o6Mr9Sw
 kVNML3UzoOrqBRdBCdivZib5EB_SjzYVU81DjI4A4beV3sCy_XAcaEPmRrCYx25qqbUxlYigt73G
 0c779ox8f2qEkb3ZLM8fNdkfNOV8GtUJAVo6lqhmzC7EJFljF_fmEso95izX.mYraY0dul48_vOw
 ZJg4Xigjz2mRUAXUsN13towgW0pfbSCwoO5Epl_6AT0bTtue._WuNGXa3GCKtMmzRe1F1.PkD4ed
 HbONZ3fMrT8.V85klCT7Y9xvG_zj.2DDyVts55eAMpKAa98mbvbHgZyx9gYdMb3_AGz9EyVvwLP7
 8s3guVDHT9OJilFDiSZ.nJByG5K9y2bCvFNwoz_7s5omIQUqve0aV65PqijZ6.1T18SLG_d_tVsK
 wugSBo9G02uZDhAGhFAbBLQ.es0YOlPnjhHttfBJ2_1SUDR4UhHkS7_PAmDY9mYBOihDdLioku1x
 PgeL223oZRKdzQEY_gCCfr7NpXweFcZz7zCHhv_tjRvzdBuGTkWyBI1PWIVB5117Zq8SvAgmSuZd
 WSQXIS7fHMzySI9N96SjjbRY2pYmGvyvSETsY7mI.Q.2ZR1eSekN015bZqq4rXi._nka_SKi9v18
 YrxQox3DUkAv98GoLLhJ99KexN97jrGjg2kveylszHbDE5DeF.SouBuQ6bqsOsmuyTvgPlEIBths
 brFLPdaXYJ7JMuBDe1JNym2DK.XBXlZuPRxiuI9doZNJlkYe9kop6lmwYDarzjqhuFpzS08Y6slB
 G.F5PlquvKmPHeNfCU36sqA_4t2w8g19OJMcDq7gN68HUoV_04YOvbTgBwGaBYUM0.4ExXlCyz9G
 Se3_JINxkL0Y88Zdym1w.mVov9GacMmrSoiokg4Ej2DlG1TkfB46L1KHuqcw50x7cjngGEDO3eTn
 GhilGWvpAhHsbTqou1fnRbh0oIEwlOaMoBRppcJGaGQFkA9wkm35Vh.q3NS15aD08rWYMxQTQ8cN
 eIv_L4vfrmFPub_e4olZfRAcZQXgT3.mgb1jnMG9A5q9B.EHVLLXWcY8LfLDQAas1rs0f9EhBew8
 MlGfkAqhKcQgr5vARMUzpnwrpYYrt6BrEV8Bvm6FCBBPmvrAsn5AHFto1GmlPda1idnXZinfraDV
 QTdfuj43jxB5AfTCNneOF6YfBI12Ea129enCW.M9c_O3KhNaE1cS8z5VvLucf.gH6M96xKjPiU3i
 j_jwZWbTIvCgyhlrPB7yxA5UE6ykJxIt82JkK16K40wLnlJpbnc3YXijhqspndf3UlbEqgN1Ircb
 tfPiM_kN2s8lvMwmWlxI5DYUTINSeCklHPg5NdkuUhsagYchM7BZJ15sXs1nedeSUgoSRzdSjx8Y
 m4euqU5VmqeFmtc5Fg8qCkyMUCqPnl8JsCED5rZ_2SYgrupWRA3NVrhn7CdBOS.FTfSx_DVgPG8d
 7CI5ZPoI2Oqu9wasaxuhrNgQEui2Stk6TPyrrJvSWLQUuVyz2r73shkOYAcKHHmLMSXrPOv1kGVV
 geqkLD5kDH5uX9XYBdxt4SQL4LUNKKPuUMs5o4ENp1eo9gFp5jxEp6FB9xIy5wKvloJ1sRCyUdfs
 hW3OP68sBZjlXStI7hsx7OtXO0kmS_cuHBK.AdP5ZPy3Zoy4wPovAP.kIKU8uG88V7rYDXiO8P_u
 WzqGmJoUdcoMStyVAGiK0CVXgNJehYLrfu_qfasfKhgurP8W04drCHbUp51BEWkJsS_m62D5GwxO
 rm114MhwLo7OummcNHmxdD0XyXWc0qxMzKdAPlBgKzGXn16_uq2jyImNCV_K9ZbR4WdbyBVunh0_
 Q7uGJkkv8d_ejuZ7BVrcKjj4yLr8jSxHgdawPg0swbsvuZyzQzV3db2hbl3TiuZWxggxTjTZ7V7P
 ep3YJQKoDNuxoL.XCKZwzNRCPDNCtez7_FsZ4ou_oBbrIpjFd_xw3kRaVRSM7YKEjSGGH2ajIhlv
 YVSKq.RTx0o0ho_6uvC4rKn8_zZm590xFnSNzRSgLcRM4B1k.AD1NUb65cTy_LXwVwLWBc50cqoH
 CXSeBzIrV1XxrtTQGGUhfxl3sS30pAa1mNW5rZoP86noVcvBA8aM_Fig2V10yupP4Y5QZmgzu96u
 PZwFeZquRE8zfV5WVIvCatZLGWpliu3BHS1Oo..P9XuSV6wnvHpmuSVIgAIGp4DrQqGw3fzfsQb6
 wu3xv.3qyDF4xSXIlGzuL.pv_nNJmYXdzBvckHIzo.Yrw3izYrloegRnQXHT_
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 0cad2f90-99af-4409-97cf-da6bc1c97039
Message-ID: <e261ad74-e7bd-4fe8-a065-346aef356f6a@aol.com>
Date: Mon, 21 Dec 2026 11:12:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 14/42] xen/riscv: extend exception tables with type and
 data fields
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <bd00ba03c1a8a0ba750c6e8402557c4fc5919161.1794562488.git.oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <bd00ba03c1a8a0ba750c6e8402557c4fc5919161.1794562488.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ef75cf/1797847982-A70DDAE4-92D11441/0/0
X-purgate-type: clean
X-purgate-size: 1936
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13.11.2026 16:48, Oleksii Kurochko wrote:
> @@ -478,9 +479,30 @@ void context_switch(struct vcpu *prev, struct vcpu *next)
>  
>  static void __init __maybe_unused build_assertions(void)
>  {
> +/*
> + * GPR_LIST() puts nothing between its entries, so the separator has to come
> + * from here. It is emitted ahead of each entry rather than after it, so that
> + * the expansion doesn't end with one and its use below can be terminated like
> + * an ordinary statement.
> + */
> +#define CHECK_GPR_INDEX(num, name)                          \
> +    ; BUILD_BUG_ON(offsetof(struct cpu_user_regs, name) !=  \
> +                   offsetof(struct cpu_user_regs, zero) +   \
> +                   (num) * sizeof(unsigned long))

At least for C I consider this a no-go, including GPR_LIST() not putting in
separators. If you insist on being able to use different ones, have them
passed in. For the purpose here I'm pretty sure you could arrange for commas
to be used unilaterally (in GPR_LIST()) - BUILD_BUG_ON() is an expression,
after all, not a statement.

>      /*
>       * Enforce the requirement documented in struct cpu_info that
>       * guest_cpu_user_regs must be the first field.
>       */
>      BUILD_BUG_ON(offsetof(struct cpu_info, guest_cpu_user_regs));
> +
> +    /*
> +     * Enforce the requirement documented in struct cpu_user_regs that the
> +     * x0..x31 fields are contiguous and in architectural register-number
> +     * order, which is what lets a register number be resolved to its saved
> +     * value by indexing them as an array anchored at ->zero.
> +     */
> +    GPR_LIST(CHECK_GPR_INDEX);
> +
> +#undef CHECK_GPR_INDEX
>  }

More general remark: Such build checks are imo better placed next to what
relies on the check(s), i.e. here in regs_gpr_ptr(). Then again I realize
REG_PTR() now also depends on that. Do you really need both constructs?

Jan

