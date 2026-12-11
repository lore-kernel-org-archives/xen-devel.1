Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2985606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EoZ+ob1x
Received: from list by lists.xenproject.org with outflank-mailman.1523797.1710382 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbzQA-0005En-5m; Fri, 11 Dec 2026 12:08:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523797.1710382; Fri, 11 Dec 2026 12:08:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbzQA-0005Eg-1u; Fri, 11 Dec 2026 12:08:18 +0000
Received: by outflank-mailman (input) for mailman id 1523797;
 Fri, 11 Dec 2026 12:08:16 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xbzQ8-0005ET-Rz
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 12:08:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbzQ8-006KPx-4t
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 13:08:16 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1be7a2-bab6-0a2a0a5309dd-0a2a450cb0c6-28
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 13:08:15 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1be7af-f479-0a2a450c0019-d155802fe504-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 13:08:15 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bc1c1fd5bfso7483795e9.1
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 04:08:15 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27a0e290sm37742745e9.0.2026.12.11.04.08.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:08:14 -0800 (PST)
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
        d=baylibre.com; s=google; t=1796990895; x=1797595695; darn=lists.xenproject.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qLwjJ4LcBLeGXPFc7nLE/mmp1PQHnJEfkkqW5zQpmrk=;
        b=EoZ+ob1xppV4pMiwXu/jIKrmOYJmLAH+7JW2plROhPTklTNlzSkKMd9sf6BZ7tpop1
         SC5tSe+bzhj1lwZTDk+VbsqDR6ApeYvDxlOM50IB49uZjib0ekAMRhBZCeCrtwP9FOmU
         Ewox3IZQixSTH94RAPjDMzAt38PYgTnpIbrbeGlRNLAY69VeP93QoVuZzmKh2kLqmrJy
         r8JRxfz2hEdPxJAenXbKt+y/mwmm+mf1SijfSZRh6U2Q0jlPkPydg/1HhTMNUhZkvAEB
         lJToURg0o2nh2XObbN+tDP2yf7PawAt0iknYixzmcbKNS/YXJe2VJDlO72YnpRrot1Gt
         BIJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990895; x=1797595695;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qLwjJ4LcBLeGXPFc7nLE/mmp1PQHnJEfkkqW5zQpmrk=;
        b=PIN1S+3/jrnyy2NOvTxTUfW8y8pihxCUErh1ym+m6nfXFtd6GcsP73r1Yesi5eaxni
         KMzVtxR+TdjuXcd/U74Kbwa9eh5qVI5vmW8UQSDSf0b1aKjfjYcAgcATVjf1XfKRS0oI
         GbNfoXXlrJlC65PXmQ+6hRrI9hVF1ITahRfMZj+fPmyIbyqtm1TLK7BvwTmMQIlr7D63
         z5X7qtgBOKRe8urihU/URTelZ/N2BTp95LUt16NkfONi121SD/GusZ0LiR/3uWYJe9iG
         45ZsrQMJ3JkvS6pBOiKcmwmUNtuc5i7C9FRt8sAsjpC8b9mCY0la+Z94iRHkU68V1bb+
         nqmA==
X-Gm-Message-State: APuU4Z+lO2flp1NUKRD5D4afR54AHmmM5suUODsEo+SrwqgxV2ZD3Jdp
	GqyOKtMuSb2M43fnFCnmkSmMfzTGb9UL+yv4QAYeE8SJYgN8aF62O9qjAcyk16t5xKQ=
X-Gm-Gg: AZFdTZeUNc0/1Zqq1Us5NdZ8xbnHAkSPylIpOBQ1eO8FfGqHk+Qx4IAGueLgAijMe55
	1wHnk9U9Zhj90aYzJjc9K95JAJAFLR0JS6NjsihRJOzHKCIszIIAbdLKMR1Wi41mcXa9d4DsgQv
	Zjs1u5DZk322tNlj4QkQVtyNC52s2k5tgW82bal00CEvlIS4A/tv6NWfpinLKVAhmynGgLqTktC
	lhMK2Ue4qrqVUb034ap0rucWhwtin447c47PgggJeewPBwMl0FFVP86HegjywLlPuK51vaJPWF6
	2EXyj/aCSyI760uyeIWMj3Ehb6Dn6JKz3A/4xeHMred8jaU01n57/ceTZdlvlDOmOGZ58TysvXA
	8PIPlIqOsebwFDJxzfCy6UoapDTDNIMtg4XWJAHTgVqMcMnWwyXcP8yhGZMd3JbjKXAsT0oZ2wU
	PPnUMe5FUYazTRkxDl3yv26B6a7qxR4XNMXPQE+u/C/cv6vXKy8f1rWf1WPJNEyeuqhaN/LJUUC
	Kg0qgi/xFpKeTvd2yihpdvYY3FH/O5pnwf38ms0KTkZXnAIvDoWXuyP3UEvgZ2hY8mED/pn9I6z
	zrqwn96qkX5koxCvT/tbLQFs09Lo28B1FsnhbNGiMd0pq+qoONhfyBbtz0riYBYLj9LKCp7t13Z
	gAA==
X-Received: by 2002:a05:600c:3552:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bc27b8e2b4mr45520715e9.19.1796990894805;
        Fri, 11 Dec 2026 04:08:14 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH v3 0/2] xen/riscv: fix Smstateen handling for Xen and
 guests
Date: Fri, 11 Dec 2026 13:07:54 +0100
Message-Id: <20261211-riscv-guest-stateen-v3-0-d75649d5b54d@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJrnG2sC/43Nyw6CMBCF4VchXVtDL1Bw5XsYF72MMIlS09ZGQ
 nh3C0sXxuV/kvlmIRECQiSnaiEBMkb0UwlxqIgd9TQARVea8Jq3jLOaBow20+EFMdGYdAKYqGM
 gOiVNp5wg5fIZ4IbvXb1cS48Ykw/z/iSzbf3tZUZr6oxuQAkl+645Gz3f0QQ4Wv8gG5n5HwwvD
 DgFvJdM2tZ9Meu6fgBeWTiRAAEAAA==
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
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.13.0
X-purgate-ID: tlsNG-d25034/1796990895-76EDAA5B-8BD0DE66/0/0
X-purgate-type: clean
X-purgate-size: 1585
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
Changes in v3:
- No changes. v2's patches were rejected by the list's spam filter and
  never reached xen-devel, only its cover letter did
- Link to v2: https://lore.kernel.org/r/20261210-riscv-guest-stateen-v2-0-ed7e29414c6d@baylibre.com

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
base-commit: f0afc445e94540f0ebc60905225b11b28da822c6
change-id: 20261210-riscv-guest-stateen-d1e3874b87d3

Best regards,
-- 
Carlo Caione <ccaione@baylibre.com>


