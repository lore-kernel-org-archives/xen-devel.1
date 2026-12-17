Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 295A6606A329
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=FwCikD/D
Received: from list by lists.xenproject.org with outflank-mailman.1536914.1716708 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe92w-0007q5-Uy; Thu, 17 Dec 2026 10:49:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536914.1716708; Thu, 17 Dec 2026 10:49:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe92w-0007pt-SC; Thu, 17 Dec 2026 10:49:14 +0000
Received: by outflank-mailman (input) for mailman id 1536914;
 Thu, 17 Dec 2026 10:49:13 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2839eb7c4000b29b@swg.vates.tech>)
 id 1xe92u-0007pd-VB
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 10:49:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe92u-008JUh-48
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 11:49:12 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2839eb7c4000b29b@swg.vates.tech>)
 id 6b23be1d-bab6-0a2a0a5309dd-0a2a4505edca-36
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 11:49:12 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2839eb7c4000b29b@swg.vates.tech>)
 id 6b23be27-4cb1-0a2a45050019-b9ff1c22b499-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 11:49:11 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2839eb7c4000b29b.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 10:49:06 +0000
Received: from [100.68.94.6] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id C247D9201DA;
 Thu, 17 Dec 2026 10:49:05 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=JzB99Tt28jYFX58q1rIi7p2x6Yx2MsykE/0UL7ZLuTE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=FwCikD/Dj6OGMU8bXv6ktQ0JKGWBpe5krTOqN3S79WTKW/MOeOrfRbAs0gmabSOdeKY1xJZ/r
 q6xB89SYzzZ+iNVWEL2U2hJNgWTnZZmUfeKvjcCfmnPas7tJCsiBCK3fOctvjU5GY6ahM+BHgOB
 M0QGrXQndEtUSlrpvFg6Y86bKnT3AgWDP1C4Dnao3B3hEMO0uu29KK3N6SgdWouN5xTz+D28rt4
 30jk3qdbd/KbPpL/RNIqMOXVlZJjsX8VPBu/bq/TunwS+DiTGy1K4u/1iqGMbiaB8MYxA1FeEsw
 5/qQDhfoXWg8L3y7EjnJK+iDqDhklwptR4yj1zVW5lag==
X-Zone-Loop: 8d3c8670d26c8c1e8c38ed2cd91ec38151e7147290a6
x-campaign-type: default
x-transaction-id: 5fea8d29-3e41-48be-8345-66e462744654
x-swg-uid: 01-8f38391c-1785-4748-ba56-945f1525f333
X-Mailer: Sweego
Message-ID:
 <1797504546.8631fc262581453bbf619ec5b2062170.1a2839eb7c4000b29b@vates.tech>
x-swg-bid: 1797504546.8631fc262581453bbf619ec5b2062170.1a2839eb7c4000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 28/42] xen/riscv: introduce IMSIC h/w interrupt file
 attaching to vcpu
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 xen-devel@lists.xenproject.org, 
 Romain Caritey <Romain.Caritey@microchip.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <1f0e647f-126a-4592-982c-37d785719b8f@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <76f940e802db7ac8c4b02c3891678c3e5acb6971.1794562488.git.oleksii.kurochko@gmail.com>
 <1797432447.8631fc262581453bbf619ec5b2062170.1a27f5290aa00072f0@vates.tech>
 <1f0e647f-126a-4592-982c-37d785719b8f@gmail.com>
Date: Thu, 17 Dec 2026 11:49:00 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504540; l=970;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=bqL/pRbt6G3gsfpETDrlbZNMqPfev16zNgVsE1wbIlo=;
 b=sQEbmUmR0/ILkNUMh/enMmrig5X7M2oYExFNW+FkZkPNjezDX85JoaZzTMef0rk2wID9xxGdQ
 ebjMpdyJzsDB/oZgQousY2ORwuqRo5B5ZGqvoFdtpIWkTXMCMpDEMiX
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797504546011
X-purgate-ID: tlsNG-c201ff/1797504552-71CA82A1-8B2A6D96/0/0
X-purgate-type: clean
X-purgate-size: 970
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 16:55:32+01:00, Oleksii Kurochko wrote:
> [ ... 74 lines skipped ... ]
> I can mention this in the commit message, so that the helpers don't look
> over-engineered for a single user. I missed to mention that, sorry. I 
> think just for clearness I will add the following to post commit message:
> 
> The switch of hstatus.VGEIN to the file, and the restoring of hstatus
> and vsiselect of the vCPU running on the pCPU afterwards, are done by
> imsic_vsfile_select() and imsic_vsfile_deselect(). Their only user is
> imsic_vsfile_local_clear() for now, but the vCPU migration patches
> which follow need the same around their own accesses to an IMSIC
> VS-file, so it is kept in one place rather than open-coded in each.
> 
> ( I am not sure that it makes sense to keep in commit message, post 
> commit message is a good place IMO)
Yes post-commit message would be better place. Thanks.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

