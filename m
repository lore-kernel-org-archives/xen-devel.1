Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD36C606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=fmL37Ut7
Received: from list by lists.xenproject.org with outflank-mailman.1510063.1703048 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiUs-0005Wq-6h; Wed, 02 Dec 2026 11:27:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510063.1703048; Wed, 02 Dec 2026 11:27:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiUq-0005Q8-Lz; Wed, 02 Dec 2026 11:27:36 +0000
Received: by outflank-mailman (input) for mailman id 1510063;
 Wed, 02 Dec 2026 11:26:12 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xYiTT-0004GJ-U9
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:26:11 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiTT-00000006t3D-3KW3;
 Wed, 02 Dec 2026 11:26:11 +0000
Received: from [217.155.165.12]
 (helo=0d551c38-7d31-4f5b-9244-acc6d616ddeb.fritz.box.net)
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiMp-0000000HXHL-0Nfd;
 Wed, 02 Dec 2026 11:19:19 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=Yi/6ZwI6akDxhi4yc3bcbrQVSbZrwPXVzRiiDa/Uatk=; b=fmL37Ut7yFUdlrFkBB6OVqWzLr
	aO6xYf7VEFfUlCp+qNq27Qr4f3vExc58r/DPPwTa9G4EmuT8App6SmQRkFXZer3x/VKkSMLRKnOxv
	SgD0mQH7EGZMQpTa4GDslwhS4GYhrV4IY7bwJe54VtDh2Su/QIkxr+5Pu33ZFMcq65wM=;
From: George Dunlap <gwd@xenproject.org>
To: xen-devel@lists.xenproject.org
Cc: Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v8 50/65] x86/traps: refresh the BSP's rsp0 under FRED when its stack moves
Date: Wed,  2 Dec 2026 11:18:06 +0000
Message-ID: <20261201-asi-hvm-v8-50-ccdab7ae3032@xenproject.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With FRED, the CPU takes its stack pointers from MSRs, and nothing in
hardware reads the TSS's rsp0.  Xen keeps rsp0 naming the stack the CPU
runs on all the same, for show_stack_overflow() to print: init_fred_tss()
sets it for the BSP on cpu0_stack, and for each CPU as it starts or
resumes.

bsp_traps_reinit() runs again when the BSP moves to its heap stack at
the end of __start_xen(), but with FRED it currently only calls
init_fred() (updating the FRED MSRs), not init_fred_tss(); meaning
rsp0 is still pointing at the old value of the stack.  Currently this
just means that a double-fault prints the wrong value for one address;
but later we'll use rsp0 to sanity check the stack value.

Call init_fred_tss() again as well as init_fred().

Fixes: bbfb30f649fc ("x86/traps: Enable FRED when requested")
Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: George Dunlap <gwd@xenproject.org>
---
With this change, there's a 1-1 correspondence between init_fred() and
init_fred_tss() calls; is it worth just moving the TSS stuff into
init_fred()?

Changes in v8:
- New in this version

Changes since previously posted version ("x86: adventures in Address Space Isolation", v2):
- New: v2 predates FRED support.
- Split out of "x86/mm: switch to a per-CPU mapped stack when using
  ASI" (now "x86/mm: run every CPU on a per-CPU stack address"), as
  reworked since v2 (not posted).
- Call the entire init_fred_tss() instead of open-coding the one thing
  we know needs updating (rsp0)
---
 xen/arch/x86/traps-setup.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/xen/arch/x86/traps-setup.c b/xen/arch/x86/traps-setup.c
index 3fe79ff0d0..db2cb75b7b 100644
--- a/xen/arch/x86/traps-setup.c
+++ b/xen/arch/x86/traps-setup.c
@@ -441,7 +441,10 @@ void __init traps_init(void)
 void __init bsp_traps_reinit(void)
 {
     if ( opt_fred )
+    {
         init_fred();
+        init_fred_tss();
+    }
     else
         load_system_tables();
 
-- 
2.56.0


