Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E515B606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f1/ItG8h;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=klJvYZNy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3FjY5Pa3BW/M4faD8mCN2Ztrpnt852D7mktMvyKduaM=; b=f1/ItG8hqP2wPuxHIoCSh4YcGN
	TCiLh9bAO5e/jWmKfQl/eodChWHjf+PMbo7z5cYGwdRdVK+rqwmRVg2eHnEY4kdrhBRpQfxxx16Tb
	4jGEIFDofh0MrjUxLykQhwdrJymWvpkA2z/EG7m5M4dyA5DWe3MRnjBDtZJBYsr+HTXgMFHvYeU5k
	IyD29pQf5+io8XSuYuMVubcgOI61HvOZfBmI5meD6hZ0cABN+Du4U5eZItDE8vvrrp4tkjqwZ0zdy
	9T5XHiPR+GZVQJSPi0X4nIu9s/N1D5T52r0G0Soj2Y7IQmjmWYOQ4KkrJ6k+XEYGWAVRMtasXT/xL
	+47xZHwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVF1-00000003pA5-3DCK;
	Tue, 29 Dec 2026 11:19:43 +0000
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com ([52.26.1.71])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVEz-00000003p9i-1spv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:19:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798543181; x=1830079181;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=3FjY5Pa3BW/M4faD8mCN2Ztrpnt852D7mktMvyKduaM=;
  b=klJvYZNyb1EZsKTKGwqTxx8sN11ZDdHwU9ytMU0efp3D25EAEgCEKJAF
   QzsD+KP74qLcjk1lUQO721+fErOAfeCy2TSRjXp5pBDQFUkqy/g6RuXWq
   1cacdOrwJe0S1lvBg1bISt3Bs3vxKL3PW/pkxY3iwxiifUkUktGCXwWGB
   emm01GEUlcXmDr39zo4O7iZfca/EdSm4tecZvRB7SGf6Pq2m221ZVL+sx
   +TqnOSq9RqTXhfjmgaaVrVQKxugH8/+8sJ42mIrPFOkTBUeeMexC8GWte
   jfEqYfjHBFpBYKCQsDaTRaC+kavfidXK4LIkSfz0ckS8SXj5ie2zFvsa1
   w==;
X-CSE-ConnectionGUID: 5kbMS+LvRTa9LAZdPv+Ucg==
X-CSE-MsgGUID: j3NcsS3URj6jkEvO0Yt/zQ==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38415403"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:19:36 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:13182]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.2.79:2525] with esmtp (Farcaster)
 id 103828e5-f8df-42a9-9eec-54c9a3a0778f; Tue, 29 Dec 2026 11:19:36 +0000 (UTC)
X-Farcaster-Flow-ID: 103828e5-f8df-42a9-9eec-54c9a3a0778f
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 11:19:36 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 11:19:32 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
CC: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose
	<suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, Will Deacon
	<will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Peter Zijlstra <peterz@infradead.org>, Kan Liang
	<kan.liang@linux.intel.com>, Paolo Bonzini <pbonzini@redhat.com>, "Sean
 Christopherson" <seanjc@google.com>, Shuah Khan <shuah@kernel.org>,
	<kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <nh-open-source@amazon.com>, "Evangelos
 Petrongonas" <epetron@amazon.de>
Subject: [PATCH 0/6] KVM: arm64: PMU: Reuse the perf event across guest counter writes
Date: Tue, 29 Dec 2026 11:18:35 +0000
Message-ID: <20261229111841.1900768-1-epetron@amazon.de>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_031941_537946_64288851 
X-CRM114-Status: GOOD (  13.74  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A Linux guest with a sampling perf event writes the counter in every PMU
interrupt, and with a frequency-mode event it writes the counter and its
unchanged event type on every tick. We release the perf event behind the
counter and create a new one on each of these writes, which takes the
PMU's events_lock twice. With 180 vCPUs doing this at the same moment on
a 192-core machine in VHE mode, the PMU accesses of a tick take 110us to
330us instead of 10us.

Patch 4 keeps the event and only sets its period, as x86 and riscv do.
The rest follows from that. A counter write used to move the event to
the current vCPU thread, so patch 1 does that when the thread changes.
Patch 2, in drivers/perf, fixes a loss of counts when perf throttles an
event that KVM starts again, which a kept event runs into more easily.
Patch 3 moves code, and patches 5 and 6 extend the vpmu_counter_access
selftest.

Tested with kvm-unit-tests arm/pmu and the vpmu_counter_access selftest,
under QEMU and on a 192-core Neoverse V2 machine, in VHE, nVHE and
protected mode. The results are below the --- of patches 1, 2, 4 and 6.

This is based on mainline tree, as the selftest code
that patches 5 and 6 build on is not in a tagged release yet. It applies
on top of "KVM: arm64: Pile of fixes for the vPMU" [1], and patch 1 uses
kvm_pmu_invalidate_event_mask() from it. The sample period fixes in [2]
do not conflict: a counter is still its register plus the count of its
event. The partitioned PMU [3] avoids these events for VMs that opt in,
and other VMs stay on this path.

The series, with [1] applied below it, is also at:

https://git.infradead.org/users/vpetrog/linux.git/shortlog/refs/heads/kvm-arm64-pmu-reuse-v1

[1] https://lore.kernel.org/all/20261218084411.1798759-1-oupton@kernel.org/
[2] https://lore.kernel.org/all/20261211-pmu-overflow-period-v1-0-2e2438774a54@gmail.com/
[3] https://lore.kernel.org/all/20261211182238.2460233-1-coltonlewis@google.com/


Evangelos Petrongonas (6):
  KVM: arm64: PMU: Invalidate perf events when the vCPU thread changes
  perf: arm_pmu: Do not reprogram a running counter
  KVM: arm64: PMU: Factor out perf event attribute setup
  KVM: arm64: PMU: Reuse the perf event on counter and event type writes
  KVM: arm64: selftests: Test PMU counters across a vCPU thread change
  KVM: arm64: selftests: Test PMU counter restarts in
    vpmu_counter_access

 arch/arm64/kvm/arm.c                          |   4 +
 arch/arm64/kvm/pmu-emul.c                     | 142 +++++++++++++-----
 drivers/perf/arm_pmu.c                        |   4 +
 .../selftests/kvm/arm64/vpmu_counter_access.c | 135 ++++++++++++++++-
 4 files changed, 243 insertions(+), 42 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
prerequisite-patch-id: adef96d7e2411f190c4905363f92da7afc0f8cfc
prerequisite-patch-id: 95606040b12619581d43a8c2b912ad08d8f2e285
prerequisite-patch-id: 97c031b813b62f81cab03f533666adb9d080b4bf
prerequisite-patch-id: 173577dfcd1b5fda60286fbd6b871889612705c4
prerequisite-patch-id: a692ee28f039cc6d643347ff2c46e0980c8285ba
prerequisite-patch-id: 7c951a9dcb805a4d45f74149bb2eeb53d0852ac0
prerequisite-patch-id: a24973c7b17e28f0b4cd878a6a249e7388e1e33b
prerequisite-patch-id: 6dc656bb390f523b3799ed9351084a3007ae8e11
prerequisite-patch-id: 0d8daabf5dd76ae6d3a47190798b7b3a3dfef19b
prerequisite-patch-id: c1025e9990861e59d5a0a3ba7f7d5756e4293b67
prerequisite-patch-id: b13faf473da046ce1c9587cce812f846ba20e242
-- 
2.53.0


