Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA95606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqwBrXkc
Received: from list by lists.xenproject.org with outflank-mailman.1548272.1722576 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSN-0007yl-S3; Thu, 24 Dec 2026 16:14:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548272.1722576; Thu, 24 Dec 2026 16:14:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSM-0007qS-0d; Thu, 24 Dec 2026 16:14:18 +0000
Received: by outflank-mailman (input) for mailman id 1548272;
 Thu, 24 Dec 2026 16:14:07 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglSA-0005lj-DQ
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglS9-00EYON-Os
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:05 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44bf-bab6-0a2a0a5309dd-0a2a4507ca64-20
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:05 +0100
Received: from [209.85.218.48] (helo=mail-ej1-f48.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44cd-b4ea-0a2a45070019-d155da30dc96-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:05 +0100
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c598f0c533fso421279666b.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:05 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:04 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798128845; x=1798733645; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JEFkL+rtPp/ypBe1RWkVwDSK4PFH0BUbdzg6MtZXWZ0=;
        b=eqwBrXkcE7oLdNhWwrBRDnVZdnqiqQmY9NEnfk8GKlZiwFI80dtWA3yH5cIv8P1Opi
         TvoE3JreHgeJbaxj3hCtCf4k0UwKYXFMsk6ulxS5Hz2IkbgBPhGyYMuh3lxPWw+EN9iw
         ZnUBPRPiQLbeoeouldKTksEImqdVc2fg07ee1Nrd4u6rNFO7fMoUgm4y7PEPUFv8wsal
         1X6sLRJ8LiEdpleXg9ghMC3++aRhKFiFmAAlYABtvS2kfRUIwipaND0Muih7OrqJDm3e
         9SWySOyVzqX1rt65zV9BGE2rao1jsxQ5K8pdnvZswbrDCM2UUzT5tup3/q4824n88e1j
         kthw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128845; x=1798733645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JEFkL+rtPp/ypBe1RWkVwDSK4PFH0BUbdzg6MtZXWZ0=;
        b=go/mEZ6KvUjYylHo6ku4EciHELsoaIpjsYmb5q4WnZIxWynH+6Kdko2KH/pSvwduNu
         6Skuxz9mcBXwZl/QSzUhME5yf72zVkOqRLb3z1KskkFXCCet4apnkovXOr13CcLwafg1
         qdt1FGkF7AosPqqiblRXnMsAjaby3A/+MJUTpu5h0hIopVwOe/tpClXrwHyY1KwH0KaJ
         rnHRLYheWXvqWYjV4FkzIycto8gcPqoVysCcN9ILi83XS5k0UUztsnEXn4lBiVC5rZp6
         yx/P1+zdJxMOZOM8ADcM4n9gpVPv6ukq7/JTkOvdWupzIUruLnAE8AFc9qUOOSXDpHQS
         NCGw==
X-Gm-Message-State: AB4q+uFhuQ4ESgop/ehlkSY6VF4RAvG/aPJzpE9j/hZD51CR0ZilDCDd
	BEHzW09ulmdczenpV7ov/fDMGHwsG5f2NhCc5gOItCPQ+N6UkN42FIQzUMJ9Ng==
X-Gm-Gg: AZFdTZej0qVx5lxV8GdAfLCmZRNEG0Da2np+gCnIW+23cjPo0Eh1G7VSISmfT3TvxJ0
	Ze78758IqvoOAPuSEufEgUtWMRLoaFkSBmdhKRjO5VL6chR72NMb+pdbVM5w2hBzw5ngCxM4uuK
	mWMKw5jwmmkeK8VSWNtMBqgh0jhtWn9DPvwDpDRoaNvVMTkY4sdEZ/0S8Y2Bo+gWhw/EB4LEPw5
	2FCyUK7rAskS9/bfh+p6L659LFnMzbpkzTm0QvioSetwu0+vVSfFpupwUtxPOyY8LukmsA3wXHO
	qgx3CgCvqZalQaHjuh2qh/EJSSyfKRjDR5alAEQRyhdRXfdoTo8E1QucMw3ndglP4CTsi11DEfm
	viGEu3goYidx6n+x7a7xZeHRUMaqkficQxH2K9HsJhoaN/kNqT4gByp720ZpaydyQPUqTLty7ow
	ttfvj+C0KkSwfTwPvKAh9h6fBJ7LdNaXdfudaHGb9ilzsLz3FNopqVdDJ3/Ma7ZCQDUPOzBw6T1
	jsRo0aNYNATO9+T6G6iZXOgmL5LKhBvl5M8mTlYZNCJoAyUD8JGRabK8g3aWRfkYQ/gEN4QFhW9
	aNIviJHSOwWLhNHpPH51Y3cOUjdP3UoewZRbZD/4scykiXcsyWikbAO1HVwwpE2y+YAmJaCOlsN
	Yd2lCkppZlEQcdQ4+SkBRvDqLMuU3Qw+jeDk=
X-Received: by 2002:a17:907:3e99:b0:c2e:6a4f:a88b with SMTP id a640c23a62f3a-c59ea4cd657mr601060566b.0.1798128845196;
        Thu, 24 Dec 2026 08:14:05 -0800 (PST)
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
Subject: [PATCH v5 27/39] xen/riscv: introduce imsic_eix_isel()
Date: Thu, 24 Dec 2026 17:13:01 +0100
Message-ID: <8720ce970cd148adcf0c59a0c586a73fb4038258.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1798128845-342F4AE4-2A33EAC8/0/0
X-purgate-type: clean
X-purgate-size: 1919
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

imsic_local_eix_update() open-codes the computation of the *iselect
value of the eipX or eieX register holding the bit of an interrupt
identity. The same computation is about to be needed in another place,
so factor it out into imsic_eix_isel().

No functional change.

Suggested-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
imsic_eix_isel() gets one more user later in the series:
imsic_local_is_pending(), in "xen/riscv: implement APLIC-IMSIC-hart sync
barrier for vCPU migration".

Changes in v5:
 - New patch.
---
 xen/arch/riscv/imsic.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index b77a306e3b0b..7af4f3c4c953 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -149,6 +149,15 @@ void __init imsic_ids_local_delivery(bool enable)
     }
 }
 
+/*
+ * The *iselect value of the eipX (@base == IMSIC_EIP0) or eieX
+ * (@base == IMSIC_EIE0) register holding the bit of interrupt identity @id.
+ */
+static unsigned long imsic_eix_isel(unsigned long base, unsigned long id)
+{
+    return base + (id / BITS_PER_LONG) * (BITS_PER_LONG / IMSIC_EIPx_BITS);
+}
+
 static void imsic_local_eix_update(unsigned long base_id, unsigned long num_id,
                                    bool pend, bool val)
 {
@@ -161,9 +170,7 @@ static void imsic_local_eix_update(unsigned long base_id, unsigned long num_id,
         unsigned long chunk = __riscv_xlen - start_id;
         unsigned long count = min(last_id - id, chunk);
 
-        isel = id / __riscv_xlen;
-        isel *= __riscv_xlen / IMSIC_EIPx_BITS;
-        isel += pend ? IMSIC_EIP0 : IMSIC_EIE0;
+        isel = imsic_eix_isel(pend ? IMSIC_EIP0 : IMSIC_EIE0, id);
 
         ireg = GENMASK(start_id + count - 1, start_id);
 
-- 
2.56.1


