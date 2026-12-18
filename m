Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B908606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JbTWokE2;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BmflvciX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ztjGIZi4VuhNBsaLGUzqy3LKECKmOApFUOk0WwFKS6E=; b=JbTWokE2ID/J6l
	joWXG/0emRR91qJiD2/gg2mcfadh6leWigrrR81VMMKIQag6uJlwYh6JLFIlKkVMG5fInRVwayy+h
	XKbH11WLlJRnu1E9Acexk57mrG6OgheRQa2BUccVqGHAA2RT9xjT7E4kn+Y04WaH1OvLOxpcT6n5j
	SBwyfmlpTyLIQ7tN2q/tUQtZRLiu/Ung2jjSqenC9+DJmvbJV2954JO5s2HkLvZ3v94T0pufP0Iz5
	ikdR8GrcrBJVNJbdoVdVtDtK3yf1vEPHs3SZdRqsveCs0jv6KbaVGh0kiUnjKz0PCSXflYTcMLvuL
	THfeAUFqYZFv3ga31GzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea1m-00000002wFr-0rS7;
	Fri, 18 Dec 2026 15:37:50 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea1d-00000002wCm-0kAW
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:37:43 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A88671AC1;
	Fri, 18 Dec 2026 07:37:37 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C957E3F86F;
	Fri, 18 Dec 2026 07:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608260; bh=kUsTkuTxfK9j6EDz9IBuY02w1geLlmV09EcwrpQkLxw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=BmflvciXr+if4lnhsLqyBjrWDIQz30FbKHO7kcgF+Vzs5VZc94zqOs59XOLgSgMyE
	 Y1BTcHM0jcLY+S3URA5tXbZUdJPkU6HQo4IH8kgul/RT4T+n9izmjc9JdwxGq4hZAO
	 KtHCH0akJkkPZnRMNcLuI3uBSc2gFjPldqAOo100=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:36:55 +0000
Subject: [PATCH v2 05/10] KVM: arm64: gic-v5: Simplify validation of the
 guest IST format
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-kvm-vgicv5-fixes-v2-5-99358ca7fa6b@arm.com>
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
X-CRM114-CacheID: sfid-20261218_073742_747903_488B09D5 
X-CRM114-Status: UNSURE (   9.35  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The virtual IRS advertises linear ISTs without metadata. Userspace
restore also rejects IDR2 values that advertise two levels or
metadata.

Check that IST_CFGR selects a linear table with 4-byte entries.
Keep checking the LPI ID width against the limits advertised in
IDR2.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 arch/arm64/kvm/vgic/vgic-irs-v5.c | 26 ++++++--------------------
 1 file changed, 6 insertions(+), 20 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index 2fee7132f8a23..8860b9987c75e 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -334,29 +334,15 @@ static void vgic_v5_mmio_write_irs_spi(struct kvm_vcpu *vcpu, gpa_t addr,
 
 static bool vgic_v5_ist_cfgr_valid(struct vgic_v5_irs *irs)
 {
-	unsigned int expected_istsz;
+	unsigned int lpi_id_bits = irs->ist_cfgr.lpi_id_bits;
 
-	if (irs->ist_cfgr.lpi_id_bits < irs->idr2.min_lpi_id_bits ||
-	    irs->ist_cfgr.lpi_id_bits > irs->idr2.id_bits)
+	if (lpi_id_bits < irs->idr2.min_lpi_id_bits ||
+	    lpi_id_bits > irs->idr2.id_bits)
 		return false;
 
-	if (!irs->idr2.istmd)
-		expected_istsz = GICV5_IRS_IST_CFGR_ISTSZ_4;
-	else if (irs->ist_cfgr.lpi_id_bits >= irs->idr2.istmd_sz)
-		expected_istsz = GICV5_IRS_IST_CFGR_ISTSZ_16;
-	else
-		expected_istsz = GICV5_IRS_IST_CFGR_ISTSZ_8;
-
-	if (irs->ist_cfgr.istsz != expected_istsz)
-		return false;
-
-	if (irs->ist_cfgr.structure && !irs->idr2.ist_levels)
-		return false;
-
-	if (!irs->ist_cfgr.structure)
-		return true;
-
-	return irs->ist_cfgr.l2sz == irs->idr2.ist_l2sz;
+	/* IDR2 advertises only linear ISTs without metadata. */
+	return irs->ist_cfgr.istsz == GICV5_IRS_IST_CFGR_ISTSZ_4 &&
+	       !irs->ist_cfgr.structure;
 }
 
 static u64 vgic_v5_read_irs_ist_baser(struct vgic_v5_irs *irs)

-- 
2.34.1


