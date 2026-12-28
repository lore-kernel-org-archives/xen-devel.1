Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A110606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=T1zQupaE
Received: from list by lists.xenproject.org with outflank-mailman.1551745.1723528 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiBL3-0007U2-4b; Mon, 28 Dec 2026 14:04:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551745.1723528; Mon, 28 Dec 2026 14:04:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiBL3-0007Tv-0q; Mon, 28 Dec 2026 14:04:37 +0000
Received: by outflank-mailman (input) for mailman id 1551745;
 Mon, 28 Dec 2026 14:04:35 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bcf7817d0005ffa@swg.vates.tech>)
 id 1xiBL1-0007Tp-AP
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 14:04:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiBL0-007GKf-2c
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 15:04:34 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bcf7817d0005ffa@swg.vates.tech>)
 id 6b326c50-e002-0a2a0a5209dd-0a2a4509903a-30
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 15:04:34 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bcf7817d0005ffa@swg.vates.tech>)
 id 6b326c6e-be1a-0a2a45090019-b9ff1c12904f-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 15:04:32 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2bcf7817d0005ffa.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 14:04:26 +0000
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id F13C8920046;
 Mon, 28 Dec 2026 14:04:25 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=+BnUy835TrrZEayxQNVG8/vSeeG/3VMOdHPeQPboDoQ=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=T1zQupaE5I3dyIksmuZBm71slvE47qZ3VbLdEJGkZBqAzSdHPA3WoNQHNDvBhsF2bI4TazASZ
 NmHYqvbZi6cmGpQri4oWEaVWQfnGPfcj5h3G79a9uFeLkTeKQiwMRlJ4Tcb2w8ReAO6lJmNl3N6
 rjjZtRXxL9aqbtwsMB1B7Gw0PgVfUNvN9R10TZ/f+EiXefInkxLeaZh3+8wlzExIn6YAZSul+FS
 ZOqBpLH0p61Tmzjvi1VdM4cwXG8YYunUyQa8Akg2QIw0EJdwikn5sXmJrISoiSNUpDcxoJBFs91
 QARN4rcXXTppOXps+GAnF6CsTXdYyfAh+lmw0AwOB6tw==
X-Zone-Loop: 7085f4034b5a0f668223c210cdfd1fecc726cfacb589
x-campaign-type: default
x-transaction-id: d22118a3-a706-444f-8bd2-831ac9a7ba4d
x-swg-uid: 01-6e7e8ac9-9515-473c-88c2-125e7e17a3ab
X-Mailer: Sweego
Message-ID:
 <1798466666.8631fc262581453bbf619ec5b2062170.1a2bcf7817d0005ffa@vates.tech>
x-swg-bid: 1798466666.8631fc262581453bbf619ec5b2062170.1a2bcf7817d0005ffa
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 01/39] xen/riscv: don't advertise IDC structures in
 the vAPLIC DT node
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
In-Reply-To: <cf3ceb7499c6a4ae9c606d3aa60d30a327c7c55b.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <cf3ceb7499c6a4ae9c606d3aa60d30a327c7c55b.1798106449.git.oleksii.kurochko@gmail.com>
Date: Mon, 28 Dec 2026 15:04:19 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798466660; l=1822;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=sOsUvYzEqc4LG5k8Ph899sTTIB34na88RwSUOlaE/kY=;
 b=0vGWYoyeJMV9PZOURrhu/6OHLznHeTAYAxCTpM9VeUxTfBgl3jlplPbQQdzOc9t3IzuktcEw0
 Saykm+aE2ucCkfLvlGm4iBtMYlS7jyX8TydhEczyMgHtkKg9WCKNEiZ
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798466666188
X-purgate-ID: tlsNG-bad1c0/1798466673-3BED6034-80B42901/0/0
X-purgate-type: clean
X-purgate-size: 1822
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> vaplic_make_domu_dt_node() sizes the reg property of the guest's APLIC
> node as APLIC_SIZE(d->max_vcpus), i.e. with an IDC structure per vCPU.
> IDC structures are used only in direct delivery mode, which vAPLIC in't
> planned to be supported: it is to emulate MSI delivery mode only, so the
Typo: which vAPLIC isn't planned to support.

> interrupt domain of a guest holds none, and the region the guest is told
> about is larger than the one there is.
> 
> Advertise APLIC_SIZE(0), the domain control region alone, and rename
> the parameter of APLIC_SIZE() to nr_idcs, as it is the number of IDC
> structures rather than of CPUs. Drop the BUILD_BUG_ON() checking that
> the size fits in a cell, as APLIC_SIZE(0) is a constant.
> 
> Fixes: 3ecc6da8d633 ("xen/riscv: create APLIC DT node for guest domains")
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Nit: overall reword suggestion:

    vaplic_make_domu_dt_node() sizes the reg property of the guest's APLIC
    node as APLIC_SIZE(d->max_vcpus), i.e. with one IDC structure per vCPU.
    IDC structures are used only in direct delivery mode, whereas vAPLIC
    emulates only MSI delivery mode and isn't planned to support direct mode.
    The guest's interrupt domain therefore has no IDC structures, and the
    region advertised to the guest is larger than the one actually emulated.

    Advertise only the domain control region, i.e. APLIC_SIZE(0). Rename the
    parameter of APLIC_SIZE() to nr_idcs, as it counts IDC structures, not
    vCPUs. Drop the BUILD_BUG_ON() checking that the size fits in a cell, as
    APLIC_SIZE(0) is a small constant which always does.

Except that, it lgtm. Thanks!
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

