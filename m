Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E883606A683
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bzlZFF+P;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuCTbomk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0bCCGGNWcmkYqB97t+4boTP5l8hb0Fsk4WtlhzkM6tk=; b=bzlZFF+PZpsKRW
	rH6LxB7U23j0hlxLJ9oL94xKJsSFfP8sEldYLcXZ28EEHFjLhfisLmtkMG5CYBIrgwUqZjB8RLlam
	xVcmUpF+J8RsxV7BbTAEKvUqedApQ56bIyZFRAmUYFDcJkYioBExPUTihorCbnN8zwDcQYVEuLBIP
	gj7fmZ76v8iozl7Rb24aixWZ9c6jSQJGQlj1+W3zldg2xxjDFiZCWwLxd7L9ILhy5Dh9N2RmmULZ2
	93ellpN+Wb6e+Hiq/SBos0ZZ9SP3mhSvVO7b3qOpmm6HTCA7REEaNwjyi7GD2ZPFwHcZq7ldOtsfl
	pZ/fYOD9O/z0JLdqhLeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4nO-00000001jzY-3yJI;
	Mon, 28 Dec 2026 07:05:26 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4nB-00000001jmZ-0Ng2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:05:22 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-49d05d51553so34420365e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 23:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441511; x=1799046311; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0bCCGGNWcmkYqB97t+4boTP5l8hb0Fsk4WtlhzkM6tk=;
        b=uuCTbomkzHbhmEKrlDmcpyOAhX2Bcl2vB3b6pIjo9jSQxD3hAW1KDbOuRc0S+nsSr6
         ydSp6Tys5PmJQcYidaUS6HcMxt8tW27mLDodNrZKbRJUlvu/QvRkXhfuxylMKFq3EzOi
         02f+FsgWAmlIQPIDPhLGhun3TQpui33PhJSSzFmTi+AA5qDOGLat/9A7ozlUX7bdfpTp
         fndg6Gxz+5R49zmJCk0X1njgIsx4m7lkgXjpEVDft2N2nx6Krob7zV3M8iSy9sGDTL4d
         Nz5SsWwJB/X3ESrqUMNNvRe1aW3B3eV8dGJ4GRkeuZOzwpEQsKOwHcz74Jxo3CLJSE9d
         4iTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441511; x=1799046311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0bCCGGNWcmkYqB97t+4boTP5l8hb0Fsk4WtlhzkM6tk=;
        b=ECTwjOct+gZrMCGf07Zlzng5JpA8Zm4u2MEL1xEAX+bYPrwzJ3ytFmtEFLWYmoMz40
         oH91U/V7H2ef6+nyHP2xcxS5PUuicq57FLeMi5K0kZJBrtojlkkYMMbMO0R7BkaM6IAV
         vrfrebgxIpNfaOXxxgixI1A5Zjd1hoBDKVQcQsQOmb3jxDPtUd0UZzBlPbRJy4s6ynkt
         2vcQwXaDOSSeO1PyqslVY6NxwiTfNzm2VperiJ74r+3n0XR24bZ2zE99Z7Fs1eWgpW5e
         iwF5BwwyQ3y1hOpFPYiAglij1HxfPf0mO/UpkFFf6c2G8N2SvRxO5vKuX0opXleh3V0Z
         b5QQ==
X-Forwarded-Encrypted: i=1; AL+hErFqDYvJb9ZESt88tHGAK6T7NiAHI/f7OaYGJ0WxcttK4qJ4c7WQfTQ/qwGww2oMe8fZgRGOhJWl2BDOiGjBW42v@lists.infradead.org
X-Gm-Message-State: AB4q+uFkY5pGxn5ssfg1Txiy+LjM+2BnHPleW3kUCAq3cP9gQX/1da/y
	Vi0O32aTKVX5/cN3MJV8oDSS66osX+ka3aijvxETdcVnK9Ne5ezvcfPH
X-Gm-Gg: AZFdTZfoaqMk4sdgUd+AI/0CnwrVmzuSyr/XNuN4E1EKr2HvIVyVOTYy9uvxWpA0Suf
	wJvvsnNiUcL4pH153Sz0Achqr8+9ZFZ0k5XotiHw+rz6MwHF9gm0xsc7larymnu32/ob2pjn0ji
	TS8XSt9cTgD7STPtizyOyR3Ra8/7rtdGfFYkwojLaJhYrh61Rce2zpwEAcz43XV1VtQpvxYeY7W
	j9rfR4SvIb73PSCYkoFFO3uXSEdEjhHFNhSX67IlEyR6N5EsmwJwiiABsKu03QvNEovavYIat6i
	pgCp7KDqh92l9yHnavTSgXw7Nq5FLWGx5uyavml/zLkUvqK7b/AiwShEYmHuw4jew2SAd8UcQBe
	dnVYHAYK/BJ/b0eNZLGsWIBtyy3Lub83RsFDNA4vDnRsdMLAR8r+V5o+Ihy5UFzDanJJ0VrClO2
	ioUAsUOxLGuMKVSs4JdMXFQMrGDFwvHq25S9P94p6v6PEYxGDkh2qv1ReBsoKmJGtdvq5zT5THU
	alITsWidVXM+yd3qia+5HeNdRSwiHUUVCsxHoS/X8LjFPayzJ5xhlDh8b6rTViBHDWWBSPm+B0n
	YWCrpLTphmA9KvvM8RDfHd0yh2hKMrLG8ooC69LI1vBtLA1SLQyOz1nF/IRUTVYs7DaqeVdOWct
	XxA3GregsOmm1QTVrwj0M5BQ2GTXVFbhMlY8=
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr330680975e9.19.1798441510986;
        Sun, 27 Dec 2026 23:05:10 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:05:10 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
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
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 5/5] KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead
Date: Mon, 28 Dec 2026 12:04:16 +0500
Message-ID: <cbf854461bd85937e08233dee065b9264fad9732.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_230513_206174_4C8FD354 
X-CRM114-Status: GOOD (  16.80  )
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
and at all ones, with the counter at 0 and at DEF_CNT. Check that CVAL
reads back, that ISTATUS stays clear, and that no interrupt is taken
when the vCPU is migrated to another physical CPU and reloaded. The
condition is evaluated as soon as the timer is enabled, so the test
does not wait.

When the host supports NV, the selftest library runs the guest at EL2,
so this also covers the timers of a guest hypervisor.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 .../kvm/arm64/arch_timer_edge_cases.c         | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
index d46799f..d55b94f 100644
--- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
+++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
@@ -606,6 +606,53 @@ static void test_set_cnt_after_tval_max(enum arch_timer timer, irq_wait_method_t
 }
 
 /* Test timers set for: cval = now + TVAL_MAX + wait_ms / 2 */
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
+	u64 cnts[] = { 0, DEF_CNT };
+	int i, j;
+
+	for (i = 0; i < ARRAY_SIZE(cnts); i++) {
+		/* Counts ahead of the counter as read before writing CVAL */
+		u64 deltas[] = { BIT_ULL(63) - margin, BIT_ULL(63) + margin, 0 };
+
+		for (j = 0; j < ARRAY_SIZE(deltas); j++) {
+			u64 cval;
+
+			local_irq_disable();
+			reset_timer_state(timer, cnts[i]);
+			/* 0 stands for an all-ones CVAL */
+			cval = UINT64_MAX;
+			if (deltas[j])
+				cval = timer_get_cntct(timer) + deltas[j];
+			set_cval_irq(timer, cval, CTL_ENABLE);
+			isb();
+			GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+			GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+
+			/*
+			 * Exit and reload the timer on another physical CPU. A
+			 * HW timer that wrongly fired is injected on the way
+			 * back, and taken as soon as IRQs are unmasked.
+			 */
+			local_irq_enable();
+			userspace_migrate_vcpu();
+			isb();
+			assert_irqs_handled(0);
+			GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+			GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+			timer_set_ctl(timer, CTL_IMASK);
+		}
+	}
+}
+
 static void test_timers_above_tval_max(enum arch_timer timer)
 {
 	u64 cval;
@@ -831,6 +878,7 @@ static void guest_run_iteration(enum arch_timer timer)
 	test_timers_sanity_checks(timer);
 
 	test_timers_past_counter_wrap(timer);
+	test_timers_far_ahead(timer);
 	test_timers_above_tval_max(timer);
 	test_timers_in_the_past(timer);
 
-- 
2.43.0


