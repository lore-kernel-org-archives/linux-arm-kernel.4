Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64495606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 07:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NGUvSM6m;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlUrSR0B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CqYDTf+MHSGGE354uAa/aLTxaRNUZlhEGH4uk9uz6J8=; b=NGUvSM6m2vRBVW
	ZMiK+5Aoqo3YjZU6hYvST/ogYQmq01rDNN+anAxIFdzPRo6TKVG2yEQykJ8Xj9FCnsMkvkz2GJfHL
	DQYKxYg7Ny0sL4xWC5+mgyMNcQ6ygnGf4xTrkDDmQUL+i1VfsVHc3VqU08xtjUr13XnFOJ8Y7IOhm
	7XJ5dcL8TrZA3YueSNXyger5Nh4n7cHGhH7VUoekmHtUA1rFIwrxeYL0OJykTGfT3ZvnEqmSVRppR
	2D8kuMzufD6Vo2Txnt0Nxcx8PguIjRd3NZ72fZvK1a2OYLgtHTCNhhVNRWSwdB9uLSjBe/5dC6w+a
	Dn1/GeovMtnwXus775lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtI6-00000002C3M-06Sm;
	Sat, 02 Jan 2027 07:12:38 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtI3-00000002C0m-1mOl
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 07:12:36 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so83251455e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 23:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873953; x=1799478753; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CqYDTf+MHSGGE354uAa/aLTxaRNUZlhEGH4uk9uz6J8=;
        b=WlUrSR0B6liy3YBp676DMik7rsecLw0xGgN4ZJyNB9cmPXda77Hxe+8xX0rzS7pbFG
         AKV+M6uHnwxljSJqqbJqve4OrQ3Mx0cXc9W9ETDqWDcl9VlzUKD0CkKQbqlYZDPjf50W
         g2NElx/CZzfq8S5UJlJiUhL/KHlDfZ29wUPdLogCu3DycXe/toc2SHxgXf3ODmnGEJN0
         bHy/QaoVrVFoK+JnxgsHy0yuMr5fjhSwpWkHhwDkbb4UF294J+TR1R7KVb8dCOP2ZRjI
         sxYe/KP587m8zpNq3SFeJuTMV382NQtjiJDot1HJ1njK1Ymzn+auQYrKzflAAMV5EyyR
         wi3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873953; x=1799478753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CqYDTf+MHSGGE354uAa/aLTxaRNUZlhEGH4uk9uz6J8=;
        b=YFw08i5qjoe66l+TXv8pj+pSdrOLomYZAn1LdCapV2yTQNfYa/Pl6ZNavREholh7Up
         fK/TJEtFidzwTS6FMhLj93uIypBr34Aky0k01e2gPkfCNfjUdn//nWpcGJ+YfQHUcZLI
         g0OJJm0VjyxNDf9/qSmnDrfVEjYD6aFgliaogafuk9YSANDrCR3fO+fuM+x6ZsLn9Jm8
         TRR5xqwJ1lSTF+My+uCKfbUbrY8kPxfiulerh8E4Ef0r5YRR22gnHLN3XGSIDNGSJKoT
         okFnrINBWbRBLWTpmYSr9Y9eVDyBR4PRKXo4mBSOt7z6GxMvnGTQGIMmK2qJwRsR5IZ7
         zURg==
X-Gm-Message-State: AB4q+uFhhOdGiNCwhIplLF79bkaphaMcsg1rxpCXurMAyK2v5FfT7Z3g
	oXeOlA+Y8CdfXdFc8KywVMUeHiKmtbdzMWW/Pn3Q5nGTB1ccWlyAHHXd2t9aWqbJ2Nw=
X-Gm-Gg: AZFdTZcYW14CRvKA3tgv11U1gWmQXiu22jBLNAVQtccOc5YXWNG8CRKf7F08Ek7bO6y
	QYWhEZJUnu+z0WN0DxdNUXVLNznRoR4I5Mar+OVsIcuPbVxAw9BFSHQl7RGZrt29kDT59J522tf
	he80AH2b43E9EnqRm/rj4H1qZHFsXL7d8RIn5k4KZqngtxi36NQy8/g5XzJcya1SNccRGVS7dQq
	ZJlfwIMdBUEZsWonxNZ8dLPvY54SI4wHuGdQGY1GYwlcgioevXstyrNDU/Pf8xpDSpZxbi2VGt+
	EYnuyE0MMlrYi1rthiRZviT4YweO9YvVfDCoJdBbW5+vlPOrtqE//TxlnIHtMthCyubXKkZJ6yk
	IvzKD+kZEShEAKsRDAzcYtrEXw02oDJ86HCnDgpMZnjHRkbTaA6+EjsFNSaor4pUTK63heGNvuf
	PRx5DBvqr/juNPWMp9X2dBqIjekHRgCETqQZeS6QkHu9H8zrz0vCRt13xY/sVD5lpLvERJVXX+z
	J/dD/9bmY7iEQKl88HmRrP2/qX3U9/nJ1uav/qKOFcDwMNqdSehjwwNxwK3CE/cd3h+5WrhEWrk
	k6K3qtj3KgOwD3JQfLEIlBPajat/fWorh2kqxeMEWYMc+Rl9utllQd2UC+g/VnS3vl8CQk/joSS
	Nmn8m9vhNeOhTZ1Y=
X-Received: by 2002:a05:600c:3111:b0:4bf:4458:fe7f with SMTP id 5b1f17b1804b1-4bf4459027dmr141531725e9.3.1798873953435;
        Fri, 01 Jan 2027 23:12:33 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm728456775e9.0.2027.01.01.23.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:12:32 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 4/4] KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead
Date: Sat,  2 Jan 2027 12:11:58 +0500
Message-ID: <20270102071158.347246-5-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102071158.347246-1-haseebashraf091@gmail.com>
References: <20270102071158.347246-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_231235_504181_43FF951C 
X-CRM114-Status: GOOD (  22.43  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

CVAL is compared with the counter as an unsigned 64-bit value, so a
deadline is not met before the counter reaches it, however far away it
is. AmpereOne erratum AC04_CPU_14 inverts the condition when CVAL is
2^63 or more counts ahead, so that, for example, an all-ones CVAL fires
at once.

Program enabled, unmasked timers just below and above 2^63 counts ahead
and at all ones, with the counter at 0 and at 2^55. Check that CVAL
reads back, that ISTATUS stays clear, and that no interrupt is taken
when the vCPU is migrated to another physical CPU and reloaded. The
condition is evaluated as soon as the timer is enabled, so the test
does not wait.

When the host supports NV, the selftest library runs the guest at EL2,
so this also covers the timers of a guest hypervisor.

The test is skipped if CVAL reads back narrower than 64 bits, which the
architecture permits for a counter that is narrower.

Also run it in a VM whose counter offsets are set to zero with
KVM_ARM_SET_COUNTER_OFFSET, as AC04_CPU_14 has code of its own for that
case. The virtual counter offset is not zero by default.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 .../kvm/arm64/arch_timer_edge_cases.c         | 114 ++++++++++++++++--
 1 file changed, 107 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
index d46799f..6d9fb71 100644
--- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
+++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
@@ -605,6 +605,73 @@ static void test_set_cnt_after_tval_max(enum arch_timer timer, irq_wait_method_t
 	local_irq_enable();
 }
 
+/* Enable the timer with 'cval', which must not be met, and check it holds */
+static void check_cval_unmet(enum arch_timer timer, u64 cval)
+{
+	set_cval_irq(timer, cval, CTL_ENABLE);
+	isb();
+	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+	GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+
+	/*
+	 * Exit and reload the timer on another physical CPU. A HW timer that
+	 * wrongly fired is injected on the way back, and taken as soon as IRQs
+	 * are unmasked.
+	 */
+	local_irq_enable();
+	userspace_migrate_vcpu();
+	isb();
+	assert_irqs_handled(0);
+	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+	GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+	timer_set_ctl(timer, CTL_IMASK);
+}
+
+/*
+ * CVAL is compared with the counter as an unsigned 64-bit value, so a
+ * deadline is not met before the counter reaches it, however far away it
+ * is. Some HW (AmpereOne AC04_CPU_14) inverts the condition when CVAL is
+ * 2^63 or more counts ahead. That is visible as soon as the timer is
+ * enabled, so nothing needs to wait here.
+ */
+static void check_far_ahead(enum arch_timer timer)
+{
+	u64 margin = msec_to_cycles(1000);
+	u64 cnt;
+
+	/* CVAL may be narrower than 64 bits if the counter is: nothing to test */
+	timer_set_cval(timer, UINT64_MAX);
+	if (timer_get_cval(timer) != UINT64_MAX)
+		return;
+
+	/* Just below 2^63 counts ahead */
+	local_irq_disable();
+	cnt = timer_get_cntct(timer);
+	check_cval_unmet(timer, cnt + BIT_ULL(63) - margin);
+
+	/* Just above */
+	local_irq_disable();
+	cnt = timer_get_cntct(timer);
+	check_cval_unmet(timer, cnt + BIT_ULL(63) + margin);
+
+	/* All ones */
+	local_irq_disable();
+	check_cval_unmet(timer, UINT64_MAX);
+}
+
+static void test_timers_far_ahead(enum arch_timer timer)
+{
+	/* Valid counter values for any counter width */
+	u64 cnts[] = { 0, BIT_ULL(55) };
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cnts); i++) {
+		local_irq_disable();
+		reset_timer_state(timer, cnts[i]);
+		check_far_ahead(timer);
+	}
+}
+
 /* Test timers set for: cval = now + TVAL_MAX + wait_ms / 2 */
 static void test_timers_above_tval_max(enum arch_timer timer)
 {
@@ -831,6 +898,7 @@ static void guest_run_iteration(enum arch_timer timer)
 	test_timers_sanity_checks(timer);
 
 	test_timers_past_counter_wrap(timer);
+	test_timers_far_ahead(timer);
 	test_timers_above_tval_max(timer);
 	test_timers_in_the_past(timer);
 
@@ -844,10 +912,8 @@ static void guest_run_iteration(enum arch_timer timer)
 	test_timer_control_masks(timer);
 }
 
-static void guest_code(enum arch_timer timer)
+static void guest_init(void)
 {
-	int i;
-
 	local_irq_disable();
 
 	gic_init(GIC_V3, 1);
@@ -858,6 +924,13 @@ static void guest_code(enum arch_timer timer)
 	gic_irq_enable(vtimer_irq);
 	gic_irq_enable(ptimer_irq);
 	local_irq_enable();
+}
+
+static void guest_code(enum arch_timer timer)
+{
+	int i;
+
+	guest_init();
 
 	for (i = 0; i < test_args.iterations; i++) {
 		GUEST_SYNC(i);
@@ -868,6 +941,15 @@ static void guest_code(enum arch_timer timer)
 	GUEST_DONE();
 }
 
+/* AC04_CPU_14 has code of its own for a zero counter offset */
+static void guest_code_zero_offset(enum arch_timer timer)
+{
+	guest_init();
+
+	check_far_ahead(timer);
+	GUEST_DONE();
+}
+
 static cpu_set_t default_cpuset;
 
 static u32 next_pcpu(void)
@@ -958,9 +1040,9 @@ static void test_init_timer_irq(struct kvm_vm *vm, struct kvm_vcpu *vcpu)
 }
 
 static void test_vm_create(struct kvm_vm **vm, struct kvm_vcpu **vcpu,
-			   enum arch_timer timer)
+			   enum arch_timer timer, void *guest_fn)
 {
-	*vm = vm_create_with_one_vcpu(vcpu, guest_code);
+	*vm = vm_create_with_one_vcpu(vcpu, guest_fn);
 	TEST_ASSERT(*vm, "Failed to create the test VM\n");
 
 	vm_init_descriptor_tables(*vm);
@@ -982,6 +1064,22 @@ static void test_vm_cleanup(struct kvm_vm *vm)
 	kvm_vm_free(vm);
 }
 
+/* The virtual counter offset is not zero by default, so set both to zero */
+static void test_zero_offset(enum arch_timer timer)
+{
+	struct kvm_arm_counter_offset offset = {};
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+
+	if (!kvm_has_cap(KVM_CAP_COUNTER_OFFSET))
+		return;
+
+	test_vm_create(&vm, &vcpu, timer, guest_code_zero_offset);
+	vm_ioctl(vm, KVM_ARM_SET_COUNTER_OFFSET, &offset);
+	test_run(vm, vcpu);
+	test_vm_cleanup(vm);
+}
+
 static void test_print_help(char *name)
 {
 	pr_info("Usage: %s [-h] [-b] [-i iterations] [-l long_wait_ms] [-p] [-v]\n"
@@ -1068,15 +1166,17 @@ int main(int argc, char *argv[])
 	set_counter_defaults();
 
 	if (test_args.test_virtual) {
-		test_vm_create(&vm, &vcpu, VIRTUAL);
+		test_vm_create(&vm, &vcpu, VIRTUAL, guest_code);
 		test_run(vm, vcpu);
 		test_vm_cleanup(vm);
+		test_zero_offset(VIRTUAL);
 	}
 
 	if (test_args.test_physical) {
-		test_vm_create(&vm, &vcpu, PHYSICAL);
+		test_vm_create(&vm, &vcpu, PHYSICAL, guest_code);
 		test_run(vm, vcpu);
 		test_vm_cleanup(vm);
+		test_zero_offset(PHYSICAL);
 	}
 
 	return 0;
-- 
2.43.0


