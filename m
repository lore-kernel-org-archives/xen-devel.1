Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D64C606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EncdxWFi
Received: from list by lists.xenproject.org with outflank-mailman.1538021.1717208 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGib-00086N-T5; Thu, 17 Dec 2026 19:00:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538021.1717208; Thu, 17 Dec 2026 19:00:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGib-00086G-PB; Thu, 17 Dec 2026 19:00:45 +0000
Received: by outflank-mailman (input) for mailman id 1538021;
 Thu, 17 Dec 2026 19:00:45 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <hfranco@baylibre.com>) id 1xeGia-00085z-7y
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:00:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeGiZ-007NiA-Kw
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:00:43 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <hfranco@baylibre.com>)
 id 6b243159-e002-0a2a0a5209dd-0a2a450bd904-2
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:00:43 +0100
Received: from [74.125.82.175] (helo=mail-dy1-f175.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <hfranco@baylibre.com>)
 id 6b243159-b7e8-0a2a450b0019-4a7d52afb535-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:00:43 +0100
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-38431138772so1306089eec.1
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 11:00:42 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:29a:c8bd:6ad3:2053])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a4bf343b5sm19965356eec.15.2026.12.17.11.00.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 11:00:40 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=baylibre.com header.i="@baylibre.com" header.h="Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797534041; x=1798138841; darn=lists.xenproject.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=37Go5foazy+zT96EIUOuOrB1KLVAqv+fyfZT6oKLocM=;
        b=EncdxWFiZ6VlJlGi3/nuoQcJVjA3me+btY/ejheSEfBwr8Y4CNLlrGbvwIryxfsTZP
         CBSjjxyEujxqtV7oRtXy2HmyWYvGSCi6crD7H2Xu3fboVIoT9Z9Ocx8ISyAEveGadyXF
         m8VG+gz4WtT0qhoMExoMMZFQ0gWCcmreRq3zgaQEzPeNiGCQMYv7kUGoBeXE7ugDI0JD
         b94Zt3k0jEGZkc0W71OZLk5CZETCXjBVodylR5Q8nZO0G2Z4FKG9KdP9OD/a5A6gV4P6
         LtzhV0XDTiSwRNohJzWfl3cuW4iXF/gQXmWMj38Le43o2qAYL63/WEuMqpOYPw1Npx61
         ACNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534041; x=1798138841;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=37Go5foazy+zT96EIUOuOrB1KLVAqv+fyfZT6oKLocM=;
        b=kcXdGT7rnU1O5ZOT6CLpt4pMdSO4LOGV74MACrtTGI9AuxMEf2eqFyasHYxE/xUag3
         g6mM9IBRWm5xCHGCWY2UoB++G3ukNGTMOmY6MvdayVC7fjn3Lyj0M2FuBC0BhKxslt8m
         qXZYEPkqL9fKMO2MSe8eyJhYN5TSgjanE5NhWq7cUMbcTU5hvmHTNXGnrt1esite8GEU
         64r9FUdPHiSP1beFdGDMqxJVQleUeHBQG7hJ0pG6rYPGjEKSKDdkCr/AcjoKjlaYPYnS
         BqUktjmwjHhK4WXjkS8eHDI6faV+/Ssh9a2EF5LS40ybpXtVEEIherkE57ha816M0Xna
         n9vQ==
X-Gm-Message-State: AB4q+uHDHCmjxfft4uMYZLAtCubsP/F4CXEMTntsW9OSBvn70+mFwj8Z
	SdZutLeU6tMi6sKAfoxQktKgIZ5iNCO0hx10EQviepqMkXu1nXCBhJN86HwE273Lke4=
X-Gm-Gg: AZFdTZfGzEqwBprv/tYrsYHo/rjvfhIBOAKHqXK3UKnGpgcslLxQTQ1+aj3OCDUy2vH
	J0tygk4Y5i9Gu9U0x7T0jWw/55UWo8zHazg9t2o16CQcWod/gBmbbDC6tZU0Jiosj30R79bUvR3
	eCs3ZPHAgzOxqIRuVhdhb69wwrUgccEV2xL4F1XjVu88rkZoTssr5kXbsUHs50njGm/GUsNjqXF
	CFJK+tOJGywU9xtpS9fcqW2EZ2Q32+yAfy2eWJukGoliaBELxKDaogcQVrVDCAVxRMdSeOu27yc
	eqRC3nqPyTdGQocYk0afRTKSHsiwFFShEsvHOvRZbZA1a447RI3kqdxcugsI8Ydc0Mn9IafzBXx
	a3rPmrrosi4CmNCWjz6ViU/o9CxdF8acxr0YKDa7fS19BSJVUvNqDAIH+UDYJ2LFrV41BUSndm8
	uYAH+fG2ijocY+y1wnHEFowM2y/xrNot5E+jV8BBwJpwpbz3iKyzs9skdesDg09SpOcIkNVyWnA
	EdBsrgxUxgoyoOvbVXaUncAmiBmdP+SBByf4NPc19HqiuHCB8TCmxO9hovCHyMaYXeVhJwdg0YW
	QtkvStCw1WiaJLv76SLsdAK3ITKxZB0mzcGshpAjtn79op5k0ASL4HXj4CS6t9qv58iVSlVASk/
	PSRgin9wDGUEMgm6P+UKPmTmDLImrbGM=
X-Received: by 2002:a05:693c:23c9:b0:387:7161:6326 with SMTP id 5a478bee46e88-38a725d19e3mr3333255eec.18.1797534041046;
        Thu, 17 Dec 2026 11:00:41 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Subject: [PATCH 0/2] xen/riscv: add SBI TIME and DBCN extensions for guests
Date: Thu, 17 Dec 2026 16:00:13 -0300
Message-Id: <20261217-riscv-vsbi-v02-exts-v1-0-ddaedaee14dc@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAD0xJGsC/x3MMQqAMAyF4auUzAZsBRWvIg61TTWLSiOlIN7d4
 PLgG97/gFBmEpjMA5kKC5+HwjYGwu6PjZCjGlzrequDmSUULLIyFiXVW7Bro7N+tCkNBPq8MiW
 uf3Ve3vcDK/0A12UAAAA=
X-Change-ID: 20261202-riscv-vsbi-v02-exts-30d21a81ff7e
To: xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Ronaldo Nunez <rnunez@baylibre.com>
X-Mailer: b4 0.14.2
X-purgate-ID: tlsNG-42698a/1797534043-ABCD79EA-5BA031BD/0/0
X-purgate-type: clean
X-purgate-size: 2120
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Xen reports SBI v0.2 but only implements the BASE and legacy v0.1
extensions. Linux guests therefore fall back to the deprecated SBI v0.1
calls, which are only compiled in when CONFIG_RISCV_SBI_V01 is enabled.

This series implements the SBI TIME and DBCN extensions needed for a
guest to run without the legacy v0.1 interface:

  - TIME, so the guest can arm its virtual timer via SET_TIMER;
  - DBCN, so the guest console (earlycon/hvc0) can write without the
    deprecated v0.1 CONSOLE_PUTCHAR call.

The base extension now reports SBI v2.0, which is what makes Linux
select the DBCN console path (DBCN is only probed at spec >= 2.0).

DBCN is write-only: console input through vSBI is not supported, and
CONSOLE_READ always returns zero bytes. Guests that need console input
should use a passthrough UART, the PV console or an emulated UART.

Tested on top of the RISC-V development branch (which carries the
pending vSBI HSM support) with a two-vCPU dom0less Linux guest on QEMU
virt, built with CONFIG_RISCV_SBI_V01 disabled: Linux reports SBI v2.0
and the TIME and DBCN extensions, and boots to userspace.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
Hiago De Franco (2):
      xen/riscv: implement SBI TIME extension for guests
      xen/riscv: add SBI DBCN console write and report SBI v2.0

 xen/arch/riscv/guestcopy.c                |  7 ++++
 xen/arch/riscv/include/asm/guest_access.h |  3 ++
 xen/arch/riscv/include/asm/sbi.h          |  6 +++
 xen/arch/riscv/include/asm/vsbi.h         |  2 +
 xen/arch/riscv/vsbi/Makefile              |  2 +
 xen/arch/riscv/vsbi/base-extension.c      |  4 +-
 xen/arch/riscv/vsbi/core.c                | 22 ++++++++++
 xen/arch/riscv/vsbi/dbcn-extension.c      | 67 +++++++++++++++++++++++++++++++
 xen/arch/riscv/vsbi/legacy-extension.c    | 22 ----------
 xen/arch/riscv/vsbi/time-extension.c      | 24 +++++++++++
 10 files changed, 135 insertions(+), 24 deletions(-)
---
base-commit: 5ff7769ab68d14a87e2d8362d9ca803f1aafa0e1
change-id: 20261202-riscv-vsbi-v02-exts-30d21a81ff7e

Best regards,
-- 
Hiago


