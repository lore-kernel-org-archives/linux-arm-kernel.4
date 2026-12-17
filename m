Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4448F606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3EIC7lqf;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=O25m6hFO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ucbkTwrNcDeBaM2zso/4aYHBHixdj/4GAHhBo21BBh8=; b=3EIC7lqfVV+cm6
	3+op66XS+YHR3IW7U7ENbJda1G9pMTwMXxRETIhtSGdShP+PPSLg6Bh2rxaHUsnpaHUhnKFENqQU6
	RG1+eZ/scrcTTloJ0EVFtHD05Dpr/O9Fs900gjpxCu5jIc71oMXzAbpDbLMKbzB5nwqCB6K1RI8Kd
	pkS3OPxC5d7U6XKwoOvNTDDM5BJ8+kOpauGyAXxNwbqm58GoSOMcyF8FLbDSN1Ey/2TkSIO9zoYna
	1OuN1U5wcofvw5v9vkQwCMshNAndWJZ9wInRGMGO6P2tW+Xp09cC/ilMyMHGaHaO/YnuqsWQLfGNw
	levWgqjYG5yGcIu+C7ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9q9-0000000Gc3a-2XTe;
	Thu, 17 Dec 2026 11:40:05 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9pV-0000000Gbbz-2WKo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:39:26 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 83B001A25;
	Thu, 17 Dec 2026 03:39:22 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D3B823F86F;
	Thu, 17 Dec 2026 03:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797507565; bh=BvLYO9dqJUl4/HsYdVCz0gBnnZK8IoKJUptDLDoKnBc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=O25m6hFOnv3r3Wq+sFdyTqeB1qyXs54jqRtqVMnKnhqWmpYWOgzKIL6D4jJYXAdbj
	 D75vDTb2Ei2iO7IQ4kNCZIDZyiYecpCwVc1con+xWGxhft8gtSKb+ertVzzJAQ4heP
	 BV1zUyv3/OIe71FbOjxHJHEJ6WLjttkGFRkJOIic=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Thu, 17 Dec 2026 11:38:36 +0000
Subject: [PATCH 09/10] KVM: arm64: vgic-v5: Report irqfd resampling as
 unsupported
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-kvm-vgicv5-fixes-v1-9-4e187e919e8f@arm.com>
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
X-CRM114-CacheID: sfid-20261217_033925_732372_D78FD54F 
X-CRM114-Status: GOOD (  11.99  )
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

KVM advertises KVM_CAP_IRQFD_RESAMPLE for VGICv5 VMs. With GICv5,
hardware handles guest interrupt deactivation and there is no
maintenance interrupt to notify KVM. KVM therefore can't deassert
the resampled interrupt and signal the resamplefd, even though
userspace was told it could use this path.

Set no_irqfd_resample at the end of successful VGICv5 creation
and use it to answer the VM capability query. Userspace can then
choose an interrupt path as soon as KVM_CREATE_DEVICE succeeds,
before it initialises the VGIC.

Fixes: 9b7aa05533f1b ("KVM: arm64: gic-v5: Probe for GICv5 device")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 arch/arm64/kvm/arm.c            | 4 +++-
 arch/arm64/kvm/vgic/vgic-init.c | 3 +++
 include/kvm/arm_vgic.h          | 1 +
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 6db64bf201feb..5aee0280561a1 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -410,6 +410,9 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_IRQCHIP:
 		r = vgic_present;
 		break;
+	case KVM_CAP_IRQFD_RESAMPLE:
+		r = !kvm || !kvm->arch.vgic.no_irqfd_resample;
+		break;
 	case KVM_CAP_IOEVENTFD:
 	case KVM_CAP_USER_MEMORY:
 	case KVM_CAP_DESTROY_MEMORY_REGION_WORKS:
@@ -427,7 +430,6 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_VCPU_ATTRIBUTES:
 	case KVM_CAP_PTP_KVM:
 	case KVM_CAP_ARM_SYSTEM_SUSPEND:
-	case KVM_CAP_IRQFD_RESAMPLE:
 	case KVM_CAP_COUNTER_OFFSET:
 	case KVM_CAP_ARM_WRITABLE_IMP_ID_REGS:
 	case KVM_CAP_ARM_SEA_TO_USER:
diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b7420..0ae1ed7cd210f 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -217,6 +217,9 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 		 * time they will be correct.
 		 */
 		kvm_timer_init_vm(kvm);
+
+		/* VGICv5 doesn't notify KVM when an interrupt is deactivated. */
+		kvm->arch.vgic.no_irqfd_resample = true;
 	}
 
 	goto out_unlock;
diff --git a/include/kvm/arm_vgic.h b/include/kvm/arm_vgic.h
index 02921824b005c..9008a7dd0b9c1 100644
--- a/include/kvm/arm_vgic.h
+++ b/include/kvm/arm_vgic.h
@@ -459,6 +459,7 @@ struct vgic_dist {
 
 	/* Do injected MSIs require an additional device ID? */
 	bool			msis_require_devid;
+	bool			no_irqfd_resample;
 
 	int			nr_spis;
 

-- 
2.34.1


