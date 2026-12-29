Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CCE606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZSG+U9xj;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=DNHqjiv8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xAB05rmspJlZBTwIVnhsNR+1kvMVXLuGgEPQg3hxPfY=; b=ZSG+U9xju3oqWvAywWLZVTHgPp
	dZnWHjdmPbJkPlAOWqwS/MM4q+HGG62YRfk61BWxfL9LAZHCRD9fhQRofVygi7XAS2+smafKiw7RS
	OcgEbF2uK6WLWoqvNrsLK7XCslZORCMEmF/xdHZNVNWZmBawxi3IssQXLqLlEmABiP6PoZmmc7oMY
	wjw9iz5wBpc99F/IDvUVLgy66vYks6DmfPi1fxMKl02Z1rEYxifk40GQK5HiGqyk4UsZ7DPpWtVmg
	Bahi/y1Sc0qgGpEWvtv675hQDsKBQio2yLrPAA20Bon1ddETtZDRo5KhB6GhL2S7nVbdHCWo30eAP
	tkzda90g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVI1-00000003pvO-2frR;
	Tue, 29 Dec 2026 11:22:49 +0000
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com ([44.246.77.92])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVHz-00000003pu5-0TdQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:22:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798543367; x=1830079367;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xAB05rmspJlZBTwIVnhsNR+1kvMVXLuGgEPQg3hxPfY=;
  b=DNHqjiv85oiLWkcUUkYO5U/Lmpr9GfpXYhyuMCwicFO/0p7f8/t/p0RL
   zlHttZA9jWfmPgbJ7+B7cKWEHhpEYL5wVPZhr5pc0P//4JYcJxMIKLU5u
   Ka4T6PZc3IlvxwETTf0FIWETxmKh4wpvEQdQsBdvdsIXHGi7wUV4gt3lZ
   3GKVHOOjlC5u9PXcPDcfvQ5VxxsnnwxIK9ngJ1HCX7OPcGLYbYBEEtgKq
   50MGyrE4ywQzaG42EIDa2Izfs0WUnlS5NuS5gUXLv0HhSNNPpT7GBDebO
   pHBqkRovzwEf6crUNdwbLPJp1ZsAFBBLQ0HnMcJKSyAeYSBYRIcuFn+NO
   g==;
X-CSE-ConnectionGUID: zDpaFqfKTricA06xzSRJXw==
X-CSE-MsgGUID: hwkrfkI3RryWNfny+Z2Pfg==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38297988"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:22:43 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:14436]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.54.169:2525] with esmtp (Farcaster)
 id 3f21aa5a-d472-4bc5-83a5-a00f94f8aa54; Tue, 29 Dec 2026 11:22:43 +0000 (UTC)
X-Farcaster-Flow-ID: 3f21aa5a-d472-4bc5-83a5-a00f94f8aa54
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 11:22:43 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 11:22:39 +0000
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
Subject: [PATCH 5/6] KVM: arm64: selftests: Test PMU counters across a vCPU thread change
Date: Tue, 29 Dec 2026 11:18:40 +0000
Message-ID: <20261229111841.1900768-6-epetron@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261229111841.1900768-1-epetron@amazon.de>
References: <20261229111841.1900768-1-epetron@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_032247_220781_63B0A43D 
X-CRM114-Status: GOOD (  17.97  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Run the vCPU from a second thread and check that the guest's cycle
counter keeps its value and goes on counting.

Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
An LLM coding assistant was used for the investigation and to draft this
patch, its tests and its changelog under my guidance. I have signed off
the output.

 .../selftests/kvm/arm64/vpmu_counter_access.c | 80 ++++++++++++++++++-
 1 file changed, 79 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c b/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
index 2bae8591f67a..e898cf4f5c36 100644
--- a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
+++ b/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
@@ -10,7 +10,8 @@
  * other counters.
  * It also checks if the userspace accesses to the PMU regsisters honor the
  * PMCR.N value that's set for the guest.
- * Finally, it checks the overflow status and interrupt on a counter overflow.
+ * Finally, it checks the overflow status and interrupt on a counter overflow,
+ * and that the cycle counter keeps counting when another thread runs the vCPU.
  * This test runs only when KVM_CAP_ARM_PMU_V3 is supported on the host.
  */
 #include <arch_timer.h>
@@ -806,6 +807,82 @@ static void run_overflow_test(void)
 	destroy_vpmu_vm();
 }
 
+#define NR_ROUNDS		3
+
+static void guest_count_cycles_code(void)
+{
+	int i;
+
+	/* The bits for implemented counters are reset to UNKNOWN. */
+	write_sysreg(~0ul, pmcntenclr_el0);
+	write_sysreg(~0ul, pmintenclr_el1);
+
+	/* On a host with NV, the guest runs at EL2, where a counter doesn't count by default. */
+	write_sysreg(ARMV8_PMU_INCLUDE_EL2, pmccfiltr_el0);
+	write_sysreg(CYCLE_COUNTER, pmcntenset_el0);
+	write_sysreg(ARMV8_PMU_PMCR_E | ARMV8_PMU_PMCR_LC | ARMV8_PMU_PMCR_C, pmcr_el0);
+	isb();
+
+	for (;;) {
+		for (i = 0; i < 100000; i++)
+			cpu_relax();
+		GUEST_SYNC(read_sysreg(pmccntr_el0));
+	}
+}
+
+static void *run_counting_rounds(void *arg)
+{
+	u64 *cycles = arg;
+	struct ucall uc;
+	int i;
+
+	for (i = 0; i < NR_ROUNDS; i++) {
+		vcpu_run(vpmu_vm.vcpu);
+		switch (get_ucall(vpmu_vm.vcpu, &uc)) {
+		case UCALL_ABORT:
+			REPORT_GUEST_ASSERT(uc);
+			break;
+		case UCALL_SYNC:
+			cycles[i] = uc.args[1];
+			break;
+		default:
+			TEST_FAIL("Unknown ucall %lu", uc.cmd);
+			break;
+		}
+	}
+
+	return NULL;
+}
+
+/*
+ * Run the vCPU from this thread and then from another one, and check that the
+ * cycle counter keeps its value and goes on counting.
+ */
+static void run_thread_change_test(void)
+{
+	u64 first[NR_ROUNDS], second[NR_ROUNDS];
+	pthread_t thread;
+	int i;
+
+	create_vpmu_vm(guest_count_cycles_code);
+	vcpu_device_attr_set(vpmu_vm.vcpu, KVM_ARM_VCPU_PMU_V3_CTRL,
+			     KVM_ARM_VCPU_PMU_V3_INIT, NULL);
+
+	run_counting_rounds(first);
+	kvm_pthread_create(&thread, NULL, run_counting_rounds, second);
+	kvm_pthread_join(thread, NULL);
+
+	TEST_ASSERT(second[0] >= first[NR_ROUNDS - 1],
+		    "The cycle counter lost its value when the vCPU changed thread");
+	for (i = 1; i < NR_ROUNDS; i++) {
+		TEST_ASSERT(first[i] > first[i - 1], "The cycle counter doesn't count");
+		TEST_ASSERT(second[i] > second[i - 1],
+			    "The cycle counter stopped when the vCPU changed thread");
+	}
+
+	destroy_vpmu_vm();
+}
+
 /*
  * Return the default number of implemented PMU event counters excluding
  * the cycle counter (i.e. PMCR_EL0.N value) for the guest.
@@ -853,6 +930,7 @@ int main(void)
 		run_error_test(i);
 
 	run_overflow_test();
+	run_thread_change_test();
 
 	return 0;
 }
-- 
2.53.0


