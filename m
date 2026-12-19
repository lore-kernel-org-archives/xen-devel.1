Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E38606A32F
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 14:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYBNW1q3
Received: from list by lists.xenproject.org with outflank-mailman.1542040.1718645 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xevG8-0000zB-8Z; Sat, 19 Dec 2026 14:18:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1542040.1718645; Sat, 19 Dec 2026 14:18:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xevG8-0000z4-4k; Sat, 19 Dec 2026 14:18:04 +0000
Received: by outflank-mailman (input) for mailman id 1542040;
 Sat, 19 Dec 2026 14:18:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xevG6-0000ys-Sv
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 14:18:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xevG6-007R2s-9X
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 15:18:02 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b26918e-2eae-0a2a0a5409dd-0a2a450cd206-42
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 15:18:02 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b26921a-f479-0a2a450c0019-d155dd2ac0b8-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 15:18:02 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso1841010f8f.2
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 06:18:02 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net ([139.47.60.222])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19e0354sm4073928f8f.41.2026.12.19.06.18.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:18:01 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797689882; x=1798294682; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLtCBnu/inM/xH189jDcArMg+9QSy4AH45Kb8Dfzonk=;
        b=FYBNW1q3rd9gJuQYnzAuDMtHtSSYd28IxnQKibkv0SBoKWOk9HI7cw9VtTx3aRwLlz
         uR0/vPBfJxJLrN2XBgOHSkhOcZF+1+X3737EqoyTpqyE1fDwbeavjInp4Tx1fni0XY8c
         MS88ifP3/9Il2u2+A6PpL1GZ19Nf2HiWVeaDxmyUkL1D8gJjVDxRPDD9D74UwV4UDjPg
         e47IyH2d1ZhH/n1ggm9rNr0CfYM00yGrzkoUC7P5mcZugLfmUiFp5m8Fk15hL04KgtM7
         4fqxgl7pRNSEwboUSSAfsxITJ6yyytI0jhIVVvMIU4E3+Qt9Sg8vENru4Dd9iW7m/sLQ
         lw+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797689882; x=1798294682;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pLtCBnu/inM/xH189jDcArMg+9QSy4AH45Kb8Dfzonk=;
        b=KmAeoZq96iTVvtS4nfe++uyBUcR1scWjw/rVbJ6QmnGF8E4qo6GI6FbWSar5VSnEb3
         0mJwyq/w/TTnOjtdEK6fEpqWO+7YUxff7addP3Sh0tr9odHGTfbXVIl3Gz/WWSWzvQ2K
         Y1n6jmwMKoE7UlUfJT8pHjoMnOB6JVmYnn23cfU+6dZtXMTEQ70BMif/aoxjqkr+Mh5q
         vd2uLODRe3SzG15PHd5CrdPy0FGrIIVl3k3dtxwQkRyEybKP02YemVLijgU42HOlvgbP
         j9L01Q3Bw0wV66+AtoRnhTHxVb9T+togv2kQ/aqegDa+2LZlt11AhCLLBekO4i/doBFO
         f8kQ==
X-Gm-Message-State: AB4q+uF9kxSnqek6TYcEYaSuU91eMeV4W91ki+D3LIiiTjlNHcvZTi3K
	f8uT6maZGypeIlX0dffw/MKyusXE6GTKaxUATk2IggXAKrgF79J3HqxmfOqo3A==
X-Gm-Gg: AZFdTZf3mYtD3inxm/iPNBbUmXxXJJD8wvp7f2DMJPvqHkWZpmBl6galOG2EwnM5BTu
	jSP4e9E4OiYBpBTJB6i7W/4GMWNr2gO04BzCFzn0knqG+eKMARPP/Q+7au8k6TKcgDv0sphTn5Q
	xaCB6W/Aloy9VWejAk/yvL0/Mz8jHe/b680sjNmaAiX5xGgGaRJRFojc6afZ1frxOt43lWpaSB7
	yiyJSKLYQLoMXKbfKQQedHSbW+dm5Ex127T5gVLzbxp4WaLzSIN1xO5TjtmQ30/mGdMxD2N5Mf/
	89grT1I5YtgTKZcTJyzOCHKAuK5ECOmq5luQN1cSRBs88XKyRNeoKXIHTr1mBz3lss5OZrqbSwP
	bbMLKyfyvjf+OW8a5v7LTlReWEkOeKl4SQMUAbqSWljzhftPBsta/CGqpbJVxXF/SJmLoqpV/E0
	Pftf4PLuR3EaOGVWenVBntkzOUwxgTdExGHzZkxwutVE2aoGHhyhHvCJ6bDqJQaoEHUP3UF4zW/
	83HPH3HEsJyr+K12IEja7D5abJaQ3RV+oKc9G5PcccIfFGlRtaQqe4/1v1ozUiXnlqXDclb/4Qs
	MAB44LtyC60HnQxfaNoPFgKRHGHywyaQX76xKe3UKB6UFj6jfncLl0FXYSBMJVdIeG3YK1AF/A=
	=
X-Received: by 2002:a05:6000:430d:b0:4ee:161d:4435 with SMTP id ffacd0b85a97d-4eee2a445b7mr3057012f8f.53.1797689881470;
        Sat, 19 Dec 2026 06:18:01 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Luca Fancellu <luca.fancellu@arm.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	=?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
Subject: [PATCH v3 0/2] xen/arm: p2m: free 1GB static shared memory on domain destroy
Date: Sat, 19 Dec 2026 15:16:23 +0100
Message-ID: <20261219141625.29763-1-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1797689882-76CDBA5B-5A33CC9B/0/0
X-purgate-type: clean
X-purgate-size: 3141
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Static shared memory can map a 1GB region into the borrower with a
single level 1 foreign entry, but level 1 puts were not implemented in
p2m_put_page(). When the borrower is destroyed, the extra reference it
holds on every page of the region is left behind, so the pages are never
freed and destroying the owner afterwards never completes.

Patch 2 is the main fix: relinquish_p2m_mapping() now splits the 1GB
mapping into 2MB blocks, so the puts go through the level 2 path and
can be preempted. For domains other than the hwdom, a page from the
P2M pool is reserved when the 1GB mapping is created, so the split can't
fail. Patch 1 fixes a separate issue in the split error path, where
references were put on the copied entries while the superpage was still
mapped, and patch 2 depends on it.

To reproduce it, I used a dom0less setup on QEMU virt (cortex-a72,
GICv3, -m 4G) with CONFIG_STATIC_SHM, where domU1 owns a 1GB region
allocated from the heap and domU2 borrows it, both at a 1GB aligned IPA:

    domU1 {
        ...
        shm-1g {
            compatible = "xen,domain-shared-memory-v1";
            role = "owner";
            xen,shm-id = "shm-1g";
            xen,shared-mem = <0x00 0x80000000 0x00 0x40000000>;
        };
    };

    domU2 {
        ...
        shm-1g {
            compatible = "xen,domain-shared-memory-v1";
            role = "borrower";
            xen,shm-id = "shm-1g";
            xen,shared-mem = <0x00 0x80000000 0x00 0x40000000>;
        };
    };

The 'q' debug key reports "1G mappings: 1" for both domains. Then, from
dom0, I destroyed domU2 followed by domU1:

  - Without the series, free_memory only went from 1982 to 2497 MB, and
    xl destroy of domU1 never returned. 'q' showed it stuck with
    dying=1 and nr_pages=262144.
  - With the series, both destroys completed and free_memory went from
    1982 to 3525 MB.

Changes in v3:
- Drop __p2m_free_entry() and just leave p2m_free_entry() with an
  argument (Stefano Stabellini)
- Avoid pre-reserving and freeing p2m_split_reserve pages
  for a hwdom (Stefano Stabellini)
- Make an error taking pages from the p2m_split_reserve list
  fall back to __p2m_set_entry() and take pages from the p2m
  pool instead of directly returning -ENOMEM (Stefano Stabellini)
- Put back the p2m_put_page() TODO (Stefano Stabellini)

Changes in v2:
- Drop the fallback in patch 2 that removed the whole 1GB at once if
  the split failed, and patch 3, which added the level 1 put for it
- Reserve a P2M page when the 1GB foreign mapping is created, so the
  split can't fail

v1: https://lore.kernel.org/xen-devel/20261130164324.47726-1-gabi.qs.mail@gmail.com/
v2: https://lore.kernel.org/xen-devel/20261218191519.40322-1-gabi.qs.mail@gmail.com/

Gabriel Quintáns Souto (2):
  xen/arm: p2m: add a put argument to p2m_free_entry()
  xen/arm: p2m: split level 1 foreign superpages for preemption

 xen/arch/arm/include/asm/domain.h |  2 +
 xen/arch/arm/mmu/p2m.c            | 71 +++++++++++++++++++++++++++----
 2 files changed, 65 insertions(+), 8 deletions(-)

-- 
2.56.1


