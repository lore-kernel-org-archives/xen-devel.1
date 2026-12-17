Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74033606A329
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=cZsV/uHB
Received: from list by lists.xenproject.org with outflank-mailman.1537423.1717000 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCSL-0002fc-BX; Thu, 17 Dec 2026 14:27:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537423.1717000; Thu, 17 Dec 2026 14:27:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCSL-0002fV-8V; Thu, 17 Dec 2026 14:27:41 +0000
Received: by outflank-mailman (input) for mailman id 1537423;
 Thu, 17 Dec 2026 14:27:39 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28466c033000b29b@swg.vates.tech>)
 id 1xeCSJ-0002ep-RP
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 14:27:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeCSI-00EPSA-VC
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 15:27:39 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28466c033000b29b@swg.vates.tech>)
 id 6b23f153-bab6-0a2a0a5309dd-0a2a450cd9be-34
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:27:38 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28466c033000b29b@swg.vates.tech>)
 id 6b23f15a-f479-0a2a450c0019-b9ff1c23b6c1-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:27:38 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a28466c033000b29b.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 14:27:36 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 4E3FA9201DA;
 Thu, 17 Dec 2026 14:27:35 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=zxiolPcJs7fRfs7lsnHJX2GRPBYwsD18Q/ufAOGy4V0=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=cZsV/uHBARa9OJs13V4pHyyHrKgFU6uHk0WeIIL4depZRVBLbvXxcIyKW8dJF+Po9eZxnxDFd
 MlaECuWGJCKz7B/TbXEgNO1yoOs4GUxM6UudT+fAmWnomWFlFadY7V3EK289mWIvc5J3S7lWjtc
 bVcMOpwWr+18qHTWl8hq6A5YsAgVK1e4RAQtNYV2yANq3rbWbEyZ4U1DoFU9F7/OSZJUHQRhX2l
 +YtqYd5opZqZKYPn1YwY6+CD2S/64nfSZuJuTd0AndLE5sGZJbqUUvwQ9hEr81e3SWVjsgEEA7o
 mow5uFXFbUL7DNR8X0HOmly2Mf08jJ9MsRL9e8ukyQbQ==
X-Zone-Loop: def6db4abbd13da2bb69014ce7a60a16394213d295c8
x-campaign-type: default
x-transaction-id: 8d2142f8-f43b-471f-baeb-57027f782071
x-swg-uid: 01-c5c15596-9c2f-4be7-af65-5e42121e25a1
X-Mailer: Sweego
Message-ID:
 <1797517656.8631fc262581453bbf619ec5b2062170.1a28466c033000b29b@vates.tech>
x-swg-bid: 1797517656.8631fc262581453bbf619ec5b2062170.1a28466c033000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 30/42] xen/riscv: implement APLIC-IMSIC-hart sync
 barrier for vCPU migration
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 xen-devel@lists.xenproject.org, 
 Romain Caritey <Romain.Caritey@microchip.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <eac139bd-634a-4fd4-a57b-7a81f41aa0fa@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <2a550952791c51f2f895e954da6f280a42d13cbe.1794562488.git.oleksii.kurochko@gmail.com>
 <1797504425.8631fc262581453bbf619ec5b2062170.1a2839cdda1000b29b@vates.tech>
 <d1e54318-ab14-4ed3-be01-d918cea7a4da@gmail.com>
 <1797514310.8631fc262581453bbf619ec5b2062170.1a28433b17e000b29b@vates.tech>
 <eac139bd-634a-4fd4-a57b-7a81f41aa0fa@gmail.com>
Date: Thu, 17 Dec 2026 15:27:29 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797517650; l=485;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=IuEkM2RY/LMrCfde/kaQqFAty6UIa4TG+BniYxA+UuA=;
 b=dinTcetdCC0YVuNJ4XHkGQTJC+ynh1jgEDAcUOiXCTCCZP4Anh0Xo1dqjj/xI2TX5PhNi/6eK
 5G2MXsmmhI5CDFTNEqAvNzIEUjAHS3Zq7lBbYS3+/dR05tHLjzT2B6K
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797517655531
X-purgate-ID: tlsNG-d25034/1797517658-018C5A5B-E4DE4633/0/0
X-purgate-type: clean
X-purgate-size: 485
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 15:23:51+01:00, Oleksii Kurochko wrote:
> On 12/17/26 2:31 PM, Baptiste Le Duc wrote:
> 
> > On 2026-12-17 13:27:33+01:00, Oleksii Kurochko wrote:
> > Ok I see, thanks.
> > Why don't you keep it inline? Instead of that LGTM! Thx.
> 
> IIRC, there is no any sense to have inline for static function in C 
> files as compiler is smart enough to optimize it and actually inline it.
Oh yes you're right. Thanks.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

