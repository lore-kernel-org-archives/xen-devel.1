Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71ADC606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=VV1mg6zV
Received: from list by lists.xenproject.org with outflank-mailman.1524148.1710702 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc27p-0005xb-SL; Fri, 11 Dec 2026 15:01:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524148.1710702; Fri, 11 Dec 2026 15:01:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc27p-0005xU-Pc; Fri, 11 Dec 2026 15:01:33 +0000
Received: by outflank-mailman (input) for mailman id 1524148;
 Fri, 11 Dec 2026 15:01:32 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2659f983d0002dc8@swg.vates.tech>)
 id 1xc27o-0005x7-Dr
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 15:01:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc27n-006nVv-JX
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 16:01:31 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2659f983d0002dc8@swg.vates.tech>)
 id 6b1c1047-2eae-0a2a0a5409dd-0a2a45078ac4-14
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:01:31 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2659f983d0002dc8@swg.vates.tech>)
 id 6b1c104b-b4ea-0a2a45070019-b9ff1c228191-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:01:31 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2659f983d0002dc8.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 15:01:27 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 8648182CF6;
 Fri, 11 Dec 2026 16:01:26 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=WczLwY8aydrNfkQSsvfPfWlk9Kc3RgcfC2d1FW7fjTo=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:feedback-id;
 b=VV1mg6zVvsYSJiLdwMisrhLH0mc5/F7wbiLIAa72qpVfbtcI0mpvJOU8ACxtAwrt/yNeV/f8U
 FzamcKAShgy820W9FVvixhiSoowp0tpa1RiSGvFTFnuWI+2+7+c5pEhKs89i0rWYcu2FFft0nqp
 +goJqZEZBJyKKOthQTuYf2ziKPWXDknZysUkpclTX9SGEwsUlaOhdpndWgmOR0hMsIjYbCTRvBY
 g1r6xF92qOjwLt98HpmOCLI3FbD3AGo7Q6fJ1mm+efcydP3zSYHeB2iw1z8RqVZz/8H9TXlhPL2
 pKJ/3lFsIl5wO7zjIk3ovX8R57t6jwWdntyhIN8WXPMA==
X-Zone-Loop: 6f9d4fe702d86a084f47bfadf69171bd38b615f41835
x-campaign-type: default
x-transaction-id: 7549bebe-7860-433a-959b-0733b239dd8e
x-swg-uid: 01-c3f453a4-73e9-4ab5-b871-897f4685e3aa
X-Mailer: Sweego
Message-ID:
 <1797001287.8631fc262581453bbf619ec5b2062170.1a2659f983d0002dc8@vates.tech>
x-swg-bid: 1797001287.8631fc262581453bbf619ec5b2062170.1a2659f983d0002dc8
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Community Manager <community.manager@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>
Subject: [RFC PATCH 0/4] x86/tsc: Cleanup TSC legacy bits
Date: Fri, 11 Dec 2026 16:01:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.5b6.5dbb47b0929198a0.1a2659f9490.32ac45068b482336=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797001286806
X-purgate-ID: tlsNG-ef75cf/1797001291-344CBAE4-5FD52A74/0/0
X-purgate-type: clean
X-purgate-size: 2129
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.5b6.5dbb47b0929198a0.1a2659f9490.32ac45068b482336=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

A lot of TSC logic is effectively unreachable for various reasons
(hardware having ITSC, effectively constant tsc, =2E=2E=2E)=2E

Some of it indirectly relates to deprecated features that are known
unused=2E

The idea of this series is to strip all the logic that is unreachable
in practice considering real-world scenarios=2E

There may be other related things to cleanup, but it's a start=2E

Teddy Astie (4):
  x86: Remove support to cpufreq=3Ddom0-kernel
  cpufreq: Turn cpufreq_controller enum into opt_cpufreq bool
  x86: Assume TSC is always constant
  x86: Remove disable_tsc_sync

 CHANGELOG=2Emd                           |   3 +
 docs/misc/xen-command-line=2Epandoc      |   5 +-
 tools/flask/policy/modules/dom0=2Ete     |   2 -
 xen/arch/x86/acpi/cpufreq/cpufreq=2Ec    |   2 +-
 xen/arch/x86/cpu/amd=2Ec                 |   1 -
 xen/arch/x86/cpu/centaur=2Ec             |   4 +-
 xen/arch/x86/cpu/hygon=2Ec               |   1 -
 xen/arch/x86/cpu/intel=2Ec               |   5 +-
 xen/arch/x86/cpu/shanghai=2Ec            |   1 -
 xen/arch/x86/include/asm/cpufeatures=2Eh |   1 -
 xen/arch/x86/include/asm/time=2Eh        |   2 -
 xen/arch/x86/msr=2Ec                     |  15 +-
 xen/arch/x86/platform_hypercall=2Ec      |  68 ------
 xen/arch/x86/pv/emul-priv-op=2Ec         |  12 +-
 xen/arch/x86/smpboot=2Ec                 |  12 --
 xen/arch/x86/time=2Ec                    | 277 ++-----------------------
 xen/drivers/cpufreq/cpufreq=2Ec          |  14 +-
 xen/include/public/platform=2Eh          |   3 +
 xen/include/xen/sched=2Eh                |  20 +-
 xen/xsm/flask/hooks=2Ec                  |   6 -
 xen/xsm/flask/policy/access_vectors    |   4 -
 21 files changed, 35 insertions(+), 423 deletions(-)

--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.5b6.5dbb47b0929198a0.1a2659f9490.32ac45068b482336=---

