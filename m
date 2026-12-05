Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F86E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 10:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VH121I+a;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzbNRJvx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pZGgMVnIJ+Pgh4zV9SZpRnoecgGOzFOQCCbTB+aHhco=; b=VH121I+aSShXJPtK7zklB8mLej
	XfAIphQ149Tvr4mH2Vs+JT9KNJYh0mK1ikLkUhSjw2tv+o4c0Jj3QV5AYjnxh4l3GFpPyx7+VwWzz
	1DxXnARfuR+VAGj3vTetShTXVDNJOfykSqkLBl3M6h2VHW8aGXCqe8gVi5IKOd+H3LrbjNRoB+A2f
	M0ifSEKoknjuWlTrskO4I59bECNU5b1gv8X9QanBm4zuBtmrwVyKCr5h9jtMByiABbYBFDbqk8cyb
	NPvYNvFkTGnHgwboQ4hgMjj85897yIgiHE6tS8bFwTlpzDRVDNVnmWbvCy4BBWPOPkfAzcDG8yJC3
	xg6sn3LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnDw-00000002IVZ-2ce9;
	Sat, 05 Dec 2026 10:42:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnD7-00000002HwP-188G
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 10:41:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B735415EA;
	Sat,  5 Dec 2026 10:41:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0F381F00A12;
	Sat,  5 Dec 2026 10:41:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467304;
	bh=pZGgMVnIJ+Pgh4zV9SZpRnoecgGOzFOQCCbTB+aHhco=;
	h=From:To:Cc:Subject:Date;
	b=YzbNRJvxPBA47cDI0wQ2yfCMalzSi3RDwgUbuQP+eQdeww8TlFLBXbPybufj6GIF3
	 HDSsF1S+m2cqBV6Q1ztgC3me16IqtcYjYgLroPZm58oF+HwHs8au38SjB94Xknu2k6
	 dDIfng5o+DR9pk9NbVLaCkObHiCNOPAlumUacjRgAOEKoc8oML48c8KcIqaJDi4JUl
	 E5bLCSWHhzsNmbG17YE5V9SaWUvvm5+WlwYIZcyXjY5vljBbJHdB5KMOZmoYv/uhRj
	 bEFKy1FGNJBqn0IHVF0K/Syo1w1QcA9qVVglyjARqsRhdZlwUELWcjbq63z8ZU2Bjc
	 Pv+fAbc8IE+dw==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnD5-00000007UWT-1AI2;
	Sat, 05 Dec 2026 10:41:43 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH 6.6.y 0/5] KVM/arm64 stable fixes
Date: Sat,  5 Dec 2026 10:41:33 +0000
Message-ID: <20261205104138.1432063-1-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, pbonzini@redhat.com, stable@vger.kernel.org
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

    - Make the ITS MOVALL command a full synchronisation point for the
      whole VM, stopping it so that the command can execute withough
      having to fight for locks.

    - Bound PINTID during ITE table restore, avoiding the possibility
      that the guest plants an out-of-range LPI INTID in its own
      in-memory ITS tables prior to restore.

    - Do not blindly trust the vINTID field coming from KVM, and
      reject anything that is out of the boundaries that the hardware
      ITS is configured to support.

    - Add signal_pending checks to the scan_its_table() loop; device
      table entries with num_eventid_bits = 16 (or 65536 EventIDs per
      device) are valid but takes a long time to restore.

    - Remove quadratic complexity from the algorithm used to prune
      IRQs sitting in the AP list has a quadratic complexity, and
      simplify the locking while at that.

Marc Zyngier (3):
  KVM: arm64: vgic-its: Stop the VM when handling MOVALL
  irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
  KVM: arm64: vgic: Linearise AP list pruning process

Raghavendra Rao Ananta (2):
  KVM: arm64: vgic-its: Bound PINTID during ITE table restore
  KVM: arm64: vgic-its: Add signal checks in scan_its_table()

 arch/arm64/kvm/vgic/vgic-its.c   |  19 +++-
 arch/arm64/kvm/vgic/vgic.c       | 170 ++++++++++++++++---------------
 drivers/irqchip/irq-gic-v3-its.c |   3 +-
 3 files changed, 107 insertions(+), 85 deletions(-)

-- 
2.47.3


