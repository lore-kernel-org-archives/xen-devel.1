Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8094606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfkyM/C/
Received: from list by lists.xenproject.org with outflank-mailman.1545599.1720602 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg8mo-0005zK-MB; Tue, 22 Dec 2026 22:56:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545599.1720602; Tue, 22 Dec 2026 22:56:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg8mo-0005zD-Jb; Tue, 22 Dec 2026 22:56:50 +0000
Received: by outflank-mailman (input) for mailman id 1545599;
 Tue, 22 Dec 2026 22:56:49 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg8mn-0005y9-7i
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 22:56:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg8mm-008E3h-Ky
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:56:48 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b000f-2eae-0a2a0a5409dd-0a2a450bc078-16
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 23:56:48 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b002f-b7e8-0a2a450b0019-ac6904fed3b2-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 23:56:48 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4C52D601E3;
 Tue, 22 Dec 2026 22:56:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A2AB1F000D9;
 Tue, 22 Dec 2026 22:56:45 +0000 (UTC)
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
	s=k20260515; t=1797980207;
	bh=Y1yyKvtRZAalWTA2oDjY+XGhn7udGlHAw0lSiBORYOQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=VfkyM/C/o+WFntCkZ6gymV1/6zbnVhnybluRAga5myZBqPNZz5cvTvINJO4DijF8x
	 Ve82gCxJjQYOlQEkk9hHHX9Vrcgnl6M68KYBwBOLs0BKuQreRmY7OYixZE4NGNXsOv
	 ++HSWFHRjzlAWLdyHnTLEPFf9uj+pGnTx2f0+O3WxxoVzO7phtstKAkHAB5qto0tH0
	 ubNemsdCd5YVR7R/MNsq7iv425JqoH/D8kJenb0itq4px93pNYWSoCaHnrJV4uveJ5
	 /RzW4L/tauSaijfIs3rqte3B4TTNIA9Vru/3NgNAFtCXagR+wnPtA/dVF9jOizb9zm
	 U5yVKYoCzrbkg==
Date: Tue, 22 Dec 2026 14:56:44 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
cc: xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 1/2] xen/arm: new VGIC: use ELRSR to skip empty LRs when
 folding
In-Reply-To: <20261221165155.57204-2-gabi.qs.mail@gmail.com>
Message-ID: <f8758c37-b3fb-ee33-9b72-82eb78f6882d@kernel.org>
References: <20261221165155.57204-1-gabi.qs.mail@gmail.com> <20261221165155.57204-2-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-148259703-1797980206=:287239"
X-purgate-ID: tlsNG-42698a/1797980208-AACDF9EA-DFDD9A10/0/0
X-purgate-type: clean
X-purgate-size: 1481
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-148259703-1797980206=:287239
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Mon, 21 Dec 2026, Gabriel Quintáns Souto wrote:
> vgic_v2_fold_lr_state() reads and clears every LR in use on each guest
> exit, even when the guest has already handled the interrupt and the LR
> is empty. On GICv2 each of those is an MMIO access to GICH.
> 
> GICH_ELRSR reports which LRs are empty, so a single read is enough to
> know which ones need to be looked at. Save the INTID when populating an
> LR, so that the LRs reported as empty can be handled without reading or
> clearing them, as an LR in the invalid state is ignored by the GIC and
> is fully rewritten when populated again. LRs with EOI set are not
> reported as empty, so they still go through read_lr() and clear_lr().
> 
> KVM clears the empty LRs anyway, but Xen saves and restores all LRs on
> context switch, so an LR left in the invalid state never reaches
> another vCPU.
> 
> On a Raspberry Pi 4 (GIC-400, 4 LRs), with the guest handling four SGIs
> before each exit, the average cost of a hypercall goes from 13.66 us to
> 13.25 us.
> 
> Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
--8323329-148259703-1797980206=:287239--

