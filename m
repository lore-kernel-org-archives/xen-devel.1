Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E92606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=A8I8MhR/
Received: from list by lists.xenproject.org with outflank-mailman.1544022.1719409 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbUC-00050s-Ei; Mon, 21 Dec 2026 11:23:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544022.1719409; Mon, 21 Dec 2026 11:23:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbUC-00050h-9g; Mon, 21 Dec 2026 11:23:24 +0000
Received: by outflank-mailman (input) for mailman id 1544022;
 Mon, 21 Dec 2026 11:23:23 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfbUA-0004zX-UQ
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:23:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbUA-002hgz-B4
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:23:22 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b290c21-2eae-0a2a0a5409dd-0a2a4502cec8-16
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:23:21 +0100
Received: from [74.6.130.40] (helo=sonic308-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b290c29-4900-0a2a45020019-4a06822885b1-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:23:21 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic308.consmr.mail.bf2.yahoo.com with HTTP; Mon, 21 Dec 2026 11:23:20 +0000
Received: by hermes--production-ir2-7c4859dc89-fxzr8 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 85afd56079e5278746002d99e349627b; 
 Mon, 21 Dec 2026 11:23:19 +0000 (UTC)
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
 t=1797852200; bh=okxvUm3IxbDzTjoZT9h+L0OKiC6Z3+Q+r8v4H1Jb8po=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=A8I8MhR/dIV1NzYN7nLgGK0+BvRPxPtJa87gAzMugsebWv+zS1CrI4T3pcCkLlQKbKBnYL+T5FE
 K/W/p951ovjHSiiPQNiL5sowtL4fblG3vh+EqBJKMaKNwdPE5bOXkoWt5juYX0KMfg9sCK7rCFxZ1
 ThH+zIJv7sPtGaCn9x97a6tF7BuoJWZVousd3vwwn+vwwanEZ61HZY4+dChAnCKgbvVTVff3zI/Xb
 5uVUQw/CyJ2ruQkS8kdi1J+ijHgUSVCWDAQZBmfChZFf4oY/367qqYUa9/c1VxiTpSRAu/r4w1hLf
 kaYcCpPu2xP80lQo8sPSZtSZCSQsEtgRsMNw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797852200; bh=HSFAv1cuk6rm8nObKjhIl4Yqs+m+RQ/cz96YMcFsaha=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=n+i3US5EX0qzw7J+1fxS5AogKHI
 4XKljvOV7U89HqKqNDG9VUV/h1sC38tZnNyGxC6ERpCr8XD/bnLEOQvEaf7o4dcZCK3XqZTgXwD/n
 iSdRnWRX39kUfOJrvEgatMLBCQu6CnOdOR8kXKqgRw4h/EWAhbE33OL6QHZ3I7bhRC31MbU1glA76
 FMsrLuWqDA5iYhWU3B8LS/GZXOLgMA1rclNdOc7CEha+XX3rM/rkIWD55EI5lZS2McEnB+KLMpNCd
 4H4rzmfvFDtV3PGbDmdGGSUr6Mj90ujNodTrsVRp9Qm9HXD9tnIuVdUFaIWrS6AylyW0EDMxsrf70
 zEcVqHQ==
X-YMail-OSG: VcWwLXIVM1mjiJCMrP_bykhBuvLTAiMGuLTm.FH4bE_iisPQaVRiRj.hLhvJbIl
 PvOsVWIxl_RZTHkKT9UnxFxMhO5C8N.h9Snz6cEpCyBiTzth9wedVo0f.8VSpM0mqmRM17ex1ryI
 JeYLAC2w9h2qKXsdjamHM5GQXTeYC5efhbGbs6Nuv2I2faFWcjN2S_GRciXarDJHYJ03o0PjWDwx
 LOlDhqeaoLt6qguaSt2OxOjf0FOBbuCvo5RG.Cd8JDL87c4AkIisV2X5lAvoNHkYdhMSKhddLGoH
 H2Vw2RqTSBXfJvw5pwhqCnu3FXUOBvQCmqlxVOv87uyL6vwIlmiVM4zGXk9UQxo6CYF6v8V_pLu8
 v7PvzzSstjsAPEboUkjy1EJ_W3qM5kJAvlwMuoK3IhSMHssmf6P4ONHKYGuRmOn9dF.GYH82Pwt.
 VnYqS8ODHKPLHT2Nu3C.tpO6rXuNUTzG53r1H95AeZCuobsguJSceaFpXObTOj7tX7uZ57EiwTSZ
 wzM.aHAKDubM.i96KRwKTru.XXKEmi1uK6Bma2Djkh7Z3YjxPT09MuicjD_.vEBKvX4WrkiLQGL.
 kt9QIGHyPFyYVZl3t2c_3PmeuN9.Y9R7F.o6gdIhJ_4gSrcrUgZGitzcptRZTV1Awi7.qpuCI7zI
 fqtXJQJPEHMD52A55khUntuE.6P6j4g4j5_0JSrFpqMFpk7ZPCHKrvPT04tOzNVkaBXnxHBwuBKU
 FixRAH3KYE_h5VZi8ujC_25JKhc0HKgda54tJyZsNz2PkdEiYMU3cFdgfs_mgCr93GaxG0_v2FzO
 0XaNrFrh.RpaqrwkH8tq5XAhrX63rKf_gYr53ZLNHU0YNmRXqKkMNq.Iq3ubsuqg9eLwYb125xm0
 DSkkW.SKTlDfVTrot4iKoZTRO80vlK5WOEbRLLYbWyx22vLJtLOXjI1WgBgU8uNfbqlTM8G1KK6a
 cUV0LL235ytW32IED53OzfpXvO7BJzcIxXgeG3o7RfAFzNgH..b65_pFeKX3aIGJuJIHcShCMDUz
 2Jim9ofpJ_m_qTNYHNGrk8mVKeGbkFQwEufDIeh1ySeg.N_eKuVr2cQ5dJvQbhNMNtcp7l_auyKb
 Bk9Iti1FgRUZQ07_IyqNqWx8kzXdFCQZ3ErI8gut9lyTXIvExBWADIDX0zG6yn9VBjmBQ3tJChtu
 olDLigv4LNtG4ydkx98AKA505x0MmraQNgAQEYwlNscoTfo4k7mkIDdbCrYp0fvzTjWSJwB6w8cT
 aPU.RRNDd2_hTw0UWOWSxjbQfsKG3IgqoOqHt_Xs.rgdZUKH6_mU2AdxFDqMrNxCKMvM8dRzFBZ7
 .DVG_0vD3r7gjoKWo.UXA9m7NhsHY2Bx_25pZmWJ8kj08oJ.O03pFJrvQHgejPHBNBW6alOvbfDz
 3dfaS2bCIBkkEo2hNgXHOzjSlXhgGBBRiRZRPjhOK2Tg9_UYLLFVQI5UFEQi3NFnyUexid7qZxhu
 kHM3JLkwIYMDVWMhlxK0OxdN3iIi4NJqgSWFemnHHquJgzNnlr7nwipRrdL0e1qMf1Fy7ncurJfr
 2Jm3dtgUj6qoq46kQurZNg8L3dwqMoasaJKq5HaM8oLMT3gBPH7U9FLbFdJhrZkA_SY3324fG8y4
 7Zp2ysnnIr8zi0YVyZGOAmNtlYPTSA61hkSFPbtoDpVqijSgCepi8hVe91t8JpC1aumJaiptxNRM
 rHVBwE7xnHv8cbv297BD2sSQeg7CBOKCGQ_lfX8WFK5Ltgr2TbIiw9yxQABKU.AmyUB6rGuUfpJ7
 PCggiuXW67E9gp6rekKbMIIs1BQ0u36EaGfh.vF1Syisp0LOKqx1Gx7QkGwUIrjFK0XHKsM_FwbI
 QNor.F1ysLA7eM2sIiBnsL1U7r0GyEyFo4m4Z.7nUeQTuCVGgdypR2Nf4RxqGB.FrA8npe6x6Plq
 v0d0S_0WVPQETaHDdliVe3X7sjwGNNN_lRQmQmD3nhPRpj3nZ1yWtL4BzK2C.TgIarjkvw8YBOHY
 c_I7jtsLv0ghZFT0pLv_cnvkIDHVtpA6cFNwvqOezIPb3Y7MbbvX8hjzvOrIVie4._Ov6mgDaVgl
 C6gXcieWl14ce2A_5C35n9NwvYTAT7wv6cxMD4XmfaQ7cWNHjDWnoyTAXKZk6zAD9fq5zwp3_Ov5
 CySNAxcsELJu7pOx4lr9H.nOK_rc07tzYLVR2FtItbedzRx4v_EfZAQfb.XdDTyKskX35.HrMmAj
 qtZgLeV8QKE4spQg.CK3xKWsLcDJJRojAjA8JWiFryGJDY9D4zDVZaCDg6jmx0aJ9XDYhcQ--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 5907ddb1-30ed-4a9d-b0e5-145669d4d354
Message-ID: <4793d889-fbce-4aea-8d5d-2dd08c306ee5@aol.com>
Date: Mon, 21 Dec 2026 12:23:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 28/42] xen/riscv: introduce IMSIC h/w interrupt file
 attaching to vcpu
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
 <76f940e802db7ac8c4b02c3891678c3e5acb6971.1794562488.git.oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <76f940e802db7ac8c4b02c3891678c3e5acb6971.1794562488.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-720697/1797852201-32D906C6-7306DD77/0/0
X-purgate-type: clean
X-purgate-size: 3148
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13.11.2026 16:48, Oleksii Kurochko wrote:
> @@ -435,6 +479,77 @@ int cf_check vcpu_imsic_init(struct vcpu *v)
>      return 0;
>  }
>  
> +/*
> + * Arguments of the imsic_vsfile_local_*() helpers, which work on a guest
> + * interrupt file of the pCPU they run on.
> + */
> +struct imsic_vsfile_data {
> +    /* Guest interrupt file to work on, i.e. the hstatus.VGEIN selecting it. */
> +    unsigned int hgei;
> +    /* Number of 64-bit EIx groups to cover, see imsic_cfg.nr_eix. */
> +    unsigned int nr_eix;
> +};
> +
> +/* The state of this hart imsic_vsfile_select() changes. */
> +struct imsic_vsfile_ctx {
> +    unsigned long hstatus;
> +    unsigned long vsiselect;
> +};
> +
> +/*
> + * vsiselect/vsireg only reach the guest interrupt file selected by
> + * hstatus.VGEIN, so point VGEIN at file @hgei of this hart for the accesses
> + * which follow. hstatus and vsiselect hold the state of the vCPU running on
> + * this pCPU: save them into @ctx, for imsic_vsfile_deselect() to restore.
> + */
> +static void imsic_vsfile_select(unsigned int hgei,
> +                                struct imsic_vsfile_ctx *ctx)
> +{
> +    unsigned long hstatus;
> +
> +    ctx->vsiselect = csr_read(CSR_VSISELECT);
> +    ctx->hstatus = csr_read(CSR_HSTATUS);
> +
> +    hstatus = ctx->hstatus & ~HSTATUS_VGEIN;
> +    hstatus |= MASK_INSR(hgei, HSTATUS_VGEIN);
> +    csr_write(CSR_HSTATUS, hstatus);
> +}
> +
> +static void imsic_vsfile_deselect(const struct imsic_vsfile_ctx *ctx)
> +{
> +    csr_write(CSR_HSTATUS, ctx->hstatus);
> +    csr_write(CSR_VSISELECT, ctx->vsiselect);
> +}

What does "deselect" mean here? Not "nothing is selected afterwards", aiui?
Is "deselect" the right wording choice then? Else what guarantees that it's
"nothing" which is selected, when you only restore a previously saved value?

> @@ -736,3 +851,109 @@ int __init vimsic_make_domu_dt_node(struct kernel_info *kinfo,
>  
>      return fdt_end_node(fdt);
>  }
> +
> +/*
> + * Take a h/w guest interrupt file on the pCPU @v runs on and make it the
> + * vCPU's one.
> + *
> + * hstatus.VGEIN is deliberately left alone: it must only point at a file
> + * which already holds the vCPU's interrupt state, and the file taken here is
> + * zeroed, which is all the state only a vCPU which hasn't run yet has. Hence
> + * it is up to the caller to set hstatus.VGEIN at the right moment, see
> + * imsic_vsfile_set_vgein().
> + *
> + * Returns the id of the file, or 0, with the domain crashed, if none could be
> + * taken.
> + */
> +static unsigned int imsic_vsfile_acquire(struct vcpu *v)
> +{
> +    unsigned int cpu = v->processor;
> +    struct imsic_vsfile_data vsfile_data = { .nr_eix = imsic_cfg.nr_eix };
> +    unsigned int vsfile_id;
> +    int rc;
> +
> +    /* @v gets a file of the pCPU it runs on, which clears it below. */
> +    ASSERT(cpu == smp_processor_id());

Is it the pCPU which clear the file (without us explicitly telling it to), or
is it rather the code below which does the clearing? (Asking because the
comment is a little odd for me to read.)

Jan

