Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01DE606A31F
	for <xen-devel@archiver.kernel.org>; Fri,  1 Jan 2027 17:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=MqtpLDIo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Er/96vEj
Received: from list by lists.xenproject.org with outflank-mailman.1554450.1725130 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjgiU-0000Mj-20; Fri, 01 Jan 2027 17:47:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1554450.1725130; Fri, 01 Jan 2027 17:47:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjgiT-0000Mc-V1; Fri, 01 Jan 2027 17:47:01 +0000
Received: by outflank-mailman (input) for mailman id 1554450;
 Fri, 01 Jan 2027 17:47:01 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <val@invisiblethingslab.com>) id 1xjgiT-0000Lt-1F
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 17:47:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjgiS-0003uW-EJ
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 18:47:00 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <val@invisiblethingslab.com>)
 id 6b37e690-8faa-0a2a0a5109dd-0a2a4504c1ea-6
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 18:47:00 +0100
Received: from [103.168.172.150] (helo=fout-a7-smtp.messagingengine.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <val@invisiblethingslab.com>)
 id 6b37e693-b57f-0a2a45040019-67a8ac9697c7-3
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 18:47:00 +0100
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfout.phl.internal (Postfix) with ESMTP id 439C6EC0676
 for <xen-devel@lists.xenproject.org>; Fri,  1 Jan 2027 12:46:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-04.internal (MEProxy); Fri, 01 Jan 2027 12:46:59 -0500
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 12:46:55 -0500 (EST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=fm1 header.d=invisiblethingslab.com header.i="@invisiblethingslab.com" header.h="Cc:Content-Transfer-Encoding:Date:From:In-Reply-To:Message-ID:MIME-Version:References:Subject:To"; dkim=pass header.s=fm1 header.d=messagingengine.com header.i="@messagingengine.com" header.h="Cc:Content-Transfer-Encoding:Date:Feedback-ID:From:In-Reply-To:Message-ID:MIME-Version:References:Subject:To:X-ME-Proxy:X-ME-Sender"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to; s=fm1; t=1798825618; x=1798912018; bh=+czwiT7VJ0yRt3SuFz4oO
	BHVxyyBkwDRH579B0bGIv8=; b=MqtpLDIo985jjPNWilNQgwV8ABqtnbLRUoTSf
	3cr4a4zgRUG2kGieLHwh7SbGuZoRDPE54iVyxhgk2QuJHV57zfsT0e55O51/lRpj
	OzPJ3jGGi/lUSG+NYy9icwFGLn8+Gq7Kk8LHY3KhLJGX7xHWSSlHz+xNgoUnNLwK
	GnWNIZviPPIaogit49Ok5srXLKAMoDdiYDvsA6seXImsWNJBPM0tsLmb8XHvJYA7
	rx+dbGhQOhY65IOnrrUoQuxhBtqG0OL3489Mo23YdVsxseKxsTD2wYX6r+zQtlua
	yM3aLcDWkQo4uCdnc08Q8lc4oULxPZYwha1ASXzH2OiyRzw1A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798825618; x=1798912018; bh=+
	czwiT7VJ0yRt3SuFz4oOBHVxyyBkwDRH579B0bGIv8=; b=Er/96vEj8rMZLumq8
	qDmsme5wIo7fbBMhhK8o1+LImLP8/MuhHpc7IG6nNUGJi17KeNwHalgU+oeO28Ca
	7zd+T1Fo47p/UckEVOApQMW+DRk88r3gvbjoVAtoPFb/fWCHmieqI+GHEz+/9taE
	qRxOkJnte7Ew9UlB0uJGPlyI2EnAxgCbKk+v3Z9dsvoZSKCG929gnLnfv6F6sUfQ
	8DtuzsLbVSHgjlqUaP2HUJOd5lv4MuoPOo8llt2oZNFEYtJ6nMdP3mkaYCXbQsli
	4N+sdf5tzj/gILQxZToq4lee+6jnl83ICgUOddf4EM6KD1L60n84EdefnIsY32DR
	Isxkw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798825618; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHhlbi1kZXZlbEBsaXN0cy54ZW5wcm9qZWN0Lm9yZz4=;
	s=fm1:rsa-sha256:S80jUToFgIpxfIS7e1rCuZDT84kVr3ZufqwMw+KWpHqzDXD
	29eVhwck8Mi54cgjRN8qyGvRVUovTx76OCzYWM2PSydd/6WAg989EiMhc26KLeqM
	XzKZ4fbTJ5/mlvVE1N5IzukAVS/v9suk/JU+v/Zykpt22wzZvmVWwa7D2TPVhuWG
	nXW2Gt9ble5eJ+tpipfoIP7YwTPhlS0z+6RJ6qcaKCfBQmoAq6JU88q/7ijofjk2
	MlR7mxF0eJWQHWkquhPxCsqdRTqw30GpheoBKCbaXKq3JSd11G5Vukp5bd+5+Hzl
	plxyUiYXF4nYicI29o2/J9CjGpZeEZq2+L5FJig==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jiSy3kavS6cMGWmTFYuX96bJ45HdV9ytbbl9eaaQfGo=:LOHQrC+dig4K2LXTX/vonl/zK5YM0kBOrd2mjsaaeWA=;
X-ME-Sender: <xms:kuY3a-QNGEEZfoH1BV8HUeTEEYr4K9GHK9cNf9e9FBM9Rm8ZvdnTsg>
    <xme:kuY3awcOk-dtsbyn9gfDbdGMWGBNaTt4JtaRrxBHFqQHkdqLrzpHGrumBiGestkCH
    y_b0RnEdwMzJ1jHFR2JMWjiyFu9S9ZN_9C5NxZiWhzCspMhUxNd>
X-ME-Received: <xmr:kuY3a_slmTKc9ohMUh4raJjGTNbRuyyprow6quWik8qq7qqGR4MayhsJ7yWg9EC9J-8DwCxy2pVcB8lLIADNVTx3-QKC8g>
X-ME-Proxy-Cause: dmFkZTGD24/jYJ3DGBRGSJTwaMbk+uoSjabn+F/OZxaTFQtIqvu/UOxLC2mKFJwRSR1WB7
    kJ83bTBsKJ1u1xjtWzehKrQ/DKxZoHxG9ccBXqSWM6B9/BJ+6brylDUO7xIY6ASCQ7PLrw
    9zib6egeUNf43xMlUo8IQGYHpAZlEJi4XfUWNp9Iqnr3te+H6zZakOWoWOtuYgaE+riNbM
    SqYW3Wl8dwDEAAVx7dEQwW5Y6/16YVsWBIDThP9aoJ3XpmRXXCUljZduLx2gBcuQrKvxhl
    l0BrdcQQjZDvpMKR155I/r5/m3hzYp7BBu+sLiXuWOdrjj+Qciiy0o69d1mQTzGZtWuijO
    TzbkpeQKErnu6mj2ghK0oJOxcdMmD2k9c32oq7hdNF+pm3qC8RTMm6PpGyKjIkoBbgumyY
    H5F2gDd1pNfsVTEOXqc0bdpb17wLnz+OLxApv1O+rdEm6Dy107E4OIZv57Vd4xLye5Jc1N
    sIOrJbgpv88UKPFZg75efW96MLhciSPrTE3HeXw4LHFwNeD8UjDMFZXc+fjzfooUihliwo
    3RoF1aa5F6hpJKUAMG0E4TmgFkEUzYbwE45cDhh2uUC+LCxxkp5HL2FhEsTjRvIByUDPB6
    kXfjX+Krstn83hX6RXItQmr67czKtoLypKXH8UsM6Ws+LgPLPwbztwHQwMfw
X-ME-Proxy: <xmx:kuY3a0Khfm5_TaNZJRq4n95LIEWNagLzYhDwmvk1ZgymWUwM_eASBQ>
    <xmx:kuY3a7ZCG333xCvvIDVW1390YnzDKw4IrpEdIQkdwSMKeFUFSxuszA>
    <xmx:kuY3a_ky00aCxFOGlEATrrbjLiTDEMqAitgESOrY7S2CwdHRSFgPqw>
    <xmx:kuY3axXyrvKkT7Rji_ew-2z9uFiE2jidDCBAuTlJFcdBIa_6sB6b9A>
    <xmx:kuY3a-Fu5WzM9e-bg1MvINf49_RxxoQo9DDc4De11_WPwSR-jv6uTLid>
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/5] xen/gntdev: do not use GNTMAP_device_map for dmabufs on x86
Date: Fri,  1 Jan 2027 14:45:51 -0300
Message-ID: <20270101174635.42972-5-val@invisiblethingslab.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101174635.42972-1-val@invisiblethingslab.com>
References: <20270101174635.42972-1-val@invisiblethingslab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1798825620-50CDFB50-8651D9A8/0/0
X-purgate-type: clean
X-purgate-size: 1016
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In a PVH/HVM domain, Xen rejects this flag due to paging_mode_external()
("No device mapping in HVM domain"). This flag is meaningful for PV, but
gntdev-dmabuf does not support PV at all and refuses to work there.
Effectively, gntdev-dmabuf didn't work on x86-64. Remove the flag to fix.

Fixes: a240d6e42e28 ("xen/gntdev: Implement dma-buf export functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Val Packett <val@invisiblethingslab.com>
---
 drivers/xen/gntdev-dmabuf.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/xen/gntdev-dmabuf.c b/drivers/xen/gntdev-dmabuf.c
index 312d3a939286..981a0822994b 100644
--- a/drivers/xen/gntdev-dmabuf.c
+++ b/drivers/xen/gntdev-dmabuf.c
@@ -475,9 +475,6 @@ static int dmabuf_exp_from_refs(struct gntdev_priv *priv, int flags,
 	mutex_unlock(&priv->lock);
 
 	map->flags |= GNTMAP_host_map;
-#if defined(CONFIG_X86)
-	map->flags |= GNTMAP_device_map;
-#endif
 
 	ret = gntdev_map_grant_pages(map);
 	if (ret < 0)
-- 
2.56.1


