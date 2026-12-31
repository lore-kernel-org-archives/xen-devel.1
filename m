Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128DF606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 13:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=E1C67gPL
Received: from list by lists.xenproject.org with outflank-mailman.1553609.1724870 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjG4F-0005Po-2a; Thu, 31 Dec 2026 13:19:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553609.1724870; Thu, 31 Dec 2026 13:19:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjG4E-0005Ph-WB; Thu, 31 Dec 2026 13:19:42 +0000
Received: by outflank-mailman (input) for mailman id 1553609;
 Thu, 31 Dec 2026 13:19:42 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc418db6000f201@swg.vates.tech>)
 id 1xjG4D-0005PW-Cz
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 13:19:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjG4C-009aU3-Q7
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 14:19:40 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc418db6000f201@swg.vates.tech>)
 id 6b365658-2eae-0a2a0a5409dd-0a2a450be86c-30
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 14:19:40 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc418db6000f201@swg.vates.tech>)
 id 6b36566b-c87a-0a2a450b0019-b9ff1c22980b-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 14:19:40 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2cc418db6000f201.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 31 Dec 2026 13:19:37 +0000
Received: from leducb.tail4c4a28.ts.net
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id A865192003E;
 Thu, 31 Dec 2026 13:19:36 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=EqRC7phnUgFNLiAr+Oy12piN+fu6wn2XacN4DiYioVA=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:feedback-id;
 b=E1C67gPLH3kDrckMkCy+2cMKtvNzWx5p11WVoO0KFcQkpc67v0o/3mzZ2TI/eaSH4eJPD8SnW
 cf1dofAmrQaKIV/fvWwOt3FW3j8Q1C3LxsFOvN5NPP62/xy9x4eIFMlXAFtwxlOJGlmRJw1Zelr
 QVNsBfcKU4RC1NxkrSwiYmLRJ00sIdtS5vFV6wRCdUBJvT5VhkOAYE2TEymeWppqcqSBa1JHWay
 ZlfAxHfrVcK+n01s6nk5Qeprjh/PueIbxeMhewSPE7zPIPHU0Rer5+T8mUUv8pVrG0lFbiLVhjq
 hrIPND6QGN1qvcV5YcFB7KmHvuOThhucitzKzDRs2rqg==
X-Zone-Loop: 2bc220f0d6942142da23f4192ab5acec1e9befec2c95
x-campaign-type: default
x-transaction-id: 35acfea5-0f96-4c99-ba99-df18623d3d3f
x-swg-uid: 01-92f42f75-37d5-4b25-b679-02680582a499
X-Mailer: Sweego
Message-ID:
 <1798723177.8631fc262581453bbf619ec5b2062170.1a2cc418db6000f201@vates.tech>
x-swg-bid: 1798723177.8631fc262581453bbf619ec5b2062170.1a2cc418db6000f201
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Alistair Francis <alistair.francis@wdc.com>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v3 0/2] xen/riscv: fix IMSIC identity counts taken from the DT
Date: Thu, 31 Dec 2026 14:19:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261231-fix-imsic-num-guest-ids-62eaf7383954
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798723106; l=1866; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=PH2NVSUeF0TNTypfcax5EmNcYqpYvwG1QSTSdxQwmjs=; b=AkdDYF9Qwo6le3KEAhmQv37n5/l5hI3FA3wtpri9kQiKsZX689/KAkU59QCFPktoVbdjYXgO8 DZOI6yVvTFXCJ07MHwxMuo49MGwmiskcn4Xm+4pXoHVzvwFUvkZkxQ/
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798723176924
X-purgate-ID: tlsNG-42698a/1798723180-F6D6864D-7D9A579D/0/0
X-purgate-type: clean
X-purgate-size: 1864
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The number of identities reported to a guest in its IMSIC node is based on
the host's IMSIC node, but a missing riscv,num-guest-ids isn't handled as
the DT binding says, and invalid values aren't rejected. A guest may thus
use identities its interrupt file doesn't implement, and never receive the
corresponding interrupts, or get a node which violates the binding.

Default riscv,num-guest-ids to riscv,num-ids when it is absent, and reject
a host node where either number isn't one the AIA spec allows, i.e. one
less than a multiple of 64, from 63 to 2047.

This series:
    1: Check that riscv,num-ids is 64 * n - 1
    2: Fix the number of IMSIC identities reported to guests

Patch 2 uses the helper added by patch 1. Patch 1 can go in on its own.

Tested by building for riscv64 and by booting Xen in QEMU, without guests,
with valid and invalid values of both properties.
---
Changes in v3:
- Baptiste took over the series from Oleksii.
- Reorder the patches: the riscv,num-ids check now comes first, so that
  patch 2 can fully validate riscv,num-guest-ids with the same helper.
- Link to v2: https://lore.kernel.org/all/cover.1798539673.git.oleksii.kurochko@gmail.com/
---
Changes in v2:
 - Patch 1: also check the range of riscv,num-guest-ids.
 - Patch 2: new.
 - Link to v1: https://lore.kernel.org/all/20261223114315.65308-1-oleksii.kurochko@gmail.com/
---
Oleksii Kurochko (2):
      xen/riscv: check that riscv,num-ids is 64 * n - 1
      xen/riscv: fix the number of IMSIC identities reported to guests

 xen/arch/riscv/imsic.c | 40 +++++++++++++++++++++++++++++++---------
 1 file changed, 31 insertions(+), 9 deletions(-)
---
base-commit: a98c766891fd47d513570b8bce8fd40cbeb1fa40
change-id: 20261231-fix-imsic-num-guest-ids-62eaf7383954

Best regards,
--  
Baptiste Le Duc <baptiste.le-duc@vates.tech>


