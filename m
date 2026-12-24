Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C40D606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 00:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=XFZtaTRG
Received: from list by lists.xenproject.org with outflank-mailman.1547235.1722164 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgX8j-0007da-VN; Thu, 24 Dec 2026 00:57:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547235.1722164; Thu, 24 Dec 2026 00:57:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgX8j-0007dS-Rl; Thu, 24 Dec 2026 00:57:05 +0000
Received: by outflank-mailman (input) for mailman id 1547235;
 Thu, 24 Dec 2026 00:57:05 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xgX8j-0007d1-94
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 00:57:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgX8i-00AA3q-MH
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 01:57:04 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b2c6d67-8faa-0a2a0a5109dd-0a2a4506ebd0-48
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 01:57:04 +0100
Received: from [79.135.106.96] (helo=mail-10696.protonmail.ch)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b2c6de0-3eaf-0a2a45060019-4f876a60bd39-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 01:57:04 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798073824; x=1798333024;
	bh=VqyG4UfTXkM2MvC9kkyn1+TyiiZqDmV6MCILca3ajBc=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=XFZtaTRG9dsvajC/lzY0hPSehGwF48QqCM7h1M3A+ohuQ7GGKP42O1sn8AJizci1Q
	 fAJppAJEziCWkLqQmjiSooof3BO9gdlPFAPK7HqHIH+OvEOOmkO2f949z+AiyXIQ0t
	 i9iGEoIivuRa3+RkcCqPpfbc1AG2xBwNJq62ytHBO7/dcVuX4dRGfqJWOy2xHfOE5+
	 9TsiW+WTjynzmAYwZsHri/wUHQMnSgbgBrvZ866shmU49AfIZcYcW+pY8VSbdOHG6P
	 8zoHJLUlOsB6Rp+LMgji0me/qFQNM801tH1G//1puRW4jRI9e1I/cHMCM7jdmcinIU
	 K1BjsPD/qWlPA==
Date: Thu, 24 Dec 2026 00:56:57 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Subject: x86/MSI: inconsistent locking of PCI MSI descriptors
Message-ID: <179807381411.3088811.4211122893141116306@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: fe7a19a64a54b02c4e72c063e62f12d349614a6c
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-16d1c6/1798073824-FCD47099-5F4B7813/0/0
X-purgate-type: clean
X-purgate-size: 1288
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An instrumented Xen debug build panicked when a lock assertion failed
during PCI passthrough testing. The path under test requires device-model
privileges. The test did not show that an ordinary guest can trigger it.

The locking mismatch is present in the Xen 4.22.0 and 4.19.6 sources.
The lookup is find_msi_entry() in xen/arch/x86/msi.c, lines 569-582 in
both versions. The physdev_map_pirq() path holds d->pci_lock and
d->event_lock when it looks up the descriptor. The PCI config write path
(pci_conf_write_intercept()) and the MSI restore path
(PHYSDEVOP_restore_msi[_ext]) use pcidevs_lock() instead.

The instrumented 4.22.0 debug build recorded different locks on the two
paths and hit the assertion in all three runs. The 4.19.6 check was
source-only. No tests ran on an uninstrumented build.

Use the same lock for MSI descriptor lookups and list updates, including
error cleanup. Keep each descriptor protected for as long as the caller
uses it.

Project tracker: https://github.com/faycalbaklouti/qubes-os-security-lab

Written with AI assistance: GPT 6.2 Sol drafted the email from Gemini 4 Neo=
n's routing. GPT 6.3 Astra and Claude Opus 5.5 checked the source, Gemini 4=
 Carbon helped with triage and lab work, and no human checked it by hand.


