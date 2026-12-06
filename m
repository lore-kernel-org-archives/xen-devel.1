Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7702A606A324
	for <xen-devel@archiver.kernel.org>; Sun,  6 Dec 2026 10:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jQMi1nfK
Received: from list by lists.xenproject.org with outflank-mailman.1516627.1705752 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xa9up-0003yj-7i; Sun, 06 Dec 2026 10:56:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1516627.1705752; Sun, 06 Dec 2026 10:56:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xa9up-0003yc-4z; Sun, 06 Dec 2026 10:56:23 +0000
Received: by outflank-mailman (input) for mailman id 1516627;
 Sun, 06 Dec 2026 10:56:22 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ayan.kumar.halder@amd.com>) id 1xa9un-0003yW-Ty
 for xen-devel@lists.xenproject.org; Sun, 06 Dec 2026 10:56:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xa9un-004kdS-Af
 for xen-devel@lists.xenproject.org; Sun, 06 Dec 2026 11:56:21 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ayan.kumar.halder@amd.com>)
 id 6b153f44-8faa-0a2a0a5109dd-0a2a450cbc02-8
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 11:56:20 +0100
Received: from [40.93.194.28]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ayan.kumar.halder@amd.com>)
 id 6b153f53-f479-0a2a450c0019-285dc21c191a-3
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 11:56:20 +0100
Received: from CH2PR04CA0007.namprd04.prod.outlook.com (2603:10b6:610:52::17)
 by DS5PPF5C5D42165.namprd12.prod.outlook.com (2603:10b6:f:fc00::64f)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Sun, 6 Dec
 2026 10:56:11 +0000
Received: from CH7PEPF00000016.namprd21.prod.outlook.com
 (2603:10b6:610:52:cafe::4e) by CH2PR04CA0007.outlook.office365.com
 (2603:10b6:610:52::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 10:56:11 +0000
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH7PEPF00000016.mail.protection.outlook.com (10.167.244.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Sun, 6 Dec 2026 10:56:10 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:56:10 -0600
Received: from [192.168.1.21] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 6 Dec 2026 04:56:09 -0600
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n86StiNoyTjOFS6ND5ej3Jg1Nc0cVrV43ArqM1IY+cpFG54OMiQ+81UF+R+4IUr/vqvEJyrqwg210E1xfxohPgYjtZvHKw/ORMbrhaCS0BcHMwGdMUxtpxlmGsA5aCVjgH3KjXmm+wP8I7Bw3pUciAgnK0e0DFg0YoX9TVuOTbZQftfOlO1O6qQ5B5ERv9C87dJycs4lcMHeThKrzb2moeM0w1AVmzOSkRciDaU3IP+w91AORN8Nn+taY13+0C3IcRWprTStEpQd/VU6vhk24uBquEJO3oj1bRsAxG/RNqxNLpqBGx1eAMPsgUB/mHAK1QsQQE63DCibDEwF9UACkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zu7kNUk6yTHtrnCIp/rRZrY2oBzN1IZQ/YOCTVz/Inc=;
 b=J9EGHAuvg3PVkQHhjSKV8VHruqZhGcE7SLgO+Hs11nP3ksM8WuG+ZUEu5EvYgaWS3skSjGwOdGCPoODVksjsF7s8/N3w4k/gvbqTisFSPnf/1JxpTN+vWRACzHJex5VWfZ/HgShL2v6LmQS3zDycynETpu0kAjGxZCqzRFc6c9q5wOKS4OMu+4Rmel3dPaJerX/D/0zzo2hR1BgMCsTOQAGNclnmwwrkef7W0xoUMqO8vya86nkd6lturPMJ9fmNI258WLaeOktG4cVp+ohmb1OY0J1tl48KlOeKPeo8s3obWV4HYj7MHGHUwh4PwA5qdBlZgWRtzeWFyLAno4QTow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=mind.be smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zu7kNUk6yTHtrnCIp/rRZrY2oBzN1IZQ/YOCTVz/Inc=;
 b=jQMi1nfKcxnsTrADgHcXRt0J5VL2xQ0Sq4SOsaHZmJM5v79lxDERURge2c27R9Ly+A8NrAgE/w8X8V6rkuM7nYqc/+gwaLI9US65cxmJDIkPdRnbBAGxoscCT7eTIvbywKpMFZBFK+te0/ijYssW1OcvOxJfqLZGtFo8NJoZIV8=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Message-ID: <efe25d3f-7a4c-4de4-932b-3c7ea4aea952@amd.com>
Date: Sun, 6 Dec 2026 10:56:09 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Add design note for using ceedling for tests
To: Vitalii Komisarenko <vitalii.komisarenko@mind.be>,
	<xen-devel@lists.xenproject.org>, <matthew.l.weber3@boeing.com>,
	<matthew.a.whitehead@boeing.com>
References: <20261124152947.1403644-1-vitalii.komisarenko@mind.be>
Content-Language: en-US
From: "Halder, Ayan Kumar" <ayankuma@amd.com>
In-Reply-To: <20261124152947.1403644-1-vitalii.komisarenko@mind.be>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000016:EE_|DS5PPF5C5D42165:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ba06ed7-afa3-44b8-675e-08df538789df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|1800799024|23010399003|82310400026|261026121527099003|260925021311599003|56012099006|261028144727099003|260925021911599003|260925022911599003|261102125427099003|261022113327099003|261022115727099003|261102123227099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261021135927099003|261026140227099003|261021123027099003|10067099003|18002099003|8126099003|22082099003|5023799004|11063799006|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	+rhkv8TlXB2k0wMF+3DiavSF25dnakUoNzwihNdFp6CYm9NtyToVqKp2LRIZ55i9S7pVhcX0xM+GQvYEzWxvR1zWOl6Fkkme9skMNw3oHTdV+VUTKwYbeA5AmujLCfvKvpAm5dpMHagKe7nsCaLtbgWffeSoGt2pD+LqLK2OGk3EpLyUnQ+Gh9OooySAJUhQEKkecz3SjUoELc9GYJHKwZINNQkfRMBHzJ15tmeB1QhIOGNuwvwHLZQSby8x2XlyWBF/Uqgk2tuzYXCP10qVABMtqQLtFEjPKPWmNR8WPnbmLUpaQUo6ES22Hg8FHrPMg5svZInRiX0pVMFnUcUSgV6c+bYf8pmOVH6QR6Pr11gIkBDJwSGjTYacvK1AZTUTja4COTadikc1Zt1yQhLDQvGfef8wvZhdwY3UTfANyHyhtKBAzjn2QqQaOe/ExCoHodfR37X42st6SJ7ZUjCpw2IzWl5TP/2CA4Bsbt/UlQwoCwoGDJ0P9ifAUbMLyNp1erGWgm2umwQ11HMojD5/gemdIDUXltrtO75FsyEwzlAW9OLG2xxsgQNiY2uNDFaNUr6jKuEt4FNQP+MX4GimyjgOsq2yrBrbMSqQvCrV4CE2qqNXHukZvnrkueLSvMV3GnwfgJa2LRD2R7lA4SbGRQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(82310400026)(261026121527099003)(260925021311599003)(56012099006)(261028144727099003)(260925021911599003)(260925022911599003)(261102125427099003)(261022113327099003)(261022115727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021135927099003)(261026140227099003)(261021123027099003)(10067099003)(18002099003)(8126099003)(22082099003)(5023799004)(11063799006)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+jcJzjKk7JYSLKXpmr2Hrc3BcB0WXMIYFEle/5oSGQSL82zNSzqMjA+87cJ5zdiRfo83szclENzxnhaeCqdDXPJpbTfF+wQ8FpRWewRMZnAX6bS3fYXea/J6gg7io7oFsrDJ/nCpkHyrYPLCOjpoGtzaEeupdCVK8pnp7BwTbNnImfV74KkeAw+ZUdHUiidjCW40YugNKb+QdHnrWlHh7jn5qQwnUkyf6DyFvr3TkFjShaeutZUCY3hNdyPka9V4KU2eNTGfG4njMhw3FDRZvG6HLb7kfZm55N7YwpdgHhmbm9AAw/9WYuoGW4BPgVYqgFwIuH62eD2YPJNs3L2feHNnSti/AqJgUIXJMSXr6JKVec+8mYGocqfeOB/CJtZkP83ti3v11yvXe6jQyctZ2D1n72hAcR3yQ8JVwAiGh6ByH6IYd3eLMiP3UQax3vGW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 10:56:10.8159
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ba06ed7-afa3-44b8-675e-08df538789df
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000016.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF5C5D42165
X-purgate-ID: tlsNG-d25034/1796554580-776D6A5B-A9090207/0/0
X-purgate-type: clean
X-purgate-size: 27268
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vitalii,

On 24/11/2026 15:29, Vitalii Komisarenko wrote:
Please write a commit message explaining in brief what is the design 
note is.
> Signed-off-by: Vitalii Komisarenko <vitalii.komisarenko@mind.be>
> Signed-off-by: Hugo Cornelis <hugo.cornelis@essensium.com>
> ---
>   .../fusa-ceedling-design-note.rst             | 575 ++++++++++++++++++
>   1 file changed, 575 insertions(+)
>   create mode 100644 docs/fusa/test_framework/fusa-ceedling-design-note.rst
>
> diff --git a/docs/fusa/test_framework/fusa-ceedling-design-note.rst b/docs/fusa/test_framework/fusa-ceedling-design-note.rst
> new file mode 100644
> index 0000000000..4bee0b9b74
> --- /dev/null
> +++ b/docs/fusa/test_framework/fusa-ceedling-design-note.rst
> @@ -0,0 +1,575 @@
> +:orphan:
> +
> +====================================================
> +Unit Testing Xen for Functional Safety with Ceedling
> +====================================================
> +
> +:Date: 2026-10-27
> +:Author: Vitalii Komisarenko, Hugo Cornelis
> +:Audience: Xen FuSa team
> +:Purpose: Design note -- the approach, rationale and developer guide for writing
> +          Xen functional-safety test procedures with Ceedling.
> +:Status: Draft

We should have

Maintainers: Matt Weber (matthew.l.weber3@boeing.com), Matthew Whitehead 
(matthew.a.whitehead@boeing.com>)

I want to confirm with Matt and Matthew if they are ok.

> +
> +.. contents::
> +   :local:
> +   :depth: 2
> +
> +Summary
> +=======
> +
> +The Xen Functional Safety (FuSa) effort verifies each low-level
> +requirement with executable test code -- a *test procedure* (TP) --
> +that traces back to the requirement it checks.  We write those TPs
> +with **Ceedling** (the Unity assertion library and the CMock mocking
> +generator, orchestrated by Ceedling).
> +
> +These three properties make Ceedling a good fit:
> +
> +* **Auto-mocking.** CMock generates mocks from headers, so a single
> +  Xen function can be isolated from its dependencies without
> +  hand-written stubs (such as device tree, platform, and per-CPU
> +  state).
> +* **Configurable toolchain.** Ceedling lets us override the compiler
> +  and the test runner, so tests are cross-compiled for ARM64 and
> +  executed under ``qemu`` on the target ISA.
Instead of this, can we say ceedling lets us run the tests in an 
emulation environment (ie Qemu) and in the native hardware runner 
environment.
> +* **Mature documentation.** Ceedling, Unity and CMock are well
> +  documented and the configuration is self-documenting.  This lowers
> +  onboarding cost and supports tool-qualification reasoning.
> +
> +Consequently, the FuSa effort does not need to modify the Xen source
> +under test.
> +
> +The rest of this note gives the rationale (why Ceedling), the
> +framework mechanics (how it works), and a step-by-step developer guide
> +with a complete worked example.
> +
> +
> +Context and goals
> +=================
> +
> +The FuSa approach is **requirements-based**:
> +
> +#. For each target function the control flow is analysed into
> +   low-level requirements (LLRs).
> +
> +#. Each LLR gets test cases (TCs) with boundary-value sub-cases.
> +
> +#. Each sub-case gets an executable test procedure (TP).
> +
> +#. Related LLRs trace back to the same high-level requirement (HLR).
> +   An HLR is authored by taking a product requirement plus the
> +   function's design spec and stating, in a "shall" form, what the
> +   implementation does to fulfil it.
> +
> +
> +Traceability is maintained from the test code back up to the
> +high-level requirements.  TPs are at the bottom of the ``HLR -> LLR ->
> +TC -> TP`` chain.
> +
> +Testing Xen source at this granularity has to satisfy several
> +constraints:
> +
> +* **C, at function granularity.** The units under test are individual
> +  Xen functions in C code (for example ``preinit_xen_time``).
> +* **Isolation from the rest of the hypervisor.** A C code function may
> +  pull in device-tree lookups, platform hooks, per-CPU state and ARM
> +  system registers.  These must be replaced with controllable
> +  substitutes.

s/controllable substitues/stubs .

I think we should provide some examples here.

> +* **The ARM target ISA.** The code reads ARM CPU registers and is
> +  built for ARM64.  Tests should be executed on that ISA.
> +* **Boundary-value, sub-case-structured tests.** TCs define
> +  equivalence classes, normal-range boundary values, and robustness
> +  conditions, with one TP per sub-case.
> +* **Traceability and evidence.** Each TP carries the TC ID it
> +  realises.  The effort must evidence requirement compliance and
> +  robustness alongside structural code coverage.
> +* **No source modification.** Instrumenting a function for testing
> +  must not change the Xen source under test.
> +
> +
> +The decision: Ceedling
> +======================
> +
> +What we chose
> +-------------
> +
> +**Ceedling** is a Ruby-orchestrated bundling of the **Unity**
> +assertion library and the **CMock** mocking generator.  It is chosen
> +as the unit-test framework for FuSa test procedures.  Tests live in
> +``xen-integration/automation/ceedling_test``, are built with an ARM64
> +cross-toolchain and are executed under ``qemu``.
> +
> +
> +How it meets our needs
> +----------------------
> +
> +Each constraint above maps onto a concrete capability (the mechanics
> +are detailed under `How Ceedling works`_):
> +
> +* **C-native testing.** Unity's ``TEST_ASSERT_*`` macros and CMock's
> +  generated mocks are plain C.  There is no C++/C impedance when
> +  asserting on C types or mocking C functions.
> +* **Auto-mocking of dependencies.** CMock generates a mock from a
> +  header by prefixing ``mock_`` (this is configurable) and isolating
> +  the unit under test without hand-written stubs.
> +* **White-box access to internals.** A TP compiles the unit under test
> +  so a test can drive internal paths and read file-scope state to test
> +  internals without editing the source.
> +* **Execution on the ARM target.** Ceedling's configurable tools
> +  cross-build with ``aarch64-linux-gnu-gcc`` and run the executable
> +  under ``qemu``, reflecting real ARM system-register
> +  behaviour.
> +* **A mocking model that matches boundary-value TCs.** Each sub-case
> +  is expressed as a small, explicit set of expectations with one TP
> +  per sub-case.
> +* **Coverage evidence.** Ceedling's ``gcov`` plugin produces statement and
> +  branch-coverage reports tying executed TPs to the LLR branches they
> +  cover (``./runtest.sh coverage``).  The same TPs also build with
> +  ``clang-19`` and ``llvm-cov`` source-based coverage
> +  (``./runtest.sh coverage-llvm``), which adds MC/DC.
> +* **Zero source footprint.** The source stays untouched at all times.
> +  A ``panic`` is intercepted by a small link-time shim.
> +* **Mature documentation and a self-documenting configuration.**
> +  Ceedling, Unity and CMock are well documented
> +  (`throwtheswitch.org <https://www.throwtheswitch.org/>`_),
> +  and the main Ceedling configuration file ``project.yml`` is
> +  commented option by option.  This makes onboarding straightforward
> +  and supports evaluation of tool workflows by users.
> +
> +
> +Alternatives considered
> +-----------------------
> +
> +* **Unity + CMock wired up by hand.** This is essentially what
> +  Ceedling *is*, minus the orchestration, mock generation and
> +  configuration.  Adopting Ceedling avoids rebuilding that
> +  boilerplate.
> +* **GoogleTest / GoogleMock.** These are C++-centric.  Mocking plain C
> +  functions and white-box testing of C static code is awkward and it
> +  adds an unused C++ toolchain.
> +* **In-hypervisor / kernel-style harnesses (e.g. KUnit-like).** These
> +  run tests inside or close to a running system rather than isolating
> +  a single function.  They do not give the per-function isolation or
> +  the requirement-to-test mapping that the FuSa process needs.
> +* **A bespoke harness.** Reinvents mocking and a runner, carries
> +  ongoing maintenance and has no ecosystem or documentation.
> +
> +
> +Trade-offs and limitations
> +--------------------------
> +
> +* **Ruby / Ceedling dependency.** Ceedling is a Ruby gem; CI must
> +  install Ruby and the gem and it is version-sensitive (for example it
> +  is installed with ``--no-document`` to work around an RDoc crash on
> +  Debian bookworm's Ruby). Downstream safety baselines pin
> +  the exact gem version in ``test_configure.sh`` for reproducible verification.
> +* **CMock fragility on complex headers.** Generating mocks from real
> +  Xen headers needs tuning and sometimes post-processing of the
> +  generated mocks (this is explained in the harness ``README.md``).
> +* **White-box coupling.** Compiling the ``.c`` in and overriding
> +  macros ties a TP to the source's internal structure.  Consequently,
> +  refactoring a unit can break tests.
> +* **qemu execution cost.** Running on the ARM target adds build and
> +  runtime overhead and requires managing prebuilt kernel/rootfs
> +  artifacts and ``qemu`` images.
> +
> +
> +Partials (not used) and static functions
> +~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> +
> +Ceedling's ``partial`` module can expose ``static``/``inline``
> +functions and file-scoped ``static`` variables for direct testing, by
> +stripping the keywords and compiling a rewritten source file.  Xen
> +uses many ``static`` functions, so in principle partials would help.
> +
> +On this project, ``static`` functions are generally treated as
> +implementation details tested through public entry points,
Can we say the same about the various helper functions defined in the 
header files ?
>   so the
> +``partials`` module is **not used**.  Note that because the ``.c`` file
> +is included directly, file-scope static functions and variables are
> +already in scope if an LLR or structural coverage objective requires
> +direct invocation.
> +
> +
> +How Ceedling works
> +==================
> +
> +Unity and CMock
> +---------------
> +
> +**Unity** provides the assertions (``TEST_ASSERT_TRUE``,
> +``TEST_ASSERT_EQUAL_*``, ...) and the test runner scaffolding.
> +**CMock** generates mock implementations of dependency functions so
> +the unit under test can be exercised in isolation and its
> +interactions checked.  Ceedling wires both together and drives the
> +build.
> +
> +
> +Auto-mocking (the ``mock_`` API)
> +--------------------------------
> +
> +Including ``mock_<header_filename>.h`` makes CMock generate a mock of
> +every function that ``<header_filename>.h`` declares (the ``mock_``
> +prefix is configured in ``project.yml``).  Each mocked function gains
> +a family of control functions, the ones used in the TPs being:
> +
> +* ``<fn>_ExpectAnyArgsAndReturn(value)`` -- expect a call (any
> +  arguments) and return ``value``.
> +* ``<fn>_IgnoreAndReturn(value)`` -- allow any number of calls, return
> +  ``value``; used for calls on the path that are not the point of the
> +  sub-case.
> +* ``<fn>_ReturnThruPtr_<arg>(ptr)`` -- fill an out-parameter through
> +  its pointer.
> +
> +
> +
> +The white-box test file
> +-----------------------
> +
> +A ``*.tp.c`` file compiles the unit under test *in*, under a
> +``CEEDLING_TEST`` guard, after including the mocks and redirecting
> +anything that cannot be mocked through a header:
> +
> +
> +.. code-block:: c
> +
> +    #ifdef CEEDLING_TEST
> +    #include "test_support.h"
> +
> +    #include "mock_device_tree.h"     // CMock mocks of the dependencies
> +    #include "mock_platform.h"        // (mock_cpu.h, mock_event.h,
> +    /* ... mock_softirq.h, mock_vgic.h, ... */
> +    #include "panic_trap.h"           // trap panic() instead of aborting
> +    #include "unity.h"
> +    #include <asm/time.h>
> +
> +    #define SYSTEM_CLKFREQ (1000 * 1000 * 1000) // 1GHz
> +
> +    // Redirect what cannot be mocked through a header to local fakes:
> +    #define get_cycles        fake_get_cycles
> +    #define READ_SYSREG(reg)  fake_read_sysreg(#reg)
> +
> +    #include "time.c"                  // the unit under test, compiled in
> +
> +    #undef get_cycles
> +    #undef READ_SYSREG
> +    #endif
> +
> +``setUp`` runs before each test and resets the fixtures, including the
> +panic trap:
> +
> +
> +.. code-block:: c
> +
> +    void setUp(void)
> +    {
> +        test_device_node.used_by = 0;
> +        read_sysreg_count = 0;
> +        mock_rate = 0;
> +        mock_cntfrq_el0 = SYSTEM_CLKFREQ;
> +        cpu_khz = 0;
> +        panic_trap_reset();
> +    }
> +
> +
> +This is what "white-box" means here: the test sees the unit's
> +internals (file-scope variables such as a device node's ``used_by`` or
> +``cpu_khz``) and can inject fakes for low-level accessors -- all
> +without touching the Xen source.
> +
> +
> +Trapping ``panic``
> +------------------
> +
> +Some requirements are about calling ``panic`` (stopping
> +initialization).  A real ``panic`` would end the test process, so
> +``libpanic_trap`` provides a ``panic`` definition that records the
> +call and ``longjmp``\ s back:
> +
> +
> +.. code-block:: c
> +
> +    bool panic_trap_run(void (*fn)(void)) {
> +        panic_active = 1;
> +        if (setjmp(panic_env) == 0) {
> +            fn();                 // returned normally -> no panic
> +            panic_active = 0;
> +            return false;
> +        }
> +        panic_active = 0;         // longjmp'd here from panic() -> panicked
> +        return true;
> +    }
> +
> +
> +So ``panic_trap_run(fn)`` returns ``true`` if ``fn`` panicked and
> +``false`` if it returned normally -- exactly what a pass/fail
> +assertion needs. (For functions with arguments or return values,
> +wrap the call in a parameterless local helper function).
> +
> +
> +Cross-compilation and execution under QEMU
> +------------------------------------------
> +
> +Ceedling's default runner executes the compiled test natively; the
> +Arm-target execution is built on its configurability rather than
> +provided out of the box.  In ``project.yml`` the ``:tools:`` point
> +compilation and linking at ``aarch64-linux-gnu-gcc``, and the test
> +runner is a project script (``test/script/run_qemu.sh``).  Tests are
> +therefore cross-built for arm64 and run under **full-system QEMU** (a
> +booted arm64 kernel/rootfs that executes the test), and the QEMU
> +return code becomes the pass/fail result.  The operational side of
> +this -- setup and commands -- is in `Developing a test procedure`_.
> +
> +
> +Developing a test procedure
> +===========================
> +
> +
> +Prerequisites and one-time setup
> +--------------------------------
> +
> +The harness targets ARM64 and runs under ``qemu``, so it needs a
> +cross-toolchain, ``qemu`` and Ceedling.  ``test_configure.sh``
> +automates the setup:
> +
> +* installs ``gcc-aarch64-linux-gnu``, ``libc6-dev-arm64-cross``,
> +  ``qemu-system-arm``, ``ipxe-qemu``, ``ruby`` and the tools needed to
> +  build Xen, and a pinned ``ceedling`` gem (the version is set in
> +  ``test_configure.sh``);
> +* resolves ``XEN_SOURCE`` and builds Xen for arm64 if its
> +  autogenerated headers (``asm-offsets.h``, ``compile.h``) are absent;
> +* prepares the ``qemu`` kernel/rootfs images from prebuilt artifacts;
> +* generates ``project.yml`` from ``project.yml.in`` with
> +  ``XEN_SOURCE`` resolved.
> +
> +
> +Harness layout and configuration
> +--------------------------------
> +
> +
> +.. code-block:: text
> +
> +    automation/ceedling_test/
> +        project.yml.in                     configuration template (XEN_SOURCE substituted in)
> +        gcov.yml                           Ceedling mixin for "runtest.sh coverage" (gcov)
> +        llvm-cov.yml                       Ceedling mixin for "runtest.sh coverage-llvm" (clang)
> +        test_configure.sh                  one-time environment setup
> +        runtest.sh                         build / clean / run / coverage wrapper around ceedling
> +        test/
> +            test_xen_time.tp.c             TPs for the time target
> +            test_xen_pt.tp.c               TPs for the pt target
> +            script/run_qemu.sh             QEMU runner invoked as the test executable
> +            script/run_qemu_gcov.sh        QEMU runner for gcov runs; collects the .gcda files
> +            script/make_llvm_project.rb    derives project-llvm.yml (clang compiler and linker)
> +            script/compare_coverage.py     writes coverage/comparison.md from both reports
> +            support/llvm-profile-list.txt  limits clang instrumentation to xen/arch/arm/*.c
> +        libpanic_trap/                     link-time shim that traps panic()
> +
> +
> +Key choices in ``project.yml`` and what they do in practice:
> +
> +* ``:defines:`` adds ``CEEDLING_TEST`` to every test build.  The
> +  ``*.tp.c`` files use it to guard the mock includes, the macro overrides
> +  and the ``#include`` of the unit under test.
> +* ``:tools:`` sets ``:test_compiler:`` and ``:test_linker:`` to
> +  ``aarch64-linux-gnu-gcc``, so tests are built for arm64, and
> +  ``:test_fixture:`` to ``test/script/run_qemu.sh``, which runs the test
> +  executable under QEMU and turns its exit code into the pass/fail result.
> +* ``:cmock:`` controls how mocks behave:
> +
> +  * ``:mock_prefix: 'mock_'`` -- including ``mock_<header>.h`` in a test
> +    is what makes Ceedling generate a mock of that header.
> +  * ``:when_ptr: :compare_data`` -- for a pointer argument, an
> +    expectation compares the data pointed to, not the pointer value.
> +  * ``:enforce_strict_ordering: true`` -- expected calls must happen in
> +    the order they were set, across all mocks; an out-of-order call fails
> +    the test.  ``:fail_on_unexpected_calls: true`` also fails any call
> +    that has no expectation.
> +  * ``:treat_externs: :include`` -- functions declared ``extern`` in a
> +    header are mocked as well.
> +  * ``:treat_inlines: :exclude`` -- ``static inline`` functions in headers
> +    are not mocked; their real bodies are compiled into the test, so their
> +    own dependencies must be mocked or available.
> +
> +* ``:gcov:`` in ``project.yml`` is not used for coverage runs.  The
> +  ``gcov.yml`` mixin, merged by ``./runtest.sh coverage``, enables the
> +  ``gcov`` plugin and sets the arm64 tools, the ``qemu`` runner and the
> +  ``gcovr`` reports; see `Building and running`_.
> +
> +
> +Worked example: ``preinit_xen_time`` "no compatible timer node"
> +---------------------------------------------------------------
> +
> +
> +The requirement and test chain
> +~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> +
> +* **HLR** ``xen-req-a4fd1852-...`` (`time.hlr.req.md`_)
> +* **LLR** ``xen-req-a589eb2d-...`` -- *the* ``preinit_xen_time``
> +  *function shall, via* ``panic``\ *, stop system initialization when*
> +  ``dt_find_matching_node`` *fails to find a compatible timer node.*
> +  Trace Parent -> the HLR.  (`time.llr.req.md`_)
There is also the unit design specification.
> +* **TC** ``xen-tc-9130877d-2309-468b-af15-d4d1bdabed98``
> +  (`time.tc.md`_), Requirement -> the LLR, with two sub-cases:
> +
> +  * **SC-01** -- a compatible node *is* found -> ``preinit_xen_time``
> +    must **not** panic.
> +  * **SC-02** -- no compatible node is found
> +    (``dt_find_matching_node`` returns ``NULL``) ->
> +    ``preinit_xen_time`` must panic.
> +
> +* **TP** -- one function per sub-case, in ``test_xen_time.tp.c``.
> +
> +
> +The test procedures
> +~~~~~~~~~~~~~~~~~~~
> +
> +.. code-block:: c
> +
> +    /// @procedureId xen-tc-9130_TP-01
> +    /// @testCaseId  xen-tc-9130877d-2309-468b-af15-d4d1bdabed98
> +    /// @subCase     xen-tc-9130-SC-01
> +    void test_xen_tc_9130_TP_01(void)
> +    {
> +        dt_find_matching_node_ExpectAnyArgsAndReturn(&test_device_node);
> +        dt_property_read_u32_IgnoreAndReturn(false);
> +        platform_init_time_IgnoreAndReturn(SUCCEED);
> +
> +        TEST_ASSERT_FALSE(panic_trap_run(preinit_xen_time));   // did not panic
> +    }
> +
> +    /// @procedureId xen-tc-9130_TP-02
> +    /// @testCaseId  xen-tc-9130877d-2309-468b-af15-d4d1bdabed98
> +    /// @subCase     xen-tc-9130-SC-02
> +    void test_xen_tc_9130_TP_02(void)
> +    {
> +        dt_find_matching_node_ExpectAnyArgsAndReturn(NULL);    // no timer node
> +
> +        TEST_ASSERT_TRUE(panic_trap_run(preinit_xen_time));    // must panic
> +    }
> +
> +
> +Reading it line by line:
> +
> +* ``dt_find_matching_node_ExpectAnyArgsAndReturn(...)`` drives the
> +  branch: returning a node exercises SC-01, returning ``NULL``
> +  exercises SC-02.
> +* ``_IgnoreAndReturn`` allows the other calls on the path without
> +  making them the point of the sub-case.
> +* ``panic_trap_run(preinit_xen_time)`` invokes the unit under test
> +  through the trap; ``TEST_ASSERT_FALSE`` / ``TEST_ASSERT_TRUE``
> +  assert the no-panic / panic outcome.
> +
> +The three tags are the links back up the chain: ``@subCase`` to the TC
> +sub-case, ``@testCaseId`` to the TC, ``@procedureId`` naming this TP.
> +The function name follows ``test_xen_tc_<first 8 digits of TC id>_TP_<nn>``,
> +one function per sub-case (using 8 hex digits avoids collisions across
> +large test suites).
> +
> +
> +Adding a test procedure
> +-----------------------
> +
> +#. **Find the TC and its sub-cases** and the LLR it verifies.
> +#. **Choose the target's *.tp.c** (e.g. ``test_xen_time.tp.c``); add a
> +   new ``test_<area>.tp.c`` only for a new target.
> +#. **Add mocks for any new dependency** by including its
> +   ``mock_<header_filename>.h``; for a dependency with no mockable
> +   header, add a local fake and a macro override (as with
> +   ``READ_SYSREG``).
> +#. **Write one function per sub-case**, named ``test_xen_tc_<first 8
> +   hexadecimal digits of TC id>_TP_<nn>``, with the three tags.
> +#. **Set expectations from the sub-case's Condition**, using the TC's
> +   boundary values.  For each valid partition these are ``min`` and ``max``,
> +   the values just inside them (``min+1``, ``max-1``), and the robustness
> +   values just outside (``min-1``, ``max+1``) where the type allows them, so
> +   the number of values depends on the partitions and the type.  Omit
> +   impossible combinations.
> +#. **Assert the expected output** with the appropriate
> +   ``TEST_ASSERT_*``; for a panic path, assert on
> +   ``panic_trap_run(...)``.
> +#. **Reset any new fixtures in** ``setUp``.
> +
> +
> +Building and running
> +--------------------
> +
> +From the harness directory, ``runtest.sh`` wraps ``ceedling``:
> +
> +.. code-block:: bash
> +
> +    ./runtest.sh build        # build all tests, do not run
> +    ./runtest.sh all          # run all tests
> +    ./runtest.sh time         # run only test_xen_time.tp
> +    ./runtest.sh rebuild      # clobber + build
> +    ./runtest.sh coverage     # clobber + build + coverage report
> +    ./runtest.sh clean        # clobber build output
> +
> +
> +or ``ceedling`` directly (``ceedling test:all``, ``ceedling
> +test:test_xen_time.tp``).  On first run ``runtest.sh`` generates
> +``project.yml`` from the template.  Tests are cross-built and run
> +under ``qemu``.  The ``qemu`` return code becomes the result (see the
> +"``qemu`` Return Code" section of the harness ``README.md``).  For
> +coverage, run ``./runtest.sh coverage``.  It merges the ``gcov.yml`` mixin,
> +runs every test under ``qemu`` with coverage, and writes ``gcovr`` reports
> +(HTML, text, Cobertura, JSON) to ``build/artifacts/gcov/gcovr/``.  Only the
> +Xen sources under ``xen/arch/arm/`` are instrumented and reported, so the
> +figures exclude the TPs, Unity, CMock and the mocks.
> +
> +
> +``./runtest.sh coverage-llvm`` builds the same TPs with ``clang-19`` and
> +``llvm-cov`` source-based coverage (``WITH_LLVM_COV=1 ./test_configure.sh``
> +installs the toolchain) and adds MC/DC, which ``gcov`` from gcc 12 does not
> +report.  ``./runtest.sh coverage-all`` runs both and writes
> +``coverage/comparison.md``.  The two reports are complementary.  ``gcov``
> +measures code built by gcc, the compiler ``test_configure.sh`` builds Xen
> +with, but its line and function attribution depends on what the optimizer
> +inlined or removed.  ``llvm-cov`` maps counts to source regions, so its
> +figures do not depend on the optimizer, and it measures MC/DC, but it
> +measures a clang build.  Where the two disagree on which lines or functions
> +are countable, the difference points at object code that is not directly
> +traceable to the source, which a Level A structural coverage analysis has
> +to account for.
> +
> +
> +Conventions
> +-----------
> +
> +* Mocks are prefixed ``mock_``; CMock enforces strict ordering and
> +  compares pointed-to data -- set expectations in call order.
> +* One TP function per TC sub-case; keep the three traceability tags
> +  accurate.
> +* Drive branches through mock return values and inputs; use the TC's
> +  boundary values.
> +* Keep the unit under test unmodified -- isolate with mocks, macro
> +  overrides and the panic trap, never by editing Xen source.
> +* ``static`` functions are normally covered through the public entry
> +  point.  This is not all or none: when an LLR or coverage objective needs
> +  one exercised directly, call it from the TP (the ``.c`` file is compiled
> +  in) or through a small test-only wrapper.
> +
> +
> +References
> +==========
> +
> +* Harness setup, run details, mock generation and QEMU return code:
> +  https://gitlab.com/xen-project/fusa/xen-integration/-/blob/test-airworthy/automation/ceedling_test/README.md
> +* Example mock usage (``xen-integration`` MR !26):
> +  https://gitlab.com/xen-project/fusa/xen-integration/-/merge_requests/26
> +* Ceedling (Unity + CMock): https://www.throwtheswitch.org/ceedling
> +
> +
> +.. Long source links are defined here and referenced by short names in the text.
> +
> +.. _time.hlr.req.md: https://gitlab.com/xen-project/fusa/requirements/-/blob/master/
> +   design_reqs/domain_creation_and_runtime/domain_fully_emulated_resources/arm64/
> +   time/time.hlr.req.md#high-level-requirement-xen-req-a4fd1852-3611-4f54-ac3b-fe2fa91abd52
> +
> +.. _time.llr.req.md: https://gitlab.com/xen-project/fusa/requirements/-/blob/master/
> +   design_reqs/domain_creation_and_runtime/domain_fully_emulated_resources/arm64/
> +   time/time.llr.req.md#low-level-requirement-xen-req-a589eb2d-abdf-4671-b1f9-f3b03d0f9e57
> +
> +.. _time.tc.md: https://gitlab.com/xen-project/fusa/test_specifications/-/blob/master/
> +   domain_creation_and_runtime/domain_fully_emulated_resources/arm64/
> +   time/time.tc.md#test-case-xen-tc-9130877d-2309-468b-af15-d4d1bdabed98
- Ayan

