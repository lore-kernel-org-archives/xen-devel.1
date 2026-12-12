Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89226606A325
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKCkZcwo
Received: from list by lists.xenproject.org with outflank-mailman.1525361.1711385 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcAzx-00042U-N8; Sat, 12 Dec 2026 00:30:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525361.1711385; Sat, 12 Dec 2026 00:30:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcAzx-00041c-Jd; Sat, 12 Dec 2026 00:30:01 +0000
Received: by outflank-mailman (input) for mailman id 1525361;
 Sat, 12 Dec 2026 00:30:00 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcAzw-0003uG-6n
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 00:30:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcAzv-0063z8-KG
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 01:29:59 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c9516-2eae-0a2a0a5409dd-0a2a4508a420-30
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 01:29:59 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c9586-f659-0a2a45080019-ac6904febb50-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 01:29:59 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 21F576117F;
 Sat, 12 Dec 2026 00:29:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BBDA1F01562;
 Sat, 12 Dec 2026 00:29:56 +0000 (UTC)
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
	s=k20260515; t=1797035397;
	bh=RtCXDftAkUJP/ReEH2Xh5pK77r6vAxv5hSqbnGQ9Qwg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=OKCkZcwomDkiOSIaWpSzEiRHIWzmln/+KQzQx79hx14P+6+NHAgw0+BrkfgbuAFnY
	 b9UHo0ISFV1oekxe4sRzuyLiCr5Omg7eqCbI7vbNXzHjTVmjT/tpr2Vetl2pc6k8dC
	 HbPH4afgDat4/iWXHZOyNvrxiYqqHmPNC3AiLv2Or43Pi7gXs3msx5vz9h+XR/souo
	 0nF8kwkSc/323WQMjkng4r+6zh8XE2EXtS2YPmEr+H8PsLjfE76ABSrIWEapxc0KWC
	 x2RUb31D/kNsa+XiJWBVrIu/JPvA3rskEvHHJyVe9MmR9Dvq1f9uPokkpjzj/FNEiR
	 xlGUlx3mYqVmg==
Date: Fri, 11 Dec 2026 16:29:55 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Milan Djokic <milan_djokic@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Jan Beulich <jbeulich@suse.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.com>
Subject: Re: [PATCH v5 04/22] xen/arm: vIOMMU: add generic vIOMMU framework
In-Reply-To: <28ea15da6f8b3d85e6d068b9ecd96bcd76d556f1.1793726692.git.milan_djokic@epam.com>
Message-ID: <ddc9618d-fc0f-1f71-12c6-a0b65b912b9b@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <28ea15da6f8b3d85e6d068b9ecd96bcd76d556f1.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1797035399-D437587B-79B3A8F9/0/0
X-purgate-type: clean
X-purgate-size: 308
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 3 Nov 2026, Milan Djokic wrote:
> From: Rahul Singh <rahul.singh@arm.com>
> 
> This patch adds basic framework for vIOMMU.
> 
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


