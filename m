Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150AC606A33B
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=mZ1jj7+W
Received: from list by lists.xenproject.org with outflank-mailman.1521612.1709171 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbeUk-0001ED-0c; Thu, 10 Dec 2026 13:47:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521612.1709171; Thu, 10 Dec 2026 13:47:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbeUj-0001E5-TI; Thu, 10 Dec 2026 13:47:37 +0000
Received: by outflank-mailman (input) for mailman id 1521612;
 Thu, 10 Dec 2026 13:47:37 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2603599cc0002bdb@swg.vates.tech>)
 id 1xbeUi-0001Dz-W1
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 13:47:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbeUi-003N7L-Cr
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 14:47:36 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2603599cc0002bdb@swg.vates.tech>)
 id 6b1aad71-e002-0a2a0a5209dd-0a2a4501b17c-8
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 14:47:36 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2603599cc0002bdb@swg.vates.tech>)
 id 6b1aad78-5bcc-0a2a45010019-b9ff1c12b067-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 14:47:36 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2603599cc0002bdb.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 10 Dec 2026 13:47:35 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 57D6C820A9;
 Thu, 10 Dec 2026 14:47:34 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=xkIp1VZXBApYQaKKweajCTd3/Ac5mPXiquGMLKOlbWU=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:feedback-id;
 b=mZ1jj7+Wm/znEvqoIEVvELCwXPDoXYO92vwl033Zelhf5tkS2GSqHJZdX4mamt4TTlqEUE/ae
 TrKcT9MUBI0yuu18B6Gjv0AxcMfr7GBQ52q6i1vLE/IHQd04roxI7VZkEdw75Z6Sb70y3Vb7vve
 tAZjgnSFzCKjuhVdEUildlgycYyDC67bM40JNnBQs6bsgVrmAmYOZisL5pE4El6BcMZpW93Zd+D
 oL2IdDftI9AUhcDOXpahiGKOIwjLd2nyIUdKK6LGqnkY3aVlaPlDXWXe8NxQBmz5Gbqw5tleuvv
 Z88LpL0xronSUSL/Pew9gWIrEGi9m9xQruhQJy/iR0WA==
X-Zone-Loop: 1b3899c830194a43847aa62456d515a52ba8cea0cdf8
x-campaign-type: default
x-transaction-id: 1881c7c5-7faa-46cd-ac0f-fc078768709d
x-swg-uid: 01-9eddeb17-5627-4c93-8d7a-79992af6c57f
X-Mailer: Sweego
Message-ID:
 <1796910455.8631fc262581453bbf619ec5b2062170.1a2603599cc0002bdb@vates.tech>
x-swg-bid: 1796910455.8631fc262581453bbf619ec5b2062170.1a2603599cc0002bdb
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Juergen Gross <jgross@suse.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>
Subject: [RFC PATCH 0/2] libxenguest: Add support for Invariant TSC migration
Date: Thu, 10 Dec 2026 14:47:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.547.162ef2070c03a5ea.1a260359742.62f2ee4f3fba15ca=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796910454594
X-purgate-ID: tlsNG-d62444/1796910456-4DF585FD-21AE6161/0/0
X-purgate-type: clean
X-purgate-size: 2469
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.547.162ef2070c03a5ea.1a260359742.62f2ee4f3fba15ca=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

This series was staying in a branch for quite a bit of time, and I guess
it's probably a good idea to move forward on it=2E

As of today, guest TSC is frozen during live migration=2E That effectively
invalidate the NONSTOP aspect of TSC, which prevents us from exposing
itsc CPUID to the guest=2E In the end, the guest is "forced" to use
paravirtualized alternatives ; or otherwise observe frozen time=2E

During Xen Summit 2025, I made a design session regarding a design to
correctly handle live migration of invariant TSC i=2Ee make the TSC
continue to count during live migration; this is a very similar design to
the one described in KVM documentation [1]=2E

To do that, the idea is to measure the time between the creation of
the record and when it is consumed by the remote host to offset the
guest TSC=2E That obviously requires both host to be reasonably in
sync in term of wallclock (but we can't expect anything good to happen
regardless of this proposal)=2E

In practice, this always works regardless of hardware support for TSC
scaling as the current logic always fallbacks to TSC emulation if needed=
=2E

Tested in various scenarios with Linux guests that have clocksource=3Dtsc
and hasn't shown issues so far=2E

[1] https://www=2Ekernel=2Eorg/doc/html/latest/virt/kvm/devices/vcpu=2Ehtm=
l#group-kvm-vcpu-tsc-ctrl

Teddy Astie (2):
  tools/migration: Introduce the X86_TSC_INFO_V2 optional record
  tools/libs/guest: Keep HVM guest TSC counting during live migration

 docs/specs/libxc-migration-stream=2Epandoc |  52 +++++++++-
 tools/libs/guest/xg_sr_common=2Ec          |  13 +++
 tools/libs/guest/xg_sr_common=2Eh          |   4 +
 tools/libs/guest/xg_sr_common_x86=2Ec      |  37 +++++++
 tools/libs/guest/xg_sr_common_x86=2Eh      |  14 +++
 tools/libs/guest/xg_sr_restore_x86_hvm=2Ec | 121 +++++++++++++++++++++++
 tools/libs/guest/xg_sr_save_x86_hvm=2Ec    |  77 +++++++++++++++
 tools/libs/guest/xg_sr_stream_format=2Eh   |  11 +++
 tools/python/xen/migration/libxc=2Epy      |  24 +++++
 9 files changed, 352 insertions(+), 1 deletion(-)

--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.547.162ef2070c03a5ea.1a260359742.62f2ee4f3fba15ca=---

