Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BAD606A33B
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 06:55:37 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1549361.1722853 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgzCq-0004B1-18; Fri, 25 Dec 2026 06:55:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549361.1722853; Fri, 25 Dec 2026 06:55:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgzCp-0004Aq-SU; Fri, 25 Dec 2026 06:55:11 +0000
Received: by outflank-mailman (input) for mailman id 1549361;
 Fri, 25 Dec 2026 06:55:10 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>) id 1xgzCo-0004AZ-F0
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 06:55:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgzCn-00DYzX-AI
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 07:55:09 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2e1342-bab6-0a2a0a5309dd-0a2a45098150-14
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 07:55:07 +0100
Received: from [159.226.251.25] (helo=cstnet.cn)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2e1348-be1a-0a2a45090019-9fe2fb19e93c-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 07:55:06 +0100
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-05 (Coremail) with SMTP id zQCowACH6kNHEy5rfyXNAA--.7383S2;
 Fri, 25 Dec 2026 14:55:03 +0800 (CST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>
Date: Fri, 25 Dec 2026 06:55:03 -0000
Message-ID: <179818170345.483489.17757020453939916727@otcaix.iscas.ac.cn>
In-Reply-To: <44c60576-aa5e-4c82-87eb-39629b059257@gmail.com>
References: <44c60576-aa5e-4c82-87eb-39629b059257@gmail.com>
Subject: Re: [PATCH] xen/riscv: mask sub-word values before shifting in
 emulated xchg/cmpxchg
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:zQCowACH6kNHEy5rfyXNAA--.7383S2
X-Coremail-Antispam: 1UD129KBjvdXoWrZr1xKw4Dtw1xuFW8KrW7urg_yoWxtrX_u3
	y5ury7G3W8JFs7GFW2v3W8Xrn7Kw18Wr1rur1DXry3WrWIyrWqvws2yr42ka43JFs7Crsr
	W3WYq3y3KF12vjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb3AYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28I
	cVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx
	0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x02
	62kKe7AKxVWUAVWUtwCY02Avz4vE14v_GF1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF
	4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCT
	nIWIevJa73UjIFyTuYvjxUs66zUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-purgate-ID: tlsNG-bad1c0/1798181707-39EC6034-74796097/0/0
X-purgate-type: clean
X-purgate-size: 716
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Oleksii,

Thank you for the thorough review and for catching the RV64 `sllw`
sign-extension regression on `uint8_t` (0x80 at offset 3) and `uint16_t`
(0x8000 at offset 2) in v1.

I reproduced the v1 regression and verified your suggested fix locally
with `riscv64-linux-gnu-gcc 13.3` (`-march=rv64gc_zbb`, `-O1/-O2/-Os/-O3`)
under `qemu-riscv64`, as well as a full `XEN_TARGET_ARCH=riscv64`
(`tiny64_defconfig`) hypervisor build.

I am sending a 2-patch v2 series in a new thread addressing all of your
comments:
  1/2: use unsigned long + `& mask` in emulate_xchg_1_2() and
       emulate_cmpxchg_1_2()
  2/2: mask `[old_]` with `(old) & mask` in _generic_cmpxchg()

Best regards,
Yang Wang


