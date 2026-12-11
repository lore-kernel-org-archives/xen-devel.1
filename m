Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6871E606A339
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=Z4FNiQnu
Received: from list by lists.xenproject.org with outflank-mailman.1523544.1710264 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxCq-00069H-Br; Fri, 11 Dec 2026 09:46:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523544.1710264; Fri, 11 Dec 2026 09:46:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxCq-00069A-9H; Fri, 11 Dec 2026 09:46:24 +0000
Received: by outflank-mailman (input) for mailman id 1523544;
 Fri, 11 Dec 2026 09:46:23 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f0851000607d@swg.vates.tech>)
 id 1xbxCp-000694-9I
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 09:46:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbxCo-005rt3-1G
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 10:46:22 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f0851000607d@swg.vates.tech>)
 id 6b1bc66a-2eae-0a2a0a5409dd-0a2a450bbb6e-20
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:46:21 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f0851000607d@swg.vates.tech>)
 id 6b1bc66d-b7e8-0a2a450b0019-b9ff1c23a3d3-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:46:21 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2647f0851000607d.00b for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 09:46:16 +0000
Received: from leducb.tail4c4a28.ts.net (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 6067081E26;
 Fri, 11 Dec 2026 10:46:15 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=K+oI8hzQxBOA9quZRadpigGqhVUJBqRyW3RjZAPaSFk=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=Z4FNiQnuvlt12by+Q9DPYA/UE/vyFN9ZC2vuAargGDEP3/64hV21ImvGNROMPgowkhPsRNBYw
 ntUkZjaSy0IXW2YpPctnXBbVlbSzq7M9uAGtmBqVlchIELfFEMrnAw47XEJUsWNqkXywFTueuik
 hsDzPLuNMaQygJ+Knq/mVFPR72OSYisCyIFpYnpw8PR6E3MOtpBn12h29jS8PNb2pQAut60LPlt
 qv9FxUi7rQ0Ow2ozpFB4Xgk/22eJMnEevgnPcEnhStkyk2nuo/19sqRwYoIgXq6Qhmrk7AOHQNX
 de18nKjMKMxHyq/87W3XlySunlnewPI7nNa37cA7zc8w==
X-Zone-Loop: 3d5328a63ec31a56d7bcd61c24e325ed69c03eb1d795
x-campaign-type: default
x-transaction-id: de8ed403-6478-4e5c-9328-5718adad698e
x-swg-uid: 01-45914d5a-1a63-428b-9181-cac3e457a830
X-Mailer: Sweego
Message-ID:
 <1796982376.8631fc262581453bbf619ec5b2062170.1a2647f0851000607d@vates.tech>
x-swg-bid: 1796982376.8631fc262581453bbf619ec5b2062170.1a2647f0851000607d
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Doug Goldstein <cardoe@cardoe.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alejandro Vallejo <alejandro.garciavallejo@amd.com>,
	Zhang Zheng <zhangzheng@iscas.ac.cn>,
	Denis Mukhin <dmukhin@ford.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
	Hiago De Franco <hfranco@baylibre.com>
Subject: [PATCH v4 1/7] MAINTAINERS: Add myself as CI reviewer
Date: Fri, 11 Dec 2026 10:46:06 +0100
In-Reply-To: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796978644; l=763; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=nWzMQ0vFaJLM8jWkvfQkSSN4BysPfZgBMuHyMFISxM4=; b=FfvyjlBrKk4SJzPf1KN/WOQWRYnEDnFqXqgubp61pnhX5lnJoGP0eNggAesfqWDNtrEkySAN3 fFshDBczncqDSAcj/33eSixyUHmjx1+IADRk61OMHMfi6hMGO2QiCmv
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796982375678
X-purgate-ID: tlsNG-42698a/1796982381-1AAD89EA-A7F6E5E4/0/0
X-purgate-type: clean
X-purgate-size: 765
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As discussed during the RISC-V weekly meeting, I would like to help with CI
reviews, as I have been working on the CI more and more.

Suggested-by: Stefano Stabellini <sstabellini@kernel.org>
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Changes in v4:
- New patch.
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index e43f650be0..926f81e2be 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -300,6 +300,7 @@ F:	CHANGELOG.md
 Continuous Integration (CI)
 M:	Doug Goldstein <cardoe@cardoe.com>
 M:	Stefano Stabellini <sstabellini@kernel.org>
+R:	Baptiste Le Duc <baptiste.le-duc@vates.tech>
 W:	https://gitlab.com/xen-project/xen
 S:	Supported
 F:	.gitlab-ci.yml

-- 
2.56.1


