Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAAF606A329
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=mF4Agl9n
Received: from list by lists.xenproject.org with outflank-mailman.1509831.1702448 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhUR-0002pq-Pg; Wed, 02 Dec 2026 10:23:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509831.1702448; Wed, 02 Dec 2026 10:23:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhUR-0002pj-MG; Wed, 02 Dec 2026 10:23:07 +0000
Received: by outflank-mailman (input) for mailman id 1509831;
 Wed, 02 Dec 2026 10:23:07 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23647740a000637a@swg.vates.tech>)
 id 1xYhUR-0002pV-2O
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:23:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYhUQ-00AuMm-Ew
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:23:06 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23647740a000637a@swg.vates.tech>)
 id 6b0ff17a-8faa-0a2a0a5109dd-0a2a45018b52-38
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:23:06 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23647740a000637a@swg.vates.tech>)
 id 6b0ff18a-5bcc-0a2a45010019-b9ff1c22b199-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:23:06 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a23647740a000637a.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 10:23:02 +0000
Received: from localhost.localdomain
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id 8102B81F10;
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
 q=dns/txt; s=selector1; bh=QuskKUFw6odMTyAJMx1Ta85fSDKmvz29qNsjNPDz3sg=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=mF4Agl9nSa88sIPHRT4pI7dDpuYcU+A3qPW6y67gy7ooDiSesgfd86eyPd8rCea0javkcRty1
 aIE8UXkxuAUQDzE5c+WUVkpPusRPwJtki1D/h3EznAJpHi3TV4zmqip9OqY59wB7uLfMNhooM0C
 Ihkdou00+RIHlrBDWnxeABuvjQZXtKmtoJ/IOXSH35eLM8aofbsMmtNs/YmiC+BT3YObKUI8qb7
 57sRI51S6kWi4XZLMV/xwIF1sad7LMvxY+WyU4RN1grXmmOfrIPpORv+XJsGwmg6prbg0wL5H6i
 rt56yB2ynRKRJ1bQJFtW4ccilNDKXkG4y7AbrVm6EOkw==
X-Zone-Loop: 85bd0b0caec71df1838bc4f37d58337d0d3147bf1743
x-campaign-type: default
x-transaction-id: e96a2abb-b886-4da1-9192-dda6bfdf88b4
x-swg-uid: 01-5623877d-f2b1-4d7d-bfc7-3f1ab092146b
X-Mailer: Sweego
Message-ID:
 <1796206982.8631fc262581453bbf619ec5b2062170.1a23647740a000637a@vates.tech>
x-swg-bid: 1796206982.8631fc262581453bbf619ec5b2062170.1a23647740a000637a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v5 06/22] tools: Add XEN_DOMCTL_CONFIG_VIOMMU_* and
 viommu config param
From: Anthony PERARD <anthony.perard@vates.tech>
To: Milan Djokic <milan_djokic@epam.com>
Cc: xen-devel@lists.xenproject.org, Rahul Singh <rahul.singh@arm.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Nick Rosbrook <enr0n@ubuntu.com>, George Dunlap <gwd@xenproject.org>, 
 Juergen Gross <jgross@suse.com>
In-Reply-To: <d4f53b05a484bbb0d95cd539af889b21f3748bcd.1793726692.git.milan_djokic@epam.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <d4f53b05a484bbb0d95cd539af889b21f3748bcd.1793726692.git.milan_djokic@epam.com>
Date: Wed, 02 Dec 2026 11:22:48 +0100
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.30b.b8c38e250f522b64.1a236477208.80dc877035a10763=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796206981644
X-purgate-ID: tlsNG-d62444/1796206986-BEED25FD-718E588C/0/0
X-purgate-type: clean
X-purgate-size: 1159
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.30b.b8c38e250f522b64.1a236477208.80dc877035a10763=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Milan,

> diff --git a/tools/xl/xl_parse=2Ec b/tools/xl/xl_parse=2Ec
> index 0ccece3e8a18=2E=2E4e5bc84ca3b5 100644
> --- a/tools/xl/xl_parse=2Ec
> +++ b/tools/xl/xl_parse=2Ec
> @@ -3080,6 +3080,15 @@ void parse_config_data(const char *config_source,
>          }
>      }
> =20
> +    if (!xlu_cfg_get_string (config, "viommu", &buf, 1)) {
> +        e =3D libxl_viommu_type_from_string(buf, &b_info->arch_arm=2Evi=
ommu_type);
> +        if (e) {
> +            fprintf(stderr,
> +                    "Unknown vIOMMU type \"%s\" specified\n", buf);
> +            exit(-ERROR_FAIL);

Please use `exit(EXIT_FAILURE)` instead=2E ERROR_FAIL is a libxl error
code, not really usable as an program exit value=2E

With that:

Reviewed-by: Anthony PERARD <anthony=2Eperard@vates=2Etech>

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.30b.b8c38e250f522b64.1a236477208.80dc877035a10763=---

