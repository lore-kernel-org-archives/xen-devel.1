Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A02B606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 00:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Ygkw3vpZ
Received: from list by lists.xenproject.org with outflank-mailman.1547239.1722173 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgX96-000866-6d; Thu, 24 Dec 2026 00:57:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547239.1722173; Thu, 24 Dec 2026 00:57:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgX96-00085M-30; Thu, 24 Dec 2026 00:57:28 +0000
Received: by outflank-mailman (input) for mailman id 1547239;
 Thu, 24 Dec 2026 00:57:26 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xgX94-00084I-SU
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 00:57:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgX94-00E7XV-5j
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 01:57:26 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b2c6d52-e002-0a2a0a5209dd-0a2a450ab442-44
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 01:57:26 +0100
Received: from [185.70.43.167] (helo=mail-43167.protonmail.ch)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b2c6df5-f2d2-0a2a450a0019-b9462ba730c7-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 01:57:26 +0100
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
	s=protonmail2; t=1798073845; x=1798333045;
	bh=2l0cJnKz1kCj/JLN+VgoyJvS8uTmDAUEwQBpdsl9YcA=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Ygkw3vpZJSAnIOIP2UqygTD0X3w9tiV4Jht322Gh6LlIi7+dh/PD6taXSRnBi6bd+
	 /+a7cBuXCSktO6e4rP42BNIIINZhs1AruATS/OAsgq21GNHeFAZY9fsWsf0h5LCBrP
	 wQADBEVIsHcnpMywUZiywk15SmFXAEPUydLdHFIZFIo4SVBr6jpZwVcTeoNW+3od4Q
	 ZoJKC8spVoYMnznLYnyMS7GvnbyqoPGCtIdzGbjsgwZA1IVPjCf+ypghfThqUiLDW/
	 H5QgpEX5+EdN53Vr/bk7cTYMXrD6nuOiq/hLuM/4xqZWn9ZGqsUH5WDJJeGnloMQsv
	 B33yITkXwAD/A==
Date: Thu, 24 Dec 2026 00:57:19 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Subject: libxl: QMP processing can delay unrelated domain operations
Message-ID: <179807383579.3088823.15452723288055788365@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 80775f52112f6b7ca95e93b93e9e5e28a1419d44
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-4011c0/1798073846-52ADCCFC-49216078/0/0
X-purgate-type: clean
X-purgate-size: 1079
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Domain-management commands can stall during sustained QMP activity,
even when they act on a different domain. QMP command timeouts can
also run late.

The read callback holds the shared libxl context lock while it
processes messages. It doesn't yield often enough for timers and other
operations to run.

See qmp_ev_callback_readable() in tools/libs/light/libxl_qmp.c,
line 1569 in Xen 4.22.0 and line 1516 in Xen 4.19.6.

The callback should limit how much work it does each time it runs.
The callback should then return control to the event loop without losing an=
y
partially read message.

Tests with controlled QMP peers reproduced the delay on both versions
in nested Xen. These tests don't establish how often it happens with
an unmodified device model. The tests didn't cover a fix.

Audit tracker: https://github.com/faycalbaklouti/qubes-os-security-lab

Written with AI assistance: GPT-6.2 Sol used analysis by Gemini 4 Neon, sou=
rce verification by Claude Opus 5.5, and a metadata check by GPT-6.3 Astra,=
 and no human checked it by hand.


