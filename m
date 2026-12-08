Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E03C606A32F
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCBJfdTI
Received: from list by lists.xenproject.org with outflank-mailman.1517833.1706568 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xalGS-0001RY-Dd; Tue, 08 Dec 2026 02:49:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517833.1706568; Tue, 08 Dec 2026 02:49:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xalGS-0001RR-Ag; Tue, 08 Dec 2026 02:49:12 +0000
Received: by outflank-mailman (input) for mailman id 1517833;
 Tue, 08 Dec 2026 02:49:11 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xalGQ-0001RJ-Vj
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 02:49:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xalGQ-00C2DM-2E
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 03:49:10 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b176fe7-2eae-0a2a0a5409dd-0a2a450b8ddc-26
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 03:49:10 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b177024-b7e8-0a2a450b0019-ac6904fea6e2-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 03:49:09 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 25CE161838;
 Tue,  8 Dec 2026 02:49:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FEB61F00936;
 Tue,  8 Dec 2026 02:49:06 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698147;
	bh=IKxRetlyRph386JTcRbf/dtJBkAkChxNQ/IU5Lx/Tdk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=mCBJfdTIxGqqyhDTr+dEVppzwHaItyXFeiQ+xOECZtbl2MFxbRjhIjf5ogtznmujG
	 j7RCgpkV/lv8II+7Grq8U+W2e227Ku/z9wzjcw9kxH3TcYduYc5YoHjM/xdz0OJFAL
	 okD4MHNmMHrStrEvzKmrDJUOWpl7F7u1NKjcp790jSO7hY71JTjmZkICyxCtf4EniC
	 y5BJQXJUicnIRFh6j1WTEeSqAUDHMPi5T+F6M2+2mZHmzOlkuFLVpaK+u5A4ykgNC+
	 KbwJ4M+jZmVRsAT4+vToBPYewwfM3U3c/85/NK4etN3NJkiXW5NmzEb4amnnkq3/cr
	 cxbVG+9FCh4Sw==
Date: Mon, 7 Dec 2026 18:49:05 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Jan Beulich <jbeulich@suse.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Luca Fancellu <luca.fancellu@arm.com>
Subject: Re: [PATCH v15 06/15] xen/arm: gic-v3: add ITS suspend/resume
 support
In-Reply-To: <20261207111141.115311-7-mykola_kvach@epam.com>
Message-ID: <2486c9fa-36ed-f7da-d6af-afd245001036@kernel.org>
References: <20261207111141.115311-1-mykola_kvach@epam.com> <20261207111141.115311-7-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1796698150-2C59A9EA-D31699FA/0/0
X-purgate-type: clean
X-purgate-size: 942
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026, Mykola Kvach wrote:
> Handle system suspend/resume for GICv3 with an ITS present so LPIs keep
> working after firmware powers the GIC down.
> 
> Save and restore the ITS CTLR, CBASER and BASER registers. On resume,
> re-establish the collection mapping only when the collection is held in
> the ITS itself. Memory-backed collections are restored through the
> restored GITS_BASER tables and must not be remapped unconditionally.
> 
> Add list_for_each_entry_continue_reverse() in list.h for the ITS suspend
> error path that needs to roll back partially saved state.
> 
> Based on Linux commit dba0bc7b76dc:
> "irqchip/gic-v3-its: Add ability to save/restore ITS state".
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> Reviewed-by: Luca Fancellu <luca.fancellu@arm.com>
> Reviewed-by: Bertrand Marquis <bertrand.marquis@arm.com> # Arm code

Acked-by: Stefano Stabellini <sstabellini@kernel.org>

