Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5AA606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=q3lHYP0L
Received: from list by lists.xenproject.org with outflank-mailman.1534262.1715741 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdo7z-0004Qy-Ph; Wed, 16 Dec 2026 12:29:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534262.1715741; Wed, 16 Dec 2026 12:29:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdo7z-0004Qr-My; Wed, 16 Dec 2026 12:29:03 +0000
Received: by outflank-mailman (input) for mailman id 1534262;
 Wed, 16 Dec 2026 12:29:02 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xdo7y-0004Ql-4w
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 12:29:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdo7x-00EQer-Cv
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 13:29:01 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b22840d-e002-0a2a0a5209dd-0a2a450388ba-0
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 13:29:01 +0100
Received: from [74.6.132.40] (helo=sonic306-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b22840c-fae8-0a2a45030019-4a0684288ce9-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 13:29:01 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic306.consmr.mail.bf2.yahoo.com with HTTP; Wed, 16 Dec 2026 12:29:00 +0000
Received: by hermes--production-ir2-7c4859dc89-nqpvs (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 6d8d658a9ad5f52f094e7dde1437f37d; 
 Wed, 16 Dec 2026 12:28:55 +0000 (UTC)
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
 t=1797424140; bh=gZy89j8fV5rWDbczfD82uz2wIoHLGiFJcYKr9VJ4sh4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=q3lHYP0LsbySZun36V3+FoUwnrKFcZHaAd9uVw0QEcWUIKdddVXel9KmHuKkKMZDFIJNuuGnPe4
 3+UGj5YaYFsUg7r2cmTXR9uA6T8D+bJuzwFFNkLS3lOV1b3EtgNMP44xMuAqE1Jm6vKGpAH/Nc/XU
 wZiRlkHAAXB1oSZ4qeGrjVfQhtVIdzVPxgJI/oMrT/6FszXjJNKZdM/M0lvFFzBSvLDy8cXDAdlgw
 fnBt/+OnKreQT64VSVSlu8lHJ+pdVZjW8GUDZ0dZA/HZO4bLVAhp2CXA3wleHOLGG7u5Kwc6SJBJ7
 ldpCIKtygh3lP2y4j5F3ePCJx3DNMFf5ge8g==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797424140; bh=oyvuQHLVCzrRFxGeOsPaQWG8Ad5tszATL+DNAirHyot=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=EMqC0KX+8d1r1ucInA/wBdRCjlK
 Ssn1D74ZwhsOWLXZ8/ym04IFDOjCO8ri6Fh95J48dCK7SNQm8Guo8MjjJ6ChAt5uoyows4w4QVA/f
 5xjs51rx9+izDhna1ecBwhFxcg2zTDJoAHFwy77xe1DU3Z9Z0cRoHGtWurN8J36X8jjSSGKVnjUWy
 1ZyT2NxuwGyCi/AM5No5lqvN2QTHbCAR8Kao51ZXPotA3/YD/IUwbIczwCtt7N1PNwidmQTsquSBK
 bGLFeWB+HrZaZHeIdLr/zeLydWaN4q9/AOazKSzipgfkwPf+mgmxTYTfo9s6valRxurh2+eV8W4L1
 +/xd9ew==
X-YMail-OSG: e115OHQVM1k0stFpVCCB1fYycrSI0kgxe5uI0D.ngJ5hJn2j5EtPG.2pBfn9L8L
 igUGvsESMgJaqowgKmzE3DHW8aH.ZneG4mTX3ZuNDIqGp1RYz2gVNLMGBqIOzoLsK6_t52ldSRPJ
 N3Z2G1yfMGDHw3KtyhXq6t9eOxne0deUltliAjNG85cnasq3uLWdS_Bq2G.tnNzIPvWYAJRYFsHJ
 qKAIPfRwhOdz5bhEFh4I_rgFaAKL342HcxuPguY8edCHAJJVhwBWC3Tzpi5NQP4EQgWCJBv5NKDV
 1y7J6vNLlsYwuNmh7YSy2xz7Pc91zk1XWehDuqTnIl8PR.tT5TnJ6J4dz69_Z6rMqzumK7MdSyfx
 qtyhmHlCe.mUKNMF17.84mOP4FlMguf7WRJc9rM7ms_yS0x67e30OBfi6UttJAf6DzEqcCf21WPu
 9immqnvbVqJoTJf4OkKfk_jiGDydNQCqUc0.8ZJynUKDkqG3mBIrIfZ2rY7kTmNANRpANoFSD4JT
 q2202VWVn4J0qt6eEnGP3OltSkWJoGr6c0GrXgh4YVeipuYHAR67J1.dniBv.t6r0zbnySZt4RJs
 hV.1NYDL7lJb6B3V5enoIG.MIzcAd1pKc1rH0dkCKTyGvp1dWN2epvy.DYjrYD7IBYs4TXrD1_ze
 7w7ye9bj_gPgwGlJaqvDb1pZVISHNqxbbUsORpdHFHaFui1ZK5y076cytX3Xxyjq2jcJfo31zWBu
 va4dQWykUj2m0CixYmOcGhPyTxiNWKkROIaF0sYcxuiYVqlipQlNcwxZ.0NtuEXIQFw3aC2GwNR5
 UXIHbpFtkc48gAbfc4s15neCFZAQOI1VDw_8L69yqh3nReFgpHTy7qAUO8.Q4lycwWE06f1QqVRR
 .aCdzen_xXAu.k5dskZ16mcvV9apOJNgLft.KXhbMiZCiuwH_9ZfZ7.QLstu7AcyzIQsvuOhe_dE
 Y250IIpuD_8XI4XiOdF6gRj4eyrBu4JH15qUmWUdn1_TU6LXxoQkN_hOMFgPPaiYUG66zobOycxW
 OiicvrDOQC4XkQ.NbDkpqwvMW.0TlxxMHeZ7BkjUu2.WIgg5xN0MB.t3RZ3qlofh89ydZWdu0f0S
 ifI7j7yHYE9sPJasvT9m88IQdZ4TnpGkY57.Qh94VikLf7NpxgmkqZImLb7iO8oDdgO8YbqO4GUd
 rYTgIgPmrhHzLzqeUP9EuXN.P.aDkMVlYODZgnUKSpq2IQA9GDaDMIJ36sTsubEMH1mBgBgJTPkQ
 WjNoOecLk8.hoB1HTCOTWlnj1oOQWS1.SSZTt2jUda1QdcV1kZgPoJIZjRUFHyefgTz0StVfLWFK
 ojVsQYjFZvOIj6hjg4Hu4VVLczqtxtNxBZjRnPBgDumn8DSAJ8zu6YaOlA3XwxYtnqdxvgHN3GKu
 PI_dydG3c7xW1UL4Qs3fZM_KjBj3zP0mSl9LZhxN9NArXFLSsM_H.s7hNPLwuMFQevV0GF32SvlN
 R.ubXROgj1m077IOMJG6xWxMVJiYDndOwHEJdvHI0a9rDweB8Ed4JxHrO67VRg99dwTmIRKvW6Nn
 pCIwh1TJakfYL.a_UZgpG3OTnVIAWs4NBo1sJQu.jaiQKY25WZrfkHF7mFLduLbTxwLRIMByuopw
 zdsouDH8t60LQRrLGyjkmsNl7nOSod42fyZr6O.0G9hStiGqCHoK3QLdKiJhSBHCUvTX8ehLcMql
 P2Bs73dXsKEvdMygzEPbkfw.tPE.AvLA2P518dnNREqzhGC8ryZeSNS687YiJN4hNm63Y1ENZFtI
 eYXHeWNzAaAotGeCpinZ4lYESRfAa.fiPapGsr84089dcvoNgAoRoTymj6ns3J46m5iANK.3Gjp1
 C4G2kSHJ1LxZC3L0oMweTZ6AXGrKA45xqjSVKta8kSL77OnCFhNppjRBQwuEMsF1kUItJlMgDHK_
 GLMJGvolJRWMP.__uVnJxqdGoF2fwTSN.3pOJ3NKRQX11YQUYmqm2nX21p7NBWbJFkMQ45BvAWT4
 0NA2vJCRgk92sgn63IxsGuUAdvLvygjnqZiacIKXon8t3ashITbbKrrOj1Q9hzN.yk_gcMnmosPf
 YKbbRjYVBJi0UCMkVYR9I__1SW0mUCLCnO0GjMV1u0bCbNx2vW8SDRiWi89fbdtaqlb4XtoCz0v7
 VI_S9nfQZQ_rNNHjpeqnEtcoSJy45rSIlHmnJ2JKNDV9pjz3HElI1Q8ifiWeZ5LW2z0L2mqtGFoL
 g7Td9onbYgIa_V1UQEaI4wgflmHqijD_chv47y7VJdkuFRMiz45t7rbB4iob2eQ--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 651f6bac-a652-49e7-a595-49b1a9ed69f5
Message-ID: <11c2f18b-b18b-41a8-827e-11cd6e4d7dce@aol.com>
Date: Wed, 16 Dec 2026 13:28:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/5] xen/domain: add domain flag sched_ready
To: Juergen Gross <jgross@suse.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
 <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Tamas K Lengyel <tamas@tklengyel.com>, Teddy Astie <teddy.astie@vates.tech>,
 Dario Faggioli <dfaggioli@suse.com>, George Dunlap <gwd@xenproject.org>,
 xen-devel@lists.xenproject.org
References: <20261208095100.2551476-1-jgross@suse.com>
 <20261208095100.2551476-5-jgross@suse.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261208095100.2551476-5-jgross@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-33051d/1797424141-6D4D74E9-1E5836AD/0/0
X-purgate-type: clean
X-purgate-size: 334
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 10:50, Juergen Gross wrote:
> Add a new flag "sched_ready" in struct domain. It will be set after
> all vcpus have been allocated.

Do we really need a separate flag for that? Can't we have

static inline bool sched_read(const struct domain *d)
{
    return d->vcpu && d->vcpu[d->max_vcpus - 1];
}

?

Jan

