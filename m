Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED747606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=XHfnuI3J
Received: from list by lists.xenproject.org with outflank-mailman.1546439.1721408 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJzZ-0002pM-Pb; Wed, 23 Dec 2026 10:54:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546439.1721408; Wed, 23 Dec 2026 10:54:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJzZ-0002pF-ML; Wed, 23 Dec 2026 10:54:45 +0000
Received: by outflank-mailman (input) for mailman id 1546439;
 Wed, 23 Dec 2026 10:54:44 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgJzY-0002p9-6Z
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:54:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgJzX-00ANSC-Ip
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 11:54:43 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2ba865-2eae-0a2a0a5409dd-0a2a4504b1ac-40
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:54:42 +0100
Received: from [74.6.135.123] (helo=sonic310-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2ba871-b57f-0a2a45040019-4a06877ba199-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:54:42 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic310.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 10:54:41 +0000
Received: by hermes--production-ir2-7c4859dc89-9kgzz (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 03bbc7a4f3dd8d6d9681586f6e821c80; 
 Wed, 23 Dec 2026 10:54:38 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1798023281; bh=+gI+jQcgG/1x/bE8ZPRuFUF8gWl7BVCzqpZ9AM+SsYs=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=XHfnuI3JZwo1yV1a65fa7K2Ll8BbyROvxjV3jXHfOoGqR4u45czcrRh4iEN5J3CtrBFs3nSAJYj
 Y5J8JBsvZk+futkzAjmkTPegK3wMaxA7BL/wkQmA+wvh5B3yWsqMK2PVl+axY84BfjaJvuuEtt/b3
 fxsF3Ye3wTPZr1kdBYHc4BUwA1ZKTgkPkwFsjNAOBsNp1Ms+UVfmNSoKbvy7kdGAyRq99COx39oKD
 PGz3s0LX2QAKkICEPhYzh+1q+/LvM1Jc4eIDiiWRekULbYVEUoNrtkOnZaJ/llQKxHFoLE+j0X1Pg
 492BZWAWrpm1DyrbYmEWshFtwvVDv/Ud5QDw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798023281; bh=git5R+5mP49Uswtu54pYyGfVLnwJ6tHSeGBgjipDqiQ=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=R6WEAdsHCYtAt4rB0ztschyLU2c
 WjrZ9vr3iHBc/vVmE+5rQrxLGMoITvL4JiOqe5+YptvI0qCbe4E6MoiVpmNz5h2021ugGTOqkbz/0
 uCFQOEEPK9ibaMRthtyDqtBJySsrmELHN7/1i/dm1KZ52e4b3+fxwvF0UFs9CV4j65NGIjcCzLnV4
 tjohiF6nAVq6/qSGJrQElnKvZFJ7am13lptqa4JxcGWRmtPjMuEacuwpsAoU2o1xiLNdiAlRup7IZ
 egRFRq8Hdj6NIx+r2FSbWRsSEnnl9+MvkytosNit9dwFshquk4VydhaFkqp4iitaiZvQ4+Uat3sxt
 V3mM2Mw==
X-YMail-OSG: MW.ltg0VM1n_u.yY59h2cMJHdqed4bJNsk5tIdee8VLAvwNjN9nOo7UNMGAO0d8
 wVSj1SyxFgaihXwtdpxIhI7qKD3Yqrlly7jQnZ8CYl4NIqisqIp5UGsrNO9iGxeTYG6zTKi05PIK
 xIYxF_n25GbUQtJFW721qBBfgtdmugvLLGY2EerwzURios4Fupe4OMnRZALQOuLUvA8kSI755mNa
 q45EnHaFs6LG6l8ZaeRUtlAdS2PfQKNN7vIZwH2E0VLviNb_k_3RaDqukRoFyBtKCTOz7.6pw.7L
 koUAMBPWdEDJt1xeopDA9WYz.RpxqqCj8TayN4hYhcJxsDw8zOyrg1vVIZlVg.Sky9._L._5cBO8
 DpQwlJC2zx5.mjkB9bQ86ddTKXXUm1cttIJ3AG8b8xak3KRdgLSQoCHrSJaZYZwb4Cnzwo.T4bMC
 Y612ol8l_EiK.A6QdoFmMBBTVQ8OYl6Ib09qIxONtPJNbWboLTZn8WPiQtO7Mw_coU9WfYBqv4oy
 .rN1lGBk0XZYo9nhzFMUBv17gqpH3ILEEfaMclAVLzdPBdGt5uvwPaOyIonm5mo89khg5agw5e5s
 RItSZrMpb7fJSq2Qo6mjEoREsJuV7xP4nybqf6YTtJBS0SnfDjeMg6DdsbZdz3_59wyIL4cGAUuH
 4qiQugATm0ibbWfF1Krqy1eT3lsi3zbgxswCpnOtymTPQKZbF.7EEyadQrB9EnJNbudxDXdbLT3P
 9BaR9pEWQshsVmoWTXq3en75U8rmvQjWV5M.BpY0APddyoMbMajI7ZW5a26hNXJ2Mh9rM1w_FUZ8
 AzGWo.EehubClT8fBZD79Pa81p63dPopQzXVLFz6QGliQibfvYhbAYEzEC.7KlPvtszLTYDeeAvE
 EasjySmcp2GkWoU3wVx42rm9npok9M8lvHIrg01Rpa2UynzE_bZGhpTaIbY0vvcVct52OeUA9MuT
 Cv11VRts2ka.pWCW4XFM.7DJj1p0iPbaMFv_OqrFUYGDKdFLuxsFtvwjKmHnNdLgAIS_BwRMbvmM
 4Am.75Hm5AEAgjY7ta07bHQOpZrx8DqFUqu_hUsPk_RKd7l3RQxy6Kc_0.G3y0SOFxWinITlaN9Z
 E6qYVKcT5OAX5IdyT3RsxHfVK1GUg12C_1m58WbwJdRe_TCgBae22eq.ZNDLfhUpgh4KdKKQJ64f
 zxV2BbUc8jxljHWBabJZArfkYfsKWrWd6vou8KS8j7eVlAbR30aIVtGj3ifVoGESzcLfjy..X7z7
 FohTEkHnEZniXwDYrLRiUDjDuQCxYy5PW0RoH6koNVLwEuat2NEWZyBAFr2UDwxBr8DXhL5XO2.a
 gT5F0pLnLwPMVaFm.Wl8e_yDhdcoXRVMaQVZQDgzbw2_FwkMliuBIRJgkC5Ng5HceV8iHhuC5ZBN
 Dfjft1Mn47mlTZOTA0FwdLdAYokhozDluhzOzE83mjwgLjvd7udQO1YlDBYpGsiTHDeiG4rEKsGm
 D8JW8GecxEMoi6HWyl4OUsLgm7wsSaLxHBTtTozjpbgeQ_rCYOlKMEGFUDqXHVh.34ICDdx6eW0o
 OGq4XsVSnAv7JerX7kxjBj9sywCcT1wgIckafklvibjxzH0b9TTVGv2XNPbjpNEVjLEME66r16zH
 Wzbgz_zc3UuzMDOKCAnWZkHR1kQQfNitKtRONvuvS7eBNz9atyvqfWjUB5Z0bLdNymJI6E7cP_yV
 7Ihxa7QvizOC2gD.OcSHRnTwNxAPxRqfjxmEyXmOPswipobMKvMZSpDaHKzFgNrgYEe1ipBuyznQ
 zl29161T7S8e.7fxRVAXW8IOyAuxvH0ZE6YSU_Kis54HXA2J6V9JG7XCBBYUeY4HHc2KUHZ1I5yh
 xOqN8MTAqi5cHxRRkc8tfqoHtwxNAQmgoKpCKg13rM.YqDVyFmAod939WJGzPQCRzLK4QFH2uKn7
 1pgFmop3KnQJxxk.JV5IuDNLki6J2DcUo0j0JpaoigTJLhvgooH4LJLhbP_HG1Plg5Ttc8P_uJA9
 vkdQDqRueIy9n_bpxI29aV.o09ycpGd8Wljc6F_IDtikl.xsB2UL90hZmKLpFUCysMz5D40.MVrU
 Y9dJlKL13G45l_gznVC9b8bs1_u6G_jP1Rs.TdRC_EzsbRuBEr8Cn_dvYtL5l8mSwDjBKxczqQRL
 l74NXQ0odpC.B2FHZe6dK8c_zk1ejRaKtbnNa1cfZDHKsemWP6zkRj8N6Z0ZcdVPYPiskabYcPiA
 Pz9H2ZH2ulG4vr_dNbOv4TO4Y2vR7.5uXDPHZfQ7ZO9pJn18JLIVwyOSPHZeTC_JLpfQAOVtgpYF
 4up19
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 31009d01-35bb-46fb-83b0-300d525e6ed6
Message-ID: <4f84da38-a8bf-4d46-a421-db562c5465d3@aol.com>
Date: Wed, 23 Dec 2026 11:54:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 07/30] xen/common: Allow building ARM32 Xen with
 CONFIG_NUMA
To: Hirokazu Takahashi <taka@valinux.co.jp>
Cc: michal.orzel@amd.com, Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-8-taka@valinux.co.jp>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261221112107.338468-8-taka@valinux.co.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ebf023/1798023282-C14D3B50-932A6004/0/0
X-purgate-type: clean
X-purgate-size: 3731
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21.12.2026 12:20, Hirokazu Takahashi wrote:

> --- a/xen/common/numa.c
> +++ b/xen/common/numa.c
> @@ -440,7 +440,7 @@ static int __init allocate_cachealigned_memnodemap(void)
>      if ( !memnodemap )
>          panic("Unable to map the NUMA node map. Retry with numa=off");
>      size <<= PAGE_SHIFT;
> -    printk(KERN_DEBUG "NUMA: Allocated memnodemap from %lx - %lx\n",
> +    printk(KERN_DEBUG "NUMA: Allocated memnodemap from %"PRIpaddr" - %"PRIpaddr"\n",
>             mfn_to_maddr(mfn), mfn_to_maddr(mfn) + size);
>      memnodemapsize = size / sizeof(*memnodemap);
>  

This is what CI says (debian-*-x86_32-*-debug):

2026-12-23T10:39:51.647183Z 01O make[6]: Entering directory '/builds/xen-project/hardware/xen-staging/tools/tests/numa'
2026-12-23T10:39:51.742683Z 01O sed -e '/^#[[:space:]]*include/d' </builds/xen-project/hardware/xen-staging/tools/tests/numa/../../../xen/include/xen/numa.h >numa.h
2026-12-23T10:39:51.760647Z 01O gcc  -m32 -march=i686 -DBUILD_ID -fno-strict-aliasing -std=gnu99 -Wall -Wstrict-prototypes -Wno-unused-but-set-variable -Wno-unused-local-typedefs   -g3 -Werror -Og -fno-omit-frame-pointer -D__XEN_INTERFACE_VERSION__=__XEN_LATEST_INTERFACE_VERSION__ -MMD -MP -MF .test-numa.d -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -mno-tls-direct-seg-refs  -D__XEN_TOOLS__ -I/builds/xen-project/hardware/xen-staging/tools/tests/numa/../../../tools/include -o test-numa test-numa.c 
2026-12-23T10:39:51.788634Z 01O In file included from test-numa.c:8:
2026-12-23T10:39:51.788637Z 01O /builds/xen-project/hardware/xen-staging/tools/tests/numa/../../../tools/include/../../xen/common/numa.c: In function 'allocate_cachealigned_memnodemap':
2026-12-23T10:39:51.788811Z 01O wrapped-xen-numa.h:42:20: error: format '%llx' expects argument of type 'long long unsigned int', but argument 2 has type 'mfn_t' {aka 'long unsigned int'} [-Werror=format=]
2026-12-23T10:39:51.788820Z 01O    42 | #define KERN_DEBUG ""
2026-12-23T10:39:51.788822Z 01O       |                    ^~
2026-12-23T10:39:51.788823Z 01O /builds/xen-project/hardware/xen-staging/tools/tests/numa/../../../tools/include/../../xen/common/numa.c:442:12: note: in expansion of macro 'KERN_DEBUG'
2026-12-23T10:39:51.788824Z 01O   442 |     printk(KERN_DEBUG "NUMA: Allocated memnodemap from %"PRIpaddr" - %"PRIpaddr"\n",
2026-12-23T10:39:51.788825Z 01O       |            ^~~~~~~~~~
2026-12-23T10:39:51.788826Z 01O In file included from wrapped-xen-numa.h:13:
2026-12-23T10:39:51.788827Z 01O /usr/include/inttypes.h:121:41: note: format string is defined here
2026-12-23T10:39:51.788828Z 01O   121 | # define PRIx64         __PRI64_PREFIX "x"
2026-12-23T10:39:51.789089Z 01O wrapped-xen-numa.h:42:20: error: format '%llx' expects argument of type 'long long unsigned int', but argument 3 has type 'long unsigned int' [-Werror=format=]
2026-12-23T10:39:51.789094Z 01O    42 | #define KERN_DEBUG ""
2026-12-23T10:39:51.789095Z 01O       |                    ^~
2026-12-23T10:39:51.789096Z 01O /builds/xen-project/hardware/xen-staging/tools/tests/numa/../../../tools/include/../../xen/common/numa.c:442:12: note: in expansion of macro 'KERN_DEBUG'
2026-12-23T10:39:51.789098Z 01O   442 |     printk(KERN_DEBUG "NUMA: Allocated memnodemap from %"PRIpaddr" - %"PRIpaddr"\n",
2026-12-23T10:39:51.789099Z 01O       |            ^~~~~~~~~~
2026-12-23T10:39:51.789100Z 01O /usr/include/inttypes.h:121:41: note: format string is defined here
2026-12-23T10:39:51.789101Z 01O   121 | # define PRIx64         __PRI64_PREFIX "x"
2026-12-23T10:39:51.900631Z 01O cc1: all warnings being treated as errors
2026-12-23T10:39:51.903671Z 01O make[6]: *** [Makefile:44: test-numa] Error 1

Jan

