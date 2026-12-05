Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BBA606A688
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 10:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f6oMks+v;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/tCF2Wj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BJp4UEwBul2JOLvk2/8AQbOaeEt7G4Wy5csd1sgtuTw=; b=f6oMks+veIgNzn/rMNSnwnC6QD
	dZ+FodbNotGn/y/LBXInxuiZwz4g6WDe5zILNBRL06fhz4Rr6pHbZwCdfwqUAL84k9YTXXS8M/spc
	qQ1dAxUuzAbsPoIlpIllYSwiFsNC7b+jIaFJwvbhKmlZUd6Mu4QAtIMvay7GgTJQBlpH1oO503vZQ
	UZaEH6alGzFmCOT/TyQZdLZ3X+RcYovkwNbDuwXzU7kS2Ahl3RMFBjIP0V/BpUr3P1Fmo+f/THUjq
	aFO2D6rQkKQ1VmP8POSZbkiWkeo/GKlvbPKleB3CrO6eBPxo7AkfNPW4mQ8Do6IXJyamFnEPpxZ0N
	zwUdV6SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnD6-00000002HwL-3UWm;
	Sat, 05 Dec 2026 10:41:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnCu-00000002Hnh-2GV6
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 10:41:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4C40944192;
	Sat,  5 Dec 2026 10:41:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4041F00A1E;
	Sat,  5 Dec 2026 10:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467292;
	bh=BJp4UEwBul2JOLvk2/8AQbOaeEt7G4Wy5csd1sgtuTw=;
	h=From:To:Cc:Subject:Date;
	b=S/tCF2Wju/oZ5w22rkqz1Putdyg041wqDYq1ZW0j+nIEH5yErmjYkMORD3EkFSKfG
	 MxH1tpl3hEsJbpXDJGvUvKszjT8RiDe535bmQhGtaGht4by5/3MkteTItPQNuPZ9qY
	 tEFvGhipIfgZQOgw8IkLtd0jFK3cywe/gsl/bBAJk94xMUGnxn3Jl82f3Uyz5KmNS1
	 AGJBPeLZa/RMGQj05zEn4D4Mrk6dgUTnbO9HB5gUlhXWNpxOfzWcmYy3eFSPfu4/iv
	 Nhz/zzPYtRHJsaGmktVqvIaTPPv/suPLurp1TXSmCjo1ORNtkNUOANLOaRg9SuIIir
	 SpIgBHmSKKSMQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnCs-00000007USd-1qaM;
	Sat, 05 Dec 2026 10:41:30 +0000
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
Subject: [PATCH 6.18.y 0/5] KVM/arm64 stable fixes
Date: Sat,  5 Dec 2026 10:41:22 +0000
Message-ID: <20261205104127.1431965-1-maz@kernel.org>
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

 arch/arm64/kvm/vgic/vgic-its.c   |  17 ++-
 arch/arm64/kvm/vgic/vgic.c       | 171 +++++++++++++++----------------
 drivers/irqchip/irq-gic-v3-its.c |   3 +-
 3 files changed, 103 insertions(+), 88 deletions(-)

-- 
2.47.3


