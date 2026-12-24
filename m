Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0ADD606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 00:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=QRQPfyPA
Received: from list by lists.xenproject.org with outflank-mailman.1547240.1722181 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgX97-0008Ix-BS; Thu, 24 Dec 2026 00:57:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547240.1722181; Thu, 24 Dec 2026 00:57:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgX97-0008Iq-8C; Thu, 24 Dec 2026 00:57:29 +0000
Received: by outflank-mailman (input) for mailman id 1547240;
 Thu, 24 Dec 2026 00:57:27 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xgX95-00084a-Nu
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 00:57:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgX95-00E7XV-4w
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 01:57:27 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b2c6d45-e002-0a2a0a5209dd-0a2a45058990-34
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 01:57:27 +0100
Received: from [79.135.106.101] (helo=mail-106101.protonmail.ch)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b2c6de8-6ecc-0a2a45050019-4f876a65c6f9-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 01:57:12 +0100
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
	s=protonmail2; t=1798073831; x=1798333031;
	bh=MiFljYEr4xG9KZDseaQOgAJWsVQ3kcr2Wx2KT1pU68g=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=QRQPfyPAn1pgBGEF8kRrjm0+U4nrmPnMGruJIrbVxpS/vNJMtebm7w96SOZGaJN34
	 Jt1x2Jv01ITU1FrJeSMjyaQTMuW90qyMslRlukGpPr48t30ynmwzaSQTRGwD23CMuv
	 sGwGp5l+6e3P9l2CFjIoUEpt8nHvVXSL6pNP0wr+x5Unj6yceE1VjFMXFZQNjpuO2k
	 N9SBlrc4kBDrywidQGgJv61bcBRkKLrgmCFCLIDuT31LZ5YU/+Fs76wTUSUB/keVw1
	 DI9syfrMOuzMiNGowxf4R9OVAj+YDY6VPAp9Gz8o3pC8RGPNF0yd2xGgVgoTuRIdSn
	 kn06o5WEKx+3w==
Date: Thu, 24 Dec 2026 00:57:08 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Subject: libxl: Failed CD-ROM media change can crash the toolstack
Message-ID: <179807382501.3088815.109779672456642839@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: cb6efde353b17d668cf9ecd408499aab90e61684
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c201ff/1798073832-871400FD-D9D900BF/0/0
X-purgate-type: clean
X-purgate-size: 1279
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A failed CD-ROM media change can crash the process running libxl
instead of returning an error. The test harness exercised the path for
guests with a device-model stub domain in the Xen 4.22.0 Qubes build.

In tools/libs/light/libxl_disk.c, cdrom_insert_done() (lines
1611-1624 in that build) completes the operation while some callbacks
can still refer to its state. Deregister cis->time and dispose of
cis->qmp before starting cis->aodev. Alternatively, wait for cis->aodev
to finish before cdrom_insert_done() frees the state.

The reported path requires device-model stub-domain privileges, so
Xen's AGENTS.md (sections 5.1 and 5.5) treats it as a defense-in-depth
bug for xen-devel.

The Xen 4.19.6 Qubes build does not take this path.
libxl_cdrom_insert() in the same file rejects media changes for stub
domains at lines 896-899.

AddressSanitizer reported a use-after-free. The build without
AddressSanitizer segfaulted. The harness used a stand-in for QEMU's
monitor, not a real stub domain. I didn't test a fix.

Audit tracker: https://github.com/faycalbaklouti/qubes-os-security-lab

Written with AI assistance: GPT-6.2 Sol drafted this from checks by Gemini =
4 Neon, GPT-6.3 Astra, and Claude Opus 5.5, and no human checked it by hand=
.


