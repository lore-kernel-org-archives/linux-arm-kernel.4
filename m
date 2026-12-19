Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EF0606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zjoq6G03;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=iqJdSHSN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=T7T/5km8GBK/00Eqqorf8WKGAaR4yz8ycn3oMlcDPw0=; b=zjoq6G03BpbUgHBdx0QSJabAkQ
	QqrmQfwFEOLzI1l04ShRnQ3YoHmJLeMOJ34G/l011u9jVZxlXozdMYQgvazJQiCt1gmMzhTAJffwy
	fEt+XYeiLQ6EWmVpBlcGC/vDEA37rqKjfB0meWVWgn13QlhmZZL9bCtVHyGVLgnS3YvOf8H9A0CH8
	N3mG8SyQuKpWjQr0Ke/dRLxl3YSW38ow1gxvzw+X8Ke/me/B8Ws1V50curdbB+cCckR7DEL2B307v
	SsLW0Lj9WRN8gv8U1thVvofz52Ir6ynCePYllf227/jbOoHrPhCLWkBG58FSICXojUiQY+eZf5VVy
	ZDuRxs6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeshK-00000004hSt-3Ea7;
	Sat, 19 Dec 2026 11:33:58 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesgq-00000004hDY-3gIj
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:33:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680124;
	bh=T7T/5km8GBK/00Eqqorf8WKGAaR4yz8ycn3oMlcDPw0=;
	h=From:To:Cc:Subject:Date:From;
	b=iqJdSHSNG69KxkaOrVCRma/Fp18Nv0YmC5jQRH+d48KpO4cKkk0yxLXHi23Wlu/yz
	 eN5oy2pZCJZFXsEpJq8IeFWcWRG6352dj377PJY5wxEoSBNLYDM39lgNxrJUuyApYJ
	 wa1u7WTQZLAMKgRTI1ROVY2L647C1E9IBkus9dxB+FqFS46c7O7FJTcyCzsXhIVdk3
	 UE2/guXhHSOtW1vndWdpmZuoY471sddY2FDPgWOGKRmEyDVWekk6+3TJYiddBmndp1
	 l+bUIc3peJ8mAXdRVHr/iX2wfqFTO6dzMgfsyB6kYML6/PK4KarteKnpm1xSV6Msjb
	 hVh+do0rCY6PQ==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	tglx@kernel.org
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jelly.Jia@cixtech.com,
	linux-clk@vger.kernel.org,
	joakim.zhang@cixtech.com,
	radu@rendec.net
Subject: [PATCH v6 0/6] soc: cix: Add the Sky1 AUDSS DMA-350 interrupt path
Date: Sat, 19 Dec 2026 19:33:13 +0800
Message-ID: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_033329_385098_75542D2E 
X-CRM114-Status: GOOD (  10.07  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This series adds the CIX Sky1 AUDSS DMA-350 interrupt path through the
audio subsystem CRU and restricts DMA channel registration using the
optional dma-channel-mask property. No audio client drivers are added.

It depends on the companion v9 series, "dmaengine: arm-dma350: Add slave
support and Sky1 integration". Apply that series first.

The CRU gates eight DMA channel inputs onto a shared GIC interrupt.
Implement the irqchip as an auxiliary driver under drivers/irqchip/,
following the existing reset auxiliary device pattern. It shares the
parent regmap and the same CRU DT node; no new hardware node is needed.
The existing reset driver is unchanged.

INFO_AP_IRQC contains per-channel interrupt enables, not pending status.
Dispatch enabled children and let their DMA handlers check the actual
status. Level flow handling with IRQ_IS_POLLED retains masking for
disabled and oneshot-threaded children without spurious-IRQ accounting
for the expected IRQ_NONE returns.

The parent interrupt uses a regular non-threaded IRQ handler, allowing
disable_irq() and free_irq() to synchronize with an in-flight handler.
The domain's init callback sets the IRQ child as its PM device and
requests the parent IRQ before publication. Its PM callbacks quiesce the
parent IRQ around parent CRU power transitions, with noirq ordering for
system sleep. Shared clock, reset and register context remain with the
CRU driver. On removal, the domain's exit callback frees the parent IRQ
before disposing child mappings, then the core removes the domain.

Changes since v5:
- Replace the removable chained handler with a regular IRQF_NO_THREAD
  parent action, requested from the domain init callback after the child
  domain is ready but before it is published. Failed requests never
  expose the domain to consumers.
- Use normal IRQ-core handler tracking for suspend and teardown.
  The domain exit callback completes free_irq() before disposing child
  mappings, retaining the unpowered teardown protection.
- Drop chained-handler and IRQ_DISABLE_UNLAZY bookkeeping.
- Clarify the gate-enable register and retain the requested-child module
  references without claiming they protect all mapping lifetimes.
- Apply Thomas's struct alignment and one-line unmask formatting.
- Collect Brian's Reviewed-by on the unchanged two CLK patches.

Previous version:
https://lore.kernel.org/all/20261120053529.371923-1-Jelly.Jia@cixtech.com/

Jelly Jia (6):
  dt-bindings: soc: cix: Describe the Sky1 AUDSS DMA IRQ controller
  irqchip: Add the Sky1 AUDSS auxiliary interrupt controller
  clk: cix: Preserve Sky1 AUDSS interrupt and reset context
  clk: cix: Register the Sky1 AUDSS IRQ auxiliary device
  dt-bindings: dma: arm,dma-350: Document dma-channel-mask
  dmaengine: arm-dma350: Honour dma-channel-mask

 .../devicetree/bindings/dma/arm,dma-350.yaml  |   3 +
 .../bindings/soc/cix/cix,sky1-audss-cru.yaml  |  31 +-
 MAINTAINERS                                   |   1 +
 drivers/clk/cix/clk-sky1-audss.c              |  49 ++-
 drivers/dma/arm-dma350.c                      |  16 +-
 drivers/irqchip/Kconfig                       |  16 +
 drivers/irqchip/Makefile                      |   1 +
 drivers/irqchip/irq-sky1-audss.c              | 281 ++++++++++++++++++
 8 files changed, 389 insertions(+), 9 deletions(-)
 create mode 100644 drivers/irqchip/irq-sky1-audss.c


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
prerequisite-patch-id: d19a15bf5a6aed8ab078eab07594dbdfd81bbcaf
prerequisite-patch-id: aad1bc3c30a4825048143a3e0395e696201548e9
prerequisite-patch-id: 2e9d1a314d10e25bcd4e2285b36471200a9f17e6
prerequisite-patch-id: cf5b4f0b15f7e217ded422fa78c169653004d70b
prerequisite-patch-id: 605f858ce360c5ed803d86313418bf51ea1c412a
prerequisite-patch-id: f9f40872b004a62f7df69607a1e27f0c2400c9f9
prerequisite-patch-id: 16f5ca5be725c58b33a32c7d79f9620dfbc9fb1b
prerequisite-patch-id: 35a131120417085bead01cd84fe7ef2830057b63
prerequisite-patch-id: f966319777627fd51add1c4383b174c472b3c18d
prerequisite-patch-id: 7fad1a8ed3e6ea6c8d36f87f40ad673838c64900
prerequisite-patch-id: 573e6337b7f73118f81d5e594d55613331e97e97
prerequisite-patch-id: a3ef2f6535d9a5bb48895b8568a6c736a1d25efa
prerequisite-patch-id: dc25252b6e71a166c0e5a802a380bb4edf1bb757
prerequisite-patch-id: 62385082b538a0f354f44a70c2c251771238e047
prerequisite-patch-id: 446cb4e8d81df316f1a752fdb34dc1feb5ea7768
-- 
2.54.0


