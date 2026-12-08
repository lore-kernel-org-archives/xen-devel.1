Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA68606A32F
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sInSV/LT
Received: from list by lists.xenproject.org with outflank-mailman.1518594.1707333 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaxL3-0008As-UI; Tue, 08 Dec 2026 15:42:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518594.1707333; Tue, 08 Dec 2026 15:42:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaxL3-0008Al-RU; Tue, 08 Dec 2026 15:42:45 +0000
Received: by outflank-mailman (input) for mailman id 1518594;
 Tue, 08 Dec 2026 15:42:44 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xaxL2-0008AZ-EU
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:42:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaxL1-0025xX-GB
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 16:42:43 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b182569-8faa-0a2a0a5109dd-0a2a450bc014-14
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:42:43 +0100
Received: from [209.85.208.42] (helo=mail-ed1-f42.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b182573-b7e8-0a2a450b0019-d155d02ac060-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:42:43 +0100
Received: by mail-ed1-f42.google.com with SMTP id
 4fb4d7f45d1cf-6a642495d81so6633062a12.2
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 07:42:43 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55770218b0sm93089866b.32.2026.12.08.07.42.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:42:42 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796744563; x=1797349363; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3SEVyFKwllSKdOKGbS8b40YEnm8IUEBWN24o37QFfJw=;
        b=sInSV/LTRp2S8GIFYeCyxHgwQqoDdu/5ecG+oqcmfwFzZdV9iESS+tNjhlT8EvBDdP
         2po8DmZwwNwkK1ZFL3ih3cWXj+oZkP9dP9ZL9L0gX8p4vuMnMYh5+sXJDZYIFNCjj6oP
         mtC1qbS5gdfhgBOuR/6+5OsgttK4N+uV/sezLmk2SgwKpNaP0/j1GU7gTDWqXndSmCgq
         k+vU6DH0I8BjN9ox/RSPzkan0ow6uiDZPpru7+EDZH2qHexb+eiDW8ZfzNIM0Em/OgFF
         2Z8Uw07nVqXqa3nj+yGyqMF1YMT/hQcQ7I+RrJRdlbKzmVm4blWzfXlUkHeMEXiguhVO
         Xw1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744563; x=1797349363;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3SEVyFKwllSKdOKGbS8b40YEnm8IUEBWN24o37QFfJw=;
        b=mBX7Z8uQi5FFy51avxrG1ZF9dsy8UN16lqbqdm/8u3wOWUvryqrZLcDgWqEKxLd4Ly
         8v//K89U9itmJXOfqYo18AkOacqd02iETlDqOugz0XFIPc/K4HAFlF6os4CwA5CzmnGm
         sHWrG4hwN+h/jo+UogSDV0l3cMVD4NF/9DirN1mSWKJFwyvapa7BYzklDV6C23d0vPT+
         gKuuw9NP5GaQrEgqv5SgzxyLhuYKLY8FeGoUDmMafcOD1/echIx6cuBeACYWNH2yKv0k
         ZJapqMenYgCAQWOMR4nnKgYDgKFYm2iKNfOIAbnWLppaVHktB4ZEYPPPu98RZfgOzrB1
         YVgA==
X-Gm-Message-State: APuU4Z/ibU12CoFkYFo3+YtNSa/J1e+zVht+jKtlCBc3t7ixeHef91ec
	US4Xgw0NnsH8fF/c/s7TBUHsivpou+4OGlw3N+ler95ckOsAvKw7E+IAxnWRfw==
X-Gm-Gg: AZFdTZdrO/yuUGmjlcc/cL63vkgFTccyWpvndk/hNOj58XMhhIAI5paB8WnGQNKY8iF
	HYdepUoOG9gquK2JS/ZN9ZBADNXw651Mox1PDL463keTuBL1lJfz4UwAvHP/A4XPzLblwZFk6sq
	dRChZqU/AwQxUF5fcfQfL0+3CwayBQ8DZ+bzlruvnaPuydt619cLHefn9u275B7JHVQSK4nqngq
	Z2Es8S4rQTZOLQNgCSH8JyUtytjNodJvKbEokz+pcghsTIPQqG17DI8hVQcn2q61qP0SD0DrHTv
	5+cDv/NuMtFK6rNJwtfiyZC0+HIAlYDqVwrgRMUnJURxR6yS0qJcOvRsQSDLab8/+gf+FBPfYk1
	qkQ9rn8DcJki2guPt2DemdwQn4Sa0piE+k0Afi/pOBP5C8ya9Ki8XBKYTJ+H4sMqW0YrGVJhJXq
	SEwfg15EPXwH9S7IJfnwAywkuZEHpcL4oEqTEekx8kE2PkubbGx+pzRZZNi/N9oZOTOH9E5sbkw
	A7V+QBCbrA7NIFdn3vvYyKM529pqRnaztRCXkq1uHjUjZjZudSDJMquGPXwuJi9fBXRMKARxxUb
	lLg9+GArwUvepQIBr4GYhUQgkut5aWWUpZt/8W5BM2Anqp01dKiC2NyFZU8IF15lg0f8JlkEIKY
	dAI3kLkqAri9x5A==
X-Received: by 2002:a17:906:9c89:b0:c3f:dce3:20d5 with SMTP id a640c23a62f3a-c52621ff886mr926330266b.22.1796744562780;
        Tue, 08 Dec 2026 07:42:42 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.com>,
	Rahul Singh <rahul.singh@arm.com>
Subject: [PATCH 0/2] xen/iommu-dt: move DT IOMMU support out of arm/
Date: Tue,  8 Dec 2026 16:42:36 +0100
Message-ID: <cover.1796743127.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1796744563-1A0C59EA-C022B827/10/73395122804
X-purgate-type: spam
X-purgate-size: 1684
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Part of the device tree based IOMMU support under
xen/drivers/passthrough/arm/ is not Arm specific: the iommu_fwspec
helpers and the probing of the IOMMUs described in the device tree.
This series moves them to common code, so that other architectures
using device tree based IOMMU discovery (e.g. RISC-V) can reuse them
instead of carrying a copy.

- Patch 1 moves iommu_fwspec to drivers/passthrough/iommu-fwspec.c and
  xen/iommu-fwspec.h, built along with device_tree.c.
- Patch 2 moves iommu_hardware_setup() to
  drivers/passthrough/device_tree.c.

x86 is not affected. No functional change intended.

CI tests:
 https://gitlab.com/xen-project/people/olkur/xen/-/pipelines/3170318021

Oleksii Kurochko (2):
  xen/iommu-dt: move iommu_fwspec to common code
  xen/iommu-dt: move the DT IOMMU probing to common code

 MAINTAINERS                                   |  3 +
 xen/drivers/passthrough/Makefile              |  1 +
 xen/drivers/passthrough/arm/Makefile          |  2 +-
 xen/drivers/passthrough/arm/iommu.c           | 79 ------------------
 xen/drivers/passthrough/arm/ipmmu-vmsa.c      |  2 +-
 xen/drivers/passthrough/arm/smmu-v3.c         |  2 +-
 xen/drivers/passthrough/arm/smmu.c            |  2 +-
 xen/drivers/passthrough/device_tree.c         | 80 ++++++++++++++++++-
 .../{arm/iommu_fwspec.c => iommu-fwspec.c}    | 38 +++------
 .../xen/iommu-fwspec.h}                       | 36 +++------
 10 files changed, 109 insertions(+), 136 deletions(-)
 rename xen/drivers/passthrough/{arm/iommu_fwspec.c => iommu-fwspec.c} (53%)
 rename xen/{arch/arm/include/asm/iommu_fwspec.h => include/xen/iommu-fwspec.h} (49%)

-- 
2.56.1


