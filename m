Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2D9606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PHNiOr1U
Received: from list by lists.xenproject.org with outflank-mailman.1522933.1709909 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbmdA-0007vw-Mt; Thu, 10 Dec 2026 22:28:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522933.1709909; Thu, 10 Dec 2026 22:28:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbmdA-0007vp-KA; Thu, 10 Dec 2026 22:28:52 +0000
Received: by outflank-mailman (input) for mailman id 1522933;
 Thu, 10 Dec 2026 22:28:52 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xbmdA-0007vj-0o
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 22:28:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbmd9-002mMa-2w
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 23:28:51 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1b279d-e002-0a2a0a5209dd-0a2a4509e742-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 23:28:50 +0100
Received: from [209.85.128.44] (helo=mail-wm1-f44.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1b27a2-be1a-0a2a45090019-d155802cd047-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 23:28:50 +0100
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so2681155e9.2
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 14:28:50 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28aebf83sm7765405e9.4.2026.12.10.14.28.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:28:49 -0800 (PST)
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
        d=baylibre.com; s=google; t=1796941730; x=1797546530; darn=lists.xenproject.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=y28rJtyx+JXWAE4GrR5Kmr+jACqUHr15stJ3EkBo1H8=;
        b=PHNiOr1UlK8H65WCPn/zYD8mrYoz2Zmabi/EvUz7gIzqEhl5oZp9u18phuXdulOMdK
         5qpb4Sn6J8MR3wLexIPX4NA8/B/IMJrf66mhHie3HrK9UR4Z3fvPhtswIlUvuZ0PtrvW
         7f3BYAQwlHsp9k2lyRRv0WtE7xNxGVED4W5G6lz63xSNFli4/HhuUHkWzWEeCj5TMU93
         JVVvjH/67zGU9JsTxEndHPJv72HtXvacCGTlXJoLM0F7RBz1TewndlhKzSNzEW/M4zuk
         hZd2U+7m1fs7ysvoU4d13ZvaH87NNqsMuiurakOynYEh8jSbSlcNwLDuJRXh5hV88ZM7
         cGhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941730; x=1797546530;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y28rJtyx+JXWAE4GrR5Kmr+jACqUHr15stJ3EkBo1H8=;
        b=Gm3/xng+qrozfBDRlyePl6Huo3oLPk9w/9vikf77VMwFLk4lX5tVGWgci/zf/XmPh5
         Ta674GPkpOPdFekMW7lZ0YVjB0mf+Mab0+sIUizpy4JAsaILdVEVFewhiLByxRCWbWP2
         QJBNBtMw0PmgUJ1xAvMWHt8AtYplTrjv/s7G51AZeSrZVGrJfHnt9CCT2suayj36ABlp
         0W16VnAuMr4CutgA3ZR3pw05w5/7dkJ91+R64v/1ZRn+oG3S2vw8zEOtsKQwqV7ICJNY
         SIepodOayoB5i2vgR1NP15oSiIgWI0vQDI0WO88YkMxPnpJ3tRbTZxWsOvAKLfTOb4Uz
         ceCA==
X-Gm-Message-State: APuU4Z8N1Wck79RFwNx/L8W57kGBJQ6y4D0IN+q7pm6+2XH4RVnzHBbP
	TAwinx9629Rs3M9L2S/AAaion1wvJQoSXAAoZI8/FL7wnj5jfzXkQGwByzs+J+H+YSo=
X-Gm-Gg: AZFdTZcfq6J6K81qmzneZUSNH1PpYCYFHVvgDZ8AKComRx5OuWDq2MP21clMGMDCMjk
	7wVcJ0fRwhK+9YhiZ1oCSXFM4nslpa30kTBiQU/iZ65xkDlvNl6URER9X8wxroSMq+VPB1sOAcf
	9fo+kR7682kI0Lps2PeF9MrAalheGSmIY0uCU6wU9jtgPU3JptioVRM4evvKuHBE6uJAOA3n+E3
	aBWM0jvMlNEuuMMSb0kLJ2+3LPbjHMrtU5uvHP5jaN0w+d/bH+1af07W4VIk2clZK4aXhMgD+tE
	FkgdkMXJw934Ck4c1Ze42y6Kj9uw2yjnVZ9HxqbCR/ob9xnOU+ykndRNigPUPV61c1c1iQ5a7lM
	OQlE4O5FElq8gcDuKSgYCpVMOs0z1+mlt6ygh7GxRWruMWLfg8gnIMssJ2f+Goafk5oO5chZGpt
	ioNUhcus3tMGTctT491ppx3SEGKarRK3+KhWL9Pzqhnfus3KagC/pDmzXg+Ua3mNGOjhnVej1MA
	wQMUsfIZ2C99xN85f7I554Sh0ibujhHuDDSacrevtuWg/UR8nuM6wz5R5khQ4nXxrjxnrLEjK6u
	us0ke3v//NuuCkG7O8Bgk3N+Q1qLFqy1trq93QOyVmK18+0MsRGlcfUbU/PveXUdLcWoDXJzk+z
	NMQ==
X-Received: by 2002:a05:600c:354b:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bc27a5a28dmr12786965e9.30.1796941730402;
        Thu, 10 Dec 2026 14:28:50 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH v2 0/2] xen/riscv: fix Smstateen handling for Xen and
 guests
Date: Thu, 10 Dec 2026 23:28:41 +0100
Message-Id: <20261210-riscv-guest-stateen-v2-0-ed7e29414c6d@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJknG2sC/32NQQ6CMBBFr0Jm7RhawKIr72FYtHSESRRMpzYSw
 t2tHMDle8l/fwWhwCRwKVYIlFh4njLoQwH9aKeBkH1m0KU+Ka1KDCx9wuFNElGijUQTekVVa2r
 XGl9BXr4C3fmzV29d5pElzmHZT5L62f+9pLBE72xDpjL1uW2uzi4PdoGO/fyEbtu2L8DBMYC5A
 AAA
To: xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.13.0
X-purgate-ID: tlsNG-bad1c0/1796941730-BFAD0034-30C8FC3E/0/0
X-purgate-type: clean
X-purgate-size: 1340
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two problems with Smstateen, both visible on QEMU virt with
-cpu rv64,smstateen=on:

- Xen trusts "riscv,isa" for Smstateen, but hstateen0 is usable from
  HS-mode only if M-mode has set mstateen0.SE0. With firmware that
  doesn't, Xen crashes during boot on its first access to hstateen0,
  with no hint at the cause.

- Guests are told about Smstateen, yet any access to sstateen0-3 traps,
  because hstateen0-3.SE is never set.

Patch 1 turns the first into a panic() pointing at the firmware, patch 2
stops advertising the extension to guests.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
Changes in v2:
- Patch 1: panic() instead of ignoring the extension, as guests can't
  work without hstateen0 (Oleksii)
- Patch 2: hide Smstateen from guests instead of letting them access
  sstateen0-3 (Oleksii)
- Link to v1: https://lore.kernel.org/r/20261210-riscv-guest-stateen-v1-0-dba5e7374985@baylibre.com

---
Carlo Caione (2):
      xen/riscv: panic if hstateen0 isn't accessible
      xen/riscv: don't expose Smstateen to guests

 xen/arch/riscv/cpufeature.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)
---
base-commit: 0bb2cc5cde1d0d037e7a22d6a0f860b46fddd2de
change-id: 20261210-riscv-guest-stateen-d1e3874b87d3

Best regards,
-- 
Carlo Caione <ccaione@baylibre.com>


