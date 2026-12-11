Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019F3606A6BC
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=WwFqMs79
Received: from list by lists.xenproject.org with outflank-mailman.1523538.1710254 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbx8c-0005dL-S7; Fri, 11 Dec 2026 09:42:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523538.1710254; Fri, 11 Dec 2026 09:42:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbx8c-0005dE-PK; Fri, 11 Dec 2026 09:42:02 +0000
Received: by outflank-mailman (input) for mailman id 1523538;
 Fri, 11 Dec 2026 09:42:01 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@swg.vates.tech>)
 id 1xbx8a-0005d8-RW
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 09:42:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbx8a-004Ypb-8N
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 10:42:00 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@swg.vates.tech>)
 id 6b1bc566-8faa-0a2a0a5109dd-0a2a4507e388-4
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:41:59 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@swg.vates.tech>)
 id 6b1bc567-b4ea-0a2a45070019-b9ff1c23b1f9-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:41:59 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2647b1343000607d.00b for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 09:41:57 +0000
Received: from leducb.tail4c4a28.ts.net (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 2E770834CA;
 Fri, 11 Dec 2026 10:41:56 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=eHmI7f6iatxaNE8zEg+AXPqlykkx6//a4Y2+bieOsZY=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:feedback-id;
 b=WwFqMs79h6R7TneeDNjc+bGNv/hltAqNkRaB7uhdf2czVdTdiU0mlR+23COyhxuVVXj08cUAA
 p3pZxr+fwXVLzD2qJ8cQE8MhKTF+fUYPaAmzNec1LemiwDwCaXy8w+XVyHSayTf5znXYTQnYV8O
 mnlIwmyV1Rf9KRUPLZ3tzAGTZOvzYITzKR9X7tjtwitOY+z4Kf7sxiUbLhl37Y489uV5Qz/MDRC
 jzdA7H9l2gOmO0ctNufabAh49y2oN1uq0iqXynQnFdUgPzD1dssHU1qXVd2xw7Mc6p394OH2kW6
 0axJPSi36zl+ZdlhGzUEqrs7K66TSD376k6WsqRAhMlw==
X-Zone-Loop: c22e5d853907fbb60b993e47d89ca05527cdb6e43584
x-campaign-type: default
x-transaction-id: fdd1e7ee-7d00-46b5-8d6d-bcd65fa2f652
x-swg-uid: 01-cc3eeb6b-5460-4ef8-bca8-95611833413e
X-Mailer: Sweego
Message-ID:
 <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
x-swg-bid: 1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Doug Goldstein <cardoe@cardoe.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alejandro Vallejo <alejandro.garciavallejo@amd.com>,
	Zhang Zheng <zhangzheng@iscas.ac.cn>,
	Denis Mukhin <dmukhin@ford.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
	Hiago De Franco <hfranco@baylibre.com>
Subject: [PATCH v4 0/7] CI: run the riscv64 smoke test with the QTB framework
Date: Fri, 11 Dec 2026 10:41:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261103-qtb-framework-pytest-f3ed28e4bd78
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796978644; l=7254; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=iGJII4t2GnQsSXNn80KOfGkUTvxMrQM3dKkPbKzey/8=; b=HdfVdR/wEv4ZQOmfcPn+TRh9Sx7SnJK3PW2Sqon/3y6oXttt3nXMtB7wGv07hKf650NUxygM4 VIo9QRDvRHuAWTWFleYnyZ2tBH9agbjTuAhqVB36PFDBgCwtNSROIAU
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796982116460
X-purgate-ID: tlsNG-ef75cf/1796982119-35AC0AE4-9E4C8E2B/0/0
X-purgate-type: clean
X-purgate-size: 7256
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current riscv64 smoke test (qemu-smoke-riscv64.sh) boots Xen under QEMU
and waits for "All set up" with expect. That is enough for one string on
one console, but RISC-V dom0less, in flight on xen-devel, needs more: a
matrix of pCPU counts, schedulers and domU layouts, and checks on several
consoles (Xen's and each domU's).

This series adds a small pytest framework built on AMD's QTB (QEMU Test
Bench) Python package [1]. It was written as part of the Xen safety
initiative and drives a QEMU instance over qtest, QMP and GDB, so a test
has full access to the machine while the emulation runs: read and write the
consoles, inspect registers and memory, inject interrupts and faults. QTB
is not upstream in QEMU yet, but is planned to be. Using QTB for the
riscv64 tests was suggested by Stefano Stabellini.

The pytest framework the series adds is a small wrapper on top of the QTB
framework that allows us to test the output of many different Xen
configurations with a simple pytest function. The aim is first to add more
coverage, and also to have a modular and easy way to add test logic. For
example, we plan to use it to add IRQ tests, checking that an interrupt
reaches the expected guest based on its SMP affinity.

Tests are plain pytest functions and the machine they boot is a
fixture. The per-test console logs and a JUnit report are kept as CI
artifacts, so GitLab shows per-test results. The README added in patch 5
is the best place to start reading.

Coverage is unchanged: the only test boots Xen alone on one pCPU and
waits for "All set up". The new job runs next to the expect-based one,
which patch 7 drops separately, so that patch can wait until the QTB job
has proven itself. The domU console tests are ready and will follow as
a separate series once RISC-V dom0less is merged.

The debian:13-riscv64-qtb container added in patch 2 is not built by
containers.yaml, so it needs to be built and pushed to the GitLab
registry before patch 6 is committed, otherwise the new job fails.

This series:
    1: MAINTAINERS: Add myself as CI reviewer, independent of the rest
    2: CI: add a Debian 13 riscv64 QTB container
    3-4: automation/qtb: add the QTB machine for riscv64, and the
         console-test type with a Xen boot test
    5: automation/qtb: add QTB framework README
    6: CI: add a riscv64 smoke test job using the QTB console-test
    7: CI: drop the riscv64 expect-based smoke test

Tested in GitLab CI, with the container's Debian qemu-system-riscv64 and
the OpenSBI it bundles.

Test CI pipeline:
https://gitlab.com/xen-project/people/baptleduc/xen/-/pipelines/3182374671

[1] https://gitlab.com/xen-project/people/amd/qemu/-/tree/24cd7e5c0d7e4db8e651f091d0b9da2e7c58dbab/python

---
Changes in v4:
- Add patch 1, adding myself as CI reviewer, as suggested by Stefano.
- Container: drop python3-minimal, already pulled in by python3-pip, and
  put the comment of the package list on its own line, as requested by
  Oleksii and Denis.
- Say in the cover letter that the container needs to be pushed to the
  registry before patch 6, as raised by Hiago.
- Collect the Reviewed-by and Tested-by tags given on v3.
- Drop the Assisted-by: tags, which have been removed from the
  contribution rules.
- Link to v3: https://patch.msgid.link/1793714671.8631fc262581453bbf619ec5b2062170.1a1a1b9ce9c000403d@vates.tech
---
Changes in v3:
- Rework the framework by using pytest: tests are pytest functions
  parametrizing a `machine` fixture, run all at once with a JUnit
  report. The CLI, config.yaml, the per-type YAML files, the test class
  hierarchy and the attempts/retry logic are gone, so the v2 remarks on
  them no longer apply.
- Split into patches under 200 lines each.
- Move the container to xen.git (automation/build/), named
  debian:13-riscv64-qtb, with offline wheels from the fork, pytest, and
  a comment that the pinned commit is from the safety branch.
- Binaries and logs directories are given with --binaries-dir and
  --log-dir, no environment variable.
- Mirror Xen's console to stdout, so pytest shows it in the report of a
  failing test.
- Take the per-string timeout from TEST_TIMEOUT_OVERRIDE/TEST_TIMEOUT,
  like console.exp.
- Map pexpect timeouts and EOF to AssertionError (a pytest failure)
  instead of a dedicated TestFailure exception.
- Keep the host at 2GB: the follow-up domU tests boot two 512MB domUs.
- Drop the unit tests patch: nothing in CI runs them.
- Drop the Jinja2 host device tree. The follow-up domU series generates
  it from QEMU's own (-machine dumpdtb=) with fdtput, as the Arm tests
  do, and the Xen-only test here needs none.
- Keep the expect-based test, drop it in its own patch.
- Rename the CI template and job with "qtb".
- Link to v2: https://patch.msgid.link/1787823334.8631fc262581453bbf619ec5b2062170.1a04293255c000c4f3@vates.tech

To: xen-devel@lists.xenproject.org
Cc: Doug Goldstein <cardoe@cardoe.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>
Cc: Anthony PERARD <anthony.perard@vates.tech>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Alistair Francis <alistair.francis@wdc.com>
Cc: Connor Davis <connojdavis@gmail.com>
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Alejandro Vallejo <alejandro.garciavallejo@amd.com>
Cc: Zhang Zheng <zhangzheng@iscas.ac.cn>
Cc: Denis Mukhin <dmukhin@ford.com>
Cc: Michal Orzel <michal.orzel@amd.com>
Cc: Jan Beulich <jbeulich@suse.com>
Cc: Julien Grall <julien@xen.org>
Cc: Roger Pau Monné <roger@xenproject.org>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: Hiago De Franco <hfranco@baylibre.com>

---
Baptiste Le Duc (7):
      MAINTAINERS: Add myself as CI reviewer
      CI: add a Debian 13 riscv64 QTB container
      automation/qtb: add the QTB machine for riscv64
      automation/qtb: add the console-test type with a Xen boot test
      automation/qtb: add QTB framework README
      CI: add a riscv64 smoke test job using the QTB console-test
      CI: drop the riscv64 expect-based smoke test

 MAINTAINERS                                        |   1 +
 automation/build/debian/13-riscv64-qtb.dockerfile  |  47 ++++++++
 automation/gitlab-ci/test.yaml                     |  25 ++--
 automation/scripts/containerize                    |   1 +
 automation/scripts/qemu-smoke-riscv64.sh           |  19 ---
 automation/scripts/qtb/__init__.py                 |   2 +
 automation/scripts/qtb/env.py                      |  15 +++
 automation/scripts/qtb/riscv/README.md             | 127 +++++++++++++++++++++
 automation/scripts/qtb/riscv/__init__.py           |   2 +
 automation/scripts/qtb/riscv/machine.py            |  92 +++++++++++++++
 automation/scripts/qtb/riscv/tests/__init__.py     |   2 +
 automation/scripts/qtb/riscv/tests/conftest.py     |  65 +++++++++++
 automation/scripts/qtb/riscv/tests/test_console.py |  35 ++++++
 automation/scripts/qtb/utils.py                    |  15 +++
 14 files changed, 420 insertions(+), 28 deletions(-)
---
base-commit: 0bb2cc5cde1d0d037e7a22d6a0f860b46fddd2de
change-id: 20261103-qtb-framework-pytest-f3ed28e4bd78

Best regards,
--  
Baptiste Le Duc <baptiste.le-duc@vates.tech>


