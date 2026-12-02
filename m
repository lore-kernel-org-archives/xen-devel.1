Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4049F606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=tKoInP+k
Received: from list by lists.xenproject.org with outflank-mailman.1509832.1702456 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhUT-00032s-1P; Wed, 02 Dec 2026 10:23:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509832.1702456; Wed, 02 Dec 2026 10:23:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhUS-00032k-SS; Wed, 02 Dec 2026 10:23:08 +0000
Received: by outflank-mailman (input) for mailman id 1509832;
 Wed, 02 Dec 2026 10:23:07 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236477548000637a@swg.vates.tech>)
 id 1xYhUR-0002pd-FH
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:23:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYhUQ-00AuMm-Re
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:23:06 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236477548000637a@swg.vates.tech>)
 id 6b0ff17e-8faa-0a2a0a5109dd-0a2a4503e0d8-48
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:23:06 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236477548000637a@swg.vates.tech>)
 id 6b0ff18a-fae8-0a2a45030019-b9ff1c12b35f-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:23:06 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a236477548000637a.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 10:23:02 +0000
Received: from localhost.localdomain
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id D7A0F8343A;
 Wed,  2 Dec 2026 11:23:01 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=wSOvnSiGe5ulgcWTSGsDMlA0SVerJQgxuW6oJ0/7aOg=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=tKoInP+kmnZwPkmlarXLnXhe+dfjdQ1qjoDjL4noEFftoOsYGU9iueGNc5pIsSBqf4bbA9a3q
 zv2OIW25cQrCnMSjfIibYwlwkHksId9VOOkZwSDlPAsoAcl2dz+aJTZuvfR5xOamfhX0MQ8g83Z
 4vwBfFkJjKSUuKtklL4ekPe+zNSIweTGr2awqcAn1ipOlX9lUUNyRJXk9+POJef29gkIiZdtqst
 T5+ZVk46CB+CeTJl1FAcvQqMYx7Fkhhi1tLUoFjTf66ukQ74Dp1o/RpoinkZ3kpcZkzDwD9iFaa
 JOu8nNmLBT84RVw2vjc78jA0mRxE/8OD9PE+L8pPhmPQ==
X-Zone-Loop: c56a7170eef7cb5f7c7dbb6e2b3eb8a94b28f8f6be7f
x-campaign-type: default
x-transaction-id: 76e8ac52-fae9-4789-a75f-aa1fbc3eb96e
x-swg-uid: 01-b0a06421-7951-49c5-83a9-71c4a50edf21
X-Mailer: Sweego
Message-ID:
 <1796206982.8631fc262581453bbf619ec5b2062170.1a236477548000637a@vates.tech>
x-swg-bid: 1796206982.8631fc262581453bbf619ec5b2062170.1a236477548000637a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v5 15/22] arm/libxl: vsmmuv3: Emulated SMMUv3 device
 tree node in libxl
From: Anthony PERARD <anthony.perard@vates.tech>
To: Milan Djokic <milan_djokic@epam.com>
Cc: xen-devel@lists.xenproject.org, Rahul Singh <rahul.singh@arm.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, Juergen Gross <jgross@suse.com>
In-Reply-To: <4b4f2a9af32e1dd10ff8f21134b4be344ae61d83.1793726692.git.milan_djokic@epam.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <4b4f2a9af32e1dd10ff8f21134b4be344ae61d83.1793726692.git.milan_djokic@epam.com>
Date: Wed, 02 Dec 2026 11:22:48 +0100
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.30c.358d1306426b3658.1a23647734a.e7b59a9c354c8dc6=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796206981963
X-purgate-ID: tlsNG-33051d/1796206986-770F64E9-8437E5FB/0/0
X-purgate-type: clean
X-purgate-size: 814
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.30c.358d1306426b3658.1a23647734a.e7b59a9c354c8dc6=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Milan,

On Tue, 03 Nov 2026 17:30:46 +0000, Milan Djokic <milan_djokic@epam=2Ecom>=
 wrote:
> libxl will create an Emulated SMMUv3 device tree node in the device
> tree to enable the guest OS to discover the virtual SMMUv3 during guest
> boot=2E
>=20
> Emulated SMMUv3 device tree node will only be created when
> "viommu=3Dsmmuv3" is set in xl domain configuration=2E
>=20
> [=2E=2E=2E]

Acked-by: Anthony PERARD <anthony=2Eperard@vates=2Etech>

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.30c.358d1306426b3658.1a23647734a.e7b59a9c354c8dc6=---

