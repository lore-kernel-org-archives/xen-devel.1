Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EA7606A686
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=XffrtvmZ
Received: from list by lists.xenproject.org with outflank-mailman.1552674.1724186 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiuvs-0006qb-SM; Wed, 30 Dec 2026 14:45:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552674.1724186; Wed, 30 Dec 2026 14:45:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiuvs-0006qU-Pm; Wed, 30 Dec 2026 14:45:40 +0000
Received: by outflank-mailman (input) for mailman id 1552674;
 Wed, 30 Dec 2026 14:45:38 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c769db750008dff@swg.vates.tech>)
 id 1xiuvq-0006qO-Go
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 14:45:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiuvo-00CoS7-MM
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 15:45:36 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c769db750008dff@swg.vates.tech>)
 id 6b351902-02d0-0a2a0a5309dd-0a2a450badf8-24
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:45:36 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c769db750008dff@swg.vates.tech>)
 id 6b351910-c87a-0a2a450b0019-b9ff1c128801-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:45:36 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2c769db750008dff.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 14:45:33 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 6CC2692003E;
 Wed, 30 Dec 2026 14:45:32 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=xPtiphw8RQIYxJTTlS40tnNWCEmoUU4ZYbZ5Kb5TFZg=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=XffrtvmZ4QseppvlYd+ltT97Cnv4WlfFekPd86anSNVTz2l8FFFrKFTAk9jg0tkXqmjpM1nCu
 GIjsoCEpaNbGylKSMjHlYXyUcbzqrjKjjV5WMSKAyQhTMNizNwvkrJ4IugfruuxPEfEPbpUpD2K
 Dur2p6p76mbji8kYEzzOta7d0pXf/XHmGUxY9LlT0vx3bAK1UyfadrJO5m8WDONP8xq/GpL57/8
 Icl2xarUGTcpW2AatCwj3Zgnv5Nq2x7it94oCwe88DzrGy19bgHgeHf/KQzE4g0iEGwRh+20GDF
 UYGWv00aErKpOVd1Ijb/K49b2YCOfYISzlqrusXExkew==
X-Zone-Loop: 8a2b7f66a4f36174a38b32b2b95cfa86cd6ecdd8d2b2
x-campaign-type: default
x-transaction-id: 271ad945-c04d-4b61-a807-30f1e85a2ae1
x-swg-uid: 01-ad1f1529-11b7-4315-a14a-a0636242f874
X-Mailer: Sweego
Message-ID:
 <1798641933.8631fc262581453bbf619ec5b2062170.1a2c769db750008dff@vates.tech>
x-swg-bid: 1798641933.8631fc262581453bbf619ec5b2062170.1a2c769db750008dff
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 30 Dec 2026 15:45:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v2 0/2] xen/riscv: fix IMSIC identity counts taken from
 the DT
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
References: <cover.1798539673.git.oleksii.kurochko@gmail.com>
 <1798633127.8631fc262581453bbf619ec5b2062170.1a2c6e37ecb0008dff@vates.tech>
 <ebe812b8-0288-4829-a646-7143e205226c@gmail.com>
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Content-Language: en-US
Autocrypt: addr=baptiste.le-duc@vates.tech; keydata=
 xsBNBGoPSX8BCADSuTikqW3FD4mscQugY1thRaKlIhcJ2G9YCWYXAlp+xosvTlzfIftOZZim
 750MLvyKtLPkQzB6TZtFZBiexSraaF/MdDKRTT5DcVa3r7ZnHgqMclWlPa4ioysS4yFcJanL
 cyNOT7HUFvIdirMMqiViedfYtS0GORPBBPVISD6ClMz3ecHIxqllfq9CHYQn4amKEfHmh6tm
 Rufo4Gjl6x8cUFZZlRQf+aCmUzdSPA0P5u3sueYH1uEz4w/jbD53MlKqzCvxUeOsfS2swTQA
 6mS9jIgOjNadpUTOzKfDHMgFirtG+HFpm45Nwp6KQizxgDVOfTnOfVHm5Gwqm3ETl9y5ABEB
 AAHNPEJhcHRpc3RlIExlIER1YyAoVmF0ZXMgWXViaWtleSkgPGJhcHRpc3RlLmxlLWR1Y0B2
 YXRlcy50ZWNoPsLAjgQTAQoAOBYhBGiSJ6HgW88MgT/gfu2Cu2XL9M6QBQJqD0l/AhsDBQsJ
 CAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEO2Cu2XL9M6QuMcH/ihiy/Nrxp919AmY0ENnc0NK
 r/2LDvW/hrX4FfbpxAmrGmQ7MU1aQTk0JDbfcsG8OYH6wO5sqnXb1gz50YrEdpfVSbHz5YTZ
 EhDIxE4g7NrvJZh3Qc0m0CAyjYTNHen7J6olVaCMjrOH7uRHUYZ7Pl3am9mZosfLmez/aWJO
 a6ihQxBXHI75brlk1teIURkep2kP7P0Flmfl4cA//saREoTF7GXCtjOSQk/xg8PP0Sswqp5G
 TdJptn3FQn6lAzfz0eFSYqkaoX2c2k1MDa7o+UX9cfGPL8ybMKnYkasLxck6eOWGJWf+YTrm
 ga/r0kBaftmqNDgt5nI2jNTDwZcT9g3OwE0Eag9JfwEIAM6IWbuBSvz+erv27oGDDpo8M6Fp
 dGUvft7v+WceHUfxiXpYFx9qgIU6XGy6y+3lJMAvNcltS8DuhioqMlfKRSYGKZlpliY65dNP
 557IuM4ctVJ+I9CVclvv9eahARQKgF5auLJAAlvGSmU+ufNvlwTUmLIRcrPviTmB6X5jJYc+
 fiNeyI0HcsgcN21C0r62tUCypuZ+vgEJXw2bx1V8mVGZKxdGJPh58QF6kRK+xmd4kEComLGV
 BeM6BcVOtEjDcGNC0tLhXb0p9g1Ys55iA8sd6s4WacyolW2J6rwmcOkjiWexWw1caYgIWAV1
 004M3gwUaOz0dGq2i7HQ0AiVfVkAEQEAAcLAdgQYAQoAIBYhBGiSJ6HgW88MgT/gfu2Cu2XL
 9M6QBQJqD0l/AhsMAAoJEO2Cu2XL9M6QovYH/RjstyL5o/V5K74ylBtz0j5t3pLX5JKbwApi
 656rGgDdqElImyvvZppNMl/mgHNzvxmfFAhJXnSX9f1fqVEQKOGEhLUastnl/ssBiE5x7btM
 V0GAffxXbXJZbVv4b/DI+gVrOPc2YXlVwruapvTZNtD3hqPrkjrmq5WTtGR2loIVSe62hmh0
 BGD2Fy79b/hYWyBqhayPBEjwGW75u4/yn+Yqy1PgG3hIcvg7GSuT3akhHZSB2Mbguzcoyf9Q
 DJl6t33JxPRkkNrEdkPPmRlQCTSiUkVjKqMDF3jlINWsJ5t4jKFsNF91ksdw7aQgiX+tQIpE
 ugMC1NuNi5dDGip66bw=
In-Reply-To: <ebe812b8-0288-4829-a646-7143e205226c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798641932648
X-purgate-ID: tlsNG-42698a/1798641936-66D0C64D-6F9AFF72/0/0
X-purgate-type: clean
X-purgate-size: 6758
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/30/26 3:32 PM, Oleksii Kurochko wrote:>
 >
 > On 12/30/26 1:18 PM, Baptiste Le Duc wrote:
 >> Hi Oleksii,
 >>
 >> Thanks for the series!
 >>
 >> I'm okay with the fixes, but patch 2 rewrites the check that patch 1 has
 >> just introduced. I think it would read better the other way around:
 >
 > And with such order it is introduced part which is just immediately
 > removed in the next the patch 2. So more or less the same.

No it isn't. In the first patch I just moved the part that parse
num-guest-ids below nr-ids to have nr-ids stuff groups so it is why you 
thought I introduced something new. However, I agree this move could be 
dropped and done in patch 2 like that :

 From 9e5f5534e3274c46a46436af875281a4de3a926c Mon Sep 17 00:00:00 2001
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Date: Wed, 30 Dec 2026 11:44:34 +0100
Subject: [PATCH 1/2] xen/riscv: check that riscv,num-ids is 64 * n - 1

According to the AIA spec, the number of identities an interrupt file
implements is one less than a multiple of 64, from 63 to 2047. Only the
range of riscv,num-ids is checked though, so a host IMSIC node with e.g.
100 there is accepted, although no such interrupt file can exist.

Introduce imsic_nr_ids_valid(), which checks both the range and the form of
the number, and use it to reject such a node.

Fixes: c9bd8b322ecb ("xen/riscv: imsic_init() implementation")
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
[Baptiste: leave the riscv,num-guest-ids check to a separate patch]
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
  xen/arch/riscv/imsic.c | 13 +++++++++++--
  1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 6cac912858..688c54d295 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -204,6 +204,16 @@ static int __init imsic_get_parent_hartid(const 
struct dt_device_node *node,
      return res;
  }

+/*
+ * According to the AIA spec, the number of identities an interrupt file
+ * implements is one less than a multiple of 64, from 63 to 2047.
+ */
+static bool __init imsic_nr_ids_valid(unsigned int nr_ids)
+{
+    return (nr_ids >= IMSIC_MIN_ID) && (nr_ids <= IMSIC_MAX_ID) &&
+           !((nr_ids + 1) % 64);
+}
+
  /*
   * Parses IMSIC DT node.
   *
@@ -337,8 +347,7 @@ static int __init imsic_parse_node(const struct 
dt_device_node *node,
      else
          guest_num_msis = GUEST_IMSIC_MAX_MSIS;

-    if ( (imsic_cfg.nr_ids < IMSIC_MIN_ID) ||
-         (imsic_cfg.nr_ids > IMSIC_MAX_ID) )
+    if ( !imsic_nr_ids_valid(imsic_cfg.nr_ids) )
      {
          printk(XENLOG_ERR "%s: invalid number of interrupt identities\n",
                 node->name);
-- 
2.56.1


 From c013cb9a85fb48c7e0db47ea1e64e6a957cb2617 Mon Sep 17 00:00:00 2001
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Date: Wed, 30 Dec 2026 11:46:26 +0100
Subject: [PATCH 2/2] xen/riscv: fix the number of IMSIC identities 
reported to
  guests

A guest is told how many identities its interrupt file implements based on
riscv,num-guest-ids of the host's IMSIC node, which goes wrong in these
cases:

- The property is absent. The guest is then told GUEST_IMSIC_MAX_MSIS,
while according to the DT binding the guest interrupt files implement as
many identities as riscv,num-ids says, which may be fewer. An identity
the file doesn't implement is ignored when an MSI is written to it, so
the guest would never receive the interrupts it uses such an identity
for.

- The property is invalid, i.e. not one less than a multiple of 64, or out
of the range from 63 to 2047. It is only limited from above, by
GUEST_IMSIC_MAX_MSIS, so the guest may get a node which violates the
binding, and may refuse to use its IMSIC, while Xen reports nothing.

Take the number from riscv,num-ids in the former case. Reject the host's
node in the latter one, using imsic_nr_ids_valid() as is already done for
riscv,num-ids.

Keep limiting the number to GUEST_IMSIC_MAX_MSIS, even though any valid
number could be reported as is: a guest keeps using the number it was given
at boot, so reporting all the identities the host implements would prevent
migrating the guest to a host implementing fewer of them. Say so in the
comment, which only mentioned QEMU.

Fixes: 3559e1258532 ("xen/riscv: generate IMSIC DT node for guest domains")
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
[Baptiste: validate riscv,num-guest-ids with imsic_nr_ids_valid(), explain
why GUEST_IMSIC_MAX_MSIS is needed]
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
  xen/arch/riscv/imsic.c | 27 ++++++++++++++++++++-------
  1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 688c54d295..ed6b314d74 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -58,8 +58,9 @@ static unsigned int __ro_after_init guest_num_msis;
  #define GUEST_IMSIC_COMPATIBLE "riscv,imsics"

  /*
- * Value is inspired by what QEMU is using for riscv,num-ids property 
for IMSIC
- * node.
+ * Upper limit on the number of identities reported to a guest. Hosts may
+ * implement more, but a guest using them couldn't be migrated to a 
host which
+ * doesn't. The value is the one QEMU uses for riscv,num-ids.
   */
  #define GUEST_IMSIC_MAX_MSIS 255U

@@ -342,11 +343,6 @@ static int __init imsic_parse_node(const struct 
dt_device_node *node,
          return -ENOENT;
      }

-    if ( dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
-        guest_num_msis = min(GUEST_IMSIC_MAX_MSIS, tmp);
-    else
-        guest_num_msis = GUEST_IMSIC_MAX_MSIS;
-
      if ( !imsic_nr_ids_valid(imsic_cfg.nr_ids) )
      {
          printk(XENLOG_ERR "%s: invalid number of interrupt identities\n",
@@ -354,6 +350,23 @@ static int __init imsic_parse_node(const struct 
dt_device_node *node,
          return -ENOENT;
      }

+    /*
+     * A guest interrupt file implements as many identities as
+     * riscv,num-guest-ids says, or as many as the S-file does if it is
+     * absent.
+     */
+    if ( !dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
+        tmp = imsic_cfg.nr_ids;
+
+    if ( !imsic_nr_ids_valid(tmp) )
+    {
+        printk(XENLOG_ERR "%s: invalid number of guest interrupt 
identities\n",
+               node->name);
+        return -ENOENT;
+    }
+
+    guest_num_msis = min(GUEST_IMSIC_MAX_MSIS, tmp);
+
      /* Compute base address */
      *nr_mmios = 0;
      rc = dt_device_get_address(node, *nr_mmios, &base_addr, NULL);
-- 
2.56.1

What do you think?

