Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B2E606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=BnS7qu6o
Received: from list by lists.xenproject.org with outflank-mailman.1546365.1721317 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgIwz-0005Yf-0b; Wed, 23 Dec 2026 09:48:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546365.1721317; Wed, 23 Dec 2026 09:48:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgIwy-0005YY-Tn; Wed, 23 Dec 2026 09:48:00 +0000
Received: by outflank-mailman (input) for mailman id 1546365;
 Wed, 23 Dec 2026 09:47:59 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgIwx-0005YS-4m
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 09:47:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgIww-00AA7V-Dq
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:47:58 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b98bc-8faa-0a2a0a5109dd-0a2a450ae4e2-30
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:47:57 +0100
Received: from [74.6.134.125] (helo=sonic315-15.consmr.mail.bf2.yahoo.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b98cc-f2d2-0a2a450a0019-4a06867d90bb-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:47:57 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic315.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 09:47:56 +0000
Received: by hermes--production-ir2-7c4859dc89-fxzr8 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 1a8a98b097b2a5041951fa6f72020882; 
 Wed, 23 Dec 2026 09:47:50 +0000 (UTC)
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
 t=1798019276; bh=TfFQK4s4rSICCvnQpsPfjWU4TnC/tekh44pY9Wjr5AI=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=BnS7qu6o+NdAD1DjGQWSNXcEISU9sR/Rl7tmKaHKxgepUZR44Ph7er7kMyvpmJjd2QYN0EOJ7ub
 c+jvXx6VAPyf4tAzU3JlFgu52zrID+PvLkTZGygW8uCiOyUEXrpmYf8jJMrlTbVa+Frvj1m2Btivz
 1+8oyDIt9LxBWr2PWtG/Cjx3/HfVIBDI5jl8JIG4ullV0kp93j25xMwKEIRuxf7JKh1yyz1yfqfIv
 dy/AjstaKq93xDbu0DBd8DgCh2SlIBWOIq3Tyh0tC66URWJ+OFX16Vuxu9uxzIcOGd9XG9lxeMD+8
 OC53VdruRNl+3AL5hrxha7tBl3WvfA/2E77Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798019276; bh=39gw9wgaHeLFWNMPnPSjPJuTVFyOy5z/eosztTCPwql=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=J6DDw3gZ50mFKKzdWP2jUmQEdJX
 RLT4PFgnMrjubbyGsEGzrAAgViVsE1Cyhz7+J1YslZYMJKcH3I2Z4Oe+FtlvEGo+lDZxB7Iz5s2bI
 aM2D8S9h81fn7Zo6nk48huzlzctdS6aMUiOXpYUsGfzc8WppLRNt8C59ILsY5HE1rBnSHOuHJdUtB
 OYgBK/s34gz4gMhSTEzDqolV/VQjwi1BbHVOMoCwDP9mUwF8aeOg4VC7/B2nb12jaNRGLteswVKjI
 ABTRnzQIbhkAs29m9h7Lh0paeLLbPcSmNxxli9PwpBM+JsQgNv6jfCSbapDYFeSXcOGwyiMfnWKtB
 lmcEsCA==
X-YMail-OSG: AeByFJwVM1mOoEXMRXRmrhQLSGKxFWwXuPpx1oOuRex9mA9kK8_rBr51TkaBC02
 jurvnSDwYi0qzxUziJXhgvC7jHjDpXjheURaUHwqve2PSyWpFZqfEEcztOANS7FgeZ0f9lrtdkBU
 HEygGWtnYbzsobT3zHFfa6bVQIICFcfMWLMAteyUY04BnpK3rwEjKxBYtj4BiOo_Z85ElI4ofkhh
 1fpH9IzyU6TnqaFLqdpGkZni5NVjNofg6fQ4dk0fPBkCI9mCpQtBXrILL6OWLBU9SEi9HNMpxiwn
 xJVKQDN61ImKZxEZKJp2Hh474dHBBXhOo.ksRXzW4_pZTdkQjDOxngHWF_4eK7xkqKEvAZGWWFmf
 I13sowiaHqKDqX2pBld65WgmvMDzowZd2D6ZLgJ6SBUp9I1spi9E6Ri6D5P5LT0MUpzXeg_.uArA
 qGRCPJjpQIfitxv7dPfrd4TJ7RMRS9x93ed84cip1sDOMIprPxkBpLPZO4_t.P3pCn_tP7Qs87YU
 DRWyNGa8gAUJMbNMIY3lfhogo6HF0i8cSRhsW_6Ow0TY4vWWHhQEU2uMkGIjW9AlNKCvo3zzvNgS
 WEgmjH7h0NM5mxu2OEnvN3t5a.GqZEgGV4m9L0hd.mYilUrr07D5RCSi8rS5f0L86ukuiQfqPMqE
 CT1xzxMZATCmADOOjvGC3gntiH6NPuQd_tibNWQY53Yrn34skB47hIJMy7nyFkWtN8grUDo91KcF
 D_LGkttFuYMeBCVESw0cbnNyuTw5b3pGg.lCuCyzWgc4p5ZGhBQX5zwTiXP7SbIFiuxgRnKA85pU
 050B5k4LlvgpGvAGyTW2ygpwXVlt5dx5u9RjiXwCVJNj8kZLzHIos.KelQWjJyUOEiN8p4_ljedE
 C6UZxxYtI6v3kViJLB66ZsyoXVFdPrCNQbXB6U.qTZyKmdwWYrbxlO2ExPaAuhiScLQtWHbHHKYG
 ArVQ621ykU0ZOiKcHkwLfot6zFNdwyux2R5q2qlXgIZ3qK33ZJel.S5WBmWf9AnQ26aGIb4uxNdy
 tAo_EX8eJSq7aGy.uOXDgyRXVmUFuQXTKWLGqJ680cWGujtxeMH5AlXefSfXue.oiuEYjuA_d.5d
 QAMSoPK4cmUy8ZxYxNBuyl9McuV.Vvbe6lLskdy1vV5yE6eBYUcG2r4JMNJOMW0w4GIwYnfMcYdz
 7fzPmwagpKoVUh5btfJ8eAk9ED4dc1fZMXp25N2Ml5ygXe4.93_RdicJpq1Yw78KvLUgEpW5e.5j
 QBFto_eidWrxhnYjXiZwgARMAE1_PpWB14wM2.f4b5G9tCvJuS.L3n.8NMKlzRgBHceEa.cAB7x.
 N4kT1LonnU0QGOkUm2rjXn6j8Ty7pVkPJeDd6Iw__nhgASwjIQmtPQ7squRGGcWllIRFXTDTOK7X
 X.CjlyBzRCyFbLA8nR9pOlsw4OYEuCJFF3bvcFU8ujc19p0XG3Z.kSThVvVyunyhADjp2Uq7SQOH
 jtA7.gUvDGjT2F6nkVJf6n0lWC8eW0SSCsEvSUaou5ht5pq3VjigvyIc2BWTEHPK7KuGa03ETywU
 e3c2bhbdvm9OqslJWq.jvMJ0bnyXpM8H0xHgQofm7semhDLGRzveMob5J2hNVYcv9JjT1VgLr64G
 JWWgzaARPkCIRqHlHGt5sArdILPLAdlXytlHvCUzwviPqWuhWNc3j3s2U8LAzGczCeljgpl1itE7
 LVDL_5.q23agh6svWScGTk49Q4.fhiSkC9Bmt4OxZQUoBH0uzDV4Di5hjvMZXmVsFkSEV8w98HhO
 pHUH4KXblPDi.c6Z2g2Rv63inpGosHo81glrOphOCJ4RS8X9txQi1Ih3KERafvXSGUGfGd5Bbo7t
 rmPCgsulvxXTsMkz1Bz.jCcDT4SrN5lmM1U0FnSS35XsR3TdiPX922m45XlzEeuHskfdcK9ogmom
 U1wqhNOvz6eHC62q6Czg9VkQSaGvn.7Xgbav5.ZgMtmpOfR9zuwh0RbPLoLRMr_PWPcv1Y4xeqo7
 O3PrEzcsZvHrI8Z48SL2lN7eJPB7yAQP35ItlKQjKgc.CVCwwQGzq_o54OZPa9Tw3Rv.qeb6tOpf
 85qsDKClJRTliUeRLfIGz4tCD0YQ82jA06h56sDJ10UWO.1tY9deyVGAJeBn5ikRXUxvaT.PSXtA
 ygXdgCQzx5IrWyviaigoBBGQVskD2qUXPxrKqEG5CYeMXpadmfMolkx02ZQ03bM_PqQ7COu_n2JV
 jZw.jMgab3qRvTpuqQTBUaqNT6Jbr9cU0Z5bObQ5PIGVtvPRRq9UMnC0-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 03d17b13-6990-49ac-b9bb-36291d38f08f
Message-ID: <b9b0e899-c580-4bca-8a39-17e1d1c7388f@aol.com>
Date: Wed, 23 Dec 2026 10:47:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/arm: Run self-tests only at boot
To: Mykola Kvach <Mykola_Kvach@epam.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
 <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 "ayan.kumar.halder | Guest" <ayan.kumar.halder@amd.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <20261223093626.455459-1-mykola_kvach@epam.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261223093626.455459-1-mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-4011c0/1798019277-52ADCCFC-D74DB285/0/0
X-purgate-type: clean
X-purgate-size: 966
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23.12.2026 10:36, Mykola Kvach wrote:
> Xen calls start_secondary() at boot and when CPU hotplug brings a CPU
> back online. Xen also takes secondary CPUs offline during suspend and
> calls start_secondary() again to bring them back on resume.
> 
> With CONFIG_BOOT_SELFTEST=y, start_secondary() always calls
> do_init_boottests(). Xen frees the test table in .init.data and the
> test code in .init.text after boot.

If this is to remain like this, i.e. if ...

> --- a/xen/arch/arm/smpboot.c
> +++ b/xen/arch/arm/smpboot.c
> @@ -477,7 +477,9 @@ void asmlinkage noreturn start_secondary(void)
>  
>      printk(XENLOG_DEBUG "CPU %u booted.\n", smp_processor_id());
>  
> -    do_init_boottests();
> +    /* Xen frees the self-tests and their table after boot. */
> +    if ( system_state < SYS_STATE_active )
> +        do_init_boottests();
... this is the change to make, why would do_init_boottests() not also
move to .init.text?

Jan

