Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76291606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 17:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYEUoBe0
Received: from list by lists.xenproject.org with outflank-mailman.1526821.1711896 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcRBs-00051D-4G; Sat, 12 Dec 2026 17:47:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526821.1711896; Sat, 12 Dec 2026 17:47:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcRBr-000511-W6; Sat, 12 Dec 2026 17:47:23 +0000
Received: by outflank-mailman (input) for mailman id 1526821;
 Sat, 12 Dec 2026 16:15:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <devnull+kaanbusiness03.protonmail.com@kernel.org>)
 id 1xcPl7-0005mq-AE
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 16:15:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcPl6-001bDB-NI
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 17:15:40 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <devnull+kaanbusiness03.protonmail.com@kernel.org>)
 id 6b1d7325-bab6-0a2a0a5309dd-0a2a450bdaa2-6
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:15:40 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <devnull+kaanbusiness03.protonmail.com@kernel.org>)
 id 6b1d732b-b7e8-0a2a450b0019-ac6904fe913e-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:15:40 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9B9F8600CE;
 Sat, 12 Dec 2026 16:15:38 +0000 (UTC)
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D96271F00936;
 Sat, 12 Dec 2026 16:15:37 +0000 (UTC)
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 69A2D52F78;
 Sat, 12 Dec 2026 16:15:37 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="From:Date:Subject:To:Cc:Reply-To"
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797092138;
	b=GHzI+va31O/E7FusIjTHl7rtOyJtROIVrQ0/voAetMzkL36prprq1Yi51L8VW4KvDlvw
	 q5QIz1NkleEcNuylytqfIdK83jO0i2URY8I/AXmYo2FwbboNOJUB5707yvUa1c7Kmxv+r
	 Fsx8ta+FafAIa9TwvGBC7lKc35MXm7nGBqPhb6SuhugdilwMd+6S4yzfTcp7obPM8XP+m
	 zS6/GfFfS7PeRvfjCAX5pwxCjknkvy9ePXMVH0TrHoNkhA8E8vAvSxW32dX0HJfoaHBI4
	 CwGlJ3RygpTLsQM+l3Imkw02NCZ4g4/RhIZJvYU70udh4OpZxXNUFIeSxHz9kzW16GQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797092138;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q+aTIjS3XczuxyPgPP2g3ohurJp/Xzmvd/3S3abyyF8=;
	b=uqosi+NG51VoiFHMDHz/jKMYS5S02XXjPIx0ESpH71ZefvoW24IfO6+bl4GnPU+K2k7R
	 uELkswEpZcbgc2YPACNx9afYMwA17eKB6RhIEVgSMs+n4mUnDO0IvRcgWRm7gPHZyA629
	 yN/3dQ4cC98+9ZlLCtBGfXM80KLm9F6hs+HduQwbITMpp6is5cUF5NN1DUYcFFZcBhdMo
	 hPKQRh5Xxen9VjSSNSfXLFueZtPY0ddAjhFPxHXepcX6jhc/xMjCLIFlwSTFsjVNfGj5o
	 VbfAKgFVE7TQVBUInB+Wyx3lndgVSpSGABmP41Wt8qDq2vHf6Kq89CO09UZh+LWoAHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797092138;
	bh=Q+aTIjS3XczuxyPgPP2g3ohurJp/Xzmvd/3S3abyyF8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UYEUoBe0pypViMyXVYACeIe0WGNMBQCHmCEdIAn5jFDOkR8NPWbHzWFLk5vXwbbZP
	 beXV21dPPQUmj04pp7eAy0bRhG4i0E/9G+z0N221Hk25svx75uvSGXGvgmcjQHF6rl
	 jOeE/wdxOWhTqY0RV71fMf+H/XBVpjvER8XMVQ81R8j0Qo7RBxdTIzL6g7ud6431rv
	 AQnW6F7d92XUo0DU8RKecOXtCxrZ8AALkEsa6kEmfVCgc1mvi2OPh9l2AEXqM1lo1u
	 MQ45auXfAHJmOnQfqvX0NUpi3lUQHNj+ax8OeNQ5FuRw02iYRqDxuKQWbBTWPqx6tf
	 gxoChZy53KKxw==
From: Kaan ILGIN via B4 Relay <devnull+kaanbusiness03.protonmail.com@kernel.org>
Date: Sat, 12 Dec 2026 19:15:30 +0300
Subject: [PATCH] ARM: xen: update devicetree binding reference to xen.yaml
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-fix-arm-xen-doc-ref-v1-1-9fc44ca5c012@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MywqAIBAAfyX23IJu0utXooPZVnvIQiEE6d+Tj
 jMwkyFyEI4wVhkCPxLl8gV0XYE7rN8ZZS0MpKjVpAk3SWjDiYk9rpfDwBs2hrgfnFHdoqGUd5G
 S/us0v+8H67M7GWUAAAA=
X-Change-ID: 20261212-fix-arm-xen-doc-ref-342e89c407b1
To: Stefano Stabellini <sstabellini@kernel.org>, 
 Russell King <linux@armlinux.org.uk>, "Rob Herring (Arm)" <robh@kernel.org>, 
 Tejas Mutalikdesai <tejasmutalikdesai@gmail.com>
Cc: xen-devel@lists.xenproject.org, linux-arm-kernel@lists.infradead.org, 
 Kaan ILGIN <kaanbusiness03@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797092137; l=1220;
 i=kaanbusiness03@protonmail.com; s=20261212; h=from:subject:message-id;
 bh=AZGly1YlBTLWPZzLhtOjHsk0+y9dK8GYNrC3Ft5u/ec=;
 b=7wXelexbsPbEYh0rxU537YEFzL5f7J7CSVFqxByYGRwHR2XZkvwSLuKwwcjZoDoA0PO5kA9xI
 snRx4h3YByvCqP2JanNQe+dlcitJuWsEKH1s/cDl5BjCz8CpPmx2SFn
X-Developer-Key: i=kaanbusiness03@protonmail.com; a=ed25519;
 pk=NHMGNZtXSnIQvzAIImDOo6XPrVDzVfPJzAEqTXSSEt8=
X-Endpoint-Received: by B4 Relay for kaanbusiness03@protonmail.com/20261212
 with auth_id=1856
X-Original-From: Kaan ILGIN <kaanbusiness03@protonmail.com>
Reply-To: kaanbusiness03@protonmail.com
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-42698a/1797092140-1B6D29EA-0CAC9524/0/0
X-purgate-type: clean
X-purgate-size: 1276
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kaan ILGIN <kaanbusiness03@protonmail.com>

Commit 4dbfe5467485 ("dt-bindings: arm: xen: Convert to DT schema")
converted Documentation/devicetree/bindings/arm/xen.txt to xen.yaml,
leaving a stale comment reference in arch/arm/xen/enlighten.c.

Update the comment to point to xen.yaml, fixing the warning reported
by tools/docs/documentation-file-ref-check.

Fixes: 4dbfe5467485 ("dt-bindings: arm: xen: Convert to DT schema")
Signed-off-by: Kaan ILGIN <kaanbusiness03@protonmail.com>
---
 arch/arm/xen/enlighten.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/xen/enlighten.c b/arch/arm/xen/enlighten.c
index 25a0ce3b4584..0b7b7e3417e3 100644
--- a/arch/arm/xen/enlighten.c
+++ b/arch/arm/xen/enlighten.c
@@ -251,7 +251,7 @@ static int __init fdt_find_hyper_node(unsigned long node, const char *uname,
 }
 
 /*
- * see Documentation/devicetree/bindings/arm/xen.txt for the
+ * see Documentation/devicetree/bindings/arm/xen.yaml for the
  * documentation of the Xen Device Tree format.
  */
 void __init xen_early_init(void)

---
base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
change-id: 20261212-fix-arm-xen-doc-ref-342e89c407b1

Best regards,
-- 
Kaan ILGIN <kaanbusiness03@protonmail.com>



