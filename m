Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46967606A680
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=DQcTHMEo
Received: from list by lists.xenproject.org with outflank-mailman.1514512.1705559 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZUeY-0008Ug-W7; Fri, 04 Dec 2026 14:52:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514512.1705559; Fri, 04 Dec 2026 14:52:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZUeY-0008UZ-Sr; Fri, 04 Dec 2026 14:52:50 +0000
Received: by outflank-mailman (input) for mailman id 1514512;
 Fri, 04 Dec 2026 14:52:49 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2418b1a65000feca@swg.vates.tech>)
 id 1xZUeX-0008UT-AZ
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 14:52:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZUeW-008K0Y-E7
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 15:52:48 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2418b1a65000feca@swg.vates.tech>)
 id 6b12d3c0-8faa-0a2a0a5109dd-0a2a4504acfe-0
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:52:48 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2418b1a65000feca@swg.vates.tech>)
 id 6b12d3c0-b57f-0a2a45040019-b9ff1c22a4fd-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:52:48 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2418b1a65000feca.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 14:52:45 +0000
Received: from julian.home (82-67-211-29.subs.proxad.net [82.67.211.29])
 (Authenticated sender: julian.vetter@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id B25D28343A;
 Fri,  4 Dec 2026 15:52:43 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=Sw0R0F1wluuW+wnAd19vAGmiGBG/3J0UTFdfjr71o1M=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:feedback-id;
 b=DQcTHMEoc3iHYBorYOu/9scevaaSFzKxCHy2w88F+Fdt0ZDoxt9mftADQNB5G0wtUVJlEmfi6
 Z+QaZILz7FUBdPm5/S0ueC3t5XU9C8clqOQ8XO7rVPxBaqdjS9SsSuIZLyEmihLxPdA+hvmyyG9
 7c2D9HXASmWBgWnu9n44Z2/kHbBwBd/8YkcO5lM+f85esyswD0cqaZyMGRAqGRxmC/bU18mOlUj
 SIoYcjEHKSQStxSLJyNpYnEJymn5MVg7G/gd5iVf9WsuA5S/AxJfggpKaxsqM5MOHZPxiO2inZv
 wc+qmq6Y6md2XSkXsTpFn21/XHTEHVcNSHq4bNNDrLKg==
X-Zone-Loop: 19f4ffe29d3ecaa76122ea8ad0674f200984bfb22470
x-campaign-type: default
x-transaction-id: 8d7928d7-995e-4c28-afde-78a695a631ed
x-swg-uid: 01-56e5dd60-ec3c-4786-8056-e6ea21756211
X-Mailer: Sweego
Message-ID:
 <1796395965.8631fc262581453bbf619ec5b2062170.1a2418b1a65000feca@vates.tech>
x-swg-bid: 1796395965.8631fc262581453bbf619ec5b2062170.1a2418b1a65000feca
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Julian Vetter <julian.vetter@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Community Manager <community.manager@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julian Vetter <julian.vetter@vates.tech>
Subject: [PATCH] build: drop the top-level uninstall target
Date: Fri,  4 Dec 2026 15:52:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.3e8.44b938b165c96e6a.1a2418b1766.4f51ecd747582216=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796395964262
X-purgate-ID: tlsNG-ebf023/1796395968-528C9B50-712877FE/0/0
X-purgate-type: clean
X-purgate-size: 4750
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.3e8.44b938b165c96e6a.1a2418b1766.4f51ecd747582216=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

'make uninstall' recurses into hand-written uninstall rules in every
subsystem=2E Nothing keeps them in sync with the install rules and nothing
tests them automatically, so they keep breaking, e=2Eg=2E b26ac39144
("tools/ocaml: Add an uninstall target to the bindings test")=2E

Distributions package Xen from DESTDIR and remove it with their package
manager, and the tree already has the debball and rpmball targets for the
same purpose=2E So, make 'make uninstall' print a message pointing at them=
,
and fail=2E List debball and rpmball in 'make help' instead=2E

The per-subsystem uninstall rules are no longer reachable from the
top-level Makefile, and can be removed separately=2E

Suggested-by: Andrew Cooper <andrew=2Ecooper3@citrix=2Ecom>
Signed-off-by: Julian Vetter <julian=2Evetter@vates=2Etech>
---
This follows a discussion with Andrew on the "tools/ocaml: Add an
uninstall target to the bindings test" patch, where he suggested
dropping the uninstall targets altogether, as they are in a perpetual
state of broken=2E This patch only changes the top-level Makefile=2E The
per-subsystem uninstall rules can then be removed in follow-up patches=2E

If anyone has objections, or still relies on 'make uninstall', please shou=
t
and we can work out an alternative=2E
---
 CHANGELOG=2Emd |  2 ++
 Makefile     | 34 +++++++++-------------------------
 2 files changed, 11 insertions(+), 25 deletions(-)

diff --git a/CHANGELOG=2Emd b/CHANGELOG=2Emd
index 8776bed88b=2E=2Edb6774a14f 100644
--- a/CHANGELOG=2Emd
+++ b/CHANGELOG=2Emd
@@ -21,6 +21,8 @@ The format is based on [Keep a Changelog](https://keepac=
hangelog=2Ecom/en/1=2E0=2E0/)
    - R-Car Gen5 PCI host controller support=2E
=20
 ### Removed
+ - The top-level 'make uninstall' target, as it isn't tested automaticall=
y
+   and keeps breaking=2E  Use the debball or rpmball targets instead=2E
  - On Arm:
    - XEN_DOMCTL_CONFIG_GIC_NATIVE has been removed=2E Toolstacks must now
      explicitly request GIC_V2 or GIC_V3 when creating a domain=2E
diff --git a/Makefile b/Makefile
index ea432e21b0=2E=2E0751d76c24 100644
--- a/Makefile
+++ b/Makefile
@@ -10,7 +10,6 @@ all: dist
 SUBSYSTEMS?=3Dxen tools stubdom docs
 TARGS_DIST=3D$(patsubst %, dist-%, $(SUBSYSTEMS))
 TARGS_INSTALL=3D$(patsubst %, install-%, $(SUBSYSTEMS))
-TARGS_UNINSTALL=3D$(patsubst %, uninstall-%, $(SUBSYSTEMS))
 TARGS_BUILD=3D$(patsubst %, build-%, $(SUBSYSTEMS))
 TARGS_CLEAN=3D$(patsubst %, clean-%, $(SUBSYSTEMS))
 TARGS_DISTCLEAN=3D$(patsubst %, distclean-%, $(SUBSYSTEMS))
@@ -295,38 +294,23 @@ help:
 	@echo '                          local downloaded files'
 	@echo '  subtree-force-update  - Call *-force-update on all git subtrees=
 (qemu, seabios, ovmf)'
 	@echo ''
-	@echo 'Miscellaneous targets:'
-	@echo '  uninstall             - attempt to remove installed Xen tools'
-	@echo '                          (use with extreme care!)'
-	@echo
 	@echo 'Package targets:'
+	@echo '  debball               - package a dist build as a =2Edeb, for e=
asy removal'
+	@echo '  rpmball               - package a dist build as a =2Erpm, for e=
asy removal'
 	@echo '  src-tarball-release   - make a source tarball with xen and qemu=
 tagged with a release'
 	@echo '  src-tarball           - make a source tarball with xen and qemu=
 tagged with git describe'
 	@echo
 	@echo 'Environment:'
 	@echo '  [ this documentation is sadly not complete ]'
=20
-# Use this target with extreme care!
-
-=2EPHONY: uninstall-xen
-uninstall-xen:
-	$(MAKE) -C xen uninstall
-
-=2EPHONY: uninstall-tools
-uninstall-tools:
-	$(MAKE) -C tools uninstall
-
-=2EPHONY: uninstall-stubdom
-uninstall-stubdom:
-	$(MAKE) -C stubdom uninstall
-
-=2EPHONY: uninstall-docs
-uninstall-docs:
-	$(MAKE) -C docs uninstall
-
+# 'make install' can't be reliably undone=2E Install from a package inste=
ad,
+# which the package manager can remove cleanly=2E
 =2EPHONY: uninstall
-uninstall: D=3D$(DESTDIR)
-uninstall: uninstall-tools-public-headers $(TARGS_UNINSTALL)
+uninstall:
+	@echo "'make uninstall' is not supported=2E To be able to remove Xen cle=
anly,"
+	@echo "install it from a package, e=2Eg=2E built with 'make debball' or"
+	@echo "'make rpmball', and remove it with the package manager=2E"
+	@exit 1
=20
 =2EPHONY: xenversion
 xenversion:
--=20
2=2E53=2E0



-- 
Julian Vetter | Vates Hypervisor & Kernel Developer

XCP-ng & Xen Orch=
estra - Vates solutions

web: https://vates=2Etech
---=Part.3e8.44b938b165c96e6a.1a2418b1766.4f51ecd747582216=---

