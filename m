Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFE3606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 22:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=tZiEqTOu
Received: from list by lists.xenproject.org with outflank-mailman.1550298.1723024 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhDvi-0003EY-W9; Fri, 25 Dec 2026 22:38:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1550298.1723024; Fri, 25 Dec 2026 22:38:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhDvi-0003EN-Qt; Fri, 25 Dec 2026 22:38:30 +0000
Received: by outflank-mailman (input) for mailman id 1550298;
 Fri, 25 Dec 2026 22:38:30 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2af5af39d0005097@swg.vates.tech>)
 id 1xhDvh-0003EH-A6
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 22:38:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xhDvf-001ZIp-8M
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 23:38:27 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2af5af39d0005097@swg.vates.tech>)
 id 6b2ef054-bab6-0a2a0a5309dd-0a2a4506aca2-6
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 23:38:27 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2af5af39d0005097@swg.vates.tech>)
 id 6b2ef062-3eaf-0a2a45060019-b9ff1c228d1f-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 23:38:27 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2af5af39d0005097.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 25 Dec 2026 22:38:23 +0000
Received: from [192.168.1.37] (88-167-193-111.subs.proxad.net [88.167.193.111])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id E79EC920043;
 Fri, 25 Dec 2026 22:38:21 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=i9osvCl70zmfX2cA7+nXwv7GCQBSW6zpe89sbko8/FQ=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=tZiEqTOuTF8pSujLQOYzB0TRC6qSleopo1KwmG08jb0sBZj0lQ9giYO2/8A3Nb43CLl5Q4Nlk
 Nzu6+W/0lwgth/7B7Isuy3VS54RXU/zaEL+cNSWSR/IbISrhX5UG9XCShPkMPOTUn3VPaiGqsqU
 +Hh6wor2p4vlBHyWqqWh1eDEjXmFsVDxasttONbG+IukzwDywGCzv8sU01SFa9cmABVEw9ZiT2D
 kxN24bwudt9HQ+i+K6Gq/Oy/mYiTU5SZOzeD2yTkZ0JhDmhVfbssxg4idk/wr2RpoDEah+reosZ
 0jMylFMWHHAnO3L9mkpZ2u1TooFcfARYKDx6pbYSipNw==
X-Zone-Loop: c82240f4d0fac598b6bbe38e38b7ff8cfef5fd24934e
x-campaign-type: default
x-transaction-id: 4ab5e8af-354d-404a-9bdc-38ad76eb68ef
x-swg-uid: 01-357d4009-c32f-4fda-9b71-7c159eb21542
X-Mailer: Sweego
Message-ID:
 <1798238303.8631fc262581453bbf619ec5b2062170.1a2af5af39d0005097@vates.tech>
x-swg-bid: 1798238303.8631fc262581453bbf619ec5b2062170.1a2af5af39d0005097
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] xen/riscv: default riscv,num-guest-ids to
 riscv,num-ids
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
In-Reply-To: <20261223114315.65308-1-oleksii.kurochko@gmail.com>
References: <20261223114315.65308-1-oleksii.kurochko@gmail.com>
Date: Fri, 25 Dec 2026 23:38:14 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798238296; l=739;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=yWQHk5EhCSMyZm05XBNnRfu3+W12NZ/IbYK3Q7UH93c=;
 b=z7N/pR1ZOUq+jNOWEAO95BiGnAIEsXcf4SuFU3EWsF8ohiaQTedV79WFkQZbqMcp/exZfv0ex
 7k+B8X66vsfCN8dXBBsfWHz9Ihy8cFnc4qutDs4EkJz9JailVzUhg7q
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798238302238
X-purgate-ID: tlsNG-16d1c6/1798238307-FF354099-00A6EDC4/0/0
X-purgate-type: clean
X-purgate-size: 739
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 35 lines skipped ... ]
> @@ -345,6 +340,16 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
>          return -ENOENT;
>      }
>  
> +    /*
> +     * A guest interrupt file implements as many identities as
> +     * riscv,num-guest-ids says, or as many as the S-file does if it is
> +     * absent.
> +     */
> +    if ( !dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
> +        tmp = imsic_cfg.nr_ids;

I think we should add a
BUILD_BUG_ON(GUEST_IMSIC_MAX_MSIS > IMSIC_MAX_ID), as guest_num_msis
correctness relies on that.

Other than that, it lgtm. Thanks!

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

