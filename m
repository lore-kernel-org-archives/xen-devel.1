Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C732606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPL2CdCj
Received: from list by lists.xenproject.org with outflank-mailman.1552275.1723953 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xicTa-000542-7n; Tue, 29 Dec 2026 19:03:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552275.1723953; Tue, 29 Dec 2026 19:03:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xicTa-00053t-4c; Tue, 29 Dec 2026 19:03:14 +0000
Received: by outflank-mailman (input) for mailman id 1552275;
 Tue, 29 Dec 2026 19:03:12 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xicTY-00053g-RW
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 19:03:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xicTY-00Agxd-0l
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 20:03:12 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3403e4-8faa-0a2a0a5109dd-0a2a4508a936-8
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 20:03:12 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3403ef-f659-0a2a45080019-d155802fa561-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 20:03:11 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bf3f0d44e6so5194415e9.1
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 11:03:11 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101d0a1sm802660935e9.5.2026.12.29.11.03.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 11:03:11 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798570991; x=1799175791; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQc5zSP39tLMyI8E+vKI0OOzK4L1nQPoc5MPNzcpwfU=;
        b=vPL2CdCjX2azBwIWjopqY8Dqsj0UUaYJnvQelzTgTMs780eVcq2HX6dXzqI6HblfkA
         JiTdigAGewUKZn9A6inUZ6lXvVohz6lb3DrBVmcVNIpsn/TttYGYw/5ALhfHIxqde7DT
         ne8XfH8kKaoOQVGZl2+LRjnCNX66cgU4sfpHP0CDa/MFzDpsEcy+g5MnqqCu9lvYR3eq
         caVElip4nsBnR5JtLbxcxLISqLhUysUWU97vDmZROgMhznyUNmAGolHJtHH24DHocKa9
         RS7id00BMe6QkAhlVqKxzJ83C/nCLxk+Gdfn2U6AzHuI2rq0i8VMCbnkLJXpdYI9417r
         mSJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570991; x=1799175791;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQc5zSP39tLMyI8E+vKI0OOzK4L1nQPoc5MPNzcpwfU=;
        b=U84TMJiliv7RGKmUP8fkvLkQZzYPnfsdIhGaiC+Kd2iI40o9x9O0hosrf5DFycVK32
         1pi/Kprq5noSsKqKM6ig7ZS9YItTTpHN+Xzfq6OMd9P3lqDt8wGTCvbKWUZkM/XbY5j9
         8XAopgD8EdPAOsxx1esYpJ9gL0yn1ykyO3ynjSN/RMJRujrWxt7AVHEhOZnf/w30JX2x
         wtTmDiy8HGEcqmwVwALUd6Jzb1eFutnST3v5CD0LB978POOe1LKlSCmXBRKSnQMlRz2u
         Z2EM+N/WxhUpi0EjbqOsgIB6dDE7bY5qZA0GaCvRI2+qrMc3sonjG8jlKSNAT9fd501U
         xlAg==
X-Gm-Message-State: AB4q+uEZ2KS5s4LQ7DMkbeO0EN0EQOaNNjUVjGZvLlizDVwv8+w1LPhn
	IHfgfR1TWgxowZ1Axk+JXKFwT5oCuCL46RpVR7vBk4rf/pghDs/qlS169+tAYw==
X-Gm-Gg: AZFdTZfmkLrmuQMSC5/gPFigsFo2aTVTorBAYPJPWO3cyVZvq2NiToCN4VD/tD2znjI
	MUkSFgxtexPtJF/+619asVBR0uBbEz8k2QHzZroYpL5QnkJ39iwMZp6Y3Y3RC6miYY2dAGJmpvy
	EbSiCICiSef2s9Bqthz1bUe8aQSF4UznkpYerzooafTSIwLiqW4ApKhx6TtwU34PKRBlC5dvSZH
	e5ITf+A5lOuQXhWglpqc8Sk5VoW+2UT4WY9dltaYjI2ZSnIsKM0O/Kb/jE3wbQE6pIlan8fxvsP
	CAQHVl1SYdRsKwkmy2qGSnUmUE1XvYWSbLvxEOYTjYUp4VxgsgPxohhjdWkLG942LNlweNvHMu6
	RHbM+rqK2IGKdzPSJUvQLH4cHJUqMqGbukHLNXHN/ozOA7ISb3tFZuMsnVbyVtJ/XiMQNQa6q5w
	vSvTDDXCGz7r5QYM/mYlv4BzzhyHfbQZVA9WoMUiQ/FmPiDnuWz0MvqlkLp6E3wWUPIeGzfCx4P
	mpIUcAgTjrSsyWsD3pr8B5EQRrJO8p3U0awj+YUzBLreMpEmHBH87SRBMhAmyNi48xDN+kga+J4
	KFqM7lBJf7J5zmviwbgplthneZtzMZVhmZxCnPm9XsyF3kWrfWEq4PvNcawCIcI6ze02khqQDaZ
	kk3nb8G7cnsY/1Q==
X-Received: by 2002:a05:600c:4e90:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdcf8b5cbemr392921195e9.16.1798570991284;
        Tue, 29 Dec 2026 11:03:11 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v2 0/2] xen/riscv: fix IMSIC identity counts taken from the DT
Date: Tue, 29 Dec 2026 20:03:06 +0100
Message-ID: <cover.1798539673.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1798570991-CC97287B-401EE8FD/0/0
X-purgate-type: clean
X-purgate-size: 989
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The number of identities reported to a guest in its IMSIC node is based on
the host's IMSIC node, but a missing riscv,num-guest-ids isn't handled as
the DT binding says, and invalid values aren't rejected.

Patch 1 fixes the default and checks the range of riscv,num-guest-ids.
Patch 2, which depends on patch 1, also checks that both riscv,num-ids and
riscv,num-guest-ids are one less than a multiple of 64, as the AIA spec
requires.

Tested by building for riscv64 (debug and non-debug) and by booting Xen in
QEMU, without guests, with valid and invalid values of both properties.

---
Changes in v2:
 - Patch 1: also check the range of riscv,num-guest-ids.
 - Patch 2: new.
---

Oleksii Kurochko (2):
  xen/riscv: fix the number of IMSIC identities reported to guests
  xen/riscv: check that IMSIC identity counts are 64 * n - 1

 xen/arch/riscv/imsic.c | 35 ++++++++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 7 deletions(-)

-- 
2.56.1


