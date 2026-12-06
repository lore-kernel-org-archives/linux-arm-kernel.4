Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88504606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 13:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fKDTAIp3;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=giQ3ZtEr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ErwJw6Qu7XMCT81SnUn8QPaGvcJBHTBoPmMTfFxbObY=; b=fKDTAIp363f21G
	J6ByB/UXUTVbuVCrUV2oerzgL0Aj7i6niQn1vr3kQXfmQYPvDse7msrfh7zPIZ/+OYmheoklS2iL1
	zpMZovXGi6NDCRHkXgLXqksX8JCyV4FB3bX2l67jGI/WKo9aSnjl/Ely7WmhViCH7TV8xN1jjNJW4
	NP9cJBxZWkvGlFNSJA7LMMZy0EM6ABGsIKMQROBWfpMX5aGqt8ZmPsVIvAN62D8TRLZyBhF3RJ86g
	TM6Vd7dvEuRDmSA7ww4ubPanYYXldz9s20qINlUQ2yOMo+/2VN4IERwem1RtotiIZJUdThdmpRKiA
	QjpDcJW3sKyWwYGVcr/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCi4-00000003d9D-1ULK;
	Sun, 06 Dec 2026 13:55:24 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCi0-00000003d5m-1qbo
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 13:55:23 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 883891477;
	Sun,  6 Dec 2026 05:55:16 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 567E63F632;
	Sun,  6 Dec 2026 05:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565319; bh=inTQ6eGh15JlqK5QvhYmUfzRjfSVnb9sLksVN/PILUc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=giQ3ZtEreAQ6oeKzjFtC1EVWvhA0t0jvtWkCUrxXVoeKN7oVs3NeZKJZ1Wt3RkVfe
	 7p1eFPy2GQRF/AsR05DCve1Jby0fa6HZiGyEP7ZcLL0KIhYIS4p7lzDX5ziGGvfWOf
	 pwHSHdzcCjkF3DKS+rxn4Tb6cJSr6ywwprBJRzp0=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Ricardo Koller <ricarkol@google.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 09/10] KVM: arm64: selftests: Add vgic_dist_reenable test
Date: Sun,  6 Dec 2026 13:53:53 +0000
Message-Id: <20261206135354.1519499-10-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206135354.1519499-1-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_055520_580287_B2BA19ED 
X-CRM114-Status: GOOD (  20.74  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a selftest checking that interrupts made pending while
GICD_CTLR.EnableGrp1 is clear are delivered once the distributor is
re-enabled. Covers a level SPI (KVM_IRQ_LINE), the virtual timer
(HW-mapped PPI), and an LPI (KVM_SIGNAL_MSI).

Signed-off-by: Jia He <justin.he@arm.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/arm64/vgic_dist_reenable.c  | 228 ++++++++++++++++++
 2 files changed, 229 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/arm64/vgic_dist_reenable.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 17a4256e9081..b51cdf07cb9c 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -194,6 +194,7 @@ TEST_GEN_PROGS_arm64 += arm64/set_id_regs
 TEST_GEN_PROGS_arm64 += arm64/smccc_filter
 TEST_GEN_PROGS_arm64 += arm64/stage2_block_transitions
 TEST_GEN_PROGS_arm64 += arm64/vcpu_width_config
+TEST_GEN_PROGS_arm64 += arm64/vgic_dist_reenable
 TEST_GEN_PROGS_arm64 += arm64/vgic_init
 TEST_GEN_PROGS_arm64 += arm64/vgic_irq
 TEST_GEN_PROGS_arm64 += arm64/vgic_its_save
diff --git a/tools/testing/selftests/kvm/arm64/vgic_dist_reenable.c b/tools/testing/selftests/kvm/arm64/vgic_dist_reenable.c
new file mode 100644
index 000000000000..c3a05cc9c007
--- /dev/null
+++ b/tools/testing/selftests/kvm/arm64/vgic_dist_reenable.c
@@ -0,0 +1,228 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * vgic_dist_reenable - check that interrupts made pending while the
+ * distributor is disabled are taken once the guest enables it again.
+ *
+ * Each interrupt becomes pending with GICD_CTLR.EnableGrp1 clear: a level SPI
+ * driven by userspace with KVM_IRQ_LINE, which stays high, the virtual timer,
+ * which is a HW-mapped PPI, and an LPI signalled with KVM_SIGNAL_MSI.
+ */
+#include <linux/sizes.h>
+#include "kvm_util.h"
+#include "processor.h"
+#include "arch_timer.h"
+#include "gic.h"
+#include "gic_v3.h"
+#include "gic_v3_its.h"
+#include "vgic.h"
+#include "ucall.h"
+
+#define SPI_ID		(MIN_SPI + 3)
+#define LPI_ID		8192
+#define WAIT_MS		100
+#define TEST_MEMSLOT	1
+
+enum { SYNC_SPI_RAISE = 1, SYNC_SPI_LOWER, SYNC_LPI };
+
+static unsigned int spi_irqs, timer_irqs, lpi_irqs;
+static u32 vtimer_irq;
+
+static struct {
+	gpa_t	device_table;
+	gpa_t	collection_table;
+	gpa_t	cmdq;
+	void	*cmdq_va;
+	gpa_t	itt;
+	gpa_t	prop_table;
+	gpa_t	pend_table;
+} its_data;
+
+static void guest_irq(struct ex_regs *regs)
+{
+	unsigned int intid = gic_get_and_ack_irq();
+
+	if (intid == IAR_SPURIOUS)
+		return;
+
+	if (intid == SPI_ID) {
+		/* Still high until userspace lowers it */
+		gic_irq_disable(SPI_ID);
+		WRITE_ONCE(spi_irqs, spi_irqs + 1);
+	} else if (intid == vtimer_irq) {
+		timer_set_ctl(VIRTUAL, CTL_IMASK);
+		WRITE_ONCE(timer_irqs, timer_irqs + 1);
+	} else if (intid == LPI_ID) {
+		WRITE_ONCE(lpi_irqs, lpi_irqs + 1);
+	} else {
+		GUEST_FAIL("unexpected IRQ %u", intid);
+	}
+	gic_set_eoi(intid);
+}
+
+static void dist_set(u32 ctlr)
+{
+	writel(ctlr, GICD_BASE_GVA + GICD_CTLR);
+	while (readl(GICD_BASE_GVA + GICD_CTLR) & GICD_CTLR_RWP)
+		cpu_relax();
+}
+
+static void spin_ms(unsigned int ms)
+{
+	u64 end = timer_get_cntct(VIRTUAL) + msec_to_cycles(ms);
+
+	while (timer_get_cntct(VIRTUAL) < end)
+		cpu_relax();
+}
+
+static void wait_for(unsigned int *count)
+{
+	u64 end = timer_get_cntct(VIRTUAL) + msec_to_cycles(WAIT_MS);
+
+	while (!READ_ONCE(*count) && timer_get_cntct(VIRTUAL) < end)
+		cpu_relax();
+}
+
+/* Map event 0 of device 0 to LPI_ID on vCPU 0 */
+static void guest_setup_lpi(void)
+{
+	gic_rdist_enable_lpis(its_data.prop_table, SZ_64K, its_data.pend_table);
+	its_init(its_data.collection_table, SZ_64K, its_data.device_table, SZ_64K,
+		 its_data.cmdq, SZ_64K);
+	its_send_mapc_cmd(its_data.cmdq_va, 0, 0, true);
+	its_send_mapd_cmd(its_data.cmdq_va, 0, its_data.itt, SZ_64K, true);
+	its_send_mapti_cmd(its_data.cmdq_va, 0, 0, 0, LPI_ID);
+	its_send_invall_cmd(its_data.cmdq_va, 0);
+	its_send_sync_cmd(its_data.cmdq_va, 0);
+}
+
+static void guest_code(void)
+{
+	u32 ctlr;
+
+	gic_init(GIC_V3, 1);
+	guest_setup_lpi();
+	ctlr = readl(GICD_BASE_GVA + GICD_CTLR);
+	gic_irq_enable(SPI_ID);
+	gic_irq_enable(vtimer_irq);
+
+	/* SPI: raised by userspace while the distributor is off */
+	local_irq_disable();
+	dist_set(0);
+	GUEST_SYNC(SYNC_SPI_RAISE);
+	dist_set(ctlr);
+	local_irq_enable();
+	wait_for(&spi_irqs);
+	GUEST_SYNC(SYNC_SPI_LOWER);
+
+	/* vtimer: expires while the distributor is off */
+	local_irq_disable();
+	dist_set(0);
+	timer_set_cval(VIRTUAL, timer_get_cntct(VIRTUAL) + msec_to_cycles(1));
+	timer_set_ctl(VIRTUAL, CTL_ENABLE);
+	while (!(timer_get_ctl(VIRTUAL) & CTL_ISTATUS))
+		cpu_relax();
+	/* Let the host observe the expiry before the distributor comes back */
+	spin_ms(5);
+	dist_set(ctlr);
+	local_irq_enable();
+	wait_for(&timer_irqs);
+
+	/* LPI: an MSI is sent while the distributor is off */
+	local_irq_disable();
+	dist_set(0);
+	GUEST_SYNC(SYNC_LPI);
+	dist_set(ctlr);
+	local_irq_enable();
+	wait_for(&lpi_irqs);
+
+	__GUEST_ASSERT(spi_irqs == 1 && timer_irqs == 1 && lpi_irqs == 1,
+		       "raised while the distributor was disabled: SPI %u IRQs, vtimer %u IRQs, LPI %u IRQs",
+		       spi_irqs, timer_irqs, lpi_irqs);
+
+	GUEST_DONE();
+}
+
+static void setup_its_data(struct kvm_vm *vm)
+{
+	size_t pages_64k = vm_calc_num_guest_pages(vm->mode, SZ_64K);
+	/* Device, collection and LPI property tables, command queue, ITT, LPI pending table */
+	size_t sz = 6 * SZ_64K;
+	gpa_t base = ((vm_compute_max_gfn(vm) + 1) * vm->page_size) - sz;
+	u8 *prop;
+
+	vm_override_mem_region(vm, MEM_REGION_TEST_EXTRA, VM_MEM_SRC_ANONYMOUS,
+			       base, TEST_MEMSLOT, sz / vm->page_size);
+
+	its_data.device_table = vm_phy_pages_alloc(vm, pages_64k, MEM_REGION_TEST_EXTRA);
+	its_data.collection_table = vm_phy_pages_alloc(vm, pages_64k, MEM_REGION_TEST_EXTRA);
+	its_data.cmdq = vm_phy_pages_alloc(vm, pages_64k, MEM_REGION_TEST_EXTRA);
+	virt_map(vm, its_data.cmdq, its_data.cmdq, pages_64k);
+	its_data.cmdq_va = (void *)its_data.cmdq;
+	its_data.itt = vm_phy_pages_alloc(vm, pages_64k, MEM_REGION_TEST_EXTRA);
+	its_data.prop_table = vm_phy_pages_alloc(vm, pages_64k, MEM_REGION_TEST_EXTRA);
+	its_data.pend_table = vm_phy_pages_alloc(vm, pages_64k, MEM_REGION_TEST_EXTRA);
+
+	prop = addr_gpa2hva(vm, its_data.prop_table);
+	prop[LPI_ID - 8192] = 0xa0 | LPI_PROP_GROUP1 | LPI_PROP_ENABLED;
+
+	sync_global_to_guest(vm, its_data);
+}
+
+static void signal_lpi(struct kvm_vm *vm)
+{
+	gpa_t db = GITS_BASE_GPA + GITS_TRANSLATER;
+	struct kvm_msi msi = {
+		.address_lo	= db,
+		.address_hi	= db >> 32,
+		.data		= 0,
+		.devid		= 0,
+		.flags		= KVM_MSI_VALID_DEVID,
+	};
+
+	/* 1 means the MSI was translated by the ITS */
+	TEST_ASSERT(__vm_ioctl(vm, KVM_SIGNAL_MSI, &msi) == 1,
+		    "KVM_SIGNAL_MSI failed");
+}
+
+int main(void)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct ucall uc;
+	int its_fd;
+
+	TEST_REQUIRE(kvm_supports_vgic_v3());
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	vm_init_descriptor_tables(vm);
+	vcpu_init_descriptor_tables(vcpu);
+	vm_install_exception_handler(vm, VECTOR_IRQ_CURRENT, guest_irq);
+	vtimer_irq = vcpu_get_vtimer_irq(vcpu);
+	sync_global_to_guest(vm, vtimer_irq);
+	its_fd = vgic_its_setup(vm);
+	setup_its_data(vm);
+
+	for (;;) {
+		vcpu_run(vcpu);
+		TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_MMIO);
+		switch (get_ucall(vcpu, &uc)) {
+		case UCALL_SYNC:
+			if (uc.args[1] == SYNC_LPI)
+				signal_lpi(vm);
+			else
+				kvm_arm_irq_line(vm, SPI_ID,
+						 uc.args[1] == SYNC_SPI_RAISE);
+			break;
+		case UCALL_ABORT:
+			REPORT_GUEST_ASSERT(uc);
+			break;
+		case UCALL_DONE:
+			pr_info("PASS: SPI, vtimer and LPI made pending while the distributor was disabled were delivered\n");
+			close(its_fd);
+			kvm_vm_free(vm);
+			return 0;
+		default:
+			TEST_FAIL("unexpected ucall %lu", uc.cmd);
+		}
+	}
+}
-- 
2.34.1


