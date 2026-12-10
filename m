Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B519606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hu+Mt5ud;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrctSGq0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A2IUibF3zCYJeOgEyvWgGNxnGmZzviFRA295/h5AceE=; b=Hu+Mt5udzkTtCn
	29HwMeCr23nF4KwJimKXMUl9QsVvLFvoQXRGqp3iAMIFI3Q89P05jTMD/E9vIqbjcqLVPne/aASnF
	4vwHr3i/6uZwk7xq3M1IhAstdElu8szZMen9E9RUJJEzm+8CZy4vfwgUvrAkR4PaC2+El/KQmp1NO
	qAcH/HVFqqS6r58sTOCkUwRPBvO7D6CPsiVS41PpTHgBB8asARtVSquCmwqNGr0GNWX+6vaFEmBj3
	kAIaXx1Oj4Bsw5h0FeoVczxbkB8TH2vVe7GG4FbuG4gv1UQ/Tm1a/gPBtH4otTSIrfL4pip3uOg/j
	6M34cP1T5v317SkAvUGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeuN-0000000FRI5-1KEc;
	Thu, 10 Dec 2026 14:14:07 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeuL-0000000FRFw-0o8k
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:14:06 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so15200835e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912043; x=1797516843; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2IUibF3zCYJeOgEyvWgGNxnGmZzviFRA295/h5AceE=;
        b=WrctSGq0sGbMjoAMVJ/eD8p2eUeBuLK7rNQic/BY29VMdp0DgMLOsrjdK1d39FF9EB
         EQz6wTLI+SDMTyQo4ywS5S22EKSOgksNCkTEtHHuYoz+qcay//W7K+EbR52ykqs8GE3x
         J8Bwcck+lrsiLTOxs2uixhKL3yNK/pBYFTGKIauOGtCEE0/sSSbAfz42UJXeTCRG9nhd
         NIjZc+VeUV4eJK8gD0HhNaDsB1Cb9xokPUlH/cj9oUhVS30t4zip8MDz9G7x08Dzs9bc
         CkiJhYC6Hko4ieRVSpguusUzoT0vJrjKVL6HupZL9H9CuRwXXo77/SOjfc2IfFgNbGJI
         Z1aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912043; x=1797516843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A2IUibF3zCYJeOgEyvWgGNxnGmZzviFRA295/h5AceE=;
        b=mEpoCmlpULlQgc7DFsPR1CygR/0Pp5oFd0KCEIVe0AeQSQuQI7YmGuzT/0HilKY7PR
         ruzKDXAk9+Ut+/HwKE/PsbeXv2/MruHPjqn3xODDAwwOQrcYFve8wR8flKp2xd10pEiF
         Rcw/7+Mep3XlJYy0y3LYPrs5ueJJGh7zpxxE3vt6xbPbfWvikWNjgdGhk3hjsQzviDIp
         /R3mQ2kZ7Kszx6CYHch4oMzsj3xwAL/MLs+nM4VJ0FSkHmAqKFVkuisteKR99wavc2AG
         KKXpyTuRQ/IGVyXJR1xvaA/fEjYurllvDYa1tzs1oHhAoA3wU3VDqD0MgkzzumU9sYVu
         GvIg==
X-Forwarded-Encrypted: i=1; AL+hErHpQb072HEdUeF6s7HODeT2+ab/Jf3iBBBI7capTBwiTIx8O1l3rvzs1N9RwqFIriKiojwSvyogPVPj0kFrHKx9@lists.infradead.org
X-Gm-Message-State: APuU4Z/k3b/hz31Cva6l2Rq1V3n93d65o1FZf2EHmG7cZbMcoI+wBpHj
	+t+Dyw1wjoZkkFPfYijt2h3BX5LVy/7ot9cPETS9cdAvb6qZaGlt8Kz9
X-Gm-Gg: AZFdTZewVWFoenuYFN7GJj85HXuw0gstd4RZM8eVSTeCK2vB839BGEEQH+NV+Kuma3t
	aD/6d0+xXewVc4K8C+RrRoE2zcGbtjOALyrle3DKxwLJ9s2qpm+PgPIv5uGAcXpU65zhDCH025P
	ddtrzxfZabYCp4ybih9gFv3QjP8cElR9gWus+XtYxJ7cX3pj0eT5SX8AmOhA//hMGYKEboRfOLr
	Tjz6erk0q+7D6pWTKbb8yWGFMtkNhFAo4F5kjxhG43YqyJg0rwPmtorGcEk5qWweZJ6df/CZWVt
	CvISThB4ZncbFr5ouPyr5M3EjVc31uZf1oItifosi8lRToAlARdSJlNcJiVrtSCiRgrmWluU8ls
	aVovemyRf5BYwHCT1vBzhWE2vOgDPgy8Mh+b++qDJD7d7xCBZPflTSQvBuKBSC5z9HUGT3qkP1w
	BjD0ObtIqvgYBDgV+lIfqM1KtX569M/y9wZBNkagALNevxJZ6Y0SvXsildC92+rlyGUr9UysaQY
	3SN0o23bQGrV3QIOODt9a4W9Ijh8U7zP1zPDuMO3rxt6uOazMZZCHzD+spo1T9URR3OFqZLt/eX
	Xkj0VoimhPmURTNPIx0OtFusFFZlUEAZFuP89B0jsJPqvQJIEI0TNLe73zLIwiM7L6Y8bME+ve0
	FdMXEkiSIngyYnpeK2ETyEqMB7FMq
X-Received: by 2002:a05:600c:828a:b0:4bc:2600:b6e6 with SMTP id 5b1f17b1804b1-4bc2600b8b9mr610705e9.31.1796912042990;
        Thu, 10 Dec 2026 06:14:02 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.15.109])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm26137395e9.3.2026.12.10.06.13.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:14:02 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 4/5] KVM: selftests: arm64: Test far away timer deadlines
Date: Thu, 10 Dec 2026 19:13:27 +0500
Message-ID: <23ef006479664dcf8634b52b89c45530eb6ed8bd.1796901286.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796901286.git.haseeb.ashraf@siemens.com>
References: <cover.1796901286.git.haseeb.ashraf@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_061405_260130_740F9FCA 
X-CRM114-Status: GOOD (  18.59  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Check that an enabled and unmasked timer stays unmet and signals
nothing when its deadline is UINT64_MAX, or 2^63 + 100 ms, 2^63 + 1 ms,
2^63 - 1 ms, 2^63 - 100 ms or 2^62 + 1 ms counts away from the
counter, for a counter at 0 and at 2^62, and that CVAL and CTL read
back as written, also after the vcpu was moved to another physical
CPU. The counter moves on between the read and the write of CVAL, so
the exact limits cannot be tested and the deadlines keep clear of them.

Also check that a vcpu that waits for an interrupt, with a far
deadline on one timer and a near one on the other, wakes up for the
near one, not before it and not for the far one. This is a functional
test; it does not prove that WFI blocked or that KVM did not rearm the
background timer early.

Some HW (AmpereOne AC04_CPU_14) inverts the timer condition for a
deadline that is 2^63 or more counts away: a guest that writes all
ones to disable a timer then gets an interrupt that never goes away.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 .../kvm/arm64/arch_timer_edge_cases.c         | 99 +++++++++++++++++++
 1 file changed, 99 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
index d46799ff91dc..6d216e73059c 100644
--- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
+++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
@@ -587,6 +587,102 @@ static void test_timers_sanity_checks(enum arch_timer timer)
 	timers_sanity_checks(timer, true);
 }
 
+static void check_far_deadline(enum arch_timer timer, uint64_t cval)
+{
+	uint32_t ctl = timer_get_ctl(timer);
+
+	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+	GUEST_ASSERT_EQ(ctl & (CTL_ENABLE | CTL_IMASK | CTL_ISTATUS), CTL_ENABLE);
+}
+
+/*
+ * A deadline 2^63 counts or more away must not be met, and must not
+ * signal anything, whatever the counter. Some HW (AmpereOne AC04_CPU_14)
+ * gets this wrong. Deadlines are relative to the counter, and on both
+ * sides of the limit.
+ */
+static void test_far_deadlines(enum arch_timer timer)
+{
+	uint64_t slack = msec_to_cycles(100);
+	uint64_t fine = msec_to_cycles(1);
+	uint64_t cnts[] = { 0, BIT_ULL(62) };
+	/*
+	 * Counts from the counter, read before CVAL is written: the counter moves
+	 * on in between, so the exact limits cannot be hit and the deadlines stay
+	 * clear of them. UINT64_MAX stands for an absolute deadline.
+	 */
+	uint64_t deltas[] = {
+		UINT64_MAX,
+		BIT_ULL(63) + slack,
+		BIT_ULL(63) + fine,
+		BIT_ULL(63) - fine,
+		BIT_ULL(63) - slack,
+		BIT_ULL(62) + fine,
+	};
+	uint64_t cval;
+	int i, j;
+
+	for (i = 0; i < ARRAY_SIZE(cnts); i++) {
+		for (j = 0; j < ARRAY_SIZE(deltas); j++) {
+			local_irq_disable();
+			reset_timer_state(timer, cnts[i]);
+
+			cval = deltas[j];
+			if (cval != UINT64_MAX)
+				cval += timer_get_cntct(timer);
+
+			set_cval_irq(timer, cval, CTL_ENABLE);
+			local_irq_enable();
+			isb();
+
+			check_far_deadline(timer, cval);
+			userspace_migrate_vcpu();
+			check_far_deadline(timer, cval);
+
+			/* An unmasked timer that fires early shows up as an IRQ */
+			sleep_poll(timer, TIMEOUT_NO_IRQ_US);
+			check_far_deadline(timer, cval);
+			assert_irqs_handled(0);
+
+			timer_set_ctl(timer, CTL_IMASK);
+		}
+	}
+}
+
+/*
+ * A vcpu that waits for an interrupt with a far deadline on one timer and a
+ * near one on the other must eventually receive the near interrupt, not the
+ * far one. This does not prove that the vCPU blocked or that its background
+ * timer was never rearmed early.
+ */
+static void test_far_deadline_wfi(enum arch_timer timer)
+{
+	enum arch_timer near_timer = timer == VIRTUAL ? PHYSICAL : VIRTUAL;
+	uint64_t delay = msec_to_cycles(30);
+	uint64_t start;
+
+	local_irq_disable();
+	atomic_set(&shared_data.handled, 0);
+	atomic_set(&shared_data.spurious, 0);
+
+	timer_set_cval(timer, UINT64_MAX);
+	timer_set_ctl(timer, CTL_ENABLE);
+
+	start = timer_get_cntct(near_timer);
+	timer_set_cval(near_timer, start + delay);
+	timer_set_ctl(near_timer, CTL_ENABLE);
+
+	wait_for_non_spurious_irq();
+
+	GUEST_ASSERT(timer_get_cntct(near_timer) - start >= delay);
+	assert_irqs_handled(1);
+	check_far_deadline(timer, UINT64_MAX);
+
+	timer_set_ctl(timer, CTL_IMASK);
+	timer_set_ctl(near_timer, CTL_IMASK);
+	local_irq_enable();
+}
+
 static void test_set_cnt_after_tval_max(enum arch_timer timer, irq_wait_method_t wm)
 {
 	local_irq_disable();
@@ -864,6 +960,9 @@ static void guest_code(enum arch_timer timer)
 		guest_run_iteration(timer);
 	}
 
+	test_far_deadlines(timer);
+	test_far_deadline_wfi(timer);
+
 	test_long_timer_delays(timer);
 	GUEST_DONE();
 }
-- 
2.43.0


