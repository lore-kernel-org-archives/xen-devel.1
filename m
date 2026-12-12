Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEC4606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 02:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFdYg5jn
Received: from list by lists.xenproject.org with outflank-mailman.1525624.1711527 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcCtD-0003hS-JA; Sat, 12 Dec 2026 02:31:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525624.1711527; Sat, 12 Dec 2026 02:31:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcCtD-0003hL-Ff; Sat, 12 Dec 2026 02:31:11 +0000
Received: by outflank-mailman (input) for mailman id 1525624;
 Sat, 12 Dec 2026 02:31:10 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcCtC-0003gv-Mv
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 02:31:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcCtB-00Dg2J-TN
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 03:31:09 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1cb1a9-2eae-0a2a0a5409dd-0a2a4509a342-16
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 03:31:09 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1cb1ec-be1a-0a2a45090019-aceafc1fed04-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 03:31:09 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BA1B943F76;
 Sat, 12 Dec 2026 02:31:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B85C21F01564;
 Sat, 12 Dec 2026 02:31:05 +0000 (UTC)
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
	s=k20260515; t=1797042667;
	bh=yb/s03PrzYAmiWw0vgF+QV0G6BjUuS0vvqgBWnKUtlk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=bFdYg5jngm/jQUPnBVALMlR+5Y8r7GKpu3jWogs37gfg3bacyZBnJPD6fLnKLCQo1
	 6rnoYo9pKOtWxTKWJtkTGJBsIE8bEKhFbGEZBmvcwZ9y0jv/3r7XkgbHyLHumOTba1
	 enPtVhZHQ3llUb8KkZNEb/Z2JT8MHj/WhGVjn1Hjot7ZL7DmXCGvahUcyJZoY02oTf
	 621fvgUSZCFXgPU9jyhaQrYgb572TXevMZxa6R0Y8nvu0dukFeXGQ7c43pQ1ccrNAb
	 nH0yHvbrwlGuJt55QZHum+ars1T81I6XyNTYyOeUJcH1L7394ljds5de5HWo8pnuyz
	 lcEKDMRrM9jQQ==
Date: Fri, 11 Dec 2026 18:31:04 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Milan Djokic <milan_djokic@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v5 10/22] xen/arm: vsmmuv3: Add support for command
 CMD_CFGI_STE
In-Reply-To: <a7b09076eefc9c15044b1ad656f2dfa504ce4e5b.1793726692.git.milan_djokic@epam.com>
Message-ID: <c7f47e91-8d05-f0cd-8549-523d941912e8@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <a7b09076eefc9c15044b1ad656f2dfa504ce4e5b.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-bad1c0/1797042669-3ACDF034-4B3E91B5/0/0
X-purgate-type: clean
X-purgate-size: 476
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 3 Nov 2026, Milan Djokic wrote:
> From: Rahul Singh <rahul.singh@arm.com>
> 
> CMD_CFGI_STE is used to invalidate/validate the STE. Emulated vSMMUv3
> driver in XEN will read the STE from the guest memory space and capture
> the Stage-1 configuration required to support nested translation.
> 
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

