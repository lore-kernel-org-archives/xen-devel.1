Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC04C606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 00:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=uqDGuiVU
Received: from list by lists.xenproject.org with outflank-mailman.1547234.1722155 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgX8Y-0007Pn-QX; Thu, 24 Dec 2026 00:56:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547234.1722155; Thu, 24 Dec 2026 00:56:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgX8Y-0007Pc-L5; Thu, 24 Dec 2026 00:56:54 +0000
Received: by outflank-mailman (input) for mailman id 1547234;
 Thu, 24 Dec 2026 00:56:53 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xgX8W-0007PW-GH
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 00:56:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgX8V-00E7XV-Pk
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 01:56:51 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b2c6cfc-e002-0a2a0a5209dd-0a2a4504ccaa-48
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 01:56:51 +0100
Received: from [109.224.244.24] (helo=mail-24424.protonmail.ch)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b2c6dd3-b57f-0a2a45040019-6de0f418e635-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 01:56:51 +0100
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
	s=protonmail2; t=1798073811; x=1798333011;
	bh=TRE1aJI3lpzi2i3L73+aHbY6Kugf6DjwjgRsFETuX9s=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=uqDGuiVUJaRKlLRNHgXi8CW1Nzv5Qsxwueky1eO3nf2kYiikzwKzP5ACZeQxTa514
	 4sKRkUZSgf9UipXbVkLsZJ5+k1CE6inmGbMQs5w9DQQ/8vTT2VzWTyXeiQ2iq8VxFC
	 k6fEX2Vc6ALG0SBiN4O57b+FD+OkpZOZzZ5SrYdU+EaSSyeB8jSTGtQjdwid0X5VOx
	 klc5ImRSfSj1eqB8F2gzpOvBjaLBctY0cwxvy1KEZK1l8t/LYinaWVKNsT+qgdCoS+
	 TW+aRHdKJj5QkigjSZvBklvQtZekLZ+ru80j6/+PvC0P3MJjwzrmmbRgTpStvNosbS
	 vfhxTZwykxaSw==
Date: Thu, 24 Dec 2026 00:56:46 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Subject: x86/hvm: memory-type query races with domain teardown
Message-ID: <179807380184.3088807.3651307827415539563@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 93e173a9109825054f9080c87573d956222048b9
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-ebf023/1798073811-583C0B50-1049A1AF/0/0
X-purgate-type: clean
X-purgate-size: 1310
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A device-model memory-type query can read a page table that Xen has
already freed during domain teardown. The issue is present in Xen 4.22.0
and 4.19.6.

The query in hvmop_get_mem_type() doesn't take the lock that protects the
page tables during p2m_teardown(). In the tested source trees, the lookup
is in xen/arch/x86/hvm/hvm.c:5054 (4.22.0) and :5061 (4.19.6).
The teardown is in xen/arch/x86/mm/p2m-basic.c:148-194 in both trees.

Instrumented debug builds showed a read from a freed page table in one
4.22.0 boot and three 4.19.6 boots under nested virtualization. Debug
builds can widen the race window. The tests don't establish a failure
on an unmodified release build. The standard libxl path showed no overlap:
it pauses the registered device-model stub domain first.
See destroy_domid_pci_done() in tools/libs/light/libxl_domain.c:1269-1274
(4.22.0) and :1267-1272 (4.19.6).

Xen should reject queries once teardown starts. It should hold the
page-table lock while checking the domain and reading its tables.

Project tracker: https://github.com/faycalbaklouti/qubes-os-security-lab

Written with AI assistance: Gemini 4 Neon and Gemini 4 Carbon investigated,=
 Claude Opus 5.5 and GPT 6.3 Astra verified, GPT 6.2 Sol drafted, and no hu=
man checked this report by hand.


