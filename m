Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36AF2606A683
	for <xen-devel@archiver.kernel.org>; Fri,  1 Jan 2027 17:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=d2EyWm3L;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Nl4WCGFC
Received: from list by lists.xenproject.org with outflank-mailman.1554445.1725090 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjgiJ-0007rX-4L; Fri, 01 Jan 2027 17:46:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1554445.1725090; Fri, 01 Jan 2027 17:46:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjgiI-0007rL-Vu; Fri, 01 Jan 2027 17:46:50 +0000
Received: by outflank-mailman (input) for mailman id 1554445;
 Fri, 01 Jan 2027 17:46:49 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <val@invisiblethingslab.com>) id 1xjgiH-0007rE-3b
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 17:46:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjgiF-000fkP-Re
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 18:46:48 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <val@invisiblethingslab.com>)
 id 6b37e644-e002-0a2a0a5209dd-0a2a45028f2c-20
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 18:46:47 +0100
Received: from [103.168.172.150] (helo=fout-a7-smtp.messagingengine.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <val@invisiblethingslab.com>)
 id 6b37e686-4900-0a2a45020019-67a8ac96862b-3
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 18:46:46 +0100
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
 by mailfout.phl.internal (Postfix) with ESMTP id C4DEDEC067B
 for <xen-devel@lists.xenproject.org>; Fri,  1 Jan 2027 12:46:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-03.internal (MEProxy); Fri, 01 Jan 2027 12:46:45 -0500
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 12:46:42 -0500 (EST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=fm1 header.d=invisiblethingslab.com header.i="@invisiblethingslab.com" header.h="Cc:Content-Transfer-Encoding:Date:From:Message-ID:MIME-Version:Subject:To"; dkim=pass header.s=fm1 header.d=messagingengine.com header.i="@messagingengine.com" header.h="Cc:Content-Transfer-Encoding:Date:Feedback-ID:From:Message-ID:MIME-Version:Subject:To:X-ME-Proxy:X-ME-Sender"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to; s=fm1; t=
	1798825605; x=1798912005; bh=Rc887VjyojNUcGLr+R5bhsIEmsGtklEyNvs
	abVFfYfQ=; b=d2EyWm3LAJbTnrBVv3KbZEHymO5GrjxH5faCBAoaDiufBTD5hac
	s5OQl/cdRE6gLHg+2USm+EAuo+iBQT8IcoNbfYRaAyLGiK/Xf7YYhsLN3O5T8YNo
	m/V8QXspQm9QYEsQYlE0Uo+NvdahrzdzTuDzhfc6jZNTljL9Y3JM50fn2mPLSBzh
	SsCvaOoGq3KNBQXMv9VoL12C+tqh9tHZL0m1T6ck/Y/FJJD3U8yQRAiqdBWZYQro
	kb+4OWKyrYH+2zOMh+TdSMAUNl4afZAvOc3miqSWMrTUQ5Ny2Bgngab+/jbjB6PF
	kUT61QM4DWgjjhGaYccQz9PLYjhJp3vAN/g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798825605; x=1798912005; bh=Rc887VjyojNUcGLr+R5bhsIEmsGtklEyNvs
	abVFfYfQ=; b=Nl4WCGFCdGyOzyPfHL9o5VIy3KAPRMQ+0OaKNmgpPi6ytYE201Q
	+ej7ERaVREh9y53L8sf/tWo5jj0Z3pMGtEc9iSZZ//DFHSJPDzV4I0zCTUJrH/BE
	tBBz8WLaAFc+WmRlNeBoCLuQvgUr5JbYvXFEVIzw2DmpvXGkRVWoIfOkps3F3ZUc
	NwGmoQHq2eJ/qPVIkixdefKkSDvHCL3QlbrA+4R8XCWmbNFA4Dh8iVoRNlKGqxVK
	yjlqX0XJPkKJKW4FtunjeLcLqid3+XOc1rkrX9oTT2L491fICP8OeaWb8a8vOvia
	9M7S3GaWblWbLWHGi7/kmO7cDGqMk+dYE+w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798825605; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHhlbi1kZXZlbEBsaXN0cy54ZW5wcm9qZWN0Lm9yZz4=;
	s=fm1:rsa-sha256:LKdsCc3q8AulE/BFplDgGcifPb034iOiSuEjuVangUjcq6h
	lXjAkrF4lFaapGPmn9BWDy4YsqBgWeYqdXbmVCqIb0NtQveYRCZYdyVxUHDGM8JR
	c5ql7VeNQbs4XDAdm11ujxnPoWaEcDKsohexoyWczr5O6I3z5XKDyGTKc4u1To3v
	vZzCCLc+PTA8gskdLMaiGd10HzwJY4EB1WnCoIAAapwiNGplZ5ZagQ8fXg5CW8gY
	mGWm/qDdI/MXyy/n9V6LWRNs9ifWzbKRV1fMUPzuX/0456tdOKVhGZ3EcjCsxNAK
	mkepce9X3cG++E297+hW9oRD2a1mv7zBTvyzJyw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:vsH4jPFgR+juOyuW4tKMXxAUDEkGUVNioQOLklOHT1Y=:bwyW9wkTMaU87MzX2dYoVc6nJdNl8qA2Q/Q78eeFlhA=;
X-ME-Sender: <xms:heY3a7t1pf7XFFDNkQ9XUsDIIHy6j6rM0AKjwmPKdYDpuBo4bxAWbA>
    <xme:heY3ax-5Jw1qB_0vwKNSKfQAWkfTmHbe8FYsamRnhXo-PM5qlvPj9F1F_cEhSb3By
    kog3uV6879FmSYYp0s_dc9sLhVoiXm4okg0QkRO67k17s1zidPd>
X-ME-Received: <xmr:heY3a919zv81Ccxt52tErjjKzqForOUc0L7vX5saXhVw9r7ErywAJKpByfq8DeozQfucdTUUKjXNV0h2OckSgkeOZxAZig>
X-ME-Proxy-Cause: dmFkZTGO0BS2Y3mQHyyWJ2FGaf2dSxQ/JvV1o/jPiTZu+UBuiA2L/cAHcid+hhmcTGr8z0
    d3Vo75EBoVEfonqMjf3JbquSVY7ZslRA7i91dsWCEH1zjIkK8X3z1BGMrsnHYZh3Q5+fQW
    Ua8d8NihnkB1+YvxeghxWDsmihroP/Tje8TCYgPGKatphzx2ncSWelSWwj0guGuPcfdwjN
    hQqNpzhC+GtJ8qv1+kEOtF44GiRurw6PzsoMYkg2pd5GE09c2CAN0nH6k/VTsA2qfOClJS
    cFs/X7cwY25FX7dBZMCq0dleauzW+k2ZZ1uKKpJ70UFzSX4IA1NBuhXrDFYihGlI0WUWGv
    Any5cUo5gRR/Ha+2l9Kc8hPVbX/2mor3uSH7iCIxss+FCZA4F3t1LiYegwMdDDHitufnNl
    wneYJ/zn+eHYXNu9VaKmo9wozLQl+bWKFQb87XY70AgQHAHVJyXYzCq9ypHV++3bV3s4NH
    OUKusA2lKUDHvBE7BIF1JplWe/iTlvnxuH3M8U3FxiuasrPu+0qjW2aqUdBdlHdUdUAzW0
    H9swVIiUI++qcscXposJKNqrikvGmbzdn1odNGRAHbCshcTRFjBf6mAnoN3Yvr/D/JLY7G
    DR/QnKGbsHw0wmb17VG0Z3zbEqHcuuYm8TZl3SnaNC/2U5/tFEBbrc3DW3Jw
X-ME-Proxy: <xmx:heY3a-gyVecb2EEwsGfinfYTTdxzTXT2jXaAHrltFMaZH9mgYkg5SA>
    <xmx:heY3a1abTXt_WB3WP00tAsJSNE-sofGufLEf9__xU0RT4VnS_je-Ig>
    <xmx:heY3ayWJ0n2xrdjl0f1eU5mDs84lmrJc5s2GDUzHUWu6a8id5kBETA>
    <xmx:heY3a1FCZaPr8J4BgYfs3RFjRQaYd4HZuxM1yn9YkmZVYe9T2MAGOg>
    <xmx:heY3a-HvdOPSx2DaKNJWh3vDevGC1-KjCJBTCInqIdLBzuBuV1wsd148>
Feedback-ID: i001e48d0:Fastmail
From: Val Packett <val@invisiblethingslab.com>
To: 
Cc: Val Packett <val@invisiblethingslab.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>,
	Jiqian Chen <Jiqian.Chen@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] xen/*: various Xen driver fixes from Qubes
Date: Fri,  1 Jan 2027 14:45:47 -0300
Message-ID: <20270101174635.42972-1-val@invisiblethingslab.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1798825607-327956C6-A92AFF68/0/0
X-purgate-type: clean
X-purgate-size: 899
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Happy new year!

These are the fixes that were found while working on the Qubes virtio-gpu
preview release[1]. We also have some more "feature"-like work that will
come after this, but let's get the fixes in first.

[1]: https://forum.qubes-os.org/t/qubes-virtio-gpu-technical-preview/44790

Thanks,
~val

Val Packett (5):
  xen/grant-table: fix tail run pointer off-by-one
  xen/grant-table: fix tail run corruption
  xen/privcmd: prevent ioeventfd ioreq race with userspace frontend
  xen/gntdev: do not use GNTMAP_device_map for dmabufs on x86
  xen/pciback: Support devices without a legacy IRQ

 drivers/xen/gntdev-dmabuf.c        |  3 ---
 drivers/xen/grant-table.c          | 43 ++++++++++++++++++++++++------
 drivers/xen/privcmd.c              |  4 ++-
 drivers/xen/xen-pciback/pci_stub.c |  4 +--
 4 files changed, 40 insertions(+), 14 deletions(-)

-- 
2.56.1


