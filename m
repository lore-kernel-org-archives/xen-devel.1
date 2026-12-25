Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C9D606A337
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 06:55:30 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1549364.1722880 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgzCr-0004lV-T2; Fri, 25 Dec 2026 06:55:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549364.1722880; Fri, 25 Dec 2026 06:55:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgzCr-0004lO-PN; Fri, 25 Dec 2026 06:55:13 +0000
Received: by outflank-mailman (input) for mailman id 1549364;
 Fri, 25 Dec 2026 06:55:12 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>) id 1xgzCq-0004BE-68
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 06:55:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgzCp-00DYzX-Ja
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 07:55:11 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2e1342-bab6-0a2a0a5309dd-0a2a45098150-16
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 07:55:11 +0100
Received: from [159.226.251.25] (helo=cstnet.cn)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2e134d-be1a-0a2a45090019-9fe2fb199b6a-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 07:55:11 +0100
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-05 (Coremail) with SMTP id zQCowACH6kNHEy5rfyXNAA--.7383S3;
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
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>
Date: Fri, 25 Dec 2026 06:55:03 -0000
Message-ID: <179818170345.483489.16704613739660927601@otcaix.iscas.ac.cn>
Subject:
 [PATCH v2 0/2] xen/riscv: fix sign-extension and masking in xchg/cmpxchg
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:zQCowACH6kNHEy5rfyXNAA--.7383S3
X-Coremail-Antispam: 1UD129KBjvJXoW7KFW5Gry5Xryxur18Kr1DAwb_yoW8AFykpF
	WSgr13KrWkAryIkFsxCw1UWa4UW3ykta4DWrnFy34FvrWSyr1UXa9F9340v3W7GFySvw4Y
	kay3Zrn7uw13AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Jrv_JF4l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
	jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7
	AKxVWUAVWUtwCY02Avz4vE14v_GF1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUkcyZUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-purgate-ID: tlsNG-bad1c0/1798181711-BD8C1034-07B27D4A/0/0
X-purgate-type: clean
X-purgate-size: 1786
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This 2-patch v2 series addresses the review comments from Oleksii
Kurochko on v1 [1]:

- Drop line numbers from commit messages, describe where sign-extension
  occurs and the silent lost-update consequence in cmpxchg(), and move
  testing notes below the "---" separator.
- Patch 1/2: use `unsigned long` (instead of `unsigned int`) for the
  shifted/masked temporaries in emulate_xchg_1_2() and
  emulate_cmpxchg_1_2(), avoiding the RV64 `sllw` sign-extension
  regression when bit 31 is set (e.g. uint8_t >=3D 0x80 at offset 3 or
  uint16_t >=3D 0x8000 at offset 2).
- Patch 2/2: split out the _generic_cmpxchg() fix into a separate patch
  masking `[old_]` with `(old) & mask` for negative 32-bit values on
  RV64.
- Add `Fixes: 51dabd6312ce ("xen/riscv: introduce cmpxchg.h")` to both
  patches.

Verification:
- Built the full Xen RISC-V hypervisor (`make -C xen
  XEN_TARGET_ARCH=3Driscv64 CROSS_COMPILE=3Driscv64-linux-gnu-
  tiny64_defconfig && make -C xen ...`) with riscv64-linux-gnu-gcc 13.3.
- Verified unchanged macros from staging in a standalone RV64 test
  compiled with `riscv64-linux-gnu-gcc -march=3Drv64gc_zbb` across -O1,
  -O2, -Os, and -O3 under `qemu-riscv64` covering signed and unsigned
  1/2/4/8-byte values across all sub-word offsets (including (int8_t)-1,
  (int16_t)-1, (int32_t)-1, uint8_t 0x80 at offset 3, uint16_t 0x8000 at
  offset 2): all cases pass (0 failures) after both patches.

[1] https://lore.kernel.org/xen-devel/44c60576-aa5e-4c82-87eb-39629b059257@gm=
ail.com/

Yang Wang (2):
  xen/riscv: mask sub-word values in emulated xchg/cmpxchg
  xen/riscv: mask old value in _generic_cmpxchg()

 xen/arch/riscv/include/asm/cmpxchg.h | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)


