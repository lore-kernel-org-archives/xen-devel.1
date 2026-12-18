Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B814606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyo80cnQ
Received: from list by lists.xenproject.org with outflank-mailman.1541179.1718481 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehj3-0000Qe-Ba; Fri, 18 Dec 2026 23:51:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541179.1718481; Fri, 18 Dec 2026 23:51:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehj3-0000QX-7c; Fri, 18 Dec 2026 23:51:01 +0000
Received: by outflank-mailman (input) for mailman id 1541179;
 Fri, 18 Dec 2026 23:51:00 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xehj2-0000QB-4H
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:51:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xehj1-00EMdG-94
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:50:59 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c6d9-8faa-0a2a0a5109dd-0a2a4508b47c-20
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:50:59 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c6e2-f659-0a2a45080019-ac6904fec7d8-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:50:59 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C008A60D76;
 Fri, 18 Dec 2026 23:50:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696631F000D9;
 Fri, 18 Dec 2026 23:50:56 +0000 (UTC)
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
	s=k20260515; t=1797637857;
	bh=iuXASPMi/9piIka/Graw5U4byWkcNBi+y2sOsDBsxD4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=iyo80cnQd7+FbPqThW1ULCCtB+zc2KpkKKfPPJo2iIe1P/zy+6zb6bjsQN8452GcU
	 3tbDkjN+Oi86AnZ64xRe3adXQA4D6nWUrN4zR1s4h+dc0oeeTpta14Hcwedph0o5F8
	 0VQeTsnFDodKHKD0s1MC3TY2CRXnDMi1i1KEGSp40sOrNfMzdJe1IGmhzvEI+FHaeU
	 wyFEeORCVuW4pUs9LzIiMggr3c6LXdaXc9rAiLNMoHVJHzGryJFpUd0d9Bx9QeVlYd
	 a2BVc4mJtuFlF5avzjqFbuvqM9sEQk7auOEpTuTG2oYIX6SJBz2bKCtGtoQDB5sXH5
	 gLSfTW5RZSDVw==
Date: Fri, 18 Dec 2026 15:50:55 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v3 1/2] xen/arm: vITS: ignore CLEAR for an unbound
 event
In-Reply-To: <20261218221922.270169-2-mykola_kvach@epam.com>
Message-ID: <4782d05d-c5c2-8a34-a2eb-28492af66b98@kernel.org>
References: <20261218221922.270169-1-mykola_kvach@epam.com> <20261218221922.270169-2-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1797637859-D6D4087B-7DDA9611/0/0
X-purgate-type: clean
X-purgate-size: 967
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, Mykola Kvach wrote:
> MAPD allocates zeroed pending_irq storage for every event of a device,
> leaving the inflight and lr_queue list heads as NULL pointers until
> MAPTI or MAPI initializes the slot and assigns an LPI. If collection 0
> is mapped, a CLEAR for an unbound event passes read_itte() with
> INVALID_LPI (0) and dereferences NULL in vgic_remove_irq_from_queues()
> (via list_del_init()), crashing the hypervisor.
> 
> Check that the table entry contains an LPI and that the slot belongs to
> that same LPI before accessing its queue state. This also covers a slot
> that has been reset by DISCARD. Arm IHI 0069H.b section 5.3.3 specifies
> a command error for an unmapped event.
> 
> Fixes: 70a7fe3a55da ("ARM: vITS: handle CLEAR command")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> Reviewed-by: Volodymyr Babchuk <volodymyr_babchuk@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


