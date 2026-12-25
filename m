Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F65606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 15:45:07 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1549923.1723003 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh7TG-0007Wq-1B; Fri, 25 Dec 2026 15:44:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549923.1723003; Fri, 25 Dec 2026 15:44:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh7TF-0007Wi-QD; Fri, 25 Dec 2026 15:44:41 +0000
Received: by outflank-mailman (input) for mailman id 1549923;
 Fri, 25 Dec 2026 15:44:40 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>) id 1xh7TE-0007UO-KV
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 15:44:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh7TD-004btt-45
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 16:44:39 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2e8ef6-8faa-0a2a0a5109dd-0a2a4505d494-34
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 16:44:37 +0100
Received: from [159.226.251.21] (helo=cstnet.cn)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2e8f62-6ecc-0a2a45050019-9fe2fb15a0aa-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 16:44:37 +0100
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-01 (Coremail) with SMTP id qwCowADnru5hjy5rEHbJAA--.53773S3;
 Fri, 25 Dec 2026 23:44:33 +0800 (CST)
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
Subject: [PATCH v3 0/2] xen/riscv: fix sign-extension in xchg/cmpxchg
Date: Fri, 25 Dec 2026 15:44:33 -0000
Message-ID: <179821347317.1054975.10772183927964453912@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:qwCowADnru5hjy5rEHbJAA--.53773S3
X-Coremail-Antispam: 1UD129KBjvdXoWrJry3trWUtr4xWF1kZry8uFg_yoWxWrgE9a
	95t340gF47Z3ZrJa4FyF1fZ3yFgrW8KFZxZasrXrn8G3WDZr15Wanaqrs8t3W8WFZ8Cr4k
	Zry5AayxAF129jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbkxYjsxI4VWDJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r18M28IrcIa0xkI8VCY1x0267AKxVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK
	67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I
	0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x02
	67AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr2
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI
	0_JF0_Jw1lc2xSY4AK67AK6ryrMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j
	6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7
	AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE
	2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcV
	C2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kfnx
	nUUI43ZEXa7IU0S38UUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-purgate-ID: tlsNG-c201ff/1798213477-09B5D0FD-597B100B/0/0
X-purgate-type: clean
X-purgate-size: 646
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes sign-extension / missing-mask bugs in RISC-V
sub-word emulated xchg()/cmpxchg() and 32-bit _generic_cmpxchg().

Changes in v3:
- Patch 1: reword the commit message paragraph describing unsigned long
  locals per Oleksii Kurochko's review nit, and add Reviewed-by tags.
- Patch 2: add Reviewed-by tag from Oleksii Kurochko.

Both patches are unchanged in code compared to v2.

Yang Wang (2):
  xen/riscv: mask sub-word values in emulated xchg/cmpxchg
  xen/riscv: mask old value in _generic_cmpxchg()

 xen/arch/riscv/include/asm/cmpxchg.h | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)


