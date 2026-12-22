Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89660606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=tzn8KvZu
Received: from list by lists.xenproject.org with outflank-mailman.1545239.1720348 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg1Uo-0007rE-Kl; Tue, 22 Dec 2026 15:09:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545239.1720348; Tue, 22 Dec 2026 15:09:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg1Uo-0007r7-I9; Tue, 22 Dec 2026 15:09:46 +0000
Received: by outflank-mailman (input) for mailman id 1545239;
 Tue, 22 Dec 2026 15:09:45 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xg1Un-0007r1-Dt
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:09:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg1Um-009SnJ-9Y
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 16:09:44 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a92b5-e002-0a2a0a5209dd-0a2a4506917e-6
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 16:09:44 +0100
Received: from [74.6.134.41] (helo=sonic307-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a92b7-195a-0a2a45060019-4a068629b435-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 16:09:44 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic307.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 15:09:42 +0000
Received: by hermes--production-ir2-7c4859dc89-zw6f7 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 589e34e210cb89012f80218c268f1ceb; 
 Tue, 22 Dec 2026 15:09:38 +0000 (UTC)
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
 t=1797952182; bh=op9V4ypckeAc2udM5qToCLiozEsUnc3E4ILl4/pWmuU=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=tzn8KvZuP2MM47ZqlrZ3SQAZiJrIPnqUL8ilITThf7cMkD+HJI1qfyVK+bzjRVKoeXqy2JQ/4UU
 dHt7TmOjQHm6LJot1pNoyrfxgoRaJmN+OLdEimvWu68BtZOzEl0/W237AjFEvzcdGWBW6v0pr2QeU
 ARoViPFL8dx9+9ngDIHIuFYg2ipsPPvRvFZ4kqZvc0lfeoFgsHm1r1VzeN9os8SHwRfB5PuLMdzAF
 xEzD8IYJankUgtzGFae8CoaeMSrFotJbs7MhG7U9ALpxf1LckjbCd1D/7+8D5gc6NLB2f2+HcaBZ7
 kmVUyO2An74JQi4Kvd7VoVzDuRHHmVQCbg2w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797952182; bh=nJvSeAHIs/oHTxoEq6UQ+QFe1bcnjTxZN3lK81u0UkI=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=G+jac4zrzPjaAqrAqkqjLrFiv39
 4+h7JJu5nHK0hjrrvVoQZihOpTVaZN9j8AUllpRNStDacx23buVtRWhP4veLiRC8/RQdvgUMjTZxk
 rBPow5DjM5C5aHn16wCTxyilUZD0nfVMPHL4QTK60SHljnrKqr5ozwtNaF3E6hgGC82f4AMtnvX99
 kFXgM+MprTOeFCmOrt+oXCbA7OD+D/hM0ZYRVaEBmn+70siK6Ith/meKfjpMoB39hK+R6tW8snvdQ
 pPK65G06hhb3cUTSQguxFOs80j3dEWAEJZZNXVuCU1xnLXrMqs2hu3okzk3oUm8duGJlMh8s0cTvT
 Knlnv9A==
X-YMail-OSG: D3u.eCMVM1l3KMDkmTAmZSit0V._mWJZp7IyJt5iofySUTLjTlP8fGS3ts4z9i3
 bnZML.NfGbxdmQtr1WCnLLrVfyZ2wLBA2Z4Ny7qivcaw.bQDXgS3zDYiRR_ZQI9YoQPf9.JU0ovN
 mlUFK01pHay3kwVRciU7DwGvjSKeSvNtpyz0x_8tKSs9nNSpbDymHncPws2OH3wotkXuqdPEjZhr
 d20vZXpPrbDhlJWgPl8IZwlDGPA.XLbZkRiXYT.bybrW4kzhe6nl0HCLNQthMfNmS3fxXU5mYfjF
 5xbBAYQHHje1RlEm.4.9RB1CYS8GBLnzSr_xpnTY3_d.ipqkf8atILOHJEJUK72f3yZcy3HNnARE
 9u1R9aX7rHiemO_JSZBeCb2Bj9JS8Ez6iu4blhL1WmBtnjTiXs_Qz8wDbup34kGCWdOJBXXlrCL5
 PdOytcTYopIvLhchsukROQuBV.xUVr5wxRg0ihZ.YD.2lbbfWbt3LYQQUtIpGOkZutatCMjqCK7t
 qooZ9Zm6FkiTNaYo_K7qrF7hgX6_CYWKyQBmoHYWJewpLubuZS5HvzOqmjleUGG3gOQq4P3IF3Wg
 aeemsISV_uAdbglwpp99EmLb75Dq0RLQsw.tniRz7gm4GT_gmjaXNT1uAbK3mC6yi3wVA5uaHtk3
 e7uBVuVGv_fGog2YIcxVXXp8HFTiD2ec6a5GCu_NDB2Xo4kcyIIbHkLZkxjbMml4ewEK6syFA6j4
 WzrEewre5f5hK9A5VtAZXEk7E9TphJKkU_DiPZ1kCHlh8Gk8HaaP2MqgdfVKMzcvVHBEs8HktFll
 pnH3yQZDERzfrZiz8mSFZni9PbJd8bRQcGaQlcxtWL9ehfedUaMqx5fV_ptSIkh.8f9OJrzUfbnO
 944xEr5CDFQ5srG3F5zBnjnVQCbFmxLzC7m.HOn50bYsrn9FlRwYvTLyuk_SzLuhzSjQNahFk9G3
 Y6K9x7CUnU1vCJVg3Ak_98r7FFjk2ZupBATYc2HXpacLz5tHqukMldMRq34WBa2LOJZiIMYMD0Na
 rWnfOIMFewJbsK2K844jJqzyWLoAn5GXgqhJn8E1uPgG3eMbCKYQaZQzOBXeiOJuhlWMarDnuvbo
 nD_8esyRuZ19ZF5luktFO.lxiuL5N4qPwLAAoGGaZxxLniVSCJXLCVGbSXAwz4F22MlcSPtC9xYT
 f8DH1g_lk.p1q88i4fH6Kc0k07wPasxs0fJ_YI.F9fElIyPYCMud24Ctmct.E4SCtm40WWPsqA51
 oFAI2Ek5Ev66QAfPsYnOGQ6zmj3vZ_gpjPyLUVjbSiI3ACuRW0ScHFZasJ2inVZRvT8Bopxzv614
 BDjX1EkcRsSBUxUL7zMvvjVsG18769vbQLT3XElC4oOahAMOLB0V_5AQxTYCGaoxIJeL9JRmQWyQ
 0oCZccujeNXtmLmT8zLFA.Ljiy7I6x8nrm15bj8jVBX4qkRzF2lhWimFnvhUnCZTbUWRbQUW_uYl
 fvTm6rw12NF4NDWC.Je2cNxSg1gKWG9O.nVGxbgnmrfKmdVQ6FKzuXffbbUMktJzuI7zSv_vTdO9
 Okrnmc6Wj1EBdKvKFx_eyvEDDj2vj0jGcQaN6quWiYK2blvg01pF4mCmTjsuoZqeqbVLJ5pqudJ3
 1VtKwj3cl9aaleKwJ9JVtJlEuobmH25JhTBtIbc.S9cPW9MdTGhRphpzE8E8UdNgQsPMWtlBiV0U
 kkctpcQZxg679Vewok88Np1Z5nC9eK1XMuBq7.XljHd0wbDvY5OnknMQYIB2SJ7gkMzCRBiik7_N
 0U84NNyIMWi3gA.eoFwCOskNzT2_qCEP.FD6iD0LrvohyXjMdzTLQpNfd9szTP0Jsqs9.XefIJdN
 AE89DxrgVjZQ1SaDW9v6ZaPF.tX7OnEyG6TBtukmfriGTvrnwjzGXh0WtJc.N7TB5hKQn.axqvWT
 UlTej23K09h8Yc2K7RedGXkm3zStcco_gh1LM9HEgLehDV8hT4nWjJ_Hyqhk_W2945yD7LR9hsg5
 DkS3htGq0clDuv2vdks1b760YAEUImBspj4E216t67uGsRo6.IrLZ7EbvZtg2BeMPXKbqkiXMfPW
 .XFJdyxKRP0aM9r3Zm2XwyQQhXczTQHsD12uW0DiJqt3OfYiKdeAFYhB_81nLxe3g4zrOWGxbDSW
 _EqANbLdwpm8W.2psCwJJEeRFA8rWkCCd2lk4FGU_usKGOPPEU8KaEgBKxBQF5__XGP5musGOCBC
 9v_G_XqAaR32rEwAQLT29Ss1wdCIEfkh62Z.nIi.N.Kwk9gcWOuYsnBP.RYRDB6PDAw--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 696be893-92b9-460c-9d0c-ce7b4f0af2e1
Message-ID: <b2609f1c-d424-4a4c-a0fb-390946a6283b@aol.com>
Date: Tue, 22 Dec 2026 16:09:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 31/42] xen/riscv: introduce imsic_migrate_vcpu()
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
 <9fc0a0e78859f22b93b2ed222c684425733676fd.1794562488.git.oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <9fc0a0e78859f22b93b2ed222c684425733676fd.1794562488.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-16d1c6/1797952184-F540B77B-5F002D76/0/0
X-purgate-type: clean
X-purgate-size: 1481
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13.11.2026 16:48, Oleksii Kurochko wrote:
> --- a/xen/arch/riscv/imsic.c
> +++ b/xen/arch/riscv/imsic.c
> @@ -1070,3 +1070,40 @@ void imsic_vsfile_attach(struct vcpu *v)
>       */
>      imsic_vsfile_set_vgein(v, hgei);
>  }
> +
> +/*
> + * Whether the h/w guest interrupt file of @v, the vCPU running on this pCPU,
> + * belongs to another pCPU, i.e. has to be moved here by imsic_migrate_vcpu().
> + * A vCPU without a h/w file has none to move.
> + *
> + * No lock is needed: vsfile_cpu of a running vCPU is changed only by the vCPU
> + * itself, when it acquires a file in imsic_vsfile_attach().
> + *
> + * TODO: a s/w file, once supported, has to be moved too.
> + */
> +static bool imsic_vsfile_needs_move(const struct vcpu *v)
> +{
> +    unsigned int cpu = ACCESS_ONCE(v->arch.vimsic_state->vsfile_cpu);
> +
> +    ASSERT(v == current);

Both here and ...

> +    return cpu != CPU_NONE && cpu != smp_processor_id();
> +}
> +
> +/*
> + * Make the h/w guest interrupt file of @v belong to the pCPU @v runs on.
> + *
> + * Has to be called by @v itself (see the ASSERT() below), right before it
> + * enters the guest: as long as @v runs on this pCPU, it can neither run on
> + * nor be moved to another one, so its file can't be in use elsewhere while
> + * it is moved.
> + */
> +void imsic_migrate_vcpu(struct vcpu *v)
> +{
> +    ASSERT(v == current);
... here: Why are the parameters named "v" (and not "curr") then?

Jan

