Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD68D606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=jYwUs+fL
Received: from list by lists.xenproject.org with outflank-mailman.1514393.1705469 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTpp-0002zh-6d; Fri, 04 Dec 2026 14:00:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514393.1705469; Fri, 04 Dec 2026 14:00:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTpp-0002za-26; Fri, 04 Dec 2026 14:00:25 +0000
Received: by outflank-mailman (input) for mailman id 1514393;
 Fri, 04 Dec 2026 14:00:23 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@swg.vates.tech>)
 id 1xZTpn-0002zU-Nw
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 14:00:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZTpm-00256h-QK
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 15:00:22 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@swg.vates.tech>)
 id 6b12c773-2eae-0a2a0a5409dd-0a2a450890d8-20
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:00:22 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@swg.vates.tech>)
 id 6b12c776-f659-0a2a45080019-b9ff1c228957-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:00:22 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2415b17da000feca.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 14:00:18 +0000
Received: from julian.home (82-67-211-29.subs.proxad.net [82.67.211.29])
 (Authenticated sender: julian.vetter@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 84AF282AB7;
 Fri,  4 Dec 2026 15:00:17 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=hlGC9xOEkhbw3agPqE5+/8gnFJtsVzH1e6OMsRNdNe4=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:feedback-id;
 b=jYwUs+fLt8LnxKNp/0l77EZVLfKtYzps8317hGGXak//cdYBFwwKO3AA4ins6JxaLQ7i/E8b/
 palMrPMR90wTqKQgSIF1//eXvnXGde78n90hE4GYlvKlnxSq6VadunSjtVhrZ895VolEb7I04Mo
 aZHKOe4KWngL+tsJCSVO6Uqrv1qSbsgA6gXQ/hOHHGTMnB+SAsVsfgU0VirXociJuHVX556/mL8
 itkEvuhiV5nem8Li07GX9q8qXmT1Fj35kKDQaEfc31KUHXpoIJZKIiTIwWu9NtwUtddp3iHh5EV
 ecFTUwN56ERQvaFbq8WclrvPbF3RkK+A3ua/TGMVUixw==
X-Zone-Loop: d61d832e2584e924bae12f5533a3465aed2194f2aa4c
x-campaign-type: default
x-transaction-id: 7c658ed9-382a-464a-8fb5-c03e8204da6b
x-swg-uid: 01-7e18cace-a069-47e2-8c21-04b26ce3b6aa
X-Mailer: Sweego
Message-ID:
 <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
x-swg-bid: 1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Julian Vetter <julian.vetter@vates.tech>
To: Andrew Cooper <andrew.cooper3@citrix.com>,
	xen-devel@lists.xenproject.org
Cc: Doug Goldstein <cardoe@cardoe.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Andrii Sultanov <andriy.sultanov@vates.tech>,
	Guillaume Thouvenin <guillaume.thouvenin@vates.tech>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Julian Vetter <julian.vetter@vates.tech>
Subject: [PATCH v2 0/9] tools/ocaml: check the Xenctrl bindings, and run tools/tests on Arm hardware
Date: Fri,  4 Dec 2026 15:00:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.3d6.668d191de7366218.1a2415b1522.ed3b9f5b8edbdfd7=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796392817955
X-purgate-ID: tlsNG-c1860d/1796392822-D755C87B-BBC5174D/0/0
X-purgate-type: clean
X-purgate-size: 2220
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.3d6.668d191de7366218.1a2415b1522.ed3b9f5b8edbdfd7=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello Andrew,
thanks a lot for the review of v1, and for the suggestion to run
tools/tests/* on the Xilinx board=2E I have extended the patchset to run
those tests on the Xilinx board and as you suggested have split the
first patch into 3=2E

Regarding your question on ~size and ~nr=2E Yes, they have to be adapted
by hand whenever xenctrl=2Emli and the stubs change=2E The checks compare
against fixed numbers=2E But if the stub is changed but the test
isn't, or the other way round, the test fails and prints what it found
and what it expected (tag and size)=2E

Signed-off-by: Julian Vetter <julian=2Evetter@vates=2Etech>
---
Changes in v2:
- As suggested by Andrew split v1 patch into three parts (test
  infrastructure, physinfo, and domaininfo)
- Open Xenctrl, to remove the Xenctrl=2E prefixes
- Patch 4: Destroy domain without Fun=2Eprotect (needs OCaml >=3D 4=2E08)
- New patches 5-9, running tools/tests/* on the Xilinx board=2E
---
Julian Vetter (9):
  tools/ocaml: add block checks to the bindings test
  tools/ocaml: check physinfo in the bindings test
  tools/ocaml: check domain_getinfolist in the bindings test
  tools/ocaml: check domain_create in the bindings test
  automation: use a case statement for the Xilinx arm64 test variants
  automation: allow run-tools-tests to exclude tests
  automation: make the domU of the Xilinx arm64 test optional
  automation: add a tools-tests variant to the Xilinx arm64 script
  automation: run tools/tests on the Xilinx arm64 hardware

 automation/gitlab-ci/test=2Eyaml                |  12 +
 automation/scripts/run-tools-tests            |  23 +-
 =2E=2E=2E/scripts/xilinx-smoke-dom0less-arm64=2Esh    | 141 +++++++---
 tools/ocaml/tests/bindings/main=2Eml            | 247 +++++++++++++++++-
 4 files changed, 383 insertions(+), 40 deletions(-)

--=20
2=2E53=2E0



-- 
Julian Vetter | Vates Hypervisor & Kernel Developer

XCP-ng & Xen Orch=
estra - Vates solutions

web: https://vates=2Etech
---=Part.3d6.668d191de7366218.1a2415b1522.ed3b9f5b8edbdfd7=---

