Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48239606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=JFl89Ypg
Received: from list by lists.xenproject.org with outflank-mailman.1517192.1705960 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWPx-0001UP-DD; Mon, 07 Dec 2026 10:58:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517192.1705960; Mon, 07 Dec 2026 10:58:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWPx-0001UI-9j; Mon, 07 Dec 2026 10:58:01 +0000
Received: by outflank-mailman (input) for mailman id 1517192;
 Mon, 07 Dec 2026 10:58:00 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2502736e80009f0f@swg.vates.tech>)
 id 1xaWPv-0001U8-7C
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:57:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaWPu-00FKBf-C8
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:57:58 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2502736e80009f0f@swg.vates.tech>)
 id 6b169132-8faa-0a2a0a5109dd-0a2a4504bc26-24
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:57:58 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2502736e80009f0f@swg.vates.tech>)
 id 6b169136-b57f-0a2a45040019-b9ff1c228999-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:57:58 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2502736e80009f0f.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 07 Dec 2026 10:57:56 +0000
Received: from l14.home (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id 207A4834AF;
 Mon,  7 Dec 2026 11:57:56 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=Uc2vFsgof4Q5Mm6UpP9EgiByr+x1BsjiVL/pmoUTaEk=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:feedback-id;
 b=JFl89Ypg6KYoz0vQ95paZG0GzZSjHTlVCcyWLWjTzXaIYU6uGlq8MO14RjHvD3QRBPj0knH5D
 11WfOe4oYbyd9fYHZx5l9G/lG33Ve6QpO04MTs7V8UF3HtzmfZVJzFrVrRXYYhBX7C6aF+/7pa9
 q4Es9QpRpkq8ySDqVusnBr48kCpwIJvej096sD4jnd7cRXIEXPTOx744B4ap76puGDpXWk17Xnb
 IqQ0V5o9D4BmzES2ldOoUI8qMGuktHoKSXljhWZBoyLfJGeJ5VGfNUfL9kTj7lW8IXFrkFA6H9w
 3/09GVmRRIBezUen9tVf0ROOySe/VmVWV1AVEf/OXDrQ==
X-Zone-Loop: f30ab234ef6cbbfcd723f074a64377d02474b1af5efc
x-campaign-type: default
x-transaction-id: a077e803-4516-4e9a-81a8-8330b17199c2
x-swg-uid: 01-790a54c7-db1e-4dd3-8cfa-a3fa608fd2bb
X-Mailer: Sweego
Message-ID:
 <1796641077.8631fc262581453bbf619ec5b2062170.1a2502736e80009f0f@vates.tech>
x-swg-bid: 1796641077.8631fc262581453bbf619ec5b2062170.1a2502736e80009f0f
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Anthony PERARD <anthony.perard@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Doug Goldstein <cardoe@cardoe.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [XEN PATCH] CI: Update Arch Linux iasl dependency
Date: Mon,  7 Dec 2026 11:57:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.41d.b20d79938f0f00a3.1a250273435.3c93fbe1a83d25d6=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796641076278
X-purgate-ID: tlsNG-ebf023/1796641078-C20D5B50-6E5DC74B/0/0
X-purgate-type: clean
X-purgate-size: 1197
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.41d.b20d79938f0f00a3.1a250273435.3c93fbe1a83d25d6=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Installing 'iasl' used to install the 'acpica' package, but that's not
the case anymore=2E (The "provides:iasl" have been removed=2E)

Signed-off-by: Anthony PERARD <anthony=2Eperard@vates=2Etech>
---
 automation/build/archlinux/current-x86_64=2Edockerfile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/automation/build/archlinux/current-x86_64=2Edockerfile b/auto=
mation/build/archlinux/current-x86_64=2Edockerfile
index 4449cf952c4e=2E=2E944498bed157 100644
--- a/automation/build/archlinux/current-x86_64=2Edockerfile
+++ b/automation/build/archlinux/current-x86_64=2Edockerfile
@@ -18,7 +18,7 @@ RUN <<EOF
         # libxenguest dombuilder
         lzo
         # libacpi
-        iasl
+        acpica
         # Python bindings
         python-setuptools
         # Golang bindings
--=20
Anthony PERARD



-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.41d.b20d79938f0f00a3.1a250273435.3c93fbe1a83d25d6=---

