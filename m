Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E35B606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6YVvTu2
Received: from list by lists.xenproject.org with outflank-mailman.1552599.1724268 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizMe-0007QV-24; Wed, 30 Dec 2026 19:29:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552599.1724268; Wed, 30 Dec 2026 19:29:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizMd-0007QN-Va; Wed, 30 Dec 2026 19:29:35 +0000
Received: by outflank-mailman (input) for mailman id 1552599;
 Wed, 30 Dec 2026 12:33:04 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <tokita.hiroshi@gmail.com>) id 1xisrY-0001yC-Lw
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 12:33:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xisrX-00797C-Jb
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 13:33:03 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <tokita.hiroshi@gmail.com>)
 id 6b34f9fd-02d0-0a2a0a5309dd-0a2a45018872-6
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 13:33:03 +0100
Received: from [74.125.82.174] (helo=mail-dy1-f174.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <tokita.hiroshi@gmail.com>)
 id 6b34f9fe-5bcc-0a2a45010019-4a7d52aeacf6-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 13:33:03 +0100
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-38d03109f4cso3033901eec.0
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 04:33:03 -0800 (PST)
Received: from um890pro.localdomain ([240b:10:2f01:2600:cd25:1479:e22e:28c])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d4f4535c9sm28776912eec.5.2026.12.30.04.32.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:33:00 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798633981; x=1799238781; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a1KQX4cR3hrulYKVNQ/fb8Ss7sCSgqwud34WfORx9vM=;
        b=G6YVvTu21nJ9aT/L+dK3NLLaeBaNMb4/ZJT6Y1qJH7simgkNNyPjG3c8hREVHDWAeu
         qc8uYa/+0PeazbCwrrqTUkOraNV9QdWF9KSzrzPdD/Hzsl1m4yU0EXkEgb47CvHJwtIq
         BDFvpubWFDxAZST5w8mhRPGeNdPFDSXw/yJch0fEbrfATMwQ1VzdKE05p3f1uh8kDRca
         HbSw1Zf8MORIocP9Jtsa1k64WIhrAY5Rq1THM/RdsEcpZT0fLEp5zFImyt8e5FvmPguY
         oVJ88yqkVD+iIGhz8jHsChXsiRpJBkcAqkqGGxDf3mQgGvxR0xOplNPFfy63iBVuJ/UQ
         uXwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798633981; x=1799238781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a1KQX4cR3hrulYKVNQ/fb8Ss7sCSgqwud34WfORx9vM=;
        b=PH6gblbMpjD+HWtHSQvJtvhIz2+kC6DfkSjFkkFl/k/Kzwr/j0w8ZqOBNUuCg+zvxr
         IWIGs0QOV4ASR7PnWVLVW+Bgj+a7Ib43XPNKuMebrEH/hxee9miI7aXKnq+NAkMIyt+S
         2UCoLzCArMOaKoQ6SDodb8IgU4LrB7AxFMf4UKyRU9bIo7S2zaaf5sCaGeLLZKNuDaAf
         kR1y0+tUCoI0EckuhNjRT3LT+WGQ1+EM3RnDUdFzu/8WgqgehimgaEDvPMNL34ioOZvH
         7Gz0vtuXLJwKHX7rM7ndTMXvAT3zidB5z8pnen6G1Z+0mI0Sn5RUAsKhVv8NM8DEcBy3
         vFiw==
X-Gm-Message-State: AB4q+uGPmDkBg9AYUNc1F0fXOBiKA/mENxb1WlZKoLtmWTHsHMrHC4f1
	VpXa2DPniPfVRY31nnx9wGNvvmpdMCSRpoIE6aWn6oqe8dXEKnNnXwajKc6bAF8rVbc=
X-Gm-Gg: AZFdTZdpk3SvKrhK0hMlMtsyC89nRtIr+KdYVbuP0MIHplXP2Fd5APUDAeCitnNPkPU
	HcQF+CG+pr6tQlN9fV/Uca/JsvobmJ+4IBcDBGRYY0GKDbooUXfAXwE4YoaFkH8HtQIkDsSU8IP
	NGZtJRE8cyf6lLrB4OeXytpv2R2SGzx2aMhbEjVfAGNaEQTExHab/lQO4jWNI/RtCHfCK179qhX
	l8qSuEOhOjagAhk6pVDspjL7dGxEunQcoVOlyjJ5v4dfPTuaQ2DZ8lCSUNHVsUF7FLlu2XI26NA
	lWn+Nbs8dyNokuk6AnRfxOwXIT20kUkpONUJC8FsnO2gDjJv+SN4i/yn4AIbEe6tXUu+8BXEZFS
	eVLs3KrJXvZI1S8EthW4ZfiNt9/DQzYczYHQwNNr9SHgOIhAZaHfIX5UcP8WS9SRyB+/Y1kMG1s
	INkNHR2pXJ59zoaNmZvRLNtQ5hYNRBpk9xyvbrmncCkwT2u6CssYolZMlTeRdiMGrcaV5Fjbbp2
	rofmDU8JXr7Seh7GqxeduWD46Yy1fMKnAOJKiapMNTvNORsBxzipyF+6NqS1k8K4gkcj8JlqIp8
	JUdrk6s3zT9m9lAnDfIdlc5dwbbMBnn03fwsG52MR4ECrIe0clmpEI8wqGgOufVkFtrAPqEU8we
	cepbbC3yavWha+8cW9RrahHEazrHHNPp/WljYIigtSzrVtdXIF04OLR3wLHmQ
X-Received: by 2002:a05:7300:dc05:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38b18206227mr38505062eec.8.1798633981230;
        Wed, 30 Dec 2026 04:33:01 -0800 (PST)
From: TOKITA Hiroshi <tokita.hiroshi@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: oleksii.kurochko@gmail.com,
	TOKITA Hiroshi <tokita.hiroshi@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH] xen/public: Correct the SPDX license identifier in arch-riscv.h
Date: Wed, 30 Dec 2026 21:32:34 +0900
Message-ID: <20261230123234.236155-1-tokita.hiroshi@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1798633983-BC6E65FD-AC626BFD/0/0
X-purgate-type: clean
X-purgate-size: 908
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arch-riscv.h was introduced with a GPL-2.0-or-later SPDX identifier.
This conflicts with the MIT license specified in CONTRIBUTING for
Xen public headers and caused uncertainty about whether Zephyr could
reuse the header.

The original author confirmed that the header should be licensed
under MIT. Update the SPDX identifier accordingly.

Signed-off-by: TOKITA Hiroshi <tokita.hiroshi@gmail.com>
---
 xen/include/public/arch-riscv.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/include/public/arch-riscv.h b/xen/include/public/arch-riscv.h
index 1990a1eb74..bf3594cbf5 100644
--- a/xen/include/public/arch-riscv.h
+++ b/xen/include/public/arch-riscv.h
@@ -1,4 +1,4 @@
-/* SPDX-License-Identifier: GPL-2.0-or-later */
+/* SPDX-License-Identifier: MIT */
 /*
  * Guest OS interface to RISC-V Xen.
  * Initially based on the ARM implementation.
-- 
2.53.0


