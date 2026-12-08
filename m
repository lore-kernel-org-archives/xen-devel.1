Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F17606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=s1dZ5n+s
Received: from list by lists.xenproject.org with outflank-mailman.1518480.1707222 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaw9o-0000Uz-7u; Tue, 08 Dec 2026 14:27:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518480.1707222; Tue, 08 Dec 2026 14:27:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaw9o-0000Us-5S; Tue, 08 Dec 2026 14:27:04 +0000
Received: by outflank-mailman (input) for mailman id 1518480;
 Tue, 08 Dec 2026 14:27:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xaw9n-0000Uk-Ht
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 14:27:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaw9m-005zaJ-Uy
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:27:02 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2560cfb7a000ad91@swg.vates.tech>)
 id 6b1813a8-8faa-0a2a0a5109dd-0a2a450a9648-48
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 15:27:02 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2560cfb7a000ad91@swg.vates.tech>)
 id 6b1813b6-f2d2-0a2a450a0019-b9ff1c23a111-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 15:27:02 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2560cfb7a000ad91.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 08 Dec 2026 14:27:01 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 4752281DAE;
 Tue,  8 Dec 2026 15:27:00 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=bHIMogTKwHdaA/TgppVESTkNXjizez0J2CzygkObTBA=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=s1dZ5n+sAWbRKFyTA9XE+d5kgCEXI2zaTDRoxQPnEkztDLPIxiWBY/L8TPduGQaKCm1Lh/HMa
 94jaHyBBroY1vfGCYXYf+4lUQSjz7tyPvVW0rt6qsdaF2VQ2v5x99rOVDe1dBbV2EjvLG6TaZ+P
 5q3N8AZTbMuMdRAaLZNZ4xMrLKshriVBeBhezxuPOS72b16gEmugsHVAj+K3elAOQ1aPR5u5Tuu
 KRjPqmYZfQhclxc3cg7O9RJRHh5aM09yFpNIvwQM8df9TjXRkA61jc0oAvyRYDahFnuk5UnJFbO
 b6okyZWniFGNo+oIW8kdOfAIdJbQxRMDdXIJUfVtT50w==
X-Zone-Loop: ef74d57b3216efc673783182e294bed5a766057cab35
x-campaign-type: default
x-transaction-id: d398d837-956a-44cf-baeb-382d4f8b912b
x-swg-uid: 01-9fcb45d8-6ae4-4054-986a-a59b1741268b
X-Mailer: Sweego
Message-ID:
 <1796740021.8631fc262581453bbf619ec5b2062170.1a2560cfb7a000ad91@vates.tech>
x-swg-bid: 1796740021.8631fc262581453bbf619ec5b2062170.1a2560cfb7a000ad91
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] xen/riscv: look up exception table entries by faulting
 address
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 xen-devel@lists.xenproject.org, Bruno Verachten <gounthar@gmail.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <66ec9720-8959-44ec-98b7-4f1d644ff560@gmail.com>
References: <20261203165520.163545-1-oleksii.kurochko@gmail.com>
 <1796381323.8631fc262581453bbf619ec5b2062170.1a240abaf230003875@vates.tech>
 <66ec9720-8959-44ec-98b7-4f1d644ff560@gmail.com>
Date: Tue, 08 Dec 2026 15:26:54 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796740015; l=345;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=aHMjdehv7MEsgCbV9PXrAk8juDF0M5YkM5jy+PMb6FE=;
 b=cbsKvakKyL2Qc1PgcKVMIDHKaVpV/fCPphUPEhH8zWdq84CPE04HUoCfC7/4O9+KEL/UH/uTd
 ioGB4jyNqTGC+jbCVRv9I7ZjLFWtxKEcbS5aPxwYe+wbpKCeRcgcCP/
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796740020514
X-purgate-ID: tlsNG-4011c0/1796740022-4B4D7CFC-B1C2DED2/10/73395122804
X-purgate-type: spam
X-purgate-size: 345
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-08 09:28 +0100, Oleksii Kurochko wrote:
> [ ... 29 lines skipped ... ]
> I will add:
>   Co-authored-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
I think the common way in Xen to do it (according to previous
patches) is with a Co-developed-by instead of Co-authored-by.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

