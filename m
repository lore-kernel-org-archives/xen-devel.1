Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD12606A32F
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=KncQVv5S
Received: from list by lists.xenproject.org with outflank-mailman.1518231.1707088 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaslp-0001ZF-Ok; Tue, 08 Dec 2026 10:50:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518231.1707088; Tue, 08 Dec 2026 10:50:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaslp-0001Yp-Ln; Tue, 08 Dec 2026 10:50:05 +0000
Received: by outflank-mailman (input) for mailman id 1518231;
 Tue, 08 Dec 2026 10:50:04 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xaslo-0001F0-4m
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 10:50:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xasln-00Aubt-Hq
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 11:50:03 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b17e0db-e002-0a2a0a5209dd-0a2a45049540-4
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 11:50:03 +0100
Received: from [209.85.221.48] (helo=mail-wr1-f48.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b17e0db-b57f-0a2a45040019-d155dd30bd34-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 11:50:03 +0100
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso1977701f8f.1
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 02:50:03 -0800 (PST)
Received: from localhost.localdomain (host-78-146-248-75.as13285.net.
 [78.146.248.75]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ace7csm27943091f8f.14.2026.12.08.02.50.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:50:02 -0800 (PST)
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
        d=citrix.com; s=google; t=1796727003; x=1797331803; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=efT6GWtC92HwT/CtZ4vSlvAuEr4mnG0E4YyIcbLMLyY=;
        b=KncQVv5S9wdlVmSd7+6oTqUjZSgmlHg5m+661iF2UrL3/FcepNLG5vcYm/Y4vud22h
         Ztr2CsXABicnmZN7Wcr1htZ02IojE2vhI0GyTsSS76n04D0TNuViehZ/nHHSHQ9Dov/D
         AqGf2qT5rcD0VVw5/ZYcbb833uEtLzr97t9qA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727003; x=1797331803;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=efT6GWtC92HwT/CtZ4vSlvAuEr4mnG0E4YyIcbLMLyY=;
        b=apIepFRiVbL+3MfmBLGVjiT4kHGRmB3DJwCgdLGDs/lNpkpmQQgX9b29HqJuLqNQgo
         MDqltJQ7EZslCZXRsUBvw8Iwj/NfdXRPUtlOxr53yTosIKHK4YTc70m8qbWhZCDBxL3P
         aDSk4Rrp3wbvw8GuJanEjGDBOIZ/yPMB7imTZbzA7iihcaU8uxl66jdCR1sZwlpxmj0+
         dlbTgw84+EyhA68jMJpcDPZoR239eWssMWPkL5BbsAdqonG2XibOVqI06nRZd4kuNmYF
         WtOVQn/IT7cKNCrowANgMJhAS8HTtFvb1p1rA8o9Jpy3luoWhcHF7XuG/MjnF37f/PgL
         5T4g==
X-Gm-Message-State: AB4q+uGQYd7dR6V/gl4m98G1Eb9DAucCSQsmeId68NZ0ZHQTGrYqzwWY
	Wu8VS6fEK+V7VMxif+8FXJPMa9URjGT0+w5EMcvnRJyQ+U90X7wGROlC47zVGVEmMJo194Mex8q
	Omf+C
X-Gm-Gg: AZFdTZdv7VAfO9EK167UMRh97I83pn4zqP+PvVSCLIMwlmuBvwbZzEGpOZLZqLTEzWg
	MJk0Zl5ZEkp03ISjZgV+SJoWkZaIj59L/06GwPzwNP8FpvCXutSsrupdX4dVoS1M1gnlOGwWwYG
	vPjabrq7JenTjam8pBVXbzqITacxoS0p7BgO05zZEdU5ev5oftdEVaVGvDO3lc163hIyo+jnTog
	MRisaHEkFhdpNys9zoHfXHt+qiNy67qmWHiKwtyBc6uue6wKVNO5Fvti4HWqAv62cxg+pwJU+Jr
	/1sXZOzvBl8K6KfFSy1rtdSKq7o9ou+SG0ULM+eV5bKziM4Kk0hptlSTgAl7125ol33XWrPWxpA
	M3KPHlOAae3LZSVOBaO1eTIW059YHxUHVgTWZi9bWI2L7hydKDrOykidmye48DfhLptauSo5JB4
	dl4ejW3E7OTAaXSdhkyNz4D69kLwIIhS5t7KkJ6ibhd7v2+lQA6nsxGliyBVPug/DvbO1Fpcjz/
	mwzDUp57xl2gT09yD25TLbr32py7q9z7eQ20B0aeHuYILktZfdsUS9/Phb0UipojqoEAlx+Pw/F
	2cs+wCDvLcheoDA1zNtHNt9CXe66jTRfKnAij7ZBMh1H0z0Bp99yaqEEVF4pjPAmGKwJ5ZshPga
	Pc1QtW9B3qo0e9p8RmnSqzAPs
X-Received: by 2002:a5d:59ca:0:b0:4df:487:a84b with SMTP id ffacd0b85a97d-4df0487a997mr1574381f8f.43.1796727002401;
        Tue, 08 Dec 2026 02:50:02 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH] x86/shutdown: Move out of FRED mode for triple-fault reboot
Date: Tue,  8 Dec 2026 10:49:58 +0000
Message-Id: <20261208104958.1250888-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1796727003-C2CCFB50-2714E061/0/0
X-purgate-type: clean
X-purgate-size: 1626
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is ineffective when FRED is active.  In fact, FRED removes almost all
source of faults other than bad pagetables.

Switch out of FRED mode when intentionally trying to triple fault.

Fixes: 286059a3bbc7 ("x86/fred: Enable FRED by default on AMD systems")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Jan Beulich <jbeulich@suse.com>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>
---
 xen/arch/x86/shutdown.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/xen/arch/x86/shutdown.c b/xen/arch/x86/shutdown.c
index 66590eccc3d2..1d3e66381cf0 100644
--- a/xen/arch/x86/shutdown.c
+++ b/xen/arch/x86/shutdown.c
@@ -23,6 +23,7 @@
 #include <asm/msr.h>
 #include <asm/system.h>
 #include <asm/tboot.h>
+#include <asm/traps.h>
 
 enum reboot_type {
         BOOT_INVALID,
@@ -603,6 +604,8 @@ void machine_restart(unsigned int delay_millisecs)
             *((unsigned short *)__va(0x472)) = reboot_mode;
             break;
         case BOOT_TRIPLE:
+            if ( opt_fred )
+                wrmsrns(MSR_FRED_CONFIG, 0);
             asm volatile ("lidt %0; int3" : : "m" (no_idt));
             reboot_type = BOOT_KBD;
             break;

base-commit: 66fa78f3773bab5108365e421758b60f84a6029b
prerequisite-patch-id: 333bbf963f303ad37e9e45093da5df40869bc099
prerequisite-patch-id: 737fb7603bbf5f1b8a1123acefaa1483a9183030
prerequisite-patch-id: 64a57fb3910cac88186202c18b5b1ad20df57448
prerequisite-patch-id: bafd22dcde65c76bc173c969419e21e2b8af6e3e
-- 
2.39.5


