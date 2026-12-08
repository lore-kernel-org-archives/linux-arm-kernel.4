Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E764B606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 23:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PGt4r0lg;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=U4IvGkX3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+ql7TbK0OQZox9GZbXENstREJAgwVuXMs2DB5u7uesI=; b=PGt4r0lgQdGKYHn3Mikmlmz3a1
	uUqoQATXnjFD7ZN1c8xVDA6LaidVycyFM6ehJ4Jx8ehso4BoRcOyojtiRSK2UTkl41oIbJNnDcwnA
	DnoX4bxnViGqkv2midHpTkNM5CJPUl9Cq9G3fdLLEocxq3iK1s99fTcgmC0REZsLyZX/kSx0ZLZLt
	v5MEiNu/7AVYjIGzodLPNP92JLOfYC/zCkxnAxCBG7CTqiEfCttR4Wzkoto5IQ5T5eV7zxbvdiIaQ
	w1XcvLb3iD4ezWRytM82ljZkYNw5+ZgFFXRkNxyQFvZ0XsSVCHvzi50yxNCid9H7seqIb09nmtwaV
	LPBDPwjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4Gf-0000000AY4F-3KYE;
	Tue, 08 Dec 2026 23:06:41 +0000
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com ([52.42.203.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4Gc-0000000AY3U-1nM7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 23:06:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796771198; x=1828307198;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=+ql7TbK0OQZox9GZbXENstREJAgwVuXMs2DB5u7uesI=;
  b=U4IvGkX3IcYH9AXoEVYMzvRu7eANdPEw9bwV41CWIx8EwC1B5X0LuGjg
   U3cfg+z3pyLUBXCw7xOsXCBGAlTXhszusXkz/b3uTFRtUJreGaJRnz+q8
   e+Jd/6f7p79dC6P1pnEO60LBoqUtDq3d+5tgBvactEd7+O1vEEq2YkS+R
   8fTSj5MkwMxBBGWhASa7vNzMnKnuLQHpD52w05ksuyQF518MIJ5MC3drw
   xWX0M29Gg4Q43jN6yizPts+cvhFHqrYzBn1RruOob/aEgvaDGVPOqlpD/
   6/9KmvhWwy5imsM+yf/Ify+cszJ0Loqm6aIEdbmJcfA6CqNgvJlrkKzjh
   w==;
X-CSE-ConnectionGUID: jhdMg3miSYmDXcj+/fPLXA==
X-CSE-MsgGUID: S2qHmsw9R4WwwoQZodyhzw==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="36396862"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 23:06:35 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:31734]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525] with esmtp (Farcaster)
 id 1b94203d-10e9-4e15-8de1-47c54ca52d45; Tue, 8 Dec 2026 23:06:34 +0000 (UTC)
X-Farcaster-Flow-ID: 1b94203d-10e9-4e15-8de1-47c54ca52d45
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 23:06:34 +0000
Received: from u34cccd802f2d52.amazon.com (10.106.179.6) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 23:06:32 +0000
From: Haris Okanovic <harisokn@amazon.com>
To: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
CC: Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
	<jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
	<adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-perf-users@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <harisokn@amazon.com>
Subject: [PATCH v3 0/3] perf: Manage single-CPU PMU affinity in perf core
Date: Tue, 8 Dec 2026 17:06:12 -0600
Message-ID: <20261208230615.2475762-1-harisokn@amazon.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_150638_560142_6AA16D90 
X-CRM114-Status: GOOD (  22.80  )
X-Spam-Score: -11.9 (-----------)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

About 25 PMU drivers, nearly all under drivers/perf, drive their PMU from
a single CPU, and each implements the same logic independently: pick a CPU
at probe with cpumask_local_spread(), cpumask_any(), cpumask_any_and() or
similar, register a CPUHP state to handle hotplug migration, bind every
event to that CPU in event_init(), and publish it via a 'cpumask'
attribute.

Besides the duplicated code, that has two costs. On systems with many
PMUs, the arbitrary choice tends to land all of them on the same CPU,
concentrating overhead there. The chosen CPU also cannot be changed
afterwards, except via hotplug, which is awkward on systems that confine
background kernel work to housekeeping CPUs or otherwise isolate PMUs
from latency sensitive work.

These patches move the choice into perf core as a new "device" pmu::scope.
A driver describes which CPUs are eligible with an optional
filter_allowed_cpus() callback; core intersects that with the online CPUs,
picks one from a rotating cursor so instances spread out, migrates
events on hotplug, and reports the result through an optional migrate_cpu()
so the driver can follow with interrupt affinity.

'cpumask' is made writable for device scope, so users can also choose the
owning CPU deliberately, e.g. to move a PMU onto a housekeeping CPU. The
attribute is read-only or absent in other scopes. Reusing it was the
minimal change, and I'm happy to add a separate attribute instead if you
would rather 'cpumask' stayed read-only everywhere.

Only arm-cmn is converted in this series, as an example and because it is
what I can test today. I have prototype conversions for the other 24
drivers locally and will post them if the core approach looks right, but I
have no access to most of that hardware and will need help testing.

The series also carries a synchronization change for events left behind
by migration: the sequence counter mechanism in patch 1. The problem is
not new. Under hotplug, leftover events are torn down with the dying CPU,
which limits the damage. Migrating between two online CPUs leaves nothing
to clean them up, so it matters more once users can request migration. I'm
open to suggestions on different or better ways to close this race.

Tested arm-cmn on two platforms with CONFIG_PROVE_LOCKING=y:

  AWS m9g.metal-48xl CMN S3,  one mesh,   192 CPUs
  AWS m8g.metal-48xl CMN-700, two meshes, 192 CPUs

  - Events multiplex on the configured CPU, and the two meshes are placed
    on distinct CPUs at registration.
  - Offlining the owning CPU migrates every open event and updates the
    attribute; nothing is left behind on the dying CPU.
  - Writing 'cpumask' migrates open events, and offlining the vacated CPU
    afterwards strands nothing. Bad input is rejected with EINVAL, ERANGE
    or ENODEV without moving the PMU.
  - Hammering perf_event_open() from 64 threads while flipping 'cpumask'
    between two CPUs does not strand events.
  - No lockdep reports on either platform.

This supersedes the arm-cmn-only approach, following Robin Murphy's
suggestion that CPU affinity be generalized into perf core:

  https://lore.kernel.org/linux-arm-kernel/2d70be7b-12c0-46e0-b308-744a3159388a@arm.com/

Haris Okanovic (3):
  perf/core: Add PERF_PMU_SCOPE_DEVICE
  perf/core: Allow userspace to select a device PMU's CPU
  perf/arm-cmn: Convert to PERF_PMU_SCOPE_DEVICE

 drivers/perf/arm-cmn.c     | 106 +++----------
 include/linux/perf_event.h |  39 +++++
 kernel/events/core.c       | 313 +++++++++++++++++++++++++++++++++++--
 3 files changed, 363 insertions(+), 95 deletions(-)

Changes since v2, all from the Sashiko bot review of v2:
  - Leave the PMU unplaced when none of its allowed CPUs is online,
    rather than advertising an offline CPU, and reject events with
    -ENODEV until a later hotplug event places it again.
  - Pick the CPU from a cursor under pmus_lock, since
    cpumask_any_distribute() uses this_cpu accessors and splats under
    CONFIG_DEBUG_PREEMPT when called from probe or a sysfs write.
  - Do not migrate a device PMU once the system is shutting down, which
    cost an O(N) migration storm on reboot and kexec.
  - Call migrate_cpu() and update pmu::cpu from inside
    perf_pmu_migrate_context(), where the events are stopped and both
    contexts are held.
  - Pick the initial CPU before pmu_dev_alloc() creates the device, so a
    reader of 'cpumask' never sees an unplaced PMU.
  - Check whether the PMU moved before checking cpuctx->online, so a
    concurrent migration reports -EBUSY rather than -ENODEV.
  - Annotate pmu::cpu with WRITE_ONCE() and read it once with
    READ_ONCE() in both lockless readers.
  - Take pmus_lock with mutex_trylock() in cpumask_store() and return
    -EAGAIN when it is contended, which avoids an ABBA deadlock against
    the kernfs active reference held across the write.
  - Check that the PMU is still its pmu_idr entry before calling into
    the driver from cpumask_store(), so a write cannot reach a PMU that
    is unregistering or whose registration failed.
  - Follow irq_set_affinity() with synchronize_irq() in arm-cmn's
    migrate_cpu(), so a handler still running on the CPU being left
    finishes before the counters are touched from the new one.
  - Document the locking context and call order of
    filter_allowed_cpus() and migrate_cpu().
  - One reported issue is not fixed: a double read of dtc->counters[i]
    in arm_cmn_handle_irq() that was said to allow a NULL dereference,
    which I could not reproduce because the compiler emits a single
    load here.
  - Retested on both platforms above, with CONFIG_DEBUG_PREEMPT=y added.

  Sashiko bot review:
  https://sashiko.dev/#/patchset/20261207195206.1641865-1-harisokn@amazon.com

  v2: https://lore.kernel.org/linux-arm-kernel/20261207195206.1641865-1-harisokn@amazon.com/

Changes since v1:
  - Dropped patch 1; it is now upstream as e76b36b4be71 ("perf: Fix
    perf_pmu_migrate_context() leaving events behind"). The remaining
    three patches are rebased on top of it, unchanged.
  - Rebased onto v7.4-rc6 and retested on both platforms above.

  v1: https://lore.kernel.org/linux-arm-kernel/20261013185603.1347265-1-harisokn@amazon.com/

base-commit: 13781efe819fdb9a5f5b786f7711214566dde6f0
-- 
Haris Okanovic
AWS Graviton


