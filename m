Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1F5606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=42ZSbblU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+JiSeKq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=90jbBknrvi/zS9zoqY23+NXxmU/e86xe9mXV48w2sWs=; b=42ZSbblUyAbLsY3CfaoQaQPUmm
	b9sqcrwOm6i5lXmpBApIr7QNFLYp1/mxW/R9ilPtabZunfdBNxnDFUI7p91TB8CAebbvf/vcXzcgT
	DkrPr0iMlgD0HEzk2uX+lghV9X3NqPyiH/Kp1Nq5yiYj8VzsA0QQBAHcw9IQXewjR6zxorAvjfbuT
	FBTHKg8FeKCm2joTifIBbg2NA15D8w0dBfCWvQ1io+F5itZVnv6wv5hG4BcQ/pCSUC+4xB6U/o6ps
	0tvG2wf23b2X6V6rTgNtC8Je/NcqKwgw4GqaLk2MY0x+Fw3sFY/ivx3EHEsJTsvscWxk0iPD1PZu6
	U7ZL9VoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZMN-00000002pS2-0kxC;
	Fri, 18 Dec 2026 14:55:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZML-00000002pQy-3UNb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:55:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0E42862823;
	Fri, 18 Dec 2026 14:55:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEC611F000E7;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605700;
	bh=90jbBknrvi/zS9zoqY23+NXxmU/e86xe9mXV48w2sWs=;
	h=From:To:Cc:Subject:Date;
	b=P+JiSeKqzjVEjqNi0zAbmppipLyy2uQt7jTqZrwMJ2ci+zJoBSLcJvJSibVW0VgRU
	 aRGZ69s573RwmRCxUAICGN0oHxXFi+A44ysbWojCbTT1bby7GQmM5z615772x6UA0b
	 cOG3xZHId9yaZxFvP7KBMZmfGpUyX+pcft7k8+Rwqq+moPeKjMFWwwERSfrrMpPRjG
	 ZfU4iDuSpd7uENxInmlGqESD855iARICKnGwHfaIPk0TA5FcWZjgBe+n/QW1/vbFYN
	 roRYgyWoPTj9HAWouRAF7AthXCjQqhG/v2Q8Fyi8Vef5TaNrslG3U1glek2acO2tZ2
	 PdNsI680BNuCQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xeZMH-0000000DBAg-3ceC;
	Fri, 18 Dec 2026 14:54:57 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Jia He <justin.he@arm.com>
Subject: [PATCH 0/8] KVM: arm64: vgic: Rework WFI entry/exit (and a bit more)
Date: Fri, 18 Dec 2026 14:54:46 +0000
Message-ID: <20261218145455.3631025-1-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, sascha.bischoff@arm.com, justin.he@arm.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Justin reported a number of issues in [1], but neither me nor Sascha
were overly keen on the proposed changes. This series is our take on
the problems.

Patch #1 Moves the timer handling in the presence of GICv5 to behave
exactly like the rest of the herd, doing everything on load rather
than on put.

Patches #2-5 clean up the WFI handling so that it becomes
understandable, removing a bunch of pointless state tracking in the
process.

Patches #6-8 finally solve the bugs that Justin reported, allowing a
vcpu to wake-up from WFI when the GIC becomes enabled from *another*
vcpu (yeah, that's pretty niche). The nice part is that it uses a
common infrastructure for this purpose.

The overall result appears to be a bit cleaner, and deals with less
state (which I always find a desirable outcome).

Justin, I used your proposed test to verify the GICv4 behaviour, but
it isn't in a shape that would allow merging as is. I'd appreciate it
if you could rework it so that it is both self-contained and not
requiring root access.

Thanks,

	M.

[1] https://lore.kernel.org/all/20261213100043.741587-1-justin.he@arm.com

Marc Zyngier (4):
  KVM: arm64: Disentangle vgic_{put,load}()'s handling of WFI
  KVM: arm64: vgic-v4: Drop custom tracking of residency
  KVM: arm64: vgic: use a common KVM_REQ_RELOAD_GIC request
  KVM: arm64: vgic-v3: Unblock WFI when enabling the distributor

Sascha Bischoff (4):
  KVM: arm64: Move timer PPI unmasking to GICv3 load on GICv5 hosts
  KVM: arm64: vgic-v5: Drop the vPE resident shadow state
  KVM: arm64: Use KVM_REQ_UNBLOCK as WFI exit method
  KVM: arm64: vgic-v5: Unblock WFI when enabling the IRS

 arch/arm64/include/asm/kvm_host.h  |  3 +-
 arch/arm64/kvm/arch_timer.c        | 36 ++++++++++++++-------
 arch/arm64/kvm/arm.c               | 40 +++++++++++------------
 arch/arm64/kvm/hyp/vgic-v5-sr.c    | 10 +-----
 arch/arm64/kvm/vgic/vgic-irs-v5.c  |  4 +--
 arch/arm64/kvm/vgic/vgic-mmio-v3.c |  2 +-
 arch/arm64/kvm/vgic/vgic-v4.c      |  7 ++--
 arch/arm64/kvm/vgic/vgic-v5.c      | 18 ++---------
 arch/arm64/kvm/vgic/vgic.c         | 51 ++++++++++++++++++++++++++++--
 arch/arm64/kvm/vgic/vgic.h         |  7 ++++
 drivers/irqchip/irq-gic-v4.c       | 15 ++-------
 include/kvm/arm_vgic.h             |  3 --
 include/linux/irqchip/arm-gic-v4.h |  2 --
 include/linux/irqchip/arm-gic-v5.h |  1 -
 14 files changed, 110 insertions(+), 89 deletions(-)

-- 
2.47.3


