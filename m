Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876E9606A334
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=iCT/Ltee
Received: from list by lists.xenproject.org with outflank-mailman.1510913.1703450 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYp1Y-0001Vv-QJ; Wed, 02 Dec 2026 18:25:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510913.1703450; Wed, 02 Dec 2026 18:25:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYp1Y-0001Vo-Ne; Wed, 02 Dec 2026 18:25:48 +0000
Received: by outflank-mailman (input) for mailman id 1510913;
 Wed, 02 Dec 2026 18:25:47 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kevin.lampis@citrix.com>) id 1xYp1X-0001Vh-DQ
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 18:25:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYp1W-00BD8b-QC
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 19:25:46 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kevin.lampis@citrix.com>)
 id 6b106295-8faa-0a2a0a5109dd-0a2a45048f22-28
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 19:25:46 +0100
Received: from [40.93.195.25]
 (helo=SN4PR2101CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kevin.lampis@citrix.com>)
 id 6b1062a9-b57f-0a2a45040019-285dc319f4de-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 19:25:46 +0100
Received: from BY1PR03MB7996.namprd03.prod.outlook.com (2603:10b6:a03:5b2::8)
 by IA3PR03MB7547.namprd03.prod.outlook.com (2603:10b6:208:507::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 18:25:42 +0000
Received: from BY1PR03MB7996.namprd03.prod.outlook.com
 ([fe80::5068:e1b5:b478:8d07]) by BY1PR03MB7996.namprd03.prod.outlook.com
 ([fe80::5068:e1b5:b478:8d07%3]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 18:25:42 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iocgkyn5hgFsYAODZhrM8yMzizUeOndkLvAOJ/AFCjFG0WzLGDrZB/zRXHIddF1X5YbJLWcRxg9Lz+x4+rIwmQ48EfrpgIXbFoeW6qEz+neVKetN/ou6zIfZwHMexMB7m4X5PEGuSIqGU1QcaNjWz7vKwmrMHWazg+diZxDP/aj5UUkiT/lXAztTKXE2RF/kLAn6HGSgSlDYwUeNNsgUamI0m8ztAzm82gHOK3fURCt9hAxh4hv7GZ4YjE9smlmgWKtzaOh3GSseO5OVcDPB96eQotqX6oeMx6YeGZCZmi+6fVlqOer5xu49w0gPHMg9WvDD7cBkbSWMrxliHtvUPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=McvDnr9SsWyQY//SaoJWPNRnDFLVUCDaxnNqFkp3PM0=;
 b=ZX9N2ZyB/NAAM7w1sVI7+Vyt6K5TVPClnxle92pGGeKI/WIh/aWQCiZeI5+XI7tV2O63M/fhQHXl8DIv+XPKCEMun9GiFVOrCM2dpQ4XN/9Qwvt8PZThLj/68B61+pj+lxlnMhCu+cgzzPuHIn/2CawWQHwBie/uEi1o0T9C4i6kEaWlEkEG+/AjoUL51tSUVrCbL00Mt+5xcrBzoNhjFH8y0/6VV/pILi6IFlppRy76p07JuhPyG7e0mFS6bmsABezuIbz9RJV6dRCz+69i2FMeqk2htIHnUmYR+0A0t7Po1/s/8byR5Q7Zy2HnPCDhw0nBan4NTEES4AUWsmA5DQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=McvDnr9SsWyQY//SaoJWPNRnDFLVUCDaxnNqFkp3PM0=;
 b=iCT/LteeybVxOI3EQxHhAZ2otGORm3RdfzoN1XoF0QHjIZFaRQ50AMEmc2mMVajT+N1wn+iFvcfux7AirNqtDuQuMvzPSQl7aiCButNFs3neTWvIa9OXqjl0H3gmmIjHMFu7UHUt/aCA6C+f86FBhvwtPA/+9rLJvO7PZDKllQE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Kevin Lampis <kevin.lampis@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	Kevin Lampis <kevin.lampis@citrix.com>
Subject: [PATCH v7 0/4] unmap_page_range optimisation
Date: Wed,  2 Dec 2026 18:25:32 +0000
Message-ID: <20261202182536.2452477-1-kevin.lampis@citrix.com>
X-Mailer: git-send-email 2.52.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0540.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:319::6) To BY1PR03MB7996.namprd03.prod.outlook.com
 (2603:10b6:a03:5b2::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PR03MB7996:EE_|IA3PR03MB7547:EE_
X-MS-Office365-Filtering-Correlation-Id: 373f3fa2-f479-43ee-4e94-08df50a1ac4e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|6133799003|56012099006|10067099003|261021121427099003|261026121527099003|261021135927099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	bvKtmrNAaFXMAQ1rZvBcHmmN5ssOX4JoipziBmtnNMy+fj5k37CF6jlNR/uO5a4zt+DdMrEQHzBtTuFx5aygQtC2Jy0lbwIwfjsD17JOPO0IMFJ5iJNbaxXdhQeQ60UWEZlhOVYvu5ar4vmQlBwEur4NX5SCQllBXcYHPyLO60u7Hv06znrpYWKcbdYaY/3MdhxR/BR2jG4fYBX8b0pa6SABKHth/UBee6mTvtHjNPAv1XvfHxVTLhDyT3znHPVemyDzSybDO6xtgmg9iiq6p++Iag/CX/dW2eHAIJum04UikqMOmk1oPyQWK94Xvx9YCZMFKpFBFvpjSS/JGKYjqKYjdyntTaANGyhuGONQjZj2AgBzqTNH74w8MtYCRull3lPK3c6NQJzrGMJ7bCMoy1st+IUNIl1zcNsJz465T8kSU24zxQF1tEvvVcKSQxwH8W7Gx49DYGjT51VAaxJpxsY9S8vPeXp0EVd30Brfxv2wPgma5ag3Wn7beT+YTttp2uQ9mnL7tjRn+wUp7nWzWRwvvKrGEqBOn+v/duLUD5Jc44VeyoTjfshn2vTy7rCRP5RdkQzfihunW4tK+sn+RuRzP3XJfV+M/XKm/7K9ESY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY1PR03MB7996.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(6133799003)(56012099006)(10067099003)(261021121427099003)(261026121527099003)(261021135927099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2A31PKbIqkt5AX6xHY3MAakCGEGkPRzn+qHvGx4p9HBHZ0zKL+zpTz9OpaT+?=
 =?us-ascii?Q?s9bdhlTM6BqjAxvhyB9owTl32JbAu9Rst6nZ+FfyCOkxwOJk3t1hYtbjAeSX?=
 =?us-ascii?Q?CViEWKQg7GT+lZ3KxQ8pkxnaLghhlan7MdKm7MEdKrGAXXhXiFXKkgvwPzLN?=
 =?us-ascii?Q?ITDKc3cPPcm59LGLHkI8zitknif8Uafw3xwVNBhqV0o0EFo/VL3t1tfKnslv?=
 =?us-ascii?Q?NfaykQ1wTM7ip2ZI8zJ55VMHrPLCfxQ7Td9eCE4SdofngdVgLL1iwmnLmFc6?=
 =?us-ascii?Q?MkHgLuJgeswEWywd7ijP3QZj0MdVrhos0jxAuvugBKO43OXwfIvpgZ9BmfWJ?=
 =?us-ascii?Q?YUBKzsbELHFcpV4TW4CqpkZU5UofWH4lCBX0RLRhb9NGEYOtxs609c7rPVZ6?=
 =?us-ascii?Q?VZn/vK/nlaj9BBSjz6y5Jakh9Q0b3kP1ls/eifFdOvAuqAQx56fNYhElqdD7?=
 =?us-ascii?Q?4v7+d8glyOo/46ZbNSFV8FPS4w3f3FrbkweS9Pp6O8b9UI1/8ts2g+YdUIVh?=
 =?us-ascii?Q?TFZpbX5TDsANW8xq26yIkXahXzTvis1QNO2zHBqZejMC5U/Pl3Tcc06etLLJ?=
 =?us-ascii?Q?nVAdumbXsw6+dIm1kwrqke5U1YAnlteEriWmefCYrasF2et29HB8bfgGgXIL?=
 =?us-ascii?Q?DFbWQt0eUAwnpnjg9GUvgVSzIim1MgQ6+N5EXoGvgNXn0+9u/Z2B44M8LsMh?=
 =?us-ascii?Q?Af4p2TxSiLZmLsa5NrqqEBWYwhlfkgBPR2SLoNOp9FIvNa+fG9lsCggYzA33?=
 =?us-ascii?Q?dS+MmdAqDt0lrNUFL9kN7LreoRhXdf/GPIeegwSNuGKm30AY4DHkQPXf23mF?=
 =?us-ascii?Q?gtS6w5f+MZcjvpBF/k5efWI/eDv0xU4bhUrrksWkUdODKOrxYYgNnKMc1U+T?=
 =?us-ascii?Q?Tzddto+mY58NAWkTgLL4lsR+6+SAj/jppcvpnOy3QaoR1Oc6dUDEmvvgvzcL?=
 =?us-ascii?Q?kB5f9Zf4tPpTRM1+chIdFCCIBNNctmOpCM6OCq1Cs1zcoWy2jsdS9LWEoPGe?=
 =?us-ascii?Q?VbL1uwDsb0dE/Im5h0FT5eGZq/zEuj19F03uXjp1F0FZ6Q6OqA7fDVF0VPyo?=
 =?us-ascii?Q?IgnahGgjprc1dG4IMX8Z/M13RE9jpaNeHdwAmGqPI5rdLDwyZ2+5j/QAuQoK?=
 =?us-ascii?Q?FxkSQPzdjcwnRVcyl8QN3uhPH53y5VognOe6fOstiiSTMzrD0KGjvzN3mmz5?=
 =?us-ascii?Q?3eH+wquzaU5LSicNjdgLDHXHP3sTpFK3s5p0COypVNCWuJG5J5CwAGbzoMwy?=
 =?us-ascii?Q?G37FZO123tbEQiXkRMP64IPk21TO6Q0V/Zl9Gi3mJYVB2IrdjdepIXpbzxvp?=
 =?us-ascii?Q?JKm4gdAB6nEKVJ9UlqdRiNcaTOIg57cbXlKZZTpmjNbl5xbO69nAeQa7RDDS?=
 =?us-ascii?Q?nwTEAD400CGIipsajJ7C2OV8narmIUT1oThKZSazl6Hksmtxjp1l7VqlNEP9?=
 =?us-ascii?Q?zMbgL5xofZiyG1nA+L/lB3NvRecLNZPta0Cxl9v+EseGCy2mO+RLrwU8RUaV?=
 =?us-ascii?Q?qPLiwog9iD1TDY/kW9KrWs640iEslwpkXPNsP95TRaRVvmTpKzmRSnv28nE4?=
 =?us-ascii?Q?0/9f5vrJf0tUHs0RDJ9LfHV7Ln5KhT/r9YDsdBMSZ6B8buvggK90B2opw69+?=
 =?us-ascii?Q?IM18bXd/lykRaLi6fFNRRI0KpKYowgx4vZhIJcrAj/mMECzes5h3E9sQZDMx?=
 =?us-ascii?Q?ZBjL9bERAChVay7OJxMzSweZWr7xx8LzRPo4KvnLV6Wy7ExCKXjzoVPEsu3z?=
 =?us-ascii?Q?yXR4HMG6ew=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 373f3fa2-f479-43ee-4e94-08df50a1ac4e
X-MS-Exchange-CrossTenant-AuthSource: BY1PR03MB7996.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:25:42.6177
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8PBx9ay/FdsGngCTIywlFv4/5TKu6rlEdb8kfZ3O8X4edDDhlyBW29I/u4R83H7EEj0+F904JRsO2/cTMzC7FQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR03MB7547
X-purgate-ID: tlsNG-ebf023/1796235946-C12DCB50-81E217CE/0/0
X-purgate-type: clean
X-purgate-size: 3448
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://lore.kernel.org/xen-devel/20260727150615.1373200-1-kevin.lampis@citrix.com/

Previous discussion:
RFC: unmap_page_range optimisation (avoiding emulation faults during VM migration)
https://lore.kernel.org/xen-devel/16133EFF-88FF-467F-B78F-E96EB148C3A5@citrix.com/

This series adds a new MMU_PT_UPDATE_SWAP sub-op to the mmu_update hypercall
which Linux can use from a new pte_get_and_clear pv-op to significantly improve
the performance of unmap_page_range.

A microbenchmark[1] which allocates a large number of pages and then clears
them shows a performance increase from 1100ms to 640ms using the
new pte_get_and_clear pv-op.

Further profiling the microbenchmark with bpftrace[2] shows that Linux calls
unmap_page_range() 23 times with an average execution time of 48ms
dropping to 28ms when using the new operation.

Changes in v7:
- Review comments for patches 1 and 2

Changes in v6:
- De-duplicate code in mm.c/mm.h
- No changes to Linux or XTF patches

Changes in v5:
- New Xen patch x86: rearrange how mod_l*_entry() functions call UPDATE_ENTRY
- New XTF patch (XTF) Add test mmu-pt-update-swap
- Review comments

Changes in v4:
- Review comments

Changes in v3:
- Extend swap to work with l2/l3/l4 PTEs and any value not just 0
- Other review comments

Changes in v2:
- Add a sub-op to mmu_update instead of new hypercall
- Add Linux patch
- Other review comments

[1] microbenchmark
#include <err.h>
#include <sys/mman.h>
#include <time.h>
#include <stdint.h>
#include <stdio.h>
#include <unistd.h>

static uint64_t nsec(void)
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (uint64_t)ts.tv_sec * 1e9 + ts.tv_nsec;
}

int main(int argc, char **argv)
{
    const size_t len = 1024UL * 1024 * 1024 * 4;
    const long pagesz = sysconf(_SC_PAGESIZE);

    char *p = mmap(NULL, len,
                   PROT_READ | PROT_WRITE,
                   MAP_PRIVATE | MAP_ANONYMOUS,
                   -1, 0);
    if ( p == MAP_FAILED )
        err(1, "mmap");

    /* Fault every page in */
    for (size_t i = 0; i < len; i += pagesz)
        p[i] = 1;

    uint64_t start = nsec();

    if ( madvise(p, len, MADV_DONTNEED) )
        err(1, "madvise");

    uint64_t end = nsec();

    printf("MADV_DONTNEED on %zu MB took %.3f ms\n",
           len / 1024 / 1024,
           (end - start) / 1e6);

    munmap(p, len);
    return 0;
}

[2] bpftrace
bpftrace -e '
kprobe:unmap_page_range
/comm == "a.out"/
{
    @start[tid] = nsecs;
}

kretprobe:unmap_page_range
/@start[tid] && comm == "a.out"/
{
    $delta = nsecs - @start[tid];
    @count = count();
    @total = sum($delta);
    delete(@start[tid]);
}

interval:s:10
{
    printf("avg call time = %d ns (%d calls)\n",
           (@total / @count), (uint64)@count);
    exit();
}'

Kevin Lampis (4):
  x86: extend mod_l*_entry() to optionally return the old PTE value
  x86: extend do_mmu_update() to support returning the old PTE value
  (Linux) xen: Add new Xen pv-op pte_get_and_clear.
  (XTF) Add test mmu-pt-update-swap

 xen/arch/x86/mm.c             | 91 +++++++++++++++++++++++++++--------
 xen/arch/x86/pv/mm.h          | 28 +++++++++--
 xen/common/kernel.c           |  1 +
 xen/include/public/features.h |  3 ++
 xen/include/public/xen.h      |  1 +
 5 files changed, 100 insertions(+), 24 deletions(-)

-- 
2.52.0


