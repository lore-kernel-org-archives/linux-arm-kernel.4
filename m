Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CC5606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3LoLv31/;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KSpCUXxJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=91sa+1C4zwlH4yKFYKfz20nRWRVoi75HaNH0dbGQW+g=; b=3LoLv31/xz0Eo8
	3cSYGhjEuFRK7nJmq2PENxX296N/h0VZIB/gQq1APo8kTv1IMv2afxTib0q39j3+t+rbO4hFZVlMa
	G7Oq2CDcJpPVYKtairyX1U5P7D67brBKyvD2KT5HPRr29AqFCh9wx9p2mS3QBu8I5TYNIb3/jfvRq
	gEATVeOoTfwdh5NnssC9g5+OPmf+eIy6vICAqSUUFhuIfvB+OGJrAfGpl93aA29Lb2K0H2/3hCH/n
	ARWRXtzp260oiHgxNSs85nM+BAh8DeJeqvSOuw0OWoIGSqCm/QIfQShlutDwTGHPPutvqphhWqCOE
	cw89CTmURFG/sQJggcYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea1m-00000002wFh-0KJa;
	Fri, 18 Dec 2026 15:37:50 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea1b-00000002wBN-3IYo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:37:42 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C224C1BA8;
	Fri, 18 Dec 2026 07:37:35 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E1ED33F9AB;
	Fri, 18 Dec 2026 07:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608258; bh=coFMWYY6S9lLIfH9tBSWbK7v3F0afig8bhKnG9Yu08A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=KSpCUXxJ5EG5yc+wl/PgH/AcqiLJ/5WMRLLYzzLF5tzw1Cz2SeGmzTd8DQJZse/Kg
	 k5yo+zShB2QlM9cC2t84vjwmGgxMs1B8jTn2H+RfvWke45f9Wg3MBAlXKR2ToyU2V5
	 7+vOOxPZbUQbIs+fPSOkehJv6tm/qmPyDGnS7+Ww=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:36:54 +0000
Subject: [PATCH v2 04/10] KVM: arm64: gic-v5: Simplify SPI selection for
 the single virtual IRS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-kvm-vgicv5-fixes-v2-4-99358ca7fa6b@arm.com>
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
X-CRM114-CacheID: sfid-20261218_073739_900794_601C82FB 
X-CRM114-Status: GOOD (  15.37  )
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

The virtual IRS owns every SPI and starts at ID zero. IDR5 and IDR6
therefore advertise the same count, and userspace cannot restore a
different count or a nonzero IDR7 base.

Use the local SPI count as the exclusive upper bound for SPI_SELR.
A zero count already rejects every unsigned ID. Return zero for IDR7
and validate the migration value against zero, since the base is fixed.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 arch/arm64/kvm/vgic/vgic-irs-v5.c | 30 +++++++++---------------------
 include/kvm/arm_vgic.h            |  4 ----
 2 files changed, 9 insertions(+), 25 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index 5c4d0a630c44a..2fee7132f8a23 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -81,8 +81,8 @@ static unsigned long vgic_v5_mmio_read_irs_misc(struct kvm_vcpu *vcpu,
 		value = FIELD_PREP(GICV5_IRS_IDR6_SPI_IRS_RANGE, irs->idr6.spi_irs_range);
 		break;
 	case GICV5_IRS_IDR7:
-		value = FIELD_PREP(GICV5_IRS_IDR7_SPI_BASE, irs->idr7.spi_base);
-		break;
+		/* The single virtual IRS owns all SPIs, starting at ID 0. */
+		return 0;
 	case GICV5_IRS_IIDR:
 		/* Revision, Variant, ProductID are implementation defined */
 		value = FIELD_PREP(GICV5_IRS_IIDR_PRODUCT_ID, PRODUCT_ID_KVM);
@@ -223,23 +223,12 @@ static void vgic_v5_mmio_write_irs_misc(struct kvm_vcpu *vcpu, gpa_t addr,
 
 static bool vgic_v5_is_spi_selr_valid(struct vgic_v5_irs *irs, u32 id)
 {
-	/* Invalid - we don't have any SPIs at all */
-	if (irs->idr5.spi_range == 0)
-		return false;
-
-	/* Invalid - we don't have any on this IRS */
-	if (irs->idr6.spi_irs_range == 0)
-		return false;
-
-	/* Invalid - ID is less than min */
-	if (id < irs->idr7.spi_base)
-		return false;
-
-	/* Invalid - ID is greater than max */
-	if (id >= (irs->idr7.spi_base + irs->idr6.spi_irs_range))
-		return false;
-
-	return true;
+	/*
+	 * The single virtual IRS owns every SPI starting at ID 0, so
+	 * the local SPI count is the exclusive upper bound. A zero
+	 * count rejects every SPI.
+	 */
+	return id < irs->idr6.spi_irs_range;
 }
 
 static unsigned long vgic_v5_mmio_read_irs_spi(struct kvm_vcpu *vcpu,
@@ -681,7 +670,7 @@ static int vgic_v5_mmio_uaccess_write_irs(struct kvm_vcpu *vcpu, gpa_t addr,
 			return -EINVAL;
 		break;
 	case GICV5_IRS_IDR7:
-		if (FIELD_GET(GICV5_IRS_IDR7_SPI_BASE, val) != irs_data->idr7.spi_base)
+		if (val & GICV5_IRS_IDR7_SPI_BASE)
 			return -EINVAL;
 		break;
 	case GICV5_IRS_IST_BASER:
@@ -1086,7 +1075,6 @@ int kvm_vgic_v5_irs_init(struct kvm *kvm, unsigned int nr_spis)
 	/* We have a single IRS, only. All SPIs reside here! */
 	irs->idr5.spi_range = nr_spis;
 	irs->idr6.spi_irs_range = nr_spis;
-	irs->idr7.spi_base = 0;
 
 	irs->cr1.sh = 0;
 	irs->cr1.oc = 0;
diff --git a/include/kvm/arm_vgic.h b/include/kvm/arm_vgic.h
index 4b2c41917b77c..71025d814c331 100644
--- a/include/kvm/arm_vgic.h
+++ b/include/kvm/arm_vgic.h
@@ -455,10 +455,6 @@ struct vgic_v5_irs {
 		u32 spi_irs_range;
 	} idr6;
 
-	struct {
-		u32 spi_base;
-	} idr7;
-
 	struct {
 		u8 sh;
 		u8 oc;

-- 
2.34.1


