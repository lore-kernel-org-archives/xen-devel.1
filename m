Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1543606A682
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=JcYbt1Lp
Received: from list by lists.xenproject.org with outflank-mailman.1552227.1723899 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xialM-0000t5-ME; Tue, 29 Dec 2026 17:13:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552227.1723899; Tue, 29 Dec 2026 17:13:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xialM-0000sy-Jg; Tue, 29 Dec 2026 17:13:28 +0000
Received: by outflank-mailman (input) for mailman id 1552227;
 Tue, 29 Dec 2026 17:13:28 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c2cad7ea000ce5a@swg.vates.tech>)
 id 1xialM-0000rh-4E
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 17:13:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xialL-00AN21-22
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 18:13:27 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c2cad7ea000ce5a@swg.vates.tech>)
 id 6b33e9fa-02d0-0a2a0a5309dd-0a2a4505d266-38
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 18:13:27 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c2cad7ea000ce5a@swg.vates.tech>)
 id 6b33ea36-6ecc-0a2a45050019-b9ff1c228f9f-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 18:13:26 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2c2cad7ea000ce5a.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 17:13:23 +0000
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 3C77692003E;
 Tue, 29 Dec 2026 17:13:22 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=N4Uhtb9eK9VkYmPXrYImVovOurLGAlXUc3C1EVvPQok=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=JcYbt1LpatHwZeQ0mIqqDaIspp4HmYwLih3GuycmPnXUCYjac9TEAT/cIU/3WGMs7HQvoL8XI
 r0cByxDyymQGP0UIjosbigqv2gMeQ775/7n4LWtfnwW5AjiqJxfUmNbvGdx7rlNxgcN1cDR+oLN
 hkcSQxJbt3TF0k7e4o0DPqfvuMR/nn4N18j6yX0uU1Oy25cKCAI/0nqvFqfrPhBzHI2Qkg1yR8r
 e2kXhRwli/eMIGvnE9wiOvC7Qs7NMFWVetuZd0iMJ9JUq7tZJzxRO7J2qsnS4v1Av1on2EE1RVA
 N4/NlMfr6HL34pqCbSZvX5tMwq5LAEWjwKLnM/oaa0ig==
X-Zone-Loop: f93f223622e3d8fa4deed1074858220519912ec80783
x-campaign-type: default
x-transaction-id: 064aa82d-d693-4062-b4c7-14e044a4e292
x-swg-uid: 01-d04883ea-247f-4a41-9d8a-ddcc0f50c812
X-Mailer: Sweego
Message-ID:
 <1798564403.8631fc262581453bbf619ec5b2062170.1a2c2cad7ea000ce5a@vates.tech>
x-swg-bid: 1798564403.8631fc262581453bbf619ec5b2062170.1a2c2cad7ea000ce5a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 05/39] xen/riscv: leave the h/w source of an IRQ
 routed to a guest inactive
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <fd87cebdd1515a58910f8ccfbeb9d1a3a337d34a.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <fd87cebdd1515a58910f8ccfbeb9d1a3a337d34a.1798106449.git.oleksii.kurochko@gmail.com>
Date: Tue, 29 Dec 2026 18:13:15 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798564396; l=798;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=cqxAWlDvDeZIjpgv08CFFicJLTKBhADWNm2J6UBu6P8=;
 b=M6pXBY+Ast+VgTM5Oq/M03mC3wtXA5obAguP9YkgOab8/xPPaWKC3Xp2mvsKTZtaZoLUiDMHo
 OVdiuPcsz1lDaYOz8JW6jfomCmk5miM2cgKfNCupLqdhnkw5LUCyXJZ
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798564402441
X-purgate-ID: tlsNG-c201ff/1798564407-86F430FD-29DD1942/0/0
X-purgate-type: clean
X-purgate-size: 798
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 24 Dec 2026 17:12:39 +0100, Oleksii Kurochko <oleksii.kurochko@gmail.com> wrote:
> When Xen routes an IRQ to a guest, intc_route_irq_to_guest() sets its
> h/w source to the trigger type given by the host DT. Yet, until the
> guest configures the source, it should be in its reset state, Inactive,
> so that no unexpected interrupt is raised. Such an interrupt could also
> come from the stale state an earlier domain left in the h/w source, as
> nothing resets it when the IRQ is released. The guest then configures
> the source itself, as vAPLIC passes the guest's writes to sourcecfg[]
> through to the h/w, overwriting what Xen wrote at routing time.
> 
> [...]

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

