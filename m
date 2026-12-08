Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8986606A330
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=abIWIcuS
Received: from list by lists.xenproject.org with outflank-mailman.1518229.1707078 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaslf-0000XD-HE; Tue, 08 Dec 2026 10:49:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518229.1707078; Tue, 08 Dec 2026 10:49:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaslf-0000X6-Eh; Tue, 08 Dec 2026 10:49:55 +0000
Received: by outflank-mailman (input) for mailman id 1518229;
 Tue, 08 Dec 2026 10:49:54 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xasle-0000X0-1x
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 10:49:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xasld-00AuU9-Ed
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 11:49:53 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b17e0cc-8faa-0a2a0a5109dd-0a2a4504ab80-30
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 11:49:53 +0100
Received: from [209.85.128.42] (helo=mail-wm1-f42.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b17e0d1-b57f-0a2a45040019-d155802ad9e3-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 11:49:53 +0100
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so28608225e9.3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 02:49:53 -0800 (PST)
Received: from localhost.localdomain (host-78-146-248-75.as13285.net.
 [78.146.248.75]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc078c209asm53911805e9.1.2026.12.08.02.49.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:49:52 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=citrix.com header.i="@citrix.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=citrix.com; s=google; t=1796726993; x=1797331793; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3AZyPXtDNy4gqblNUJay9ev+gQCpbjMAU4bPqUWmNQQ=;
        b=abIWIcuS7gG9/Z34tChcO8/d5HEyYfj2mDICOE9el8vHBXKHh38DM2p7nfb2IbCBL2
         rQYOkjrnsIsR7k3HK55MIwSe/tfIEki5qZrqVBKh6q7KQu3RP8uOn4OI+ydgMLGCwmnF
         mryiPsPQSxSyRz1toRt7S9/RzVESBFzRvoq6c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726993; x=1797331793;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3AZyPXtDNy4gqblNUJay9ev+gQCpbjMAU4bPqUWmNQQ=;
        b=cyAFQ0J/3vPzwp3HIELl34zFiL044xUnO/hsjlfxy/dIxIO+xgoTp4NshkgYvzUFVh
         xcwfdtP9inVlUNbtzSIapCkJqI37r8lEb69t0MFrqCp6vnudEixYj9YQc4TddITg+Mbh
         tGcwaWCgvp4zbdPrxYQVCl06HfzkRihfiJP3paGjHslC0miQSgeFPVfRWS65TVyhQLPI
         OZaC0eXhxJoncjU/CWHPM89pu5A6iCCr7vT1hqDCN/y7RcFMFEm1bpqQk37eZzPoU2vC
         QOq8ik6xpBErsIkHDvkz5KmoRRTdf1v2uc7HulsEKHs5tdRChabZJRbCe5iQ2R02LhIc
         gsNw==
X-Gm-Message-State: APuU4Z9DQahTATtr53d+w0h8OXk+vKVDA9QBLc6koGJcywRDavUn04if
	kbHOpmZwuDoejzCRmVv1SRz1zACbKruK8Nq113MZAq9VMfeijeoZXwH8t1YwrdzuPXFMD9z9Vv7
	bQzQzIfk=
X-Gm-Gg: AZFdTZcwEbWYoKtPJn1wyuTz/RNF35Xz3BEuxjI1ystNRncCxsqVQ3HhD6woig8INjY
	PugCgfBs5xjbe0MzDu+gWebV10qBc2sD6YOGPztZPsIS5Vtchn55Yp423s4R/IpqlQoi2hea66G
	ftVosPO2n1x6K1lzcKFvJ1P8FtK6K0e4+IhCoMVfRsr+5Kin0Sn9oM+jqxfPqI5kuUQcLt7t/Gk
	MluBw2K41OOKHupUI+HR0FVLKSELF442pisXyI212eEBvq1Zm1Vi/nRmh1sjw5qE49s8xT1pqtW
	eZoZIIMBJtMvaz8P4wO1yBSCQE+9oNEDGvhzJWqSN4BKvbHPEbkxu+r+g6JhTXCo9USQEt7Airk
	B5I7O0ZeB5bqSzgPKMwOSzr6eSR+TFe6g8NaZD1Xl6tUnOt17fwUTqjd2alvrv/NMfWv/4cykBx
	kfrHprXn1g4GLGZGia6xMpB0iVyp3Jj9/qKPmNWFlt3sh/1GNYKHQ82FvNvhypD5bTposhXlZl8
	rS9HmgIodvDti0VanDQC1krQlq+3UfVipYYAdJgkMPI1GM8A5nk7Q1rgRdyPsHHvGovDm1AcoZ0
	Xx9ghPkZusTebYXKkHzCYIePM74MXmH4Fnpj4+klN6iPKmhlJrogqd6zqdOtQCDS8a1Yi6Lw0ct
	7z54=
X-Received: by 2002:a05:600c:848d:b0:4bb:6947:3e1d with SMTP id 5b1f17b1804b1-4bbeb8eb88amr228417775e9.20.1796726992534;
        Tue, 08 Dec 2026 02:49:52 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH] x86/shutdown: Sort and trim headers
Date: Tue,  8 Dec 2026 10:49:48 +0000
Message-Id: <20261208104948.1250753-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1796726993-524CBB50-B74F0069/0/0
X-purgate-type: clean
X-purgate-size: 1543
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following are not needed:

  xen/irq.h
  xen/sched.h
  asm/mc146818rtc.h
  asm/processor.h
  asm/regs.h

Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Jan Beulich <jbeulich@suse.com>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>
---
 xen/arch/x86/shutdown.c | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/xen/arch/x86/shutdown.c b/xen/arch/x86/shutdown.c
index 902076cf6726..66590eccc3d2 100644
--- a/xen/arch/x86/shutdown.c
+++ b/xen/arch/x86/shutdown.c
@@ -4,29 +4,25 @@
  * x86-specific shutdown handling.
  */
 
+#include <xen/acpi.h>
+#include <xen/console.h>
+#include <xen/delay.h>
+#include <xen/dmi.h>
+#include <xen/efi.h>
 #include <xen/init.h>
 #include <xen/lib.h>
 #include <xen/param.h>
-#include <xen/sched.h>
+#include <xen/shutdown.h>
 #include <xen/smp.h>
-#include <xen/delay.h>
-#include <xen/dmi.h>
-#include <xen/irq.h>
 #include <xen/watchdog.h>
-#include <xen/console.h>
-#include <xen/shutdown.h>
-#include <xen/acpi.h>
-#include <xen/efi.h>
-#include <asm/msr.h>
-#include <asm/regs.h>
-#include <asm/mc146818rtc.h>
-#include <asm/system.h>
+
+#include <asm/apic.h>
+#include <asm/guest.h>
 #include <asm/io.h>
-#include <asm/processor.h>
 #include <asm/mpspec.h>
+#include <asm/msr.h>
+#include <asm/system.h>
 #include <asm/tboot.h>
-#include <asm/apic.h>
-#include <asm/guest.h>
 
 enum reboot_type {
         BOOT_INVALID,
-- 
2.39.5


