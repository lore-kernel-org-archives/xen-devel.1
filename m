Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7041606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=IJqRKBVn
Received: from list by lists.xenproject.org with outflank-mailman.1551653.1723423 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8AJ-00012O-Gq; Mon, 28 Dec 2026 10:41:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551653.1723423; Mon, 28 Dec 2026 10:41:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8AJ-00011y-B9; Mon, 28 Dec 2026 10:41:19 +0000
Received: by outflank-mailman (input) for mailman id 1551653;
 Mon, 28 Dec 2026 10:41:17 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d574e0005ffa@swg.vates.tech>)
 id 1xi8AH-0000sj-Q8
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 10:41:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi8AH-00746G-76
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 11:41:17 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d574e0005ffa@swg.vates.tech>)
 id 6b323cba-2eae-0a2a0a5409dd-0a2a4504d6a0-32
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:17 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d574e0005ffa@swg.vates.tech>)
 id 6b323cc9-b57f-0a2a45040019-b9ff1c12b499-4
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:17 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2bc3d574e0005ffa.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 10:41:06 +0000
Received: from leducb.tail4c4a28.ts.net
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id C1E55920043;
 Mon, 28 Dec 2026 10:41:05 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=pT1Z3EhlfMDCXUl/1jX9ynkdfwjj1Cdp1hRb7aUn1uo=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=IJqRKBVnbPI52nKNVPsBKqON/PofwJFfBdfI1pKcMejVeyE803+bYCLXbEbxbH+ZS2zFOzsXA
 o09wX8hzzmpAhwrF6WWVtWFedqk8P1bmv46Gi1vnMGzsDkOn9YwyOvxVfbc2i5eM0S21P8P5OIn
 V/1yrICvvoOT/wX9A9Hq+utQfCj9ACU+HAdeNs3wm3cc2ZFsEGFnvxgwe6ZAe65ct27A13h2FRZ
 XR8u8SjXM8uC8owavyAzhjUM6qe2JIIvZQiYLeoz+F19NGMdd5oN/1nl4u+Tm1km6kEQJUrwH+X
 SXX3roDUVqX3IsXgs787Mznbm0LOb/OyqcagIERo1cTA==
X-Zone-Loop: 9644fc03d98e099464b0c1b83ac3d3daf9b19d4924da
x-campaign-type: default
x-transaction-id: 0646d320-5564-4be8-9ea1-8bf07ded77e4
x-swg-uid: 01-4de64ea6-c535-434a-bbc4-1e96159f7fe5
X-Mailer: Sweego
Message-ID:
 <1798454466.8631fc262581453bbf619ec5b2062170.1a2bc3d574e0005ffa@vates.tech>
x-swg-bid: 1798454466.8631fc262581453bbf619ec5b2062170.1a2bc3d574e0005ffa
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Alistair Francis <alistair.francis@wdc.com>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>
Subject: [XTF][PATCH v2 8/8] MAINTAINERS: add a MAINTAINERS file
Date: Mon, 28 Dec 2026 11:40:54 +0100
In-Reply-To: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
References: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798454084; l=6951; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=bd6VrNJmBr43hM4E5HXb+EkiHOdN+oPM6h5YkN1Mijw=; b=E6sdd4ZdoSh2+osQ1OmXOT65EKFW5Y6Z9pQU43hzbov8lfP3YfmvXLdpPxSFaA1QeejvsazS8 oA1c+BgD9T1CW9FpOowXsGKy1UjWkR6mSExBXHzx34EEX5ARoNo9LBA
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798454465995
X-purgate-ID: tlsNG-ebf023/1798454477-C1ED6B50-F57E643D/0/0
X-purgate-type: clean
X-purgate-size: 6953
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Andrew Cooper maintains the whole tree, which has so far been x86 only. Now
that XTF gains RISC-V support, reviews of the RISC-V specific files should
not all fall only on him.

Introduce a MAINTAINERS file, derived from Xen's with the guidelines and
the check-in policy simplified to suit XTF, to document who looks after
what. Keep Andrew as the maintainer of the whole tree, and add myself as a
co-maintainer of the RISC-V specific files and as a reviewer of the CI.

Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Oleksii, would you like to be listed as a reviewer (R:) of the RISC-V
entry?
---
Changes in v2:
- Replace the GitHub CODEOWNERS file, which only works for owners with
  write access to the repository, with a MAINTAINERS file. This also
  matches what Xen does.
- Drop Hiago's Reviewed-by because of the above changes.
---
 MAINTAINERS | 146 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 146 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
new file mode 100644
index 0000000..e82fcde
--- /dev/null
+++ b/MAINTAINERS
@@ -0,0 +1,146 @@
+
+	List of maintainers and how to submit changes
+	=============================================
+
+This file is derived from Xen's MAINTAINERS file, with the guidelines and
+check-in policy simplified to suit XTF.
+
+Please try to follow the guidelines below.  This will make things
+easier on the maintainers.  Not all of these guidelines matter for every
+trivial patch so apply some common sense.
+
+1.	Always _test_ your changes, however small, by running the affected
+	tests under Xen.
+
+2.	Make sure your changes compile correctly in multiple
+	configurations. For example, x86 and RISC-V, with both GCC and
+	Clang.
+
+3.	Make your changes available to the relevant maintainers in the
+	list, either as a patch or as a GitHub pull request against
+	https://github.com/andyhhp/xtf. Be prepared to get your changes
+	sent back with seemingly silly requests about formatting and
+	variable names.  These aren't as silly as they seem. One job the
+	maintainers do is to keep things looking the same. See CODING_STYLE.
+
+	PLEASE remember that submissions must be made under the terms
+	of the "Developer's Certificate of Origin" (DCO) and should include
+	a Signed-off-by: line.
+
+4.	Make sure you have the right to send any changes you make. If you
+	do changes at work you may find your employer owns the patch
+	not you.
+
+5.	Happy hacking.
+
+
+Descriptions of section entries:
+
+	M: Maintainer: FullName <address@domain>
+	   Maintainers should be CCed on patches.  At least one of them
+	   needs to approve changes to the covered files.
+	R: Designated reviewer: FullName <address@domain>
+	   Reviewers should be CCed on patches.  However, they do not
+	   have a formal governance role, and are listed here
+	   simply because of their own request.
+	S: Status, one of the following:
+	   Supported:	Someone is actually paid to look after this.
+	   Maintained:	Someone actually looks after it.
+	   Odd Fixes:	It has a maintainer but they don't have time to do
+			much other than throw the odd patch in.
+	   Orphan:	No current maintainer [but maybe you could take the
+			role as you write your new code].
+	F: Files and directories with wildcard patterns.
+	   A trailing slash includes all files and subdirectory files.
+	   F:	arch/x86/	all files in and below arch/x86
+	   F:	arch/x86/*	all files in arch/x86, but not below
+	   One pattern per line.  Multiple F: lines acceptable.
+
+
+	Check-in policy
+	===============
+
+In order for a patch to be checked in, in general, several conditions
+must be met:
+
+1. In order to get a change to a given file committed, it must have
+   the approval of at least one maintainer of that file.
+
+   A patch of course needs Acks from the maintainers of each file that
+   it changes; so a patch which changes arch/riscv/setup.c and
+   common/setup.c would require an Ack from each of the two sets of
+   maintainers.
+
+   See below for rules on nested maintainership.
+
+2. Each change must have appropriate approval from someone other than
+   the person who wrote it.  This can be either:
+
+  a. An Acked-by from a maintainer of the code being touched (a
+     co-maintainer if available, or a more general level maintainer if
+     not available; see the section on nested maintainership)
+
+  b. A Reviewed-by by anyone of suitable stature in the community
+
+3. Sufficient time must have been given for anyone to respond.  This
+   depends in large part upon the urgency and nature of the patch.
+   For a straightforward uncontroversial patch, a day or two may be
+   sufficient; for a controversial patch, a week or two may be better.
+
+4. There must be no "open" objections.
+
+In a case where one person submits a patch and a maintainer gives an
+Ack, the Ack stands in for both the approval requirement (#1) and the
+Acked-by-non-submitter requirement (#2).
+
+In a case where a maintainer themselves submits a patch, the
+Signed-off-by meets the approval requirement (#1); so a Review
+from anyone in the community suffices for requirement #2.
+
+       The meaning of nesting
+       ======================
+
+Some maintainership areas are "nested": for example, there is an entry
+for arch/riscv, and there is a section at the end called "THE REST"
+which covers the whole tree.  The meaning of nesting is that:
+
+1. Under normal circumstances, the Ack of the most specific maintainer
+is both necessary and sufficient to get a change to a given file
+committed.  So a change to arch/riscv/setup.c requires the Ack of a
+RISCV maintainer for that part of the patch.
+
+2. In unusual circumstances, a more general maintainer's Ack can stand
+in for or even overrule a specific maintainer's Ack.  Unusual
+circumstances might include:
+ - The patch is fixing a high-priority issue causing immediate pain,
+ and the more specific maintainer is not available.
+ - The more specific maintainer has not responded either to the
+ original patch, nor to "pings", within a reasonable amount of time.
+ - The more general maintainer wants to overrule the more specific
+ maintainer on some issue. (This should be exceptional.)
+
+
+Maintainers List (try to look for most precise areas first)
+
+		-----------------------------------
+
+Continuous Integration (CI)
+M:	Andrew Cooper <andrew.cooper3@citrix.com>
+R:	Baptiste Le Duc <baptiste.le-duc@vates.tech>
+S:	Maintained
+F:	.github/
+
+RISCV
+M:	Andrew Cooper <andrew.cooper3@citrix.com>
+M:	Baptiste Le Duc <baptiste.le-duc@vates.tech>
+S:	Supported
+F:	arch/riscv/
+F:	build/riscv/
+F:	config/default-riscv.cfg.in
+F:	tests/stubriscv/
+
+THE REST
+M:	Andrew Cooper <andrew.cooper3@citrix.com>
+S:	Maintained
+F:	*
+F:	*/

-- 
2.56.1


