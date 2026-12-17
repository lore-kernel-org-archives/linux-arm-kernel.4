Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C58606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OC9p7PBs;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dz+tPg4J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I/qgTEWzxqjldVYh4tj29jx6KCTjmLzima6AEFI2VT4=; b=OC9p7PBs4sFUMM
	TJ5Kk3S8xoI3xG4PF4oairz1H8FfaSXHq0d8OVBvJGx60B3Ga0VYCRhwALC/KIPKFoi4HgkCaPtkJ
	xJi6aZ33JyGEC5SI/GTmBgWpAD4Hi19OFVajupA5lbVKJQ4VZjHB7awOHzff7L1YZP4DrAuqk6ujj
	O0/aBkMCaHyg7UDVYesaHsy2iApeUUd47GX6F1z3nMgnKtTI7H73vnrWTXP3b4s481BJPZ7jWM3ba
	O44ajn9nkylijIC4BlpaH3ZNLlFgpHH3ddNYlbmRFPphQICDWu9SluYboVa1z+drkx+Bp9C7rkiBC
	kVt3ZtcK4yBB+u/3oZgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9q9-0000000Gc3I-28Tf;
	Thu, 17 Dec 2026 11:40:05 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9pR-0000000Gbbz-2nNL
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:39:24 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6D3B81575;
	Thu, 17 Dec 2026 03:39:17 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B4DBC3F86F;
	Thu, 17 Dec 2026 03:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797507560; bh=HydD2gmh4dpQJ/6+wNqtDFauJiULLFnZCHDR/7uhkQE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=dz+tPg4JAgFhu1VmYJGhVY2efqoaCX0VlHt5eLyXGMqicQUhEbxFFD3hn6lWRyoTf
	 KBaMgeKMrcdokJPIYOyGAL3hFkOmzcDK4y3qvhABwHstp/y9F6uEcCboB8MRi/cOd8
	 BfVGJA/ZggChTdgiXu2GSCMAAfbZy2MDf1QZ7Mvg=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Thu, 17 Dec 2026 11:38:33 +0000
Subject: [PATCH 06/10] KVM: arm64: gic-v5: Add a helper for RAZ/WI IRS
 registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-kvm-vgicv5-fixes-v1-6-4e187e919e8f@arm.com>
References: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
In-Reply-To: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_033921_787852_9B1CCDE2 
X-CRM114-Status: UNSURE (   8.65  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UPPERCASE_50_75,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The descriptors for unimplemented IRS registers repeat the same
read-as-zero and write-ignore handlers.

Wrap those handlers in a descriptor helper and keep each register's
existing width and access sizes.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 arch/arm64/kvm/vgic/vgic-irs-v5.c | 129 +++++++++++++++-----------------------
 1 file changed, 50 insertions(+), 79 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index 8860b9987c75e..3f8d1bd0e6848 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -702,6 +702,10 @@ static int vgic_v5_mmio_uaccess_write_irs(struct kvm_vcpu *vcpu, gpa_t addr,
 	return 0;
 }
 
+#define REGISTER_IRS_V5_RAZ_WI(off, length, acc)				\
+	REGISTER_DESC_WITH_LENGTH(off, vgic_mmio_read_raz,		\
+				  vgic_mmio_write_wi, length, acc)
+
 static const struct vgic_register_region vgic_v5_irs_registers[] = {
 	/*
 	 * This is the IRS_CONFIG_FRAME.
@@ -718,10 +722,8 @@ static const struct vgic_register_region vgic_v5_irs_registers[] = {
 					  vgic_mmio_write_wi, NULL,
 					  vgic_v5_mmio_uaccess_write_irs, 4,
 					  VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_IDR3, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_IDR4, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_IDR3, 4, VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_IDR4, 4, VGIC_ACCESS_32bit),
 	REGISTER_DESC_WITH_LENGTH_UACCESS(GICV5_IRS_IDR5, vgic_v5_mmio_read_irs_misc,
 					  vgic_mmio_write_wi, NULL,
 					  vgic_v5_mmio_uaccess_write_irs, 4,
@@ -750,26 +752,21 @@ static const struct vgic_register_region vgic_v5_irs_registers[] = {
 	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_CR1, vgic_v5_mmio_read_irs_misc,
 				  vgic_v5_mmio_write_irs_misc, 4,
 				  VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_SYNCR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4,
-				  VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_SYNCR, 4, VGIC_ACCESS_32bit),
 	REGISTER_DESC_WITH_LENGTH_UACCESS(GICV5_IRS_SYNC_STATUSR,
 					  vgic_v5_mmio_read_irs_misc,
 					  vgic_mmio_write_wi,
 					  vgic_v5_mmio_uaccess_read_irs_status,
 					  vgic_mmio_uaccess_write_wi, 4,
 					  VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_SPI_VMR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_SPI_VMR, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
 	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_SPI_SELR, vgic_v5_mmio_read_irs_spi,
 				  vgic_v5_mmio_write_irs_spi, 4,
 				  VGIC_ACCESS_32bit),
 	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_SPI_DOMAINR, vgic_v5_mmio_read_irs_spi,
 				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_SPI_RESAMPLER, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4,
-				  VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_SPI_RESAMPLER, 4, VGIC_ACCESS_32bit),
 	REGISTER_DESC_WITH_LENGTH_UACCESS(GICV5_IRS_SPI_CFGR,
 					  vgic_v5_mmio_read_irs_spi,
 					  vgic_v5_mmio_write_irs_spi, NULL,
@@ -810,81 +807,55 @@ static const struct vgic_register_region vgic_v5_irs_registers[] = {
 					  vgic_v5_mmio_uaccess_read_irs_status,
 					  vgic_mmio_uaccess_write_wi, 4,
 					  VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_MAP_L2_ISTR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_MAP_L2_ISTR, 4, VGIC_ACCESS_32bit),
 
 	/*
 	 * The following registers are only for running VMs. They are not yet
 	 * supported as we don't currently support nested, so expose them as
 	 * read-as-zero/write-ignored.
 	 */
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VMT_BASER, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VMT_CFGR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VMT_STATUSR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VPE_SELR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VPE_DBR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VPE_HPPIR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VPE_CR0, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VPE_STATUSR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VM_DBR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VM_SELR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VM_STATUSR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VMAP_L2_VMTR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VMAP_VMR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VMAP_VISTR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VMAP_L2_VISTR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_VMAP_VPER, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_SAVE_VMR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_SAVE_VM_STATUSR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VMT_BASER, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VMT_CFGR, 4, VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VMT_STATUSR, 4, VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VPE_SELR, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VPE_DBR, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VPE_HPPIR, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VPE_CR0, 4, VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VPE_STATUSR, 4, VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VM_DBR, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VM_SELR, 4, VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VM_STATUSR, 4, VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VMAP_L2_VMTR, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VMAP_VMR, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VMAP_VISTR, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VMAP_L2_VISTR, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_VMAP_VPER, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_SAVE_VMR, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_SAVE_VM_STATUSR, 4, VGIC_ACCESS_32bit),
 
 	/* MEC, MPAM, SWERR - all unimplemented */
 
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_MEC_IDR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_MEC_MECID_R, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_MPAM_IDR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_MPAM_PARTID_R, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 4, VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_SWERR_STATUSR, vgic_mmio_read_raz,
-				  vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_SWERR_SYNDROMER0,
-				  vgic_mmio_read_raz, vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
-	REGISTER_DESC_WITH_LENGTH(GICV5_IRS_SWERR_SYNDROMER1,
-				  vgic_mmio_read_raz, vgic_mmio_write_wi, 8,
-				  VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_MEC_IDR, 4, VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_MEC_MECID_R, 4, VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_MPAM_IDR, 4, VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_MPAM_PARTID_R, 4, VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_SWERR_STATUSR, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_SWERR_SYNDROMER0, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
+	REGISTER_IRS_V5_RAZ_WI(GICV5_IRS_SWERR_SYNDROMER1, 8,
+			       VGIC_ACCESS_64bit | VGIC_ACCESS_32bit),
 
 	/* CoreSight identification registers */
 	REGISTER_DESC_WITH_LENGTH(GICV5_CORESIGHT_DEVARCH,

-- 
2.34.1


