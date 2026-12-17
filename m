Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE922606A323
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=oIrBgMxG
Received: from list by lists.xenproject.org with outflank-mailman.1537528.1717046 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeDLQ-0000fx-6N; Thu, 17 Dec 2026 15:24:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537528.1717046; Thu, 17 Dec 2026 15:24:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeDLQ-0000fq-2K; Thu, 17 Dec 2026 15:24:36 +0000
Received: by outflank-mailman (input) for mailman id 1537528;
 Thu, 17 Dec 2026 15:24:34 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2849adbf1000b29b@swg.vates.tech>)
 id 1xeDLN-0000fk-VG
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 15:24:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeDLN-006qnK-BF
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 16:24:33 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2849adbf1000b29b@swg.vates.tech>)
 id 6b23feac-8faa-0a2a0a5109dd-0a2a4506887a-28
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 16:24:33 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2849adbf1000b29b@swg.vates.tech>)
 id 6b23feb0-195a-0a2a45060019-b9ff1c239e93-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 16:24:32 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2849adbf1000b29b.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 15:24:31 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 1736D9201DA;
 Thu, 17 Dec 2026 15:24:30 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=prEPjVf54hPyLDLCHuMT3xmLEhXmPA8Ngswvw+1Uoig=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=oIrBgMxG3Gll50Qvv05j6yKIFQfBwEn09tYl8cIwPGCexIfP1cL98zu2OglNI9aL0t9kbR9rT
 Xr+NUQzR1PJ+drlaDYjU0ipvhFY0dPownEGTVjjYHbz8dcKWS0G4XW+oobMW2LyHZbqb+OSNawd
 k68c+o7tunuApL5V2lMo7JvFpzN0J/iLlgRAdmmqET5+l63eQSsNtSQp/gAnO0BfamET0vCWatc
 oSZ9EcX3iOKN9xeknp0skzkbtoZD35JdwrGaPPmsCtQawoE3t0RB7FJo62RQU6VX5ncuwlEmTYV
 ZvbxX+5SazAea6kSxLsRWIGdMAP+kbu+Q5fHmt9sxG/Q==
X-Zone-Loop: 94effdcb8616cecbfc1005e72c0814cc45338c2b70b6
x-campaign-type: default
x-transaction-id: 36123d88-49ef-4c22-ae56-b92712371487
x-swg-uid: 01-0557466e-abda-4d22-9aae-ae4b0b19de2a
X-Mailer: Sweego
Message-ID:
 <1797521071.8631fc262581453bbf619ec5b2062170.1a2849adbf1000b29b@vates.tech>
x-swg-bid: 1797521071.8631fc262581453bbf619ec5b2062170.1a2849adbf1000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 31/42] xen/riscv: introduce imsic_migrate_vcpu()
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
In-Reply-To: <9fc0a0e78859f22b93b2ed222c684425733676fd.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <9fc0a0e78859f22b93b2ed222c684425733676fd.1794562488.git.oleksii.kurochko@gmail.com>
Date: Thu, 17 Dec 2026 16:24:21 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797521064; l=1954;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=VvQIMpTikoW+ROMcL3Y+IG2t6FezQdlPvH5iyT+nyUI=;
 b=zt0OvL8rEq9iUutHFmOwx7tpbTJQnEvmQy/vGs1WkmHm76Epf+hC0CWYQUkphqD1bw1WvpRvZ
 0jb+cMZe8UAB2HGGmBl/XJKFIpkyM6X8fwIVL9L/AOhgPnUTACWmd0G
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797521070315
X-purgate-ID: tlsNG-16d1c6/1797521073-FC60277B-80C7D36F/0/0
X-purgate-type: clean
X-purgate-size: 1954
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 10 lines skipped ... ]
> The function has to be called by the vCPU itself, right before it
> enters the guest: as long as a vCPU runs on a pCPU, it can neither run
> on nor be moved to any other one, so its file can't be in use elsewhere

I first read "as long as a vCPU runs on a pCPU, it can neither run on nor
be moved to any other one" as saying that vCPUs can't be migrated at
all, which is the opposite of what the series does. What I think is
meant is that the scheduler moves a vCPU only while it is descheduled,
so the file is moved during a window in which nothing else can touch
it. Could this be made explicit? Something like:

  The function has to be called by the vCPU itself, right before it
  enters the guest. The scheduler moves a vCPU to another pCPU only
  while the vCPU is descheduled. Once it is current, it can neither run
  elsewhere nor be moved, which makes it the right moment to move its
  file.

The same applies ...

> [ ... 59 lines skipped ... ]
> +/*
> + * Make the h/w guest interrupt file of @v belong to the pCPU @v runs on.
> + *
> + * Has to be called by @v itself (see the ASSERT() below), right before it
> + * enters the guest: as long as @v runs on this pCPU, it can neither run on
> + * nor be moved to another one, so its file can't be in use elsewhere while
> + * it is moved.
> + */

... here.

> [ ... 9 lines skipped ... ]
> diff --git a/xen/arch/riscv/include/asm/imsic.h b/xen/arch/riscv/include/asm/imsic.h
> index 1f3ccfbccd..f7e537be29 100644
> --- a/xen/arch/riscv/include/asm/imsic.h
> +++ b/xen/arch/riscv/include/asm/imsic.h
> @@ -133,4 +133,6 @@ int imsic_map_guest_file(struct vcpu *v, unsigned int vsfile_id);
>  
>  void imsic_vsfile_attach(struct vcpu *v);
>  
> +void imsic_migrate_vcpu(struct vcpu *v);
> +

Except that:

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

