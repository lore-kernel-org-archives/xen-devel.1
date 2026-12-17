Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566BB606C266
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=NtB94COX
Received: from list by lists.xenproject.org with outflank-mailman.1537672.1717116 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeE41-0005Am-Uk; Thu, 17 Dec 2026 16:10:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537672.1717116; Thu, 17 Dec 2026 16:10:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeE41-0005Ae-RU; Thu, 17 Dec 2026 16:10:41 +0000
Received: by outflank-mailman (input) for mailman id 1537672;
 Thu, 17 Dec 2026 16:10:41 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284c514cc000b29b@swg.vates.tech>)
 id 1xeE41-000590-95
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 16:10:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeE40-00Ekne-M2
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 17:10:40 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284c514cc000b29b@swg.vates.tech>)
 id 6b240979-e002-0a2a0a5209dd-0a2a4509aa20-26
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:10:40 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284c514cc000b29b@swg.vates.tech>)
 id 6b240980-be1a-0a2a45090019-b9ff1c129539-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:10:40 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a284c514cc000b29b.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 16:10:38 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 4B3259201DA;
 Thu, 17 Dec 2026 16:10:37 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=YSqtE1bubZh9e+6JONNabFIb5ovf87PmMZMEvj9NcdQ=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=NtB94COXvXfY4ji9prBi+3zOMCSZxeqoaXNMXiDHd8gjO22+Y0sAOzmxUUv+cLYaIaj7aJGQD
 ESaroPFqMo2WXI9nsFpe+tMQflhA+Kt8PaJOuUWqaAu9Rrt+JNAJ0cMcogU4X0aRJkceM9uiJBo
 +hj5QVcMb+Z+ylLuGxHgEphtoU09aQIpdvtbrcnMNhfKOKML+9HgYKw04tPGCqRoo4e8Fs15clZ
 Vf2YnOJezyArtxMEU008PVlFRq690qNbENMbcX0DhAywF6XXL+aOYoKx9sfunmdyTxKt0hID0P1
 ExiaMssFbrQ0euxw0oIZ9tNgQsKJS3keegT+XNXjRBJw==
X-Zone-Loop: 64e7fda90fac414624bf45e0e0857922326928156210
x-campaign-type: default
x-transaction-id: b608e7b4-d941-4b3f-932a-c40d9daf54d0
x-swg-uid: 01-d4c998e3-d860-4736-a58d-c64514166bb3
X-Mailer: Sweego
Message-ID:
 <1797523838.8631fc262581453bbf619ec5b2062170.1a284c514cc000b29b@vates.tech>
x-swg-bid: 1797523838.8631fc262581453bbf619ec5b2062170.1a284c514cc000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 32/42] xen/riscv: remap interrupts to new IMSIC
 VS-file
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
 Romain Caritey <Romain.Caritey@microchip.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <cd42546d29e683f0aa0cab44f0ec5622f48075c0.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <cd42546d29e683f0aa0cab44f0ec5622f48075c0.1794562488.git.oleksii.kurochko@gmail.com>
Date: Thu, 17 Dec 2026 17:10:30 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523832; l=1446;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=npwMNabp6jxWZrq4tUMhtqEBIIGlJwO07BFu06zczMM=;
 b=zLfPW4bKcSFgZRmC1wube8cxVN/pHF3A8vSpEAM2qGvaYwaBX9ZndSOCEWEXkEFgPk/MkIjgu
 QCUBtsLXD8AC75s758bTjcFgF7JRMOR9rwArLb/HIRxdqfqDLkqqbtH
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797523837525
X-purgate-ID: tlsNG-bad1c0/1797523840-3B8D1034-579C5697/0/0
X-purgate-type: clean
X-purgate-size: 1446
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 191 lines skipped ... ]
> +    /* Zero-out, map and start to use the new IMSIC VS-file */
> +    vsfile_data.hgei = imsic_vsfile_acquire(v);
> +    if ( !vsfile_data.hgei )

Based on imsic_vsfile_acquire(), the domain gets crashed
(domain_crash()) if this branch is taken. However, hstatus.VGEIN still
holds the old file's number, let's say N, which may not have been
properly released.

domain_crash() just marks the vCPU as crashed but, as we don't have a
toolstack yet, we re-enter the guest, and as hstatus targets the pCPU we
are running on, it targets interrupt file N of the new pCPU, which could
be the file of another domain. Therefore, to avoid that, we might want
to set VGEIN to a safe value like 0 to target Xen's own file, which is
harmless.

Another option would be to make sure a crashed vCPU can't re-enter the
guest, with a panic() in imsic_vsfile_acquire() instead of
domain_crash().

> [ ... 25 lines skipped ... ]
>  /*
>   * Make the h/w guest interrupt file of @v belong to the pCPU @v runs on.
>   *
> @@ -1101,9 +1188,17 @@ static bool imsic_vsfile_needs_move(const struct vcpu *v)
>  void imsic_migrate_vcpu(struct vcpu *v)
>  {
>      ASSERT(v == current);
> +    ASSERT(!local_irq_is_enabled());

Nit: it could be worth explaining in the docstring why this precondition
exists, as it is not trivial as far as I'm concerned.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

