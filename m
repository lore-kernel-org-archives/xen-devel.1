Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F974606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jagpjuGR
Received: from list by lists.xenproject.org with outflank-mailman.1523452.1710227 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbvem-00008e-Rj; Fri, 11 Dec 2026 08:07:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523452.1710227; Fri, 11 Dec 2026 08:07:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbvem-00008X-Og; Fri, 11 Dec 2026 08:07:08 +0000
Received: by outflank-mailman (input) for mailman id 1523452;
 Fri, 11 Dec 2026 08:07:08 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xbvem-00008N-9P
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 08:07:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbvel-00FNOv-IJ
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 09:07:07 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1baf27-8faa-0a2a0a5109dd-0a2a4503d876-16
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 09:07:07 +0100
Received: from [209.85.128.44] (helo=mail-wm1-f44.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1baf2b-fae8-0a2a45030019-d155802ced2f-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 09:07:07 +0100
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so5197015e9.1
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 00:07:07 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28b118dasm26730375e9.2.2026.12.11.00.07.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 00:07:06 -0800 (PST)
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
        d=baylibre.com; s=google; t=1796976427; x=1797581227; darn=lists.xenproject.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=y28rJtyx+JXWAE4GrR5Kmr+jACqUHr15stJ3EkBo1H8=;
        b=jagpjuGROiE7rguYsRB6mcuJ+R3NGaauEwSHC23IE2qgwHTYvU5sYPAk0g7bwWHAZu
         Lyra9VF2cV8WoC5KP2CXXwES7WvngL7QArW2hbmQo8FG3wJVRcK7xiidSTPwtJkl2jBh
         gjYB41ZhaL0Pwla4v250XPAI/OcmYDP4bdPgqUo0+gAWM/+sBttLYJ2ViYQk4+xJ1BaS
         Ra2+bMRj640pDXwTil9O3QKNuKptgoiFFgNPOXnNGeFCGv8JrkKjwt0TodQqE1+7vaaq
         vij0rR9X5bQI2A24HhSLPHF5OVhtsc6m03C5+m6AQMN3SQAgZ9TqxjsTmSSw2ap3bIJt
         0Cqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976427; x=1797581227;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y28rJtyx+JXWAE4GrR5Kmr+jACqUHr15stJ3EkBo1H8=;
        b=J5UAtsmHUsR6djzx6FpVJiu6snD2keMPHDDB9eXIHE+Y5JKdjk09rpjOnI4Xsha/3Z
         +lX478SzPkKcDHBh8aMEGaT44/kRy3eqEszf5oqdj6/+x064S9J5FOfgs1WQsFuloYs2
         cYJ5qipWIF4zox26qxLIF1zSWXOLqU4upbsEfZkH/VkkaOCoMpIC7ZMzeBCR6S8hCfeF
         3aILwfLOToWnf5u35y6LkjU7qqHDBsE8JvkSdaoNf4csn5B+t3Qfj+aZIifCV7c4z6+/
         SbvMcyj8tdtltTarw+jv3YcUinnYGjJnK2xFzQYBpBSqRHOukTTNLQEn6Cq6df8qNbps
         cshw==
X-Gm-Message-State: APuU4Z+ZvNiYLccdrUujnfiWpsZI9XeWWgkRCmR1FpKvMLWVYx8KIuoL
	loSyYXtmJY8yZEpAKKfiLdV5XMoHI+gBmwZ7qdPHkKXLuV8oY4dudmHw1APfUaGuMN4=
X-Gm-Gg: AZFdTZd2vabqwQE+TbjyFnJfTmjE+lPJP2hKVcJCq5bWiB+NdsxxnYWYOvQXz9LtsJK
	EO0XtVQoP04GQL8wGa715z40HGMNxYXQpjpEclGPX2IOAe/8NNMFtBULcc6FhuzSkRroLMa5dyJ
	IfV9xVPsliXiioZNxljDxZ/pGZJwFsSMLTcFMsVdnwSmS5ur5qXI6B4iHl6l6u2kIio8d4N5VCK
	p5HLZc71bTiwO3kaU9HzH8JU6Nk6+d5mTBEbmtOmiA2J3usr0DPHvXfjQP92DqjKeUBC5kfl/OO
	eVAqb9FxhHquWLIHXIgxdZlbMmj1Ka0RU5ScShJDYkvPo/9+uHFyAbsED/0AAREwl2HjNiX3w6l
	ZyEEk/bjPM681coeQnfzwwx0fkH4EPoR6bTZ/Vqz+akA+uZpYStWGVDfDt6aEfmSSarLv34K8M+
	eX+Cs0ldCg3TryoXtC6uSB+OUPZ3/oVSBdubD+vU1nhvMW23enjvi5nBojw+KJIZbgr6dozISEN
	qBklg4aEzSd7dqpeuQwH+78HlodKWQ2fgNe4vrzfeSLR/rLOK89YPXCvJ1KbEdk0CM09UdqEfkc
	VMqJZC+vKknwAwhJCYRhlffwGvU+dMn8S3tDL4j6cEia69xPqSzFKLTXgyr8Yo7Bw8R/b4xGAMC
	rBw==
X-Received: by 2002:a05:600c:548d:b0:4bb:f744:73d5 with SMTP id 5b1f17b1804b1-4bc27a20102mr30318065e9.18.1796976426835;
        Fri, 11 Dec 2026 00:07:06 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH RESEND v2 0/2] xen/riscv: fix Smstateen handling for Xen
 and guests
Date: Fri, 11 Dec 2026 09:06:50 +0100
Message-Id: <20261211-riscv-guest-stateen-v2-0-c2250708e112@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
X-purgate-ID: tlsNG-33051d/1796976427-6D2D84E9-D707DD55/0/0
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


