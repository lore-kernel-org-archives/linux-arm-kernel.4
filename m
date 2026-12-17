Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA68606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LyMNaspP;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=l6dw8I2d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aT3t1k9GEuY6ZWxBp1Zn6yt0U3ZexSyxc/82HmQ3XwM=; b=LyMNaspPTFSbOD
	IJHfQIFrqjlUZ9qAFlQ/41+uAQwiYqUPL6+Ne7h2DjsrQn1B0EZtq6GubGiJFXwkkKhPzYdQfbj/p
	UwQt06HCU8nLyJesZA0bZvosx5TtkR3ncKy3hjFM0fjPikZ32na8nPnEL8hYhz9UgCIqQzQlhtn/f
	YhuapnsXlJflBqLQBfFaVUjzhKayb9jf1rgv00t7Aka8nT0IyIdltWRKx6oUpjxmPZGcOSYY+xpON
	R84pLquNwTOUiUK3gz3ZHDBxnSNrYjX1+5oBWuvxF0lDlc+fNvuqdFbpu3tgzfNkjsyHeEnVdRTY0
	3C262f6u296TIadIotuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9pU-0000000GbfN-1mxQ;
	Thu, 17 Dec 2026 11:39:24 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9pJ-0000000GbZT-00uj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:39:15 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D57131575;
	Thu, 17 Dec 2026 03:39:08 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 307993F86F;
	Thu, 17 Dec 2026 03:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797507551; bh=mYooRFjU25POsIeUqv5TMlZCCRVRZqpDy1bHnRWjtOE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=l6dw8I2dhk3Yfb3OAcIIHuSfCoj8oJoqEltQFmYRONnx7M9Y4lNBt1oKznCTdv+jD
	 dVdF2QmOK3enZaCezyMeWpVQxfAmkloxHqhUr/vgrN5f2p2oNdva7c1xMd0JLIOtj8
	 g3vbV89wtcbOlPWMQp/YjpwKVGgeZp182dx+9F1M=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Thu, 17 Dec 2026 11:38:28 +0000
Subject: [PATCH 01/10] KVM: arm64: gic-v5: Add a shared PA range helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-kvm-vgicv5-fixes-v1-1-4e187e919e8f@arm.com>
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
X-CRM114-CacheID: sfid-20261217_033913_331781_1DFF4545 
X-CRM114-Status: GOOD (  10.20  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The virtual IRS and ITS need to express KVM's address limit in their
PA_RANGE fields. kvm_get_pa_bits() gives us a width in bits, and the
register fields use the architectural PARange encoding.

Add vgic_v5_get_pa_range() in the common GICv5 code. Start with the
52-bit encoding and step down until the encoded width fits within
KVM's limit. Both emulations can use this conversion when setting
their default range and validating values restored by userspace.

Suggested-by: Oliver Upton <oupton@kernel.org>
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Link: https://lore.kernel.org/r/auu-lARR4dQk2D3g@kernel.org
---
 arch/arm64/kvm/vgic/vgic-v5.c | 18 ++++++++++++++++++
 arch/arm64/kvm/vgic/vgic.h    |  1 +
 2 files changed, 19 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 91810fbd99afa..605b910e130b7 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -20,6 +20,24 @@
 static int vgic_v5_irs_assign_vmt(bool two_level, u8 vm_id_bits, phys_addr_t vmt_base);
 static int vgic_v5_irs_clear_vmt(void);
 
+/*
+ * kvm_get_pa_bits() returns a bit count, but the IRS and ITS PA_RANGE fields
+ * use the architectural PARange encoding (e.g. 48 bits is encoded as 5).
+ * Round down so we don't advertise a range beyond KVM's limit, and use the
+ * same limit when validating values restored by userspace.
+ */
+u8 vgic_v5_get_pa_range(struct kvm *kvm)
+{
+	u8 parange = ID_AA64MMFR0_EL1_PARANGE_52;
+	u32 pa_bits = kvm_get_pa_bits(kvm);
+
+	while (parange &&
+	       id_aa64mmfr0_parange_to_phys_shift(parange) > pa_bits)
+		parange--;
+
+	return parange;
+}
+
 /*
  * Not all PPIs are guaranteed to be implemented for GICv5. Deterermine which
  * ones are, and generate a mask.
diff --git a/arch/arm64/kvm/vgic/vgic.h b/arch/arm64/kvm/vgic/vgic.h
index 71c481ddd98d6..6100687a8e561 100644
--- a/arch/arm64/kvm/vgic/vgic.h
+++ b/arch/arm64/kvm/vgic/vgic.h
@@ -383,6 +383,7 @@ void vgic_debug_init(struct kvm *kvm);
 void vgic_debug_destroy(struct kvm *kvm);
 
 int vgic_v5_probe(const struct gic_kvm_info *info);
+u8 vgic_v5_get_pa_range(struct kvm *kvm);
 void vgic_v5_reset(struct kvm_vcpu *vcpu);
 int vgic_v5_init(struct kvm *kvm);
 int kvm_vgic_v5_irs_init(struct kvm *kvm, unsigned int nr_spis);

-- 
2.34.1


