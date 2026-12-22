Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C7A606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpAWF6b3
Received: from list by lists.xenproject.org with outflank-mailman.1545619.1720628 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9Ak-0002l4-VK; Tue, 22 Dec 2026 23:21:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545619.1720628; Tue, 22 Dec 2026 23:21:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9Ak-0002kx-SG; Tue, 22 Dec 2026 23:21:34 +0000
Received: by outflank-mailman (input) for mailman id 1545619;
 Tue, 22 Dec 2026 23:21:34 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg9Ak-0002kr-Ix
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:21:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9Aj-006jLR-Bk
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:21:33 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b05e7-bab6-0a2a0a5309dd-0a2a450ce78e-10
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:21:33 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b05fc-f479-0a2a450c0019-ac6904fe8afe-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:21:33 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7855760E1C;
 Tue, 22 Dec 2026 23:21:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B54901F000DE;
 Tue, 22 Dec 2026 23:21:29 +0000 (UTC)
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
	s=k20260515; t=1797981691;
	bh=4SUbTVwwb11cjwa7979EA1sMMTWwrBwt6xlMxcMXgIk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=jpAWF6b3NgrVu0ysJpQv6CytpHFCJQtFTtTdZxVnboxkYDqKlvuxEo9Vx7+p3opLX
	 pNo5xeEyYEtTxBbO5XmLvTiVqXfjBtVInKPQN8aThgp7UYIHJu0y5lT3/D9Jpaoay7
	 Nw6WKYr/ywhftmvq54g4XyU8ZfwJTuhn29YZ4kbQbqDkOHJNQ/T5JxQIikVxz+W3ZH
	 cbuccQhTvs8f9a+FRlhhDU94+0D6Cd5yGLruJKzhkgJjsS6Q4l9ErHSM+hlVfIaqE/
	 9srFID/ALjoU9ShwYXv30ER7vP2/AIyb/+7PGl03oMMv7KtXldZhro8vQa65OnIm0M
	 x2lbM3I4VowoQ==
Date: Tue, 22 Dec 2026 15:21:28 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 2/2] xen/arm: vITS: emulate MPAM registers as RES0
In-Reply-To: <20261210175329.241496-3-mykola_kvach@epam.com>
Message-ID: <07e4ddf5-7757-eee6-1f66-bc6e11f63222@kernel.org>
References: <20261210175329.241496-1-mykola_kvach@epam.com> <20261210175329.241496-3-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1797981693-51737A5B-8AD57E35/0/0
X-purgate-type: clean
X-purgate-size: 493
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, Mykola Kvach wrote:
> The virtual ITS advertises no MPAM support. Arm IHI 0069H.b sections
> 12.19.7 and 12.19.9 define GITS_MPAMIDR and GITS_PARTIDR as RES0 in
> this case, including implementations without the GICv3.1 extension.
> 
> Recognize word accesses to both register offsets so a guest probing
> them reads zero and writes are ignored.
> 
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

