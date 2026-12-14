Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59860606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=AKAYFoR9
Received: from list by lists.xenproject.org with outflank-mailman.1530206.1712895 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8Jb-0005cJ-4P; Mon, 14 Dec 2026 15:50:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530206.1712895; Mon, 14 Dec 2026 15:50:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8Jb-0005cC-0u; Mon, 14 Dec 2026 15:50:15 +0000
Received: by outflank-mailman (input) for mailman id 1530206;
 Mon, 14 Dec 2026 15:50:13 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@swg.vates.tech>)
 id 1xd8JZ-0005bt-Cg
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 15:50:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd8JY-00C6yJ-Hy
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:50:12 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@swg.vates.tech>)
 id 6b201030-e002-0a2a0a5209dd-0a2a450c8972-2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 16:50:12 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@swg.vates.tech>)
 id 6b201034-f479-0a2a450c0019-b9ff1c12a3fb-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 16:50:12 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2753f41b4000a182.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 15:50:09 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 98342835E9;
 Mon, 14 Dec 2026 16:50:08 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=lYZHkTOgPC19eaVY2wQrWBAB1qJHBprSFX6QPRNaqGE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:feedback-id;
 b=AKAYFoR9T6PVTZWxwIzW3wOe4cJm/mMtwYc+cRx03yVthDLSNEU6oklxty5qeaumiI3cIPpDY
 dfsjOVGGJo5uXu86Ac4Ec6GTAHdw6ZJ1VMA67Kvc/6s9mRFdUV5BwjJKXW26VJ57hxrDbUJMzlP
 U+QIP15L0Pa1kmnMq08eRvq5CayGcZTZOItl2mcHxdihRvQjv29QPW4/4jZ6OTf1C8sNFsEaxFP
 r3KfA/znFzD9nbVpfhNAS53XEnITh3Sv2YEjP+Y8BZUKUJMU3HnSpmbAQgc4iNgy5YRKaIGp2t9
 wOQI0SVOXfLqHXQ8MrPz1zWb7bybjIbpasK6IYh89tlw==
X-Zone-Loop: 6fc4a34825aeb15af08414d4472f0a31ddef2c90fe89
x-campaign-type: default
x-transaction-id: 35c79599-f39c-47ac-a491-4eb694c43f77
x-swg-uid: 01-daf55a84-ea26-47d6-b7c5-4fd5aa1ff05d
X-Mailer: Sweego
Message-ID:
 <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
x-swg-bid: 1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH 0/2] Fix wrong xcr0 observed by guests
Date: Mon, 14 Dec 2026 16:49:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.61f.1d87774d0913af0a.1a2753f3e71.97a0908372c0042b=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797263408754
X-purgate-ID: tlsNG-d25034/1797263412-51538A5B-88914547/0/0
X-purgate-type: clean
X-purgate-size: 1306
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.61f.1d87774d0913af0a.1a2753f3e71.97a0908372c0042b=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

This series fixes some issues around xcr0 handling in Xen=2E

Intel SDM and AMD APM both define xcr0=3D1 (X87) as reset values,
although Xen was incorrectly considering xcr0=3D3 (X87 | SSE) instead=2E
This can cause issues in case the guest observe this inconsistency [1]=2E

Another issue is that if the guest hasn't done xsetbv yet, the xcr0
value returned by a emulated xgetbv is 0 (as it's a sentinel value for
"xcr0 hasn't been set yet", but is actually not a architecturally
valid one)=2E

[1] https://github=2Ecom/unikraft/unikraft/pull/2020

Teddy Astie (2):
  x86: Use X86_XCR0_X87 as xcr0 reset value
  x86emul: Fix x86emul_read_xcr0 incorrectly reporting xcr0=3D0

 xen/arch/x86/domain=2Ec               | 2 +-
 xen/arch/x86/i387=2Ec                 | 8 ++++++--
 xen/arch/x86/include/asm/xstate=2Eh   | 9 +++++++++
 xen/arch/x86/x86_emulate/util-xen=2Ec | 2 +-
 4 files changed, 17 insertions(+), 4 deletions(-)

--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.61f.1d87774d0913af0a.1a2753f3e71.97a0908372c0042b=---

