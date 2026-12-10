Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AF3606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OGGs9yzv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfXM6mqM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OgyVhU2wlzJQQ32rfb3egx6nD4tpxTEbMa5L7JC6rdw=; b=OGGs9yzvDzhKT1
	qVASnse+qhSAZ/EFjHu+ekaYOqJlHVVscuYwQX66HW1ZE2Y797ZaZ1c0sRDPNv19dqVIfWJFcW7E0
	xm6Jbj4qw0u+poodsBbXgc96PDudsd0XiAF1yeJsT3DT2O+dUbsmCC8QHhXdBy9awMPgsWlzw2Xau
	pZtDct9gcXxOVvHa6LAY1tWkLupMDuvQiQ5Y+o2e/aKfZTuxUG30JV9jZLcac+vwL+svr/f+2/qdc
	Vf5MxmuRQ6Ef4dHINzqKa/sip9He9Y7KVtX0SKMR90CR+cCFV0uSHvN6W/JtuXqYcFsuJAdk7c08H
	qHmi5R/YczsleFGtVxUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeuH-0000000FRDr-0sYS;
	Thu, 10 Dec 2026 14:14:01 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeuE-0000000FRAd-3d4y
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:13:59 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so6680045e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912037; x=1797516837; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OgyVhU2wlzJQQ32rfb3egx6nD4tpxTEbMa5L7JC6rdw=;
        b=XfXM6mqMIk1e6Y7vd3/mDbQv2aBZMZ87wrsSMXi34hI9i5Wfnj5qB7gp93ztXF1Mib
         L9PKrtC0qrlgwW7/RkYIg8WpY2JD2I94dlCaxsg9S2AVhUIrzcER8DXANm0BGKo6YW4t
         lSpykKNhcwtDRaVu/m8X3XZu/VFv5NOcIL6E7LIBVqCxqahlIRlC8Or20Jp8wTVcgKik
         lHiPxKziGYdpLLAY02rHieVXC90CRrxPl+jc6g3pln7ssUlKZqfFuWy40i3V9L3YywCf
         shdvcU2ZwMMeTLk1FGbRJyJQO+V9V9DWjVPbuYdaNHJ4+TX3cvrHFy0pUTxhrFmJ/+n2
         dVew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912037; x=1797516837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OgyVhU2wlzJQQ32rfb3egx6nD4tpxTEbMa5L7JC6rdw=;
        b=vZgv9cftjxu/eG7mWn6lvNgXWj2HBghDdZanUir9RsIUHnAaANM29cWWxACtEe3xBq
         8ZU/rSQmVEoVxT0QCdL//cA1oCs5FmnykHdhxYl9b6AK2Hbe5dzrol9kSDZK5XJRIPc+
         j3Kj6GO6ynrZbao+AUU0gZ26scM/IluDo+MFXyJCxhlZGdK68SkrXC2x3BVKhHNKNe75
         9WLhkVlvBFzrOauG6jds4dRTNtdMEGkrQdyVxcUWQUuahdDBeSnsfybi2Dmi1F1pmiEq
         2z7UrIPq/OI51eqjbPafutJsUDoNxTTTUegSUrgH/+T+phEhioG48qr4rkjRk6MWSodk
         TpiQ==
X-Forwarded-Encrypted: i=1; AL+hErEMC0oHklRjUBAY3mhk0JDrg6HKT/L+j/xcSN1NKeL0ODsGZhnZn+5cpwBeD50n4mcHSLXBZ3AQahXGDKepXlbu@lists.infradead.org
X-Gm-Message-State: APuU4Z/h6bEAYL35cea+8vHtcIwy5qMO4+ybH0Yb21nhsrYi1OMMktDr
	HcLtX6WiBbBTNoHIEhFy9/hSVlr2oxX89IPjeuQWqHUdInfrflyV4jIj
X-Gm-Gg: AZFdTZf31XMB54H52Py9AXj8CYMP/UVpr3GaSJ9S4za+yYEdEStJIEgvvnQKm4EaknE
	e7blkbyBPTlX8lvW5IG9ycwnciy+OT7/QKqjbrlGL/YTRn8RX5BwE0ujaf/hz0Za7C/PxWuQp3i
	PakZlACSV//f7KdEq/sFlNEezSbWTSFklaC4+hk7oGCCexwv+1DjoH7aZZ2gmSQkQN9hYguvVg6
	0PCBIikkcAIzYihJGr0LGz0MnHXDDcfnNU1xZ1v6mUzydMedCi1eGLg+s6M9p2qq91Dqfn5UYVj
	ggRLcQk88yNH0yfBREzY3M9cTzKiZwMGEd/49G4XioPB8bQf/Sbt/ZM0UQ6gBr59ZpMsZJKWb2T
	onFeLXqucnyyKCwtvKcofVzWEWUV+XcuJgXcTw5k27WO5CsVm9/8hZjsn49MQCmG+YLVG+XOUvD
	phnqS6fOXhHP4lP05H9UGJsX2sL8MP6mONEdcyPs1d283jC+pybDXY1E/xOJDCQixbENrhZKEXT
	SefxB4O8VmWAvMRGJIXsu/QFojJE4lLnYuuai8chh4FJS6QanlaWyMEZWncCMW7AsoAhKPDX0rE
	BJlnJJ7ZaoCAsGzszQMwAGW7iefL+LzjHSRaVe1WMN/DPI4rORveZZFroUTs/uKqSXvBNyXs9Xg
	0ldVbkfOtGxLFuTNd09h7BEPAb/cx
X-Received: by 2002:a05:600c:46cd:b0:4bc:8f7:5e5f with SMTP id 5b1f17b1804b1-4bc0ed5198cmr114422175e9.29.1796912036791;
        Thu, 10 Dec 2026 06:13:56 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.15.109])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm26137395e9.3.2026.12.10.06.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:13:55 -0800 (PST)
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
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 3/5] KVM: arm64: timer: Add KUnit tests for timer helpers
Date: Thu, 10 Dec 2026 19:13:26 +0500
Message-ID: <f73a15a9a0f0b2361cc971b51ead0ef2c4091081.1796901286.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796901286.git.haseeb.ashraf@siemens.com>
References: <cover.1796901286.git.haseeb.ashraf@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_061358_928111_276B628C 
X-CRM114-Status: GOOD (  13.39  )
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

Test conversion of timer cycle deltas to nanoseconds at the overflow
and saturation boundaries. Also test the AC04_CPU_14 hardware CVAL
translation for expired timers and deadlines on both sides of 2^63.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/Kconfig      | 12 +++++++
 arch/arm64/kvm/arch_timer.c | 65 +++++++++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)

diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
index cecea0820e52..a59b3d6c6a7a 100644
--- a/arch/arm64/kvm/Kconfig
+++ b/arch/arm64/kvm/Kconfig
@@ -57,6 +57,18 @@ config PTDUMP_STAGE2_DEBUGFS
 
 	  If in doubt, say N.
 
+config KVM_ARM_TIMER_KUNIT_TEST
+	bool "KUnit tests for KVM arm64 timers" if !KUNIT_ALL_TESTS
+	depends on KUNIT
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
index 385da9149d75..2917500f46d6 100644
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
@@ -1827,3 +1831,64 @@ int kvm_vm_ioctl_set_counter_offset(struct kvm *kvm,
 
 	return ret;
 }
+
+#if IS_ENABLED(CONFIG_KVM_ARM_TIMER_KUNIT_TEST)
+static void kvm_timer_cycles_to_ns_test(struct kunit *test)
+{
+	struct cyclecounter cc = { .mult = BIT(31), .shift = 30 };
+	struct timecounter tc = { .cc = &cc, .mask = BIT_ULL(30) - 1 };
+	struct arch_timer_context ctx = {};
+	u64 max_cycles = div_u64(U64_MAX - tc.mask, cc.mult);
+	u64 ns;
+
+	ns = kvm_counter_cycles_to_ns(&ctx, 123, &tc, max_cycles);
+	KUNIT_EXPECT_EQ(test, ns, 246ULL);
+	ns = kvm_counter_cycles_to_ns(&ctx, max_cycles, &tc, max_cycles);
+	KUNIT_EXPECT_EQ(test, ns, max_cycles * 2);
+	ns = kvm_counter_cycles_to_ns(&ctx, max_cycles + 1, &tc, max_cycles);
+	KUNIT_EXPECT_EQ(test, ns, (max_cycles + 1) * 2);
+	ns = kvm_counter_cycles_to_ns(&ctx, U64_MAX, &tc, max_cycles);
+	KUNIT_EXPECT_EQ(test, ns, (u64)KTIME_MAX / 2);
+
+	cc.mult = 1;
+	cc.shift = 3;
+	tc.mask = 7;
+	max_cycles = div_u64(U64_MAX - tc.mask, cc.mult);
+	ctx.ns_frac = 0;
+	ns = kvm_counter_cycles_to_ns(&ctx, 1, &tc, max_cycles);
+	KUNIT_EXPECT_EQ(test, ns, 1ULL);
+}
+
+static void kvm_timer_hw_cval_test(struct kunit *test)
+{
+	const u64 now = 123;
+	const u64 limit = BIT_ULL(63);
+
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(now, now), now);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(now - 1, now), now);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(0, limit), limit);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(now + 1, now), now + 1);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(now + BIT_ULL(62) + 1, now),
+			now + BIT_ULL(62) + 1);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(now + limit - 1, now),
+			now + limit - 1);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(now + limit, now),
+			now + limit - 1);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(U64_MAX, now),
+			now + limit - 1);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(U64_MAX, U64_MAX - 1), U64_MAX);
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
+#endif
-- 
2.43.0


