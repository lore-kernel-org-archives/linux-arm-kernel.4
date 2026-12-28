Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAA4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ORu8b7tc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBeof4xS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=; b=ORu8b7tcPtWEp/
	2/2ccAAC2MsgvOcTMQw8kPW4gG5noR+nhcpNxeZZMUMXXBWlUWEMnhhbg3Fp/Jc6cLTDdMmmvMAga
	xLucm5txKrIRpSem/FuQMUX2mzk2ATvjDn+gq1NDogjucFpJ1xkYtLBSgmTgYaW1va2nzYM/lIUGe
	tgoDN9LGpayK/ygo80o8imBiXhmXobx03s4/4PGUIB/aE6tYWKUGtaJqCsFVV2fBUKVYJfKtapjV1
	aRr7Q9k0X9CB3puBk+4gpGE2o9Tzn1WzCzbFq7HaOIyDdJghpHr3DF1k2AFCEGJk73A82MkxMXMPo
	AVKVX/DlTKIgyyp9C4AA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4nF-00000001jr9-336g;
	Mon, 28 Dec 2026 07:05:17 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4n3-00000001jgZ-1flF
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:05:10 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso48789785e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 23:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441503; x=1799046303; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=;
        b=jBeof4xSFgK7z7xe3+8aiNlenTpK0US0uqxMVFtnBEPJXFEadnI1Mhm6cw6D4hNF1Y
         5SVREGhuWHPmGP+kzRi8uvaPrr0vnr8xziVfAfE/kWi3rZVJpceEAMuha05KS9YGQI5x
         z6C5mKVCO/FHANrExDCQvkFWwkhouLAsshwMCX8lCeMdXh5FVQ8h4E9V5+uA+msie+pb
         LAVPTvVFpdLeDgVCKba1INDofc12R2wQtSgAue4nJFV2oCIaf3IsfDM8l/7XDTGBg+WI
         +QxYObOyojMzpx8OOh7NBjd9UbKnlvBE8NBQMmYF486KXG6lrN9ZxqIex3PCCRVaEGys
         Zxfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441503; x=1799046303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=;
        b=lFIdhsoDKqS2Y1IUL6FAT3u90wrYgV08KpEhg4O4DEvMHtU9VK/Y2JdifnkOa+w+M3
         W4vY7MWD3+fZQPYzYTFAi4my8XSzD+fXLd8wAxeOI6GsRqCRzIeawiBXThVebd8kr4cj
         tAWKjUbXlqG1imLwVPfYvBzYp3LSiczNw5tGcCAgh/bUFUqG1n+WjaWXgY+R17Teo9Wz
         Pg2HM1vG/r8N5RRKbvmy7NjdpiVeepOYyeukc4wa091aWYmL6gRXidvOtr2B0T006xVe
         /zixx7Gbavqf199a0p95HUm8ZL+0AFva8fCLCtsuZzseaf0UFupAOIQA30vjZI2jQRoa
         dtOw==
X-Forwarded-Encrypted: i=1; AL+hErF9KHSFtGqaMhBIytkSxpmQHoiwdxW8I5GdLfLyaB5ykrS3kUQNgop7ghCzHd+HNJF1sDJYdXtJHk7k7NXLwBwO@lists.infradead.org
X-Gm-Message-State: AB4q+uFf3qlGiklhz6G6ynr8H7KdJN95u5SAavnHDgQFEKIWHnBG0ooS
	vrLJUXK+cFaxTKawbNhShliEyi0/flRVc+Rt/jDkWIME7IVp6CWJA1tR
X-Gm-Gg: AZFdTZfNldG9rFsGJBtb52f/MSA+Qckz8IY2Yxm3akCDBjkKwdZVDyHWVQvufGBkann
	i2UOTF82f/GltBXy2rLDqm6UC9T/cWf0wcDjOzj+0PJeTlRVrNGo0h1V4T+HWvKUw+29p91qJwU
	pxniV+vRX50VrM+mitfZmszhiE9HLY3A5GUiMzHbS8+gBxqWgq7pE6yrqpq3C2qzYM4sa31j87I
	HH3ZBL/Y0V/BBTmhQOnqYwqNqpNfiX4K5cflJ2LGg73Z2N5eONGFrTl90ypGFp7Ab2fDT8L8IEr
	m8MJm65lcGBGmtDxq/2ySZbeNu09Mo8p0Hu2XbmAdVkK87nybuCyzB7F4XrJW856vm6rhKlZdRy
	BpEbbePFu9PxK2eGNEpu7U0eKQTr5gIBe4s2SowTQ500X2+8TuUtYYV8NfDf9F3trHnN2PR6qN8
	LiiW9mcme9pb8Zztf7yKb04df488vDIWVfBqto+L68Y1DXcYOZTbGVhNb0ltep/hsrAjE1Zlt1U
	ITSED5KjeKGlGdpl37TvCRAPFubukd1HYMrE6DM585Xgm0m+mjZj4dE+530zMK+1PcpME3DqC3W
	3mT5cNwTBZFV9ic1RLSbGUPPDDgj13OotCOi3jGF5FQtlOKuWeorWKLF+BEZb5cl0f8SaI9JXsu
	4VDd2nUUC4JgkTw==
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr287285085e9.15.1798441503115;
        Sun, 27 Dec 2026 23:05:03 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:05:02 -0800 (PST)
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
Subject: [PATCH v2 4/5] KVM: arm64: timer: Add KUnit tests for timer helpers
Date: Mon, 28 Dec 2026 12:04:15 +0500
Message-ID: <01d16e7f43f0c775ef51b5ef1a318d7f8812b858.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_230505_487087_76ABF6F9 
X-CRM114-Status: GOOD (  19.12  )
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

Test the boundaries of the two helpers that far away deadlines rely on:
kvm_counter_cycles_to_ns() on both sides of the cyc2ns() overflow, when
it saturates and when a cycle is shorter than a nanosecond, and
timer_hw_cval() for expired deadlines and for deadlines just below, at
and far beyond 2^63 counts ahead.

Require KUNIT=y: arm64 KVM, and so arch_timer.o, is built into vmlinux,
and a bool depending on KUNIT alone could be set with KUNIT=m.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/Kconfig      | 12 +++++++
 arch/arm64/kvm/arch_timer.c | 68 +++++++++++++++++++++++++++++++++++++
 2 files changed, 80 insertions(+)

diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
index cecea08..85ef29f 100644
--- a/arch/arm64/kvm/Kconfig
+++ b/arch/arm64/kvm/Kconfig
@@ -57,6 +57,18 @@ config PTDUMP_STAGE2_DEBUGFS
 
 	  If in doubt, say N.
 
+config KVM_ARM_TIMER_KUNIT_TEST
+	bool "KUnit tests for KVM arm64 timers" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y
+	default KUNIT_ALL_TESTS
+	help
+	  Test conversion of guest timer cycle deltas to nanoseconds, including
+	  overflow boundaries and saturation, and the hardware CVAL translation
+	  for AmpereOne erratum AC04_CPU_14.
+
+	  This is intended for developers testing KVM timer changes.
+	  If unsure, say N.
+
 config NVHE_EL2_DEBUG
 	bool "Debug mode for non-VHE EL2 object"
 	default n
diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 315d112..6c20ce2 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -21,6 +21,10 @@
 #include <kvm/arm_vgic.h>
 #include <kvm/arm_arch_timer.h>
 
+#if IS_ENABLED(CONFIG_KVM_ARM_TIMER_KUNIT_TEST)
+#include <kunit/test.h>
+#endif
+
 #include "trace.h"
 
 static struct timecounter *timecounter;
@@ -1836,3 +1840,67 @@ int kvm_vm_ioctl_set_counter_offset(struct kvm *kvm,
 
 	return ret;
 }
+
+#if IS_ENABLED(CONFIG_KVM_ARM_TIMER_KUNIT_TEST)
+static void kvm_timer_cycles_to_ns_test(struct kunit *test)
+{
+	/* 2 ns per cycle */
+	struct cyclecounter cc = { .mult = BIT(31), .shift = 30 };
+	struct timecounter tc = { .cc = &cc, .mask = BIT_ULL(30) - 1 };
+	struct arch_timer_context ctx = {};
+	u64 max = div_u64(U64_MAX - tc.mask, cc.mult);
+
+	/* cyc2ns() up to its overflow point, the wide multiplication after it */
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, 1, &tc, max), 2ULL);
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, max, &tc, max), max * 2);
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, max + 1, &tc, max),
+			(max + 1) * 2);
+	/* Saturated, so that it can be added to the current time */
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, U64_MAX, &tc, max),
+			(u64)KTIME_MAX / 2);
+
+	/* 1/8 ns per cycle: an unexpired timer is never 0 ns away */
+	cc.mult = 1;
+	cc.shift = 3;
+	tc.mask = 7;
+	ctx.ns_frac = 0;
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, 1, &tc, U64_MAX), 1ULL);
+}
+
+static void kvm_timer_hw_cval_test(struct kunit *test)
+{
+	static const struct {
+		u64 cval, now, hw;
+	} cases[] = {
+		/* Expired: the counter */
+		{ 100, 100, 100 },
+		{ 0, BIT_ULL(63), BIT_ULL(63) },
+		/* Less than 2^63 counts ahead: the guest's CVAL */
+		{ 101, 100, 101 },
+		{ 100 + BIT_ULL(63) - 1, 100, 100 + BIT_ULL(63) - 1 },
+		{ U64_MAX, U64_MAX - 1, U64_MAX },
+		/* 2^63 or more counts ahead: counter + 2^63 - 1 */
+		{ 100 + BIT_ULL(63), 100, 100 + BIT_ULL(63) - 1 },
+		{ U64_MAX, 0, BIT_ULL(63) - 1 },
+	};
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++)
+		KUNIT_EXPECT_EQ_MSG(test, timer_hw_cval(cases[i].cval, cases[i].now),
+				    cases[i].hw, "cval %#llx now %#llx",
+				    cases[i].cval, cases[i].now);
+}
+
+static struct kunit_case kvm_timer_test_cases[] = {
+	KUNIT_CASE(kvm_timer_cycles_to_ns_test),
+	KUNIT_CASE(kvm_timer_hw_cval_test),
+	{}
+};
+
+static struct kunit_suite kvm_timer_test_suite = {
+	.name = "kvm-arm64-timer",
+	.test_cases = kvm_timer_test_cases,
+};
+
+kunit_test_suite(kvm_timer_test_suite);
+#endif /* CONFIG_KVM_ARM_TIMER_KUNIT_TEST */
-- 
2.43.0


