Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B38606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lC2QwO50
Received: from list by lists.xenproject.org with outflank-mailman.1552014.1723701 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiSid-0002b7-4B; Tue, 29 Dec 2026 08:38:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552014.1723701; Tue, 29 Dec 2026 08:38:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiSid-0002b0-1I; Tue, 29 Dec 2026 08:38:07 +0000
Received: by outflank-mailman (input) for mailman id 1552014;
 Tue, 29 Dec 2026 08:38:05 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xiSib-0002ai-7r
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 08:38:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiSia-009EN1-4q
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 09:38:04 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b337161-e002-0a2a0a5209dd-0a2a4501e620-16
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 09:38:03 +0100
Received: from [209.85.221.53] (helo=mail-wr1-f53.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b33716b-5bcc-0a2a45010019-d155dd35d1d6-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 09:38:03 +0100
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4ef5f92842eso4333355f8f.3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 00:38:03 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm47038905f8f.33.2026.12.29.00.38.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:38:02 -0800 (PST)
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
        d=baylibre.com; s=google; t=1798533483; x=1799138283; darn=lists.xenproject.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UGpQjhl0AOJAULS/GVIXZSlRoWRAkmfHD9F2DUEUhvg=;
        b=lC2QwO50nnnqRtH88c/XlKzq6cDPqQMRVmLiKN0qBMjHEIX97hRx4eQSxPc00v0Nz4
         XkA0I6KN0fBw2LGia4LIykxzJDweMcjpn+ZKIlS765ybYksXOCTMNbms0CEIzRrS1TPT
         KkzC2gyAuHru2XJKIEv9tCAL67KA/9fEkijSM+ivMCo1Exa44Pl2Q5Mnyi3Q+FTF2h5i
         c6igghr3TuA6ZiybGh1tmuskUQwsIALWuAGIY3uAHNAd5ObtWWVZrDjCWhOHU7rNphR5
         1i+tnZMlLF2hueSeUk6bByeO+1N+2kSuiw+TC7q9X4qVqfM+rfHmHWB/12LXOd6rP2oO
         w/Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533483; x=1799138283;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UGpQjhl0AOJAULS/GVIXZSlRoWRAkmfHD9F2DUEUhvg=;
        b=hbSJl18U6dL0kwHexkFCx1bqnlEclviAB9TpugCoVdNU2zTEL+lMAsQRtPyf+6xjl4
         wCYGI8oJr/bqs1r9UIqELppa9F+7TwekpfPbY42qj/ikA91/xgrGeI05OW7kMMISYFtL
         mdw2LTaDChu2wKVxXMAd1Kwj8jEz9etB+LrcjQPs6XLE5aqxI5gJaQ/oIxMg0Pw6wc9c
         AiW8ZqLZkGRWE2pir0sGZ4ofl4bzgeWe9XGeBpV4uWygrlR1J3GGpVsJem8vMxkJiCEp
         zzSAU97BWyJ+ww7kULzDoUgY7ITqrPeVXzGxJus9KeoJkI1IbGdRu8qSCMTfMzYxHNV1
         Ju/g==
X-Gm-Message-State: AB4q+uFate2Wqgy7PwAXOY5EKfEcX+4QhYbYhDflBPas+tyqHdBzqbka
	jYSrHXKnccQG+ikc/f8bs42aaUwVUJSKMQnXG7GzMFiJgeJq0WxojD6aoOCW0TFbWDamR8JgziC
	VQ3parAc=
X-Gm-Gg: AZFdTZfHq94FH33VHPFz4sovryv2H/ZtdxItiZErZKHCb2AJ0d4kuc1g7m2YhscNNF6
	ICDK8sE00A2ThCdstiSCnTNIwG2P/ys7tDrg2mgbeNIhd2bPAgeqaQNaQ+DoJNJjjLwVlqMo6W7
	EMD4AvUnzUDEKrmp8XAV6kEiZQnUHxlLYVpSt0bZqw3e72bE8ZX+rAA4omJ9FuXRSu0YLEc+Qza
	o41zzx2wtzcAPgh1MVCsenqvoetS3F63ShauurptZxnDnPi+N0HkNjlIlnQs6ziINmAk0VxLnWV
	tttaS+BRQD8956vWJ/DElvofDPNB59tHgbwsv18ySVw8nE/S0Iw7lGmOfi/BrfXcY3OI++mnYgF
	OiC6gibYOSs0ob6vTAkwAI62DsSABAHpAFbDMRhkXhfXDiwdacAcVl6W+WgfxYQHSJND1G/Oimi
	YAriTj4i3mvWujXSfofNoOE1LnwlH4afZPbzMEpmbQ/ji/E+TdvqqsVr82El4ZMYnGDmklCJQ2W
	Ob7o8PtrzSbcJuxY7O/TEsNFd8o1Ksvy2fp+f/IJc9jWFYv+Y9gwk56ybcHocN0rKFbZqWxLV3a
	QW9L/tGunE+zCaUbXIZNkdMLi/BpCPMi0l5sKAB37hoM+2N3WD0aCvsycUd1To/8spsGebscdhW
	VwEfTVhCEXzVMMj16JXpuy+E=
X-Received: by 2002:a05:6000:2285:b0:4ef:eee0:2486 with SMTP id ffacd0b85a97d-4f00def0969mr34819638f8f.35.1798533482958;
        Tue, 29 Dec 2026 00:38:02 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH 0/2] Replace the no-op data cache maintenance on RISC-V
Date: Tue, 29 Dec 2026 09:38:00 +0100
Message-Id: <20261229-riscv-dcache-zicbom-v1-0-cefa0632d2bf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGhxM2sC/x3MSQqAMAxA0atI1gZsHKBeRVzUNGoWDrQgYvHuF
 pdv8X+CKEElQl8kCHJp1GPPMGUBvLp9EVSfDVRRZ4gsBo18oWfHq+CjPB0bGjvbpmq5Juchl2e
 QWe//Oozv+wG8jMmUZQAAAA==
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
 Doug Goldstein <cardoe@cardoe.com>, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.13.0
X-purgate-ID: tlsNG-d62444/1798533483-4E5455FD-A6D67AE9/0/0
X-purgate-type: clean
X-purgate-size: 1137
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

flush_page_to_ram() doesn't clean anything on RISC-V, as the functions it
relies on are no-ops. What scrubbing writes to a page can hence still be
in the d-cache when the page is given to a guest, which is free to map it
as non-cacheable and read the old content from RAM.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
Carlo Caione (2):
      xen/riscv: implement d-cache maintenance with Zicbom
      xen/riscv: drop CONFIG_QEMU_PLATFORM

 automation/gitlab-ci/build.yaml         |  1 -
 xen/arch/riscv/Kconfig                  |  2 -
 xen/arch/riscv/configs/tiny64_defconfig |  1 -
 xen/arch/riscv/cpufeature.c             | 79 +++++++++++++++++++++++++++++++++
 xen/arch/riscv/include/asm/cpufeature.h |  3 +-
 xen/arch/riscv/include/asm/insn-defs.h  | 13 ++++++
 xen/arch/riscv/include/asm/page.h       | 39 +++++++++++++---
 xen/arch/riscv/platforms/Kconfig        |  5 ---
 8 files changed, 127 insertions(+), 16 deletions(-)
---
base-commit: 3f7532382465341db50c4055f23b0012cf10ed5f
change-id: 20261229-riscv-dcache-zicbom-19f9405c32ad

Best regards,
-- 
Carlo Caione <ccaione@baylibre.com>


