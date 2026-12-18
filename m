Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2221606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M5lsmFsD;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=u1zq00b9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3cfts6Hd7ojRPPN3sFLt51/Y9MMmCPJB6kMgb5pUxgw=; b=M5lsmFsDxe8H7F
	RmOPU/kmhMzdmyKw/AJ7XcN00Bn1+lkjGq816ZIBzK/u9cERG2BfN9RJ5dWsA5YV5AAFm6vqk0xyf
	LSOmSus0MFxhetDBJvS05/Z+rqqyzBwxLAl9urSlGTGbpDqTWiDXHYPjZ1Y8G+TBMRwA6mR/OyTsm
	0CsXZE93PGfw0oZhMgEDzrOH/52PMq85VVE/Z0XaqH+zSTKEY04jwqsOKXulYHk+ErTY/766f6AET
	kIGskRhui2sGe3cXNbGWl85OVaIdjEVXwuXTCve7kppyftRn9dHu2qkNjibJ09S9KwT92AY9hFQAP
	dIOmAfa3CGk7YkTUdWzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea1l-00000002wFX-42eH;
	Fri, 18 Dec 2026 15:37:49 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea1Z-00000002wBN-424g
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:37:39 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DA94916F3;
	Fri, 18 Dec 2026 07:37:33 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 070CC3F86F;
	Fri, 18 Dec 2026 07:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608256; bh=QJ3fXWethcobR1DPfkQFJaGo6VxGrAaTWemVU5v+Cj0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=u1zq00b9u041/m3HgoBEXvdmYVbr+veZ0yxKxDlTf/oE/RrkXDZTuUlBqEYftI68k
	 kKgiOVnI0nCU3YHNw5AYsewJnGxeOPANLfCnJiS8PoLdfVe4hLq4oSuEAvhbq5MtxR
	 +jCKXHZ4/wPQCIM4C20hlS3hKsV9d2GI1aGLEVWM=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:36:53 +0000
Subject: [PATCH v2 03/10] KVM: selftests: Check VGICv5 IRS PA range
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-kvm-vgicv5-fixes-v2-3-99358ca7fa6b@arm.com>
References: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
In-Reply-To: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_073738_094733_13BDF109 
X-CRM114-Status: GOOD (  12.72  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The IRS reset value and the PA range restored by userspace follow
the same KVM address limit. A regression in either path could let
the virtual IRS advertise a wider range than KVM can support.

Derive the expected IRS_IDR0.PA_RANGE from KVM_CAP_ARM_VM_IPA_SIZE
and check the reset value through the IRS register attributes. Try
each field encoding, checking that accepted values read back as
written and that an out-of-range value returns -EINVAL and leaves
IDR0 intact. Restore the original register before the other
attribute checks.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 tools/testing/selftests/kvm/arm64/vgic_v5.c        | 39 ++++++++++++++++++++++
 tools/testing/selftests/kvm/include/arm64/gic_v5.h |  1 +
 2 files changed, 40 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_v5.c b/tools/testing/selftests/kvm/arm64/vgic_v5.c
index 5bf7d99d29147..46af291b231c5 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_v5.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_v5.c
@@ -1099,6 +1099,43 @@ static void test_vgic_v5_nr_irqs_attrs(void)
 
 }
 
+static void test_vgic_v5_irs_pa_range(int gic_fd)
+{
+	static const u8 pa_bits[] = { 32, 36, 40, 42, 44, 48, 52, 56 };
+	unsigned int limit = kvm_check_cap(KVM_CAP_ARM_VM_IPA_SIZE);
+	u64 idr0, val, readback;
+	u32 pa_range = 0;
+	int ret, i;
+
+	for (i = 0; i < ARRAY_SIZE(pa_bits); i++) {
+		if (pa_bits[i] <= limit)
+			pa_range = i;
+	}
+
+	kvm_device_attr_get(gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
+			    GICV5_IRS_IDR0, &idr0);
+	TEST_ASSERT_EQ(FIELD_GET(GICV5_IRS_IDR0_PA_RANGE, idr0), pa_range);
+
+	for (i = 0; i <= FIELD_MAX(GICV5_IRS_IDR0_PA_RANGE); i++) {
+		val = (idr0 & ~GICV5_IRS_IDR0_PA_RANGE) |
+		      FIELD_PREP(GICV5_IRS_IDR0_PA_RANGE, i);
+		ret = __kvm_device_attr_set(gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
+					    GICV5_IRS_IDR0, &val);
+		if (i <= pa_range)
+			TEST_ASSERT(!ret, "IRS rejected PA range %d", i);
+		else
+			TEST_ASSERT(ret && errno == EINVAL,
+				    "IRS accepted unsupported PA range %d", i);
+
+		kvm_device_attr_get(gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
+				    GICV5_IRS_IDR0, &readback);
+		TEST_ASSERT_EQ(readback, i <= pa_range ? val : idr0);
+	}
+
+	kvm_device_attr_set(gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
+			    GICV5_IRS_IDR0, &idr0);
+}
+
 static void test_vgic_v5_irs_regs_attrs(void)
 {
 	struct kvm_vcpu *vcpu;
@@ -1190,6 +1227,8 @@ static void test_vgic_v5_irs_regs_attrs(void)
 				    GICV5_IRS_IDR0, NULL);
 	TEST_ASSERT(ret && errno == EFAULT, "GICv5 IRS_REGS set with bad pointer");
 
+	test_vgic_v5_irs_pa_range(v.gic_fd);
+
 	/* ID restore validation rejects unsupported values. */
 	ret = __kvm_device_attr_get(v.gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
 				    GICV5_IRS_IDR0, &val);
diff --git a/tools/testing/selftests/kvm/include/arm64/gic_v5.h b/tools/testing/selftests/kvm/include/arm64/gic_v5.h
index 2d455515563e0..7f59b4da3aeb2 100644
--- a/tools/testing/selftests/kvm/include/arm64/gic_v5.h
+++ b/tools/testing/selftests/kvm/include/arm64/gic_v5.h
@@ -75,6 +75,7 @@
 #define GICV5_IRS_SWERR_SYNDROMER1	0x03d0
 
 #define GICV5_IRS_IDR0_SETLPI		BIT(9)
+#define GICV5_IRS_IDR0_PA_RANGE		GENMASK(5, 2)
 #define GICV5_IRS_IDR0_INT_DOM		GENMASK(1, 0)
 #define GICV5_IRS_IDR0_INT_DOM_SECURE		0b00
 

-- 
2.34.1


