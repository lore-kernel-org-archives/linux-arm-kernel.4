Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67A6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1pqFY/q2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYxPEiV3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bubXTICFrrHQFox4pPHzvBCwF7XbaAp6BCMy8OSRJk0=; b=1pqFY/q2YNqq+y
	7XDyLGeALVJN5XFuO8vPaIHZ/bbNTe4IK4dDb6KHPvIJB0awLMTqpWaQ/PtbUJYnyCaxm64yHNcGP
	trccWpiodSK2n/U9pqQSdB5o98VXQMQ5yLmhBUj0HXR13LtlwGg4q0GWvUOQzc5E/bqyCu0lRRpmN
	IStxK7VlPOlMgAtfHMChHoYxziybpWHMFNQiD4GRfYfYIPp+H3y8uBeJKtXd1zo8oUmFpBYm9ec+K
	vTVzRH2F2R5hq8HmIOqtJrjgA6Zon7GfgWf5qXlw9EPky6PlY1ANdu9iFaKa0X4x3QcFyWGaa40bi
	UOcU/ZbW30n8PXfbngvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiplT-00000005KBn-2mi3;
	Wed, 30 Dec 2026 09:14:35 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiplJ-00000005K6R-3kLH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:14:27 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso49365295e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 01:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622064; x=1799226864; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bubXTICFrrHQFox4pPHzvBCwF7XbaAp6BCMy8OSRJk0=;
        b=EYxPEiV3sS696oULAb7o3lby0T1RO3QoMKMnO8JAXY74+Sjbqf4EK7hNdN+LtIDQZV
         Jjt3GZ1mn3PQVf4jpQRcmLL4m+h5HW9z52WU61ctMoT0tSWKEqmhmIRrxQBUOqK0iNhf
         2Hk3uvTtcq1VBUWOwUh1NMEG+I/FubqM1RYhbDr35sqhr3PLQLdRrQeDxAgYmsM8b2gB
         rEddfjCGFjnJXhqEqkBIUdqTaA2nkXdKdeCRIl4DbBVKI2gvErUiJs0fhUQ9KGnA8sCE
         ErstHRQLvn7go8qLR/ZOgN48+F5ItuLDyR467nBqxdUxgL2zrtPapJ891IYAbjlMGf9E
         309g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622064; x=1799226864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bubXTICFrrHQFox4pPHzvBCwF7XbaAp6BCMy8OSRJk0=;
        b=ChJCKKL8GURP9dHr2vbiKP+CJvMjo07rtEcFqRkZnpiyrJBFjgM+puU8rvNdNb5Fsw
         1lSuY28JiyEf/qxyk9c/6IIGL5Ya8sI7SUfimWUxU9w5XtNMV+XctVQZ3xingt08owYR
         OUzL5D1vlSLG8SFWY9aIYxRGR4BhjizUVWghNE0LFS70FrCROfll0pF53T+QJ5ZxbQaR
         l5p99CCzWUB5SoFDMWwtTHxRUOUvZ+U5qIyfutKH8ITfQAlqOd2cpHIbrFRltrTd2uYL
         krYPP/EvF2CytZNsFLIPaqjcxvTV7ApSaeiFY1713Toog9fJdWhbw3YX+3O8XD7fToa2
         tBMg==
X-Gm-Message-State: AB4q+uH3ih5ESrql0GM2jAga0rq57f9mjoTjfXbOlEN5DlALOpY8rAir
	Y9CpHFxcngjlGjkAAl3QZVxgd0focu5bf2U7bhe15VMdB+5na/64iRcgvV4in7uHkrPgvA==
X-Gm-Gg: AZFdTZe/uV5JNQYeyLqwlYtqFtzpY6iKdclMJpJCimmNq9UIlKIEIIUIxQ0mwmL4fUB
	Fm1XGb5m1p5n+Uj2oBNC2K6udqW0p0hQtcbfQOy4W4Ji1zyDjKrzsc1OuY8+xUBVd7/XOZslvai
	zVTAvETVroqD4xjmKKUEwRfNMeBJDP7+Pg3aKAT8zybeZTViWuWhxBqiaPBniQaOhqtWRPXcx6j
	oloJjGhE3DTDPwgCYsvI0hU6ODXNBkze3GW7LGiT1ye2VIn95dy+avZZN8zMWKIHXe5QgODvbIP
	Ihlu4+g0iaFLdcdaI6hTtMXdMRZf1+YMdcXB+I9kn82C9jgtz9l+KTN4xkGw246TC4chTYy8CF6
	Ou8E6sh+pQPLtmhNaLm9NA6v9bzUViLOzZJbF9InAL5bWmnb2uoLy+R9QXoPKNFlbNTqagenl2r
	uh6W2lIoih52EyQm7rfPv4BLKT+VNlmhBOT4w5fCUCeHIHGVztDHnpT7pad91/3l1m49HacyIwx
	hYiyZZilKOa/IhGK0mWal2tiuVETS+IJVXptKTorrVEHwuir1G/9lJnj4Mg/pwf0kKejUOcTqr6
	UDajLdkxv/1hwF/HloVrwQgRBQbUiuKsOHGzBWAMBdhU/Q6DSHCzVqsKFcxXhbPHsfHH8qM8UJn
	i8S8t1JiDUxeZ1zA=
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdcf8b197emr386911975e9.20.1798622063920;
        Wed, 30 Dec 2026 01:14:23 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.14.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:22 -0800 (PST)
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
Subject: [PATCH v3 4/4] KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead
Date: Wed, 30 Dec 2026 14:13:47 +0500
Message-ID: <20261230091347.346701-5-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091347.346701-1-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_011425_962982_75658B4E 
X-CRM114-Status: GOOD (  16.67  )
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

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 .../kvm/arm64/arch_timer_edge_cases.c         | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
index d46799f..0681e8d 100644
--- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
+++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
@@ -605,6 +605,63 @@ static void test_set_cnt_after_tval_max(enum arch_timer timer, irq_wait_method_t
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
+static void test_timers_far_ahead(enum arch_timer timer)
+{
+	u64 margin = msec_to_cycles(1000);
+	/* Valid counter values for any counter width */
+	u64 cnts[] = { 0, BIT_ULL(55) };
+	u64 cval;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cnts); i++) {
+		/* Just below 2^63 counts ahead */
+		local_irq_disable();
+		reset_timer_state(timer, cnts[i]);
+		cval = timer_get_cntct(timer) + BIT_ULL(63) - margin;
+		check_cval_unmet(timer, cval);
+
+		/* Just above */
+		local_irq_disable();
+		reset_timer_state(timer, cnts[i]);
+		cval = timer_get_cntct(timer) + BIT_ULL(63) + margin;
+		check_cval_unmet(timer, cval);
+
+		/* All ones */
+		local_irq_disable();
+		reset_timer_state(timer, cnts[i]);
+		check_cval_unmet(timer, UINT64_MAX);
+	}
+}
+
 /* Test timers set for: cval = now + TVAL_MAX + wait_ms / 2 */
 static void test_timers_above_tval_max(enum arch_timer timer)
 {
@@ -831,6 +888,7 @@ static void guest_run_iteration(enum arch_timer timer)
 	test_timers_sanity_checks(timer);
 
 	test_timers_past_counter_wrap(timer);
+	test_timers_far_ahead(timer);
 	test_timers_above_tval_max(timer);
 	test_timers_in_the_past(timer);
 
-- 
2.43.0


