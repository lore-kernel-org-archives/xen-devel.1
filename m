Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A763606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=ZzPM2xai
Received: from list by lists.xenproject.org with outflank-mailman.1531706.1714157 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdQ1t-0002Eb-Py; Tue, 15 Dec 2026 10:45:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531706.1714157; Tue, 15 Dec 2026 10:45:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdQ1t-0002EU-Ly; Tue, 15 Dec 2026 10:45:09 +0000
Received: by outflank-mailman (input) for mailman id 1531706;
 Tue, 15 Dec 2026 10:45:09 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xdQ1t-0002EN-5j
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 10:45:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdQ1s-00G1ZS-Im
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 11:45:08 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b211a26-bab6-0a2a0a5309dd-0a2a4509ae64-30
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 11:45:08 +0100
Received: from [209.85.221.43] (helo=mail-wr1-f43.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b211a34-be1a-0a2a45090019-d155dd2bbd16-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 11:45:08 +0100
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso314945f8f.1
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:45:08 -0800 (PST)
Received: from localhost.localdomain (host-78-146-248-75.as13285.net.
 [78.146.248.75]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95f66ccb7sm3434078f8f.58.2026.12.15.02.45.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:45:06 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=citrix.com header.i="@citrix.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=citrix.com; s=google; t=1797331508; x=1797936308; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7y7OxGo1S+lEBNp1aW9h/NxZZ023pTGeKYoyt9rPsw=;
        b=ZzPM2xai6QIaBjmUdhechjRY/NbXoTq1oX55X8LY02lGS/itnZfbeG8hCKqBjFoWuv
         lZcmLsskUSFZGUTr3V3zhCkopqdpOqdTUk1t60TqpQojS3061od9OY9RbgLAd9XQMnVQ
         vrigTnke28zKM/U5y7ihyAlYEvmAsITwNbIA8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331508; x=1797936308;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I7y7OxGo1S+lEBNp1aW9h/NxZZ023pTGeKYoyt9rPsw=;
        b=U1YHwrTAfWApv+yYGsciUCrKLOcfRuZh35XNj5al1fIYHr23VTUzgx+1HsUmBe5jPs
         gSy7IZHh0oJKiKsOQfdThKLBjkcl0jqH9ZlhkTJPxdxp9MHLtWV2KwRBvgaYGcBo8fHq
         ELXZa5o7OB5ls9Lp2MoqbPvODVD7QSIGtEUDXlfWL8jr4TwP1qGDoCwBvaKRvLG7VyS6
         8EtaCB+X2jJLzQWnvOC8DPtcDlZi/LucBmnRRuToaKP//LrP5zSEhw5YS6AA16kEZW5m
         lqThWfTbV3RKuKoAfw7J9ZAuXv9AuQIdxxbgoizjP1Abs1zFpZjCsHab1PMiCXEGHmxI
         8B2g==
X-Gm-Message-State: AB4q+uGXZ8s7NrYX91ztmQDWV473mRGHbdNFGb1hjdevuYcfaJ+0lHdk
	wQ0VKLSbLSxgu9uknZZ7VbYWZBAIDvhtKPfHZVgtoYayPgb9wJHcJs4D4PB8dxmNzIL85rkMG+4
	6v41oSDQ=
X-Gm-Gg: AZFdTZdcwcMLfmtDNgfXYhqoNrwaLrJ7Gdeb0kME0hbACL5yrsyTMP0M6LnQSmzRjjb
	JPXw0133bCr6iZdxTWKgPT/BwO7f52bs4k4j8NmxsmQWGaDyWX7YGWPNXtDtHV1GrjGZFbG8XmZ
	aWq7k0vWDM+M5xHcg4dsO8hijAISpY8iFqrQTO8EnB34V9dMYABBETP5/UQENTzu8PnxIcFtKka
	aPHIBmmy79BSd2ves1IvhyABZVgu7et5h7MJDuYv59t81nT+J0whu4SnkyMwRHYbEb+kk/lat2A
	hG0EBO2XyiakZKVPwJ/N6w3Du+USunR/hnoA6uksN97YCsDcMO6UyMAFuxsRbuKDGqtAcNG75Go
	SMM7Iuknki7GiYZESC7KX7Gw1ECTKs+4sb9VZ9TqqhfX7wSvmsXph5tTP1Y87CPl5+fZgrSXuWC
	s3WKqeniPX+KzQs4RPGjlbSBPPx3BpwyG9sNOw1MBN1qYwGwUnGXOywdpiWqjD7S+nMaTpsrd6J
	h7usG8ily9DcnWtx882E/4oIgT8xAXHQAEYxn9ENdYuFMjTzLL6mn1db6W8duim/37fB/EhxRoc
	VvWF3b9FHXthC9Tr3/Z7u8/2xXBOWf29OtZ5RkWd862YgqaB6gTzADRrD25kspsmo0bdvXxrp9d
	C3Bc=
X-Received: by 2002:a05:6000:250f:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4e9241bd91bmr3086165f8f.40.1797331507468;
        Tue, 15 Dec 2026 02:45:07 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Anandu Padinhare <Anandu.Padinhare@electrifex.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH] ARM/domain: Actually wire up VCPUOP_register_runstate_phys_area
Date: Tue, 15 Dec 2026 10:45:04 +0000
Message-Id: <20261215104504.1494303-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1797331508-3A4DB034-6997E503/0/0
X-purgate-type: clean
X-purgate-size: 3905
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Putting a case in common_vcpu_op() is not sufficient to wire it up on ARM.
ARM's do_vcpu_op() filters before entering common code.

As a consequence, all versions of Xen between 4.18 and now on ARM advertise
XENFEAT_runstate_phys_area but do not implement it.

Leave notes by both XENFEAT_runstate_phys_area and
VCPUOP_register_runstate_phys_area.

Fixes: d5df44275e7a ("domain: introduce GADDR based runstate area registration alternative")
Fixes: 48a3fd14327f ("domain: expose newly introduced hypercalls as XENFEAT")
Reported-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Stefano Stabellini <sstabellini@kernel.org>
CC: Julien Grall <julien@xen.org>
CC: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
CC: Bertrand Marquis <bertrand.marquis@arm.com>
CC: Michal Orzel <michal.orzel@amd.com>
CC: Jan Beulich <jbeulich@suse.com>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>

The other option is this:

  diff --git a/xen/common/kernel.c b/xen/common/kernel.c
  index 499023fae6fd..c750337d53d6 100644
  --- a/xen/common/kernel.c
  +++ b/xen/common/kernel.c
  @@ -675,8 +675,9 @@ long do_xen_version(int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
               fi.submap = (1U << XENFEAT_memory_op_vnode_supported) |
   #ifdef CONFIG_X86
                           (1U << XENFEAT_vcpu_time_phys_area) |
  +                        (1U << XENFEAT_runstate_phys_area) |
   #endif
  -                        (1U << XENFEAT_runstate_phys_area);
  +                0;
               if ( paging_mode_translate(d) )
                   fi.submap |=
                       (1U << XENFEAT_writable_page_tables) |

but map_guest_area() is reachable through other hypercalls so has seen some
testing on ARM.
---
 xen/arch/arm/domain.c         | 1 +
 xen/include/public/features.h | 5 +++++
 xen/include/public/vcpu.h     | 5 +++++
 3 files changed, 11 insertions(+)

diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
index 4c34f616e9a7..8ed4403971ff 100644
--- a/xen/arch/arm/domain.c
+++ b/xen/arch/arm/domain.c
@@ -1174,6 +1174,7 @@ long do_vcpu_op(int cmd, unsigned int vcpuid, XEN_GUEST_HANDLE_PARAM(void) arg)
     {
         case VCPUOP_register_vcpu_info:
         case VCPUOP_register_runstate_memory_area:
+        case VCPUOP_register_runstate_phys_area:
             return common_vcpu_op(cmd, v, arg);
         default:
             return -EINVAL;
diff --git a/xen/include/public/features.h b/xen/include/public/features.h
index 880193094713..95fb96a5dcec 100644
--- a/xen/include/public/features.h
+++ b/xen/include/public/features.h
@@ -116,6 +116,11 @@
  *
  * VCPUOP_register_runstate_phys_area
  * VCPUOP_register_vcpu_time_phys_area
+ *
+ * Note: On ARM, Xen versions between 4.18 and 4.23 reported
+ * XENFEAT_runstate_phys_area but did not implement
+ * VCPUOP_register_runstate_phys_area.  Guests should fall back to
+ * VCPUOP_register_runstate_memory_area on -EINVAL.
  */
 #define XENFEAT_runstate_phys_area        18
 #define XENFEAT_vcpu_time_phys_area       19
diff --git a/xen/include/public/vcpu.h b/xen/include/public/vcpu.h
index 9a8003e3ecbb..502bc7b83558 100644
--- a/xen/include/public/vcpu.h
+++ b/xen/include/public/vcpu.h
@@ -240,6 +240,11 @@ DEFINE_XEN_GUEST_HANDLE(vcpu_register_time_memory_area_t);
  *
  * XENFEAT_{runstate,vcpu_time}_phys_area feature bits signal the availability
  * of these ops.
+ *
+ * Note: On ARM, Xen versions between 4.18 and 4.23 reported
+ * XENFEAT_runstate_phys_area but did not implement
+ * VCPUOP_register_runstate_phys_area.  Guests should fall back to
+ * VCPUOP_register_runstate_memory_area on -EINVAL.
  */
 #define VCPUOP_register_runstate_phys_area      14
 #define VCPUOP_register_vcpu_time_phys_area     15
-- 
2.39.5


