Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E6D7606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 02:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EBSwB2YX;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SCLx8g4E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Fxt0Qs2gr+1V24mo/x71I2X19TBTwbjRe7OQUXnmI5A=; b=EBSwB2YXFvnd+A
	0OwGwYlRoQ1o3mJbl5nXk71qLxqU/zVqXn6yb6f+q+v+3g3RpbSUs1Itcax9qyNKxP4lGse16ayuv
	tpsSt894TuZsBaT/EBKBHD/6+zyy2L2uypjzM0oMzyYsaMUYEFbosKjioCyCNq9EfQI/lEUr4RRzO
	p/E/fprAIiIlfhDJhgmaGBr2BOgAx3EEpBtEhpdi+bKPXwUuZae9sCHrwl8VjR3rKoraOmmk1y+Yf
	4Ipl5sFZVQ/niWcExTpmJhK5+KTYV9857keok2y7PnLFEVR5w2Et2Q+3Vki7SgWnJGhiwhOpEisZ5
	DTzlieA9RGnQwqM12vXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0Bu-00000001Rxj-1spT;
	Mon, 28 Dec 2026 02:10:26 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0Bo-00000001RwE-461v
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 02:10:22 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 452CA143D;
	Sun, 27 Dec 2026 18:10:17 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.197.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id DF5CB3F85F;
	Sun, 27 Dec 2026 18:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798423819; bh=rEv9j+b0bG/ldxvGlNbelua4EOboWVTT8P/ApGnYMnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SCLx8g4EGMLq79N6c6rewG0gSxzNsa+i7q/WtNHTEYa/PCKvLgRFXewLzY05XMtgy
	 5qjmlCj2fAP9mkhtm+LmAAG3YMZCjbzr484bvomeoJO3ZFC3LHhRqDcobz8hixl4et
	 2D3+mKfZUmeIJ55gkQN21XQAceoHZD5myFDiGFQM=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	WeiLin.Chang@arm.com,
	Jia He <justin.he@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] KVM: selftests: arm64: Test nested GICv3 ELRSR/EISR/MISR emulation
Date: Mon, 28 Dec 2026 02:09:45 +0000
Message-Id: <20261228020945.1175235-3-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228020945.1175235-1-justin.he@arm.com>
References: <20261228020945.1175235-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_181021_107384_2663E623 
X-CRM114-Status: GOOD (  18.40  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test how KVM reports invalid LRs with a pending EOI. They must appear
in ICH_EISR_EL2 and stay out of ICH_ELRSR_EL2 without counting as
valid interrupts for underflow.

Each LR gets its own SPI vINTID in [32, 47]. When HW is set, LR bit 41
is pINTID[9] instead of EOI, so testing HW=1 with bit 41 clear and set
uses two SPI ranges: [32, 47] and [544, 559]. Configure the vGICv3 with
576 interrupts to cover 559 while meeting the 32-interrupt alignment
requirement.

Signed-off-by: Jia He <justin.he@arm.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/arm64/vgic_v3_nested_mi.c   | 251 ++++++++++++++++++
 2 files changed, 252 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c..194c31363cc9 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -198,6 +198,7 @@ TEST_GEN_PROGS_arm64 += arm64/vgic_init
 TEST_GEN_PROGS_arm64 += arm64/vgic_irq
 TEST_GEN_PROGS_arm64 += arm64/vgic_its_save
 TEST_GEN_PROGS_arm64 += arm64/vgic_lpi_stress
+TEST_GEN_PROGS_arm64 += arm64/vgic_v3_nested_mi
 TEST_GEN_PROGS_arm64 += arm64/vgic_v5
 TEST_GEN_PROGS_arm64 += arm64/vpmu_counter_access
 TEST_GEN_PROGS_arm64 += arm64/no-vgic
diff --git a/tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c b/tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c
new file mode 100644
index 000000000000..47f99cd44bbf
--- /dev/null
+++ b/tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c
@@ -0,0 +1,251 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Check nested GICv3 list register and maintenance interrupt status. */
+#include "kvm_util.h"
+#include "gic.h"
+#include "processor.h"
+#include "test_util.h"
+#include "ucall.h"
+#include "vgic.h"
+
+#include <asm/sysreg.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+
+#define MAX_LRS			16
+#define HCR_IE_MASK		GENMASK_ULL(7, 1)
+#define VMCR_GROUPS		(ICH_VMCR_EL2_VENG0 | ICH_VMCR_EL2_VENG1)
+
+#define LOW_PINTID_BASE		MIN_SPI
+#define HIGH_PINTID_BASE	(MIN_SPI + BIT(9))
+#define NR_IRQS			576
+#define NR_ENCODINGS		14
+
+static u64 make_lr(unsigned int slot, u8 state, bool eoi)
+{
+	u64 lr = FIELD_PREP(ICH_LR_STATE, state) | (MIN_SPI + slot);
+
+	return eoi ? (lr | ICH_LR_EOI) : lr;
+}
+
+static u64 make_hw_lr(unsigned int slot, u8 state, u32 pintid_base)
+{
+	u32 pintid = pintid_base + slot;
+
+	return FIELD_PREP(ICH_LR_STATE, state) | ICH_LR_HW |
+	       FIELD_PREP(ICH_LR_PHYS_ID_MASK, pintid) | (MIN_SPI + slot);
+}
+
+static void program_lrs(const u64 *lrs, unsigned int nr_lr)
+{
+#define WRITE_LR(n)							\
+	do {								\
+		if (nr_lr > (n))					\
+			write_sysreg_s(lrs[n], SYS_ICH_LR##n##_EL2);	\
+	} while (0)
+
+	WRITE_LR(0);
+	WRITE_LR(1);
+	WRITE_LR(2);
+	WRITE_LR(3);
+	WRITE_LR(4);
+	WRITE_LR(5);
+	WRITE_LR(6);
+	WRITE_LR(7);
+	WRITE_LR(8);
+	WRITE_LR(9);
+	WRITE_LR(10);
+	WRITE_LR(11);
+	WRITE_LR(12);
+	WRITE_LR(13);
+	WRITE_LR(14);
+	WRITE_LR(15);
+#undef WRITE_LR
+	isb();
+}
+
+static void check_state(const u64 *lrs, unsigned int nr_lr, u64 hcr, u64 vmcr)
+{
+	u64 eisr = 0, elrsr = 0, misr = 0;
+	u64 actual_eisr, actual_elrsr, actual_misr;
+	unsigned int valid = 0;
+	bool pending = false;
+
+	write_sysreg_s(vmcr, SYS_ICH_VMCR_EL2);
+	write_sysreg_s(hcr, SYS_ICH_HCR_EL2);
+	isb();
+
+	for (unsigned int i = 0; i < nr_lr; i++) {
+		u64 lr = lrs[i];
+
+		if (lr & ICH_LR_STATE) {
+			valid++;
+			pending |= (lr & ICH_LR_STATE) == ICH_LR_PENDING_BIT;
+			continue;
+		}
+		if (!(lr & ICH_LR_HW) && (lr & ICH_LR_EOI))
+			eisr |= BIT_ULL(i);
+		if ((lr & ICH_LR_HW) || !(lr & ICH_LR_EOI))
+			elrsr |= BIT_ULL(i);
+	}
+
+	if (eisr)
+		misr |= ICH_MISR_EL2_EOI;
+	if ((hcr & ICH_HCR_EL2_UIE) && valid <= 1)
+		misr |= ICH_MISR_EL2_U;
+	if ((hcr & ICH_HCR_EL2_LRENPIE) &&
+	    FIELD_GET(ICH_HCR_EL2_EOIcount_MASK, hcr))
+		misr |= ICH_MISR_EL2_LRENP;
+	if ((hcr & ICH_HCR_EL2_NPIE) && !pending)
+		misr |= ICH_MISR_EL2_NP;
+	if ((hcr & ICH_HCR_EL2_VGrp0EIE) && (vmcr & ICH_VMCR_EL2_VENG0))
+		misr |= ICH_MISR_EL2_VGrp0E;
+	if ((hcr & ICH_HCR_EL2_VGrp0DIE) && !(vmcr & ICH_VMCR_EL2_VENG0))
+		misr |= ICH_MISR_EL2_VGrp0D;
+	if ((hcr & ICH_HCR_EL2_VGrp1EIE) && (vmcr & ICH_VMCR_EL2_VENG1))
+		misr |= ICH_MISR_EL2_VGrp1E;
+	if ((hcr & ICH_HCR_EL2_VGrp1DIE) && !(vmcr & ICH_VMCR_EL2_VENG1))
+		misr |= ICH_MISR_EL2_VGrp1D;
+
+	actual_eisr = read_sysreg_s(SYS_ICH_EISR_EL2);
+	actual_elrsr = read_sysreg_s(SYS_ICH_ELRSR_EL2);
+	actual_misr = read_sysreg_s(SYS_ICH_MISR_EL2);
+
+	GUEST_ASSERT_EQ(actual_eisr, eisr);
+	GUEST_ASSERT_EQ(actual_elrsr, elrsr);
+	GUEST_ASSERT_EQ(actual_misr, misr);
+}
+
+static void check_single_lr(u64 *lrs, unsigned int nr_lr,
+			    unsigned int slot, u64 lr)
+{
+	lrs[slot] = lr;
+	program_lrs(lrs, nr_lr);
+	check_state(lrs, nr_lr, 0, 0);
+	check_state(lrs, nr_lr, HCR_IE_MASK | ICH_HCR_EL2_En, VMCR_GROUPS);
+}
+
+static void test_matrix(const u64 *lrs, unsigned int nr_lr)
+{
+	program_lrs(lrs, nr_lr);
+	for (unsigned int vmcr = 0; vmcr <= VMCR_GROUPS; vmcr++) {
+		for (unsigned int count = 0; count < 2; count++) {
+			for (unsigned int en = 0; en < 2; en++) {
+				u64 base = FIELD_PREP(ICH_HCR_EL2_EOIcount_MASK, count) |
+					   (en ? ICH_HCR_EL2_En : 0);
+
+				for (unsigned int ie = 0; ie <= FIELD_MAX(HCR_IE_MASK); ie++)
+					check_state(lrs, nr_lr,
+						    base | FIELD_PREP(HCR_IE_MASK, ie),
+						    vmcr);
+			}
+		}
+	}
+}
+
+static void guest_code(void)
+{
+	static u64 encodings[MAX_LRS][NR_ENCODINGS];
+	u64 lrs[MAX_LRS] = {};
+	unsigned int nr_lr;
+
+	GUEST_ASSERT_EQ(get_current_el(), 2);
+	local_irq_disable();
+	nr_lr = FIELD_GET(ICH_VTR_EL2_ListRegs_MASK, read_sysreg_s(SYS_ICH_VTR_EL2)) + 1;
+	GUEST_ASSERT(nr_lr <= MAX_LRS);
+
+	for (unsigned int i = 0; i < nr_lr; i++) {
+		unsigned int n = 0;
+
+		for (u8 state = 0b00; state <= 0b11; state++) {
+			encodings[i][n++] = make_lr(i, state, false);
+			encodings[i][n++] = make_lr(i, state, true);
+		}
+
+		/* HW=1, State=0b11 is architecturally invalid. */
+		for (u8 state = 0b00; state <= 0b10; state++) {
+			encodings[i][n++] = make_hw_lr(i, state, LOW_PINTID_BASE);
+			encodings[i][n++] = make_hw_lr(i, state, HIGH_PINTID_BASE);
+		}
+
+		GUEST_ASSERT_EQ(n, NR_ENCODINGS);
+		for (unsigned int j = 0; j < n; j++)
+			check_single_lr(lrs, nr_lr, i, encodings[i][j]);
+		lrs[i] = 0;
+	}
+
+	/* All LRs clear, then no empty LR with zero, one and two valid LRs. */
+	test_matrix(lrs, nr_lr);
+	for (unsigned int i = 0; i < nr_lr; i++)
+		lrs[i] = make_lr(i, 0b00, true);
+	test_matrix(lrs, nr_lr);
+	for (u8 state = 0b01; state <= 0b11; state++) {
+		lrs[0] = make_lr(0, state, false);
+		test_matrix(lrs, nr_lr);
+	}
+	if (nr_lr >= 2) {
+		lrs[0] = make_lr(0, 0b10, false);
+		lrs[nr_lr - 1] = make_hw_lr(nr_lr - 1, 0b01, LOW_PINTID_BASE);
+		test_matrix(lrs, nr_lr);
+		check_single_lr(lrs, nr_lr, 0, make_lr(0, 0b11, false));
+		check_single_lr(lrs, nr_lr, nr_lr - 1,
+				make_hw_lr(nr_lr - 1, 0b00, HIGH_PINTID_BASE));
+		lrs[0] = make_lr(0, 0b10, false);
+	}
+
+	/* With three or more LRs, split invalid entries between EISR and ELRSR. */
+	lrs[nr_lr - 1] = 0;
+	program_lrs(lrs, nr_lr);
+	for (unsigned int count = 0; count <= FIELD_MAX(ICH_HCR_EL2_EOIcount_MASK); count++)
+		check_state(lrs, nr_lr, ICH_HCR_EL2_UIE | ICH_HCR_EL2_LRENPIE |
+			    FIELD_PREP(ICH_HCR_EL2_EOIcount_MASK, count), 0);
+
+	/* Rotate the encodings across the LRs. */
+	for (unsigned int base = 0; base < NR_ENCODINGS; base++) {
+		u64 count = FIELD_PREP(ICH_HCR_EL2_EOIcount_MASK, base & 1);
+		u64 vmcr = (base >> 1) & VMCR_GROUPS;
+
+		for (unsigned int i = 0; i < nr_lr; i++)
+			lrs[i] = encodings[i][(base + i) % NR_ENCODINGS];
+		program_lrs(lrs, nr_lr);
+		for (unsigned int ie = 0; ie <= FIELD_MAX(HCR_IE_MASK); ie++)
+			check_state(lrs, nr_lr, count | FIELD_PREP(HCR_IE_MASK, ie), vmcr);
+	}
+
+	write_sysreg_s(0, SYS_ICH_HCR_EL2);
+	isb();
+	GUEST_DONE();
+}
+
+int main(void)
+{
+	struct kvm_vcpu_init init;
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct ucall uc;
+	int gic_fd;
+	u64 cmd;
+
+	ksft_print_header();
+	TEST_REQUIRE(test_supports_el2());
+	test_disable_default_vgic();
+
+	vm = vm_create(1);
+	kvm_get_default_vcpu_target(vm, &init);
+	init.features[0] |= BIT(KVM_ARM_VCPU_HAS_EL2);
+	vcpu = aarch64_vcpu_add(vm, 0, &init, guest_code);
+	gic_fd = vgic_v3_setup(vm, 1, NR_IRQS);
+	TEST_ASSERT(gic_fd >= 0, "Failed to create VGICv3");
+	vm_init_descriptor_tables(vm);
+	vcpu_init_descriptor_tables(vcpu);
+	ksft_set_plan(1);
+
+	vcpu_run(vcpu);
+	cmd = get_ucall(vcpu, &uc);
+	if (cmd == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(cmd, UCALL_DONE);
+	close(gic_fd);
+	kvm_vm_free(vm);
+	ksft_test_result_pass("Nested GICv3 ELRSR, EISR and MISR\n");
+	ksft_finished();
+}
-- 
2.34.1


