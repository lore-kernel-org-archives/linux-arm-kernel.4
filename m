Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D0C606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tZCDGL2G;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=iOuM/uyS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E6REo5YsUT63dv+5pxI99eI4gWyM1P7V9nI5/EDYWfE=; b=tZCDGL2Gu8BSgwZcvYwlz019yw
	O8KH+ElpBbgz+Pk+v+6lduWX26jpEnHpGcaCxVDmilMNm5cmFcG2mYNz6LKrbw/2UFRCab9TPQL9o
	PbyQItsHFnf3HoVaz6Lg3IzRnMLxubPHVyYuihXSC8rDW0bU+rWfbnwUB9qeF7T+uwLhwmCaA4njk
	UYne5nApdTYe8cV+6oWeQS08HOY7akk4tRacinBgN4yt9T3ssXAObgOnqlVZ+MoXa7vhBFPIfZ1IW
	xphL0WJgT7rsA4ROkGX8H1uZVa1LAgEgHWNLE5ghoa7JnSAL0a6lc05nsn/ZfQWTVRpQ9ds6X+WEE
	AO7zttgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRh-00000004Vc9-1j1f;
	Sun, 13 Dec 2026 10:04:45 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRS-00000004VAP-1TiP
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:33 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3D16814BF;
	Sun, 13 Dec 2026 02:04:24 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 4A8DC3F7B4;
	Sun, 13 Dec 2026 02:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797156266; bh=XGcrmFtFiOTv09MoFgz3XWuRSaBW/Q0xwH1R3jIh9AE=;
	h=From:To:Cc:Subject:Date:From;
	b=iOuM/uyS7w7dpqKtQm2fbIYzE9o6hQ/T2sb1pI4p4XiiUC9nrpTuXWSRk94MQdr1m
	 cNSZ85L80xvbC+G7rHjkIwI+66CA8DsWWskNherbCuyBav3UQZuwKLzDN5OefUzrCb
	 RWPP3fwfmJSSanYMSE5dHPQk2sFWqBlGnwCSWcGE=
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
Subject: [PATCH v3 0/3] KVM: arm64: Fix GICv5 timer lockdep and WFI doorbell handling
Date: Sun, 13 Dec 2026 10:00:40 +0000
Message-Id: <20261213100043.741587-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020430_632838_3F0F59C2 
X-CRM114-Status: UNSURE (   4.73  )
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

The host timer PPIs share a lockdep class with device IRQs. Give them
a separate class. GICv5 also needs to preserve doorbell requests while
a vCPU is in WFI and pick up IRS enable changes while it sleeps.

With WFI trapping forced on the Arm GICv5 FVP, v2 missed the SPI
wakeup in all five runs. With this series all five passed. The WFI
migration test recorded no doorbell affinity changes from sched-out.

Changes since v2:
- Handle IRS reloads during WFI before changing vgic_v5_load().
  The timer and vPE residency patches are unchanged.

v2: https://lore.kernel.org/all/20261212004250.1405546-1-justin.he@arm.com/

Jia He (3):
  KVM: arm64: Give the host timer interrupts a separate lockdep class
  KVM: arm64: gic-v5: Leave WFI on an IRS reload request
  KVM: arm64: gic-v5: Don't make the vPE resident while in WFI

 arch/arm64/kvm/arch_timer.c   | 6 ++++++
 arch/arm64/kvm/arm.c          | 4 ++++
 arch/arm64/kvm/vgic/vgic-v5.c | 9 ++-------
 3 files changed, 12 insertions(+), 7 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1


