Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824DF606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIjavghz
Received: from list by lists.xenproject.org with outflank-mailman.1536419.1716564 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6HK-0003Ku-Ql; Thu, 17 Dec 2026 07:51:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536419.1716564; Thu, 17 Dec 2026 07:51:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6HK-0003Km-Nj; Thu, 17 Dec 2026 07:51:54 +0000
Received: by outflank-mailman (input) for mailman id 1536419;
 Thu, 17 Dec 2026 07:51:53 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <haseebashraf091@gmail.com>) id 1xe6HJ-0003KK-Qm
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 07:51:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe6HJ-003tOw-7j
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 08:51:53 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b239492-2eae-0a2a0a5409dd-0a2a450ba70c-8
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 08:51:53 +0100
Received: from [209.85.214.177] (helo=mail-pl1-f177.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b239497-b7e8-0a2a450b0019-d155d6b1ecb6-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 08:51:53 +0100
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f52b18e6d0so2581855ad.0
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 23:51:52 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.5.58])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a28d98sm65872565ad.19.2026.12.16.23.51.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 23:51:50 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797493911; x=1798098711; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3WBPe97ImhA2fCjsHzOVpa/UUJ8KvZMt94aeiXT6to=;
        b=VIjavghz7JKNktY9POpFevqV7lNHke24MF5JnOLQjqKRxBTc+QYQ0FZ+Tlfuh23Fia
         2PFE8jhWSKrRs2Fa7Wupwejl/I+YYoh6CoM1uAc/TjkaL+g1SYc9LA30TPtARryk98dt
         3mIoKgvvdOtPJzb/d4NZ1i9OgzpudT0ffKZklYLcHWjCKtitgLFi/SMWRBHG6lJdC2Zv
         vaQLbm/oUPi/8w60p2zPoM9oCTiVuql6FJLfExGnTyvXZkHol4MXyaFLHz/V99N50CBg
         6KovLRYgatcY56eeTWnR1u0JLMG/fAf/kSAYQRtbQVhTJ75A0Gbe2EXrOJk5pFdEFq63
         TDxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493911; x=1798098711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3WBPe97ImhA2fCjsHzOVpa/UUJ8KvZMt94aeiXT6to=;
        b=B3lz5i64r/vBUS7iyycnYliOKQS+Y/3319waOZ9qy/jWR1Sqqiys/ONHTdQy9lmN5a
         JvgfokXutjHFh/vSJ5DGxMk9RPLrWTLtNfPOz624S9bOgIQVAigFamdFpRalqV7a66ER
         rXQIL8QgswSxxNvnlaP+K0DL/ZW8SMSnYQW8y0+ZzRS0gaVbrm5GoIjsDY1FIssLWqzD
         2HIaIhhqbBVTP30/gPt3l3I6jIbdaOFr1SvPoKJePT5FxQ/MGE81eBl2ZhqzQteGAsAq
         uGWQIC6ZZANawieSAuTrwEn1+0jeqzRL7WMb0pX0QS6DnS4H0EzSIlhcmCGsyGpWO1Iu
         O31g==
X-Forwarded-Encrypted: i=1; AL+hErGyrnOtARg+6qmDb0KRp7bDr5XquivvxPr996XzVkXo4LA2IUEEAcJbz5+s4+T+KZ/+dZRjHJabRGg=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFGzTetX9VLao8od6GTyl9Sx3dESd7A7VyAWMqpzMNeUN3SP/fZ
	VSrN/xcwhowwMbXu2PJPhrQT7rSpOJLMnPexGW1gXZZPj/Ukl+lBxnQf
X-Gm-Gg: AZFdTZdgqOsIZPEJ7+i8QfGc/BfM403AVskDMNWxqKaf/rg0ABF/rrDZmag6BdXUSXq
	yHjDwfWGuhQSEh5dnVFRkf/4txCSvRqk4OBFgY0uPjE2vKIEl5r5L8ap5BwvJqn5+xcT1Kiyofs
	BRdh5DU7KDcQCH+EWBxc/CDq35p38KvkQnvDwVwVNZgd8bgfUvXSGYaDfV2cz3UnaE9CeCI2yMh
	324yTAU5oHhqVrug6ZPH53RQlkyjibOnHF7lOdTC50zqql/seCymnYCXh9vZETOcc5NpuL7KrgB
	sgXJi1NBu6qvmlmZZHKIu5Bd99e89EXjb8T9kgRZ7sUO+kbIYTRvPGaJ4VEmlSK62cat67cFu2g
	ozsROE0aHikDtl17zkRiUQZPV0YEVS4qe8aHSmwtgCWs38p1kUA1L4Yw9cAdct3mGpBAmx4hdXg
	5vybEhji7mgdCyGsYxOmwhAMIOllMZVMq82aK22yrPs/Wi2Ee1PIPATGnSLZu94MhzFqEt+ixvt
	C3kfX0c+JtpG7N4fuefO2fk6/W4J9iag00CavIHbBVkJ4SHWOwEsGQx73duwx+7eDnsP3ReUYsM
	fkR/DTosvKRkE+5++DEUZ4uKW0JkROzDY97e83y0LWz6+jQlbEjNAxj/sF3dRNofIDcVzkv8qHE
	8kKDDEHRvKf0Ss6j5g5URzl70kknAVZsjqOAQbiH+rRQWehU=
X-Received: by 2002:a17:902:db0f:b0:2ef:fcd8:df75 with SMTP id d9443c01a7336-2f549028758mr12611315ad.36.1797493911107;
        Wed, 16 Dec 2026 23:51:51 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Jan Beulich <jbeulich@aol.com>
Cc: Haseeb Ashraf <haseebashraf091@gmail.com>,
	Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	xen-devel@lists.xenproject.org,
	sstabellini@kernel.org,
	julien@xen.org,
	bertrand.marquis@arm.com,
	michal.orzel@amd.com,
	Volodymyr_Babchuk@epam.com,
	andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	jbeulich@suse.com,
	roger@xenproject.org,
	oleksii.kurochko@gmail.com,
	community.manager@xenproject.org,
	dpsmith@apertussolutions.com
Subject: Re: [XEN][PATCH v7 0/2] xen/arm: batch physmap updates
Date: Thu, 17 Dec 2026 12:51:35 +0500
Message-ID: <20261217075135.174383-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <931b1ecc-86cb-4e03-96b7-424144cd036e@aol.com>
References: <931b1ecc-86cb-4e03-96b7-424144cd036e@aol.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1797493913-AA4DB9EA-1BF4BDB6/0/0
X-purgate-type: clean
X-purgate-size: 1950
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jan,

> Question is whether optimizing for cases like this one really
> warrants (common) hypercall additions in the first place: Is this an
> environment expected to be used in production?

Fair question. The hypercall is not specific to nesting; nesting is the
environment where I could measure it.

- XENMEM_add_to_physmap_batch already exists for the same reason: one
  hypercall and one p2m lock round trip per page is overhead on any
  platform. XENMEM_remove_from_physmap_batch is its counterpart, with the
  same shape (per-entry errs[], not transactional).

- For removal there is a second cost, the TLB invalidation per page. The
  merged series made Xen invalidate by IPA, and by range with
  FEAT_TLBIRANGE, instead of the whole VMID. With one page per hypercall
  the range helper is only ever given a one-page range, so it can never
  use a range operation. Batching lets Xen choose per chunk: one range
  operation with FEAT_TLBIRANGE, per-page IPA invalidation and a single
  stage-1 invalidation without it, and the whole VMID only beyond the
  limits.

- The number of TLBI instructions issued does not depend on the platform.
  With Xen as L1 each of them traps, so the count shows up directly as a
  trap count (22,258 down to 189 for creating a guest in the v7 cover
  letter). Natively the same instructions are issued, each at lower cost,
  so I expect a smaller gain in time. I have not measured bare metal and I
  do not claim a figure for it; if someone can test on hardware, a
  Tested-by would be welcome.

In short, batching lets Xen issue fewer and narrower TLBIs for removals on
any Arm system; the nested setup just makes the difference easy to see.

I kept the last patch (the bulk copy in XENMEM_add_to_physmap_batch)
optional in v6, since that is the one part which might matter only in
nested setups; it is now off by default in v8 and independent of the
others.

Haseeb

