Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320E3606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IppI5AG5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3U4NPL8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YsNi6pD2wLOvWQhY3m6BFoCOLmwgR+Dp9cdH4pvdr6w=; b=IppI5AG5QJBdL9
	ORPuaegGEHvqkodXn6IGkFFZt9dzrk39dSpqYMaLR39q9nnRTzEfi7O5QZwTUfnnIz3MD0n0ooaO2
	J38rBhRebs9kbXAHBQRwLRQoOMOdBMdCrRDQMhb6IHDGrb/s6T5xePkBGTD2XR7cdCblTosde+yMz
	61gLlb6YiEsEWmEpfDMFsXujboHTEakNfYgZZcZ6n8qIjO8/Q6rBZ3ZKw2zd6v6zOCW+vvqGm3NOu
	xrNoSJ892Qv6hrwYD2YI5x0B2lrcUxiTwK8WgGV/ApErd6xyLxXABIS1hDKdO7S5R7pk4Jk9QpB3P
	pRtuWhuxGv3GyEod83YA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4US-00000005Ivp-1deQ;
	Mon, 30 Nov 2026 16:44:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4Tk-00000005ISi-3iE0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:43:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A142942392;
	Mon, 30 Nov 2026 16:43:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 213D31F00896;
	Mon, 30 Nov 2026 16:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057028;
	bh=YsNi6pD2wLOvWQhY3m6BFoCOLmwgR+Dp9cdH4pvdr6w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=N3U4NPL8p6pEAh0Lr3OHsh53mOTMZm2EzbDMMZdzQi2y1HdFWOfZA8sXLARWUIAAl
	 ppbTlN83w4v2X66AS1lyGf3iOzJQr8G/Gii14Ow7p4p/1VVftAsFvWLGjB+0TanXev
	 0UfYuz6llS/t6/s5WjbtRdf88ohFZaKqtd+45j7XP7GtdkCiHUrimXxKr+8KfFIzRO
	 O999rgzmEjM1+s5Z+GOjl06KfS4NO5PY+jwxNTvo4+edDopYUFwa78Nt1JRuSQ6KhE
	 46+V4uh2Tt+ID3MWHH0zWI47uHXkblMBHAz8WTQSDuFpdBh/1UllxkB5wJd7oVB57H
	 wEsnmmQd8gRWw==
From: Mark Brown <broonie@kernel.org>
Date: Mon, 30 Nov 2026 16:35:52 +0000
Subject: [PATCH v22 11/16] KVM: selftests: arm64: Check invalid feature
 combination handling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-arm64-gcs-v22-11-80454edf47ea@kernel.org>
References: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
In-Reply-To: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Marc Zyngier <maz@kernel.org>, 
 Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Shuah Khan <shuah@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Leonardo Bras <leo.bras@arm.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
 Yao Yuan <yaoyuan@linux.alibaba.com>, linux-arm-kernel@lists.infradead.org, 
 linux-doc@vger.kernel.org, kvmarm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4046; i=broonie@kernel.org;
 h=from:subject:message-id; bh=exNI3wHn+TkxWuE6dfiHoo7A35/dEQ/c+jV2eU3kax0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5l7e3LMk58abMTLLj/u8PU7cpBJnIfP3JcqDoIOOS+
 Lzb9b4/OkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjARQ1WGv3IVN4zX1XBc4Fxb
 9n/Z8k+J2zgXPZNlfblps92TJ0+YZJIZGdZIn3ds+i3nNaXB9eTslp1clxuiDwS1K8evkP4ovnG
 ZCgcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In order to optimise fast paths KVM explicitly suppresses configurations
with S1PIE or S1POE but not TCR2, add coverage of this in the
set_id_regs test.

We have a list of invalid configurations, for each of them we try to run
a VM and fail the test if after running the VM any of the feature fields
involved are non-zero.  This will need revisiting if we start filtering
more complex combinations but is fine for now.

We do feature detection by validating that we can write the fields with
failing values.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 tools/testing/selftests/kvm/arm64/set_id_regs.c | 97 +++++++++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/set_id_regs.c b/tools/testing/selftests/kvm/arm64/set_id_regs.c
index 1d2cc25cb3f4..bea4dab7496c 100644
--- a/tools/testing/selftests/kvm/arm64/set_id_regs.c
+++ b/tools/testing/selftests/kvm/arm64/set_id_regs.c
@@ -916,6 +916,100 @@ static void test_idreg_frozen_after_failed_run(void)
 	ksft_test_result_pass("%s\n", __func__);
 }
 
+struct reg_ftr_val {
+	const char *name;
+	u64 reg;
+	u64 mask;
+	u64 val;
+};
+
+#define REG_FTR_VAL(r, f, v)					\
+	{ .name = #r "." #f,					\
+	  .reg = ARM64_SYS_REG(sys_reg_Op0(SYS_ ## r),		\
+			       sys_reg_Op1(SYS_ ## r),		\
+			       sys_reg_CRn(SYS_ ## r),		\
+			       sys_reg_CRm(SYS_ ## r),		\
+			       sys_reg_Op2(SYS_ ## r)),		\
+	  .mask = r ## _ ## f ## _MASK,				\
+	  .val = (r ## _ ## f ## _ ## v  << r ## _ ## f ## _SHIFT) }
+
+static const struct reg_ftr_val s1pie_no_tcr2[] = {
+	REG_FTR_VAL(ID_AA64MMFR3_EL1, TCRX, NI),
+	REG_FTR_VAL(ID_AA64MMFR3_EL1, S1PIE, IMP),
+	{ }
+};
+
+static const struct reg_ftr_val s1poe_no_tcr2[] = {
+	REG_FTR_VAL(ID_AA64MMFR3_EL1, TCRX, NI),
+	REG_FTR_VAL(ID_AA64MMFR3_EL1, S1POE, IMP),
+	{ }
+};
+
+struct ftr_config {
+	const char *name;
+	const struct reg_ftr_val *regs;
+};
+
+static const struct ftr_config invalid_configs[] = {
+	{ .name = "S1PIE without TCRX", .regs = s1pie_no_tcr2 },
+	{ .name = "S1POE without TCRX", .regs = s1poe_no_tcr2 },
+};
+
+static void test_invalid_config(const struct ftr_config *config)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	const struct reg_ftr_val *field;
+	u64 val;
+	bool pass = true;
+
+	vm = vm_create(1);
+	vm_enable_cap(vm, KVM_CAP_ARM_WRITABLE_IMP_ID_REGS, 0);
+	vcpu = vm_vcpu_add(vm, 0, guest_code);
+	kvm_arch_vm_finalize_vcpus(vm);
+
+	/*
+	 * If we don't manage to set any of the fields assume the
+	 * system does not support the feature and skip the test.
+	 */
+	for (field = config->regs; field->reg; field++) {
+		val = vcpu_get_reg(vcpu, field->reg);
+		val &= ~field->mask;
+		val |= field->val;
+		__vcpu_set_reg(vcpu, field->reg, val);
+
+		if (vcpu_get_reg(vcpu, field->reg) != val) {
+			ksft_print_msg("Test setup not supported\n");
+			ksft_test_result_skip("filter out %s\n", config->name);
+			goto out;
+		}
+	}
+
+	vcpu_run(vcpu);
+
+	for (field = config->regs; field->reg; field++) {
+		/* For now all invalid values reset to 0 */
+		val = vcpu_get_reg(vcpu, field->reg) & field->mask;
+		if (val) {
+			ksft_print_msg("%s is %lx not 0\n", field->name, val);
+			pass = false;
+		}
+	}
+
+	ksft_test_result(pass, "filter out %s\n",
+			 config->name);
+out:
+	kvm_vm_free(vm);
+}
+
+static void test_invalid_configs(void)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(invalid_configs); i++)
+		test_invalid_config(&invalid_configs[i]);
+}
+
 int main(void)
 {
 	struct kvm_vcpu *vcpu;
@@ -942,6 +1036,7 @@ int main(void)
 	ksft_print_header();
 
 	test_cnt = 4 + MPAM_IDREG_TEST + MTE_IDREG_TEST;
+	test_cnt += ARRAY_SIZE(invalid_configs);
 	for (i = 0; i < ARRAY_SIZE(test_regs); i++)
 		for (j = 0; test_regs[i].ftr_bits[j].type != FTR_END; j++)
 			test_cnt++;
@@ -962,5 +1057,7 @@ int main(void)
 
 	test_idreg_frozen_after_failed_run();
 
+	test_invalid_configs();
+
 	ksft_finished();
 }

-- 
2.47.3


