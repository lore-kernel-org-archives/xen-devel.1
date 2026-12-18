Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC09606A687
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GW0GxHsr
Received: from list by lists.xenproject.org with outflank-mailman.1539764.1717852 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeUix-00056u-Qc; Fri, 18 Dec 2026 09:58:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539764.1717852; Fri, 18 Dec 2026 09:58:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeUix-00056n-N5; Fri, 18 Dec 2026 09:58:03 +0000
Received: by outflank-mailman (input) for mailman id 1539764;
 Fri, 18 Dec 2026 09:58:03 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xeUix-00056h-6g
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 09:58:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeUiw-00C3s5-Jt
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 10:58:02 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b2503a4-8faa-0a2a0a5109dd-0a2a4508ba78-16
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 10:58:02 +0100
Received: from [209.85.221.48] (helo=mail-wr1-f48.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b2503aa-f659-0a2a45080019-d155dd30ac05-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 10:58:02 +0100
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ed3146c1c5so371937f8f.0
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 01:58:02 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327e6asm19300810f8f.35.2026.12.18.01.58.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:58:01 -0800 (PST)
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
        d=baylibre.com; s=google; t=1797587882; x=1798192682; darn=lists.xenproject.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3U47cHf9VwBTj3W3fj6jn6lyDu3M3ofi+vf4r0BLd0w=;
        b=GW0GxHsr0+8gx0JDSiNlqw42GqK2YwuxwusahjqbILoLB0w87UhBdyX5RfUX5KBlc4
         N9IGr8XHBAI68HS9hyoZOHdmy/samv8C+RP81Ty57sqr903Yf/3KgjChsVY9JuHDxh1R
         uio1+mZosubnuVrri48U4AWe+fRxj85b4Jg/9PFJidRaFGAHWzBWsFDKgjK/0pSE104Q
         lb8gnATkB+Q1h0lRDL0t/hehPEML1mYRnvrnqUI7uh+le/OSh9JeQZeeYM8zN7TH40yK
         o3/DeH+Ihn7/HpSW434SUS5h3Ge9AJEakyCRm/vszh+tDcHWGg50kvE9gnxqWwyIKSd3
         c2JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587882; x=1798192682;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3U47cHf9VwBTj3W3fj6jn6lyDu3M3ofi+vf4r0BLd0w=;
        b=fscnfuZj/XXsOwCtbABJzz0PXBZ/uXufIzQiirBLSek8U/RFZezQDSM1x5lh4muHP2
         VjfAEHeGEYVsC+f1GbORJOXnDhN7gTHSKkbscowsh01mwCe7Fn5WK8hL/XcK9eJ6R6kz
         9vNtiQdYLoYnlMlCxxMQKG5bySm5HyCHy4Eq3D94TK194Fd22e/Jh1qU+bbkBSuU0ZLH
         XKR7AWCzrU1spkSj539rnGT+6xoyePx5Ovfb+xBnQvIdw6xRMxZGFZ0llgMnyc9b9+uC
         sFWOntMvUBqH5id5aaDlBsRQ8myXu8k/S2+4Y2s8GJSWEAODBkiWAMXx44M4woMSfkG0
         SxTQ==
X-Gm-Message-State: AB4q+uFHGpJjBY5zTyItQ953PHVBqQ1oqqByLwnIhfeGsKVOXNuHPTl7
	kYXZK5EE2gnslw+rIeP+Y/DBKOIzIlondu4ITMvGAGqOZutoMQiyDWlPUNgO6H35oQg=
X-Gm-Gg: AZFdTZd7oiKy2URyMInZNZVrfjKx2SiTDjHQtsE66FXmFBeeqMS4fZgXWEoPlc8Ydj+
	HYNgjqfzIXys0L+Aq72Mxjr8gmcAIVB1SoItCW6ZFYYMOPxRwFaFA3udy0lRX5AJo2Rxfm3f6jM
	Z9SJ7A0EcKW98o+QwfpnUhcgT7IgojGWningxxNpdhuJIjJTLmhwuofTiRB9tb8fcsIdFEEzqo9
	EV2c/We864KyeqafbTotgEG1NF570difOXF34LurVH1Ipf+nOmo+397J0TnJBWmqA0xqA/fswNW
	9BX/LKIwukKj3aVOZ7Mt0UukLNV78nT3ER4ZjpKeGNBdxTl+G1+kHMEVagJLkbEYTsXFwwngujR
	MbFapziaz+qGBX4Wq/xItRRmpVBUrbys1NS9ocQbDP5wY8q3JvjBu5SnJ93jfmVqZecuRyctYOP
	WNsJfDmUNAwuLSUFKFSPP/mroEeuMXOlp9IZ2qYXj/S2/5TO/Ys/AhA8tDbbQ4tWd+mXs62MaYD
	xg9tVfHl02YGlzdzdhyaSiCMR0OID8512/hFKheoOVNB8JEDqXr6/vOrMjni6fQhZj3BAQ3k6Qg
	PY84uxyeK34UMoybPR+r6Rll0ao4cTRy2OeISN6ZBqvYWjaXo9OUsOYxggaY218BgcrNlJj7WwO
	w+qmj5pcNNTuUbdNeqv25gIawRgS9dxjokhxgwNKO4j8Y
X-Received: by 2002:a05:6000:1788:b0:4e5:1d33:66b9 with SMTP id ffacd0b85a97d-4ec1eec4c6fmr9084246f8f.57.1797587881868;
        Fri, 18 Dec 2026 01:58:01 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH 0/2] xen/riscv: don't crash on the 'd' debug key
Date: Fri, 18 Dec 2026 10:57:57 +0100
Message-Id: <20261218-riscv-debug-key-v1-0-a2f5fceeb838@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKUDJWsC/x3MwQpAQBCH8VfRnE2ZOQivIgd2/5gU2o1I3t3m+
 Dt830MRwRCpyR4KOC3atiZInpGb+3UCm08mLbQUlYqDRXeyx3BMvOBmFa1R9xgrL5SqPWC06z+
 23ft+iRAH0WEAAAA=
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
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.13.0
X-purgate-ID: tlsNG-c1860d/1797587882-CF55C87B-0006BBB0/0/0
X-purgate-type: clean
X-purgate-size: 624
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pressing the 'd' debug key crashes Xen on RISC-V: do_IRQ() doesn't record
the interrupted context and guest_mode() is still a BUG_ON stub.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
Carlo Caione (2):
      xen/riscv: set the IRQ regs in do_IRQ()
      xen/riscv: implement guest_mode()

 xen/arch/riscv/include/asm/regs.h | 9 +++++----
 xen/arch/riscv/irq.c              | 2 ++
 2 files changed, 7 insertions(+), 4 deletions(-)
---
base-commit: abfac67ceddcd55ea2c6080e40fbdc77941f4fae
change-id: 20261218-riscv-debug-key-2129e9aef8d1

Best regards,
-- 
Carlo Caione <ccaione@baylibre.com>


