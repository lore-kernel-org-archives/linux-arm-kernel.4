Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F1D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pZZ4LQo1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnbNPPDe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NJyJHSw8b1VIJjIxeu73RYGD68nq9fhesr58616vktY=; b=pZZ4LQo1arAERAfDy9mNqHAT2W
	aaPrFw/xNuo3+Wr8VLfQSKXALdDWWUwMtqAmmAxKuzwfT8DhFvosg/Nv1v5E24lb6dzgfKj6yNNU5
	zNfx+TxdPk+lWIWnRQ7DCLb6vfaUmJrM1IltBs4javiZLQtDhzN70Wo3MMs7c30E2DriF/Y9e0yE+
	uK9bc/OqWIr/cOccgoKGSv+rbWmhnxzbJ2VmPRR4UWHYGq+wQJ+eGSTAYVsCeegc3nCaZ4fNSwFPY
	lxYzdWr0gdpbzNKwQoH0RnEqecHOc2mBy/3kNZlNTsdMQC2QVGRLJUTS18FC+jx4moPrbCGzLLuxo
	DQHGS5Dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0Q8-00000000m3X-2OWB;
	Fri, 11 Dec 2026 13:12:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0Q6-00000000m3F-29Nk
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:12:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CEFDC60DE7;
	Fri, 11 Dec 2026 13:12:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80B9B1F0092B;
	Fri, 11 Dec 2026 13:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994737;
	bh=NJyJHSw8b1VIJjIxeu73RYGD68nq9fhesr58616vktY=;
	h=From:To:Cc:Subject:Date;
	b=HnbNPPDe1ZC/w8i4RxX9u+uDEvNYI3B9YKo4jhVHuyLAwgsqC4JJrW42Z6ggrU5yi
	 p/acZriixAZ2DQ0pf8XOkPQYOGga2y3etd9BFyUHdBb3D+skVeF2zOLZHly4fCVtQt
	 XCsGiPHzsC2iFTTzbdJTvIEVfY+BjR3P7NSL9WqwKg2lcfEE1KMlVOe0uOL/BfdyZy
	 vKVWI1tM4rodLvzxMlHj27OO92SAcbf4bJ//bgFEMO/wWHq3wKniDF+Z4VkwUUT36F
	 D+sl/WZREP7pptfb3A4dgTHmf5gqqjPkurTKj11JSrpYSlLm+bZnIl/MFeGLg+mQsH
	 Ht3BFwkKHTjEw==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xc0Q3-0000000A7nX-1ThQ;
	Fri, 11 Dec 2026 13:12:15 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>
Subject: [PATCH] KVM: arm64: selftests: Don't test invalid values for NV's view of ID_AA64DFR0_EL1.DoubleLock
Date: Fri, 11 Dec 2026 13:12:12 +0000
Message-ID: <20261211131212.2774048-1-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since 49da9872a6a6f ("KVM: arm64: nv: Don't erroneously claim
FEAT_DoubleLock for NV VMs"), we accept userspace claiming that
FEAT_DoubleLock is implemented even if we don't support it with NV
(and blindly ignore the invalid value write).

As a result, set_id_regs fails at the very first hurdle, once more
proving that *nobody* runs these tests for real.

Nonetheless, and in anticipation of even more brokenness, let's
create differenciated check-lists for EL1 and EL2, and exclude
ID_AA64DFR0_EL1.DoubleLock from the EL2 list.

Similarly, ID_DFR0_EL1 is dropped from the EL2 testing, as we are
not in the parallel universe where AArch32 and NV actually coexist.

Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 .../testing/selftests/kvm/arm64/set_id_regs.c | 49 ++++++++++++++++---
 1 file changed, 43 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/kvm/arm64/set_id_regs.c b/tools/testing/selftests/kvm/arm64/set_id_regs.c
index 1d2cc25cb3f4c..2d153c8e251ed 100644
--- a/tools/testing/selftests/kvm/arm64/set_id_regs.c
+++ b/tools/testing/selftests/kvm/arm64/set_id_regs.c
@@ -84,6 +84,17 @@ static const struct reg_ftr_bits ftr_id_aa64dfr0_el1[] = {
 	REG_FTR_END,
 };
 
+/*
+ * The NV handling of this register accepts an invalid value for
+ * DoubleLock, as per 49da9872a6a6fa. Don't test this field.
+ */
+static const struct reg_ftr_bits ftr_id_aa64dfr0_el1_nv[] = {
+	REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64DFR0_EL1, WRPs, 0),
+	S_REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64DFR0_EL1, PMUVer, 0),
+	REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64DFR0_EL1, DebugVer, ID_AA64DFR0_EL1_DebugVer_IMP),
+	REG_FTR_END,
+};
+
 static const struct reg_ftr_bits ftr_id_dfr0_el1[] = {
 	S_REG_FTR_BITS(FTR_LOWER_SAFE, ID_DFR0_EL1, PerfMon, ID_DFR0_EL1_PerfMon_PMUv3),
 	REG_FTR_BITS(FTR_LOWER_SAFE, ID_DFR0_EL1, CopDbg, ID_DFR0_EL1_CopDbg_Armv8),
@@ -232,7 +243,7 @@ static const struct reg_ftr_bits ftr_id_aa64zfr0_el1[] = {
 		.ftr_bits = &((table)[0]),	\
 	}
 
-static struct test_feature_reg test_regs[] = {
+static struct test_feature_reg test_regs_el1[] = {
 	TEST_REG(SYS_ID_AA64DFR0_EL1, ftr_id_aa64dfr0_el1),
 	TEST_REG(SYS_ID_DFR0_EL1, ftr_id_dfr0_el1),
 	TEST_REG(SYS_ID_AA64ISAR0_EL1, ftr_id_aa64isar0_el1),
@@ -248,6 +259,24 @@ static struct test_feature_reg test_regs[] = {
 	TEST_REG(SYS_ID_AA64ZFR0_EL1, ftr_id_aa64zfr0_el1),
 };
 
+static struct test_feature_reg test_regs_el2[] = {
+	TEST_REG(SYS_ID_AA64DFR0_EL1, ftr_id_aa64dfr0_el1_nv),
+	TEST_REG(SYS_ID_AA64ISAR0_EL1, ftr_id_aa64isar0_el1),
+	TEST_REG(SYS_ID_AA64ISAR1_EL1, ftr_id_aa64isar1_el1),
+	TEST_REG(SYS_ID_AA64ISAR2_EL1, ftr_id_aa64isar2_el1),
+	TEST_REG(SYS_ID_AA64ISAR3_EL1, ftr_id_aa64isar3_el1),
+	TEST_REG(SYS_ID_AA64PFR0_EL1, ftr_id_aa64pfr0_el1),
+	TEST_REG(SYS_ID_AA64PFR1_EL1, ftr_id_aa64pfr1_el1),
+	TEST_REG(SYS_ID_AA64MMFR0_EL1, ftr_id_aa64mmfr0_el1),
+	TEST_REG(SYS_ID_AA64MMFR1_EL1, ftr_id_aa64mmfr1_el1),
+	TEST_REG(SYS_ID_AA64MMFR2_EL1, ftr_id_aa64mmfr2_el1),
+	TEST_REG(SYS_ID_AA64MMFR3_EL1, ftr_id_aa64mmfr3_el1),
+	TEST_REG(SYS_ID_AA64ZFR0_EL1, ftr_id_aa64zfr0_el1),
+};
+
+static struct test_feature_reg *test_regs;
+static int nregs;
+
 #define GUEST_REG_SYNC(id) GUEST_SYNC_ARGS(0, id, read_sysreg_s(id), 0, 0);
 
 static void guest_code(void)
@@ -457,7 +486,7 @@ static void test_vm_ftr_id_regs(struct kvm_vcpu *vcpu, bool aarch64_only)
 	memset(range.reserved, 0, sizeof(range.reserved));
 	vm_ioctl(vcpu->vm, KVM_ARM_GET_REG_WRITABLE_MASKS, &range);
 
-	for (int i = 0; i < ARRAY_SIZE(test_regs); i++) {
+	for (int i = 0; i < nregs; i++) {
 		const struct reg_ftr_bits *ftr_bits = test_regs[i].ftr_bits;
 		u32 reg_id = test_regs[i].reg;
 		u64 reg = KVM_ARM64_SYS_REG(reg_id);
@@ -649,7 +678,7 @@ static u64 reset_mutable_bits(u32 id, u64 val)
 {
 	struct test_feature_reg *reg = NULL;
 
-	for (int i = 0; i < ARRAY_SIZE(test_regs); i++) {
+	for (int i = 0; i < nregs; i++) {
 		if (test_regs[i].reg == id) {
 			reg = &test_regs[i];
 			break;
@@ -791,7 +820,7 @@ static void test_reset_preserves_id_regs(struct kvm_vcpu *vcpu)
 	 */
 	aarch64_vcpu_setup(vcpu, NULL);
 
-	for (int i = 0; i < ARRAY_SIZE(test_regs); i++)
+	for (int i = 0; i < nregs; i++)
 		test_assert_id_reg_unchanged(vcpu, test_regs[i].reg);
 
 	test_assert_id_reg_unchanged(vcpu, SYS_MPIDR_EL1);
@@ -855,7 +884,7 @@ static void test_idreg_frozen_after_failed_run(void)
 	 * finalization, so that a rejection means the registers are final
 	 * rather than the value being invalid.
 	 */
-	for (int i = 0; i < ARRAY_SIZE(test_regs); i++) {
+	for (int i = 0; i < nregs; i++) {
 		const struct reg_ftr_bits *ftr_bits = test_regs[i].ftr_bits;
 		u32 reg_id = test_regs[i].reg;
 		u64 reg = KVM_ARM64_SYS_REG(reg_id);
@@ -934,6 +963,14 @@ int main(void)
 	vcpu = vm_vcpu_add(vm, 0, guest_code);
 	kvm_arch_vm_finalize_vcpus(vm);
 
+	if (vm_supports_el2(vm)) {
+		test_regs = test_regs_el2;
+		nregs = ARRAY_SIZE(test_regs_el2);
+	} else {
+		test_regs = test_regs_el1;
+		nregs = ARRAY_SIZE(test_regs_el1);
+	}
+
 	/* Check for AARCH64 only system */
 	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ID_AA64PFR0_EL1));
 	el0 = FIELD_GET(ID_AA64PFR0_EL1_EL0, val);
@@ -942,7 +979,7 @@ int main(void)
 	ksft_print_header();
 
 	test_cnt = 4 + MPAM_IDREG_TEST + MTE_IDREG_TEST;
-	for (i = 0; i < ARRAY_SIZE(test_regs); i++)
+	for (i = 0; i < nregs; i++)
 		for (j = 0; test_regs[i].ftr_bits[j].type != FTR_END; j++)
 			test_cnt++;
 
-- 
2.47.3


