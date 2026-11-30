Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A8B606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=Mas5aDeE
Received: from list by lists.xenproject.org with outflank-mailman.1507725.1700749 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2Sg-0007Yb-KC; Mon, 30 Nov 2026 14:34:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507725.1700749; Mon, 30 Nov 2026 14:34:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2Sg-0007YU-HS; Mon, 30 Nov 2026 14:34:34 +0000
Received: by outflank-mailman (input) for mailman id 1507725;
 Mon, 30 Nov 2026 14:34:33 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce0e79a0009157@swg.vates.tech>)
 id 1xY2Sf-0007YM-0p
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 14:34:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY2Se-005sYl-Ad
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 15:34:32 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce0e79a0009157@swg.vates.tech>)
 id 6b0d896c-bab6-0a2a0a5309dd-0a2a4504cc54-40
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:34:32 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce0e79a0009157@swg.vates.tech>)
 id 6b0d8977-b57f-0a2a45040019-b9ff1c239a0f-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:34:31 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a22ce0e79a0009157.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 30 Nov 2026 14:34:26 +0000
Received: from localhost.localdomain (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id A814381FA4;
 Mon, 30 Nov 2026 15:34:25 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=rBqRl/7JcsdszL1QRnmRQX1QbsO6Tb2QwLfl5yv8DwM=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:feedback-id;
 b=Mas5aDeE5VrJ5F6IrRIYqE79tFX4OB3hwgmIeO30nSrgpO6ipqIPgIKDS7SuRCKpSUjGkexyN
 pFXUJNJHHDTTi4sIWUs7D77KmhBXHHhz0wgD6jE0KNgb8bp+vv4mPwNY17qjaxX/P/GDn58Sf6K
 yBgh012bFtnGHuO5F0IiJNtvAPos+Q+SCecnrR4UaqzIMod7L4MFBqmHO3UdggkMVYlNHjz6dX8
 N6XBjgWD5Xsk0VhmypXdJmR2BGzw7O+Q4zurm6vTn37RV5qroq6fveVugbtDA2ToIDyRQXJBkmZ
 gHr34wg0fjKsOwLYrPrw+nG4iHU7BVssIanCKhocw4EA==
X-Zone-Loop: e39199d7250452933ad7de325db9e731ae93b1c4b0fe
x-campaign-type: default
x-transaction-id: 10dcbb84-6258-43cf-99b9-38b9a8b13877
x-swg-uid: 01-21c7b463-b17b-472c-b536-6d0a7f0a9099
X-Mailer: Sweego
Message-ID:
 <1796049266.8631fc262581453bbf619ec5b2062170.1a22ce0e79a0009157@vates.tech>
x-swg-bid: 1796049266.8631fc262581453bbf619ec5b2062170.1a22ce0e79a0009157
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org,
	x86@kernel.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Juergen Gross <jgross@suse.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>
Subject: [LINUX RFC PATCH 0/5] x86/xen: Basic KASLR support for Xen PV/PVH domains
Date: Mon, 30 Nov 2026 15:33:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.270.55d1b129894b7322.1a22ce0e49c.8cb396f19245dc7b=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796049265820
X-purgate-ID: tlsNG-ebf023/1796049272-52CCFB50-B323D86F/0/0
X-purgate-type: clean
X-purgate-size: 1601
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.270.55d1b129894b7322.1a22ce0e49c.8cb396f19245dc7b=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello,

Currently there is no KASLR in PV/PVH(direct-boot) guests, and in
particular not in Dom0 (where it may matters especially these current
days)=2E

The idea of this RFC series is to start having some basic KASLR
(which would be better than the current state where there is no
randomization at all)=2E

For now there is no support for randomization of the kernel base
(i=2Ee =2Etext which is another piece of work that will come later),
hence only page_offset_base, vmalloc_base and vmemmap_base are
covered at the time being=2E

CC: Juergen Gross <jgross@suse=2Ecom>
CC: Boris Ostrovsky <boris=2Eostrovsky@oracle=2Ecom>

Teddy Astie (5):
  x86/xen: Fill basic CPUID information early on PV boot
  x86/mm/kaslr: Allow memory regions to be randomized before
    setup_arch()
  x86/xen: Build the initial PV direct map at PAGE_OFFSET
  x86/xen: Support memory KASLR for PV guests
  x86/pvh: Enable memory KASLR

 arch/x86/mm/kaslr=2Ec               | 14 ++++++++++++++
 arch/x86/platform/pvh/enlighten=2Ec | 11 +++++++++++
 arch/x86/xen/enlighten_pv=2Ec       | 30 ++++++++++++++++++++++++++++++
 arch/x86/xen/mmu_pv=2Ec             | 17 +++++++++++------
 4 files changed, 66 insertions(+), 6 deletions(-)

--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.270.55d1b129894b7322.1a22ce0e49c.8cb396f19245dc7b=---

