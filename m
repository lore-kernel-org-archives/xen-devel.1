Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423A2606A324
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=QRMNRfuQ
Received: from list by lists.xenproject.org with outflank-mailman.1534109.1715644 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdmUu-0005Ch-Gh; Wed, 16 Dec 2026 10:44:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534109.1715644; Wed, 16 Dec 2026 10:44:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdmUu-0005Ca-D7; Wed, 16 Dec 2026 10:44:36 +0000
Received: by outflank-mailman (input) for mailman id 1534109;
 Wed, 16 Dec 2026 10:44:34 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xdmUs-0005CU-RK
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 10:44:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdmUs-009fZ6-84
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 11:44:34 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b226b88-bab6-0a2a0a5309dd-0a2a45099308-24
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 11:44:33 +0100
Received: from [74.6.132.123] (helo=sonic314-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b226b90-be1a-0a2a45090019-4a06847bb287-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 11:44:33 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic314.consmr.mail.bf2.yahoo.com with HTTP; Wed, 16 Dec 2026 10:44:32 +0000
Received: by hermes--production-ir2-7c4859dc89-622bg (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 2554ff1aee3b9d7fce98a5198472f6a0; 
 Wed, 16 Dec 2026 10:44:27 +0000 (UTC)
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
 t=1797417872; bh=InmfOJdJ30+I2y9nsMiJAzg6M16g5Mbx4g+c0qmFQHs=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=QRMNRfuQolAxcX7o2h/EMYiT7weg6w7B0XmhyydC5mOKEztikne4lmTsiVk9kkuJTldqAKHtuaV
 oRjNfgkEe+aj+P36zHiqS9YXu5IOgTbFEYAcdO1dQYwMSrFk3uZZhP8AIeVUOUnsv1z88BvzSCfZB
 owKjFZancvVxsy0shTlanZ4AlzdRdZbddOEtz3vX9EeKTW7Pek+NBalmdjKlZAhYCATJxyZlXum4W
 jSAIRm6KTLZwcL1KGpAL6B1Mk+ox+e71dAH/UwdQwLP5eUoE7I7arO7tq8SNAa3ts92/vOkCjTePM
 Ky0ERjF1w3OKUx0MfmCc0VRhAuNHp9B3YJ9Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797417872; bh=8Ldr43PXyAmMRVNH6D+PJKhURwm5OL2TJ5DRO2jvQMX=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=fUyPlMcUJ/HnBovHH+GX8FLrCWf
 Es7DNb0LBBsdD2cst/6ge3hWWcvy1pf5nZtUPIh/9ZrTUkA61qzy7I1P/XT+qA9FP6WY2OqjuK4Ik
 l2hD9jUq/tyYLsQxBB21eBeD2/p/rOvxkXm0AQBwqBshSq+mkK2VLVfHF9RPNyEITFmiXK89fvfST
 AYpz6rwMCe08d/FJXIqPSYNlXmiElxxqq9SnYx1k9l1IeqP43M/Sn03oF1DwLEqR7jl5JaDvQTHyE
 M1ZsELIfXu/68mc+QZyLIahq4mAB0KKGw7Yz5IaGFRfIdMDNBeCZ4Je4pEJt98N0cW8Xe9ArBWwu9
 5liuAew==
X-YMail-OSG: TsUc36EVM1nnCtkmuc_B3wZ38kvUYy_PW0PE_1cmRcWzegx3SP0EA0ZfAgg0JXy
 ZCfFw0543UVr7U85FJQmRGvFu9o9B8VJ0RvUadPiCiCL8I9M4CjdEL4fGuwKeP7FiDvfIb4R..NI
 5GRONajf2DGkZlvUTkOatqlSfiHxdeQ_7f04pbOx_DOztwSx8viWUbXkCSPtxB0QrizJdh1GNN.u
 cox5NYdToqaY8PrEDAfI4URyGS7Z5bRhaG..IX9fPLQaHR3De9H2fnlk37X0b_Op7O6JLy_mDeWx
 GH91tVNmyNJS9hm.3EDuzHvBHAJCdjZxys4uwWzPdJNO3sd1C8TSLUL4PWuV0ODmhfiANzgB3gtW
 aW4xylfqr.ISSZ.161ZeFfS_UCUKaj0F4E9HkPA.07C2PLVt5w.53bRfzWw64UqHtv7MOaIw5u8z
 HrpwNiWbFj6YcX9Mx3s8Ax_9.rqLViR4uXu0TPS0V.zlKPaFqDS.lM3zHCqT7iSdNDtDNNEghnJ9
 UvBTiVK3a7SqoCcxka7NUwwsx3vTYP5CzIPsMN.QaepFujcbExej7m1mZhZj57nmLtYU_GxWa.qo
 wgtdDEQZlsDNbUwSQ5fILfL9l86h99WcPOo6z_V.KZ5vHiVWNKb2Hw7MoXYM7TMuMjg1WyjO0820
 5eaT.Yx7xlhdLAuvvZqujgxJnnPP6DVspzBcnWdYMMA26zCRpx4lwhT4Sv_vblPUrbfYvtxUgT6z
 LIY.qs1T7IJUajPjoMg0q13rhyZ7_p4WgGTms2KiPbawAhcfi4mHF4ip0mW32S1JXjJnwbpaHMLY
 b_JB7EvZcVxAYFspO0J0AUFzTvTqR14xXeKi7L.JexH9sb0XKLoLZpD48YD3CuSU.urlmrIsEWJu
 QxoAeZbSrRdh1SiIp57JZ5oUygg8eGVNsJXhl9Ni.qs8_m1_33vSG5gRczAOd9vol1IqWSzcXz3_
 AuZUsPx8.rjZmp76T2nFbKz2rSCoqEnIsn8ZgpV0IRlVt1_PicZh4V4379V7BpbtLgqmUSsSzpCw
 T8o7tU4aCVmNIFCVhE8yUNu3HkDRHfK70kj6KXIXfR4eYysc42ZgA5woABwVrQcei.tjmlII9I6F
 uZnMk2kCu1YqdNDPVrvNpTyz6NsVKQPydgYNzbTGnnEOdljzP.crXNx6jvoh5oPFBlwH4nfzrcr7
 jK9r7YZFwumajspMdQl6L9xCzxviXOmp9WRwEhF8M9nOc5WTkW34gadZU8EGjUx6glCSnO6io76m
 n3ROxRARqI64GHtDZZkT_49GmTrJCRSUug67rjrtIHK6QX8ZXL_uv46RUcq9tYtTCv4KWVq8kOiW
 KoEAF7lMdLySFM.PGOBcrXVnO5rRqfasVNTInt537RsymGvyDvvPUMzt8448ESHGivRSn4x1h6uy
 lCW9ddvZ1eLlzGxIfEJ5KHpdgLNEDL6pyAMGYNKiUBjJUv5a3WyLQA9fqK011L0jZrF34hGsG46m
 VvZ3H0NZ7L5LilMqlJTn8g7IUVAyrQwuiqI4z7fHqBB6eqp3o1Ws.eKwhIWq9O7cIv5.DaYCRPdD
 jtuoGvOxm3ewyJtg6MQ8yOEOXtBdpBeLEm8n0HRKh4X9X1Nx.MbYaDIWCQQ18sIkFTIZ_ou_8uRd
 hgBBL0lC.img65a5eQAszQbT1XYBCjFxTow1ydjuJgk3Exw2S0T5pLFlbtsXUuQZAkNHB9qqcnuq
 Ep0dIGtqbEZ2ur6FWQqqvFB4L1wg5xEJvvBKVzIFwHfKUv.3b3ECW.6qY23ifFL3JBH.StWL6iGg
 tjvjsJtsNqZnLGoC7elLphWPfad_wki0vSbNXp7E7l9S.Bkrr6E_pyklAdrXgPigervMvooriiYB
 tMTAMPo2puPJXF_WgIAoIp9uboYYl9U79zWNmV1EZl0fTW0JHz.sHl5ghjQqE4FNm5jCbskO2HJO
 TlNaRuxUkYICQbkCKqpuN0ub9cWdFv3adyn2df9yMezKxdZtSmxDABtq5QNHoVH4jr_CM5Ac3jfK
 Ek9sHazooGDknwxgqu_IBwOwawRFV2cnQE4GUKPkCjgOy7qjzHivGPXStaCuAffw.WXehaSjaFCR
 cUw3iJlAIHWpQ3oAVD1t4z27TVe4_JSj73Fu7sYyXed9S.Zl60CtE84UWMx52jlumRV9ojkZaF_J
 o44n8IGoN9aMNkBiiDbEiKZLOLjIMyFScpxlEuxjUrGU3bqG1mXNrf0qqiC7tbUdgrU_oI0wKXBq
 gfYNwh7bwyFsMDPk1qKGbbaP7HfGDYEgGsew_cyPorny2Sga9scvcDSgX
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 9617a0df-4232-4fa7-8f92-554583bd1a73
Message-ID: <e75ff6db-bb3b-4527-9cc5-2f94a91db7ca@aol.com>
Date: Wed, 16 Dec 2026 11:44:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/5] xen/domctl: simplify XEN_DOMCTL_max_vcpus handling
To: Juergen Gross <jgross@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261208095100.2551476-1-jgross@suse.com>
 <20261208095100.2551476-2-jgross@suse.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261208095100.2551476-2-jgross@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-bad1c0/1797417873-BD0CD034-737D6396/0/0
X-purgate-type: clean
X-purgate-size: 1317
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 10:50, Juergen Gross wrote:
> Can we drop the test "if ( d->vcpu[i] != NULL )" as well? Or do we
> want to support retries of XEN_DOMCTL_max_vcpus after failure?

As -ENOMEM is (in principle) recoverable, I'd say we should permit such
retries.

> --- a/xen/common/domctl.c
> +++ b/xen/common/domctl.c
> @@ -703,14 +703,11 @@ long do_domctl(XEN_GUEST_HANDLE_PARAM(xen_domctl_t) u_domctl)
>          unsigned int i, max = op->u.max_vcpus.max;
>  
>          ret = -EINVAL;
> -        if ( (d == current->domain) || /* no domain_pause() */
> -             (max != d->max_vcpus) )   /* max_vcpus set up in createdomain */
> +        /* max_vcpus set up in createdomain, domain creation not finished. */
> +        if ( max != d->max_vcpus || d->creation_finished )
>              break;

This check of ->creation_finished is race-free only as long as both this
sub-op and XEN_DOMCTL_unpausedomain are under the same lock (the domctl
one right now). As we're trying to lift the need for holding the domctl
lock for sub-ops, I think such an explicit dependency wants recording in
code comments on both sides.

> -        /* Needed, for example, to ensure writable p.t. state is synced. */
> -        domain_pause(d);

Looks like the comment here was stale for a long time.

Jan

