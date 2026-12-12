Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3DB606A331
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 00:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LpvS/iFE;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tDfa+8OR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yayUl7dLGynyzDwLr7C++oUu3s/+PwvRtTk+Qk6dtbI=; b=LpvS/iFEZkmiEZubNkGCA1ZIT9
	XB4LsVRtM4c3Rly8uwKRoixBi6y02w669xNYga1UHKhdt39bxU86iBhnZuDTtSbBkEqYYItYr6x6j
	3jNLs/rnPm0VX3MeElw+4mDJos0yi+F6Y3ytLahAVV4XgZd+B1eQWBH7PnsnoTB3dVuXeOeefaFkz
	yew3Su2BAGcqpbQK6ZPt2b1Igm8hqYUr67XM48NOl4qaehgk2ODZrQGPgkaKpTF012QBQOQYC8Cnn
	+jdzYmQX4VTJFe9Rvi4oUL/VwIfQ0UNSZPz5kk/r4H5yKVic9OxckRb4T5ofWm4gyCQyqu0hZa2d9
	vdWpDZbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBCk-00000002GMC-0nmu;
	Sat, 12 Dec 2026 00:43:14 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBCh-00000002GLs-2WP7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 00:43:13 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A9B8A1476;
	Fri, 11 Dec 2026 16:43:05 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9AB203F86F;
	Fri, 11 Dec 2026 16:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797036188; bh=rgnBmKIewv0ObbQ0gd+1NhA9b6VEcf+YK7WeZp8MRvQ=;
	h=From:To:Cc:Subject:Date:From;
	b=tDfa+8ORlFvCMB842hbVlbtXI6FZluL7MIvIje6wBfl1TFHjukh3uWUUj2haxh6Ov
	 sYF6TQdzhYd1QdR95ggktGOavMklLPgODfTcqCLQRYNrBbpOv0P2/gNRzdLCJ5uiTT
	 wdEY+Bpwufegv9z8WfaGR1wWVWRwyo6sF2eszW94=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v2 0/2] KVM: arm64: gic-v5: Fix irq_desc locks taken under the runqueue lock
Date: Sat, 12 Dec 2026 00:42:48 +0000
Message-Id: <20261212004250.1405546-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_164311_781374_34C9F454 
X-CRM114-Status: UNSURE (   6.00  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On GICv5, lockdep reports a false dependency between the host timer
IRQs and the runqueue lock. A separate issue can deadlock the host
when a vCPU migrates during WFI and its doorbell IRQ is threaded.
The timer fix applies from v7.1 and the doorbell fix from v7.4.

Tested on v7.4-rc5 with PROVE_LOCKING on the Arm GICv5 FVP (Base RevC
AEMvA 11.31.28, 8 CPUs, VHE). The vgic_v5 selftest and WFI migration
test passed on non-RT and PREEMPT_RT. The non-RT run used an affinity
notifier on the UART IRQ. The RT run also needed IRQF_NO_THREAD on
GICv5 IPIs.

Changes since v1:
- Move the timer lock class keys into kvm_irq_init().
- Skip the vPE load during WFI so sched-out leaves the doorbell alone
  (Sashiko).
- Rebase onto v7.4-rc6.

v1: https://lore.kernel.org/all/20261116071304.2037895-1-justin.he@arm.com/

Jia He (2):
  KVM: arm64: Give the host timer interrupts a separate lockdep class
  KVM: arm64: gic-v5: Don't make the vPE resident while in WFI

 arch/arm64/kvm/arch_timer.c   | 6 ++++++
 arch/arm64/kvm/vgic/vgic-v5.c | 9 ++-------
 2 files changed, 8 insertions(+), 7 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1


