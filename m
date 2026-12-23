Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF9F606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M+jrykLF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg/Oq0J0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cK4BELJjYDp8r/2HWGt91jhbosnsLbzAOySGIZ3Dq2E=; b=M+jrykLF7euVpzFO9iEjuD8+IM
	iAS0grkgEtyZtN2XrTf2Ci8me3Fajqu1ZMZhNCjyipi0c8vYEABcyghpbxtkOzCYZtHKSQKlBlqka
	nIdI96Bex254OJCGxC11kJm4Hpgpl63yQ5vp1DJ5rIQj7FASCmGQVB4FjDAI0oK1RCFPStHGBQOQe
	5OiaCiTKii6QcBd0/Dju1VZX+Qh4Q0bXA8q23ovw0EEYg69fLP+3xBDNMTdFZcDidMQ43kRDtMk56
	L2a2MEkHXKhcWEehZ/3Ahb37/t0OV3g/L5FxKWsrlKPQ9BKiMGdd6zL5hzIziqcyOyzExjUw9pnhy
	iQ0YQn4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLBU-0000000D6yi-1ZOU;
	Wed, 23 Dec 2026 12:11:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLBS-0000000D6yW-1pjc;
	Wed, 23 Dec 2026 12:11:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 06A6641448;
	Wed, 23 Dec 2026 12:11:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571631F000DA;
	Wed, 23 Dec 2026 12:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027865;
	bh=cK4BELJjYDp8r/2HWGt91jhbosnsLbzAOySGIZ3Dq2E=;
	h=From:To:Cc:Subject:Date;
	b=Fg/Oq0J0zm978G0g3sCvhM7xbP6aYeCVtL+Qg0QRZuBygdWB7ip46dcTfVcsMqqEj
	 CDpms+6xVOQ2nOHhavkVYKKXLZ/6brYs6LmZr9BDMVuJl7zA4PC84ty+ru58uFEtgu
	 t+Wu+mHfOKhT6fznPQaPFqLIMaHgpxV5SuwmTEYxTARG9x4aUKuQVJ7sLi2tZgSLPH
	 OiewXoTKWy3JJx8ryoO/V0nKNbY/Or3J4Yoe9cjgEA5Ir+oE0/VkH+HEaYmsNvfyz4
	 qcKmEVYmVKtoRvAVnuv3n+wrn6KH3wR/L05asbBbXGn1Jvl4PoZ04KhQmZNRggvjiJ
	 4280SkCOKJVSA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	imx@lists.linux.dev,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Jon Mason <jdmason@kudzu.us>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Koichiro Den <den@valinux.co.jp>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-pci@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Minghuan Lian <minghuan.Lian@nxp.com>,
	Mingkai Hu <mingkai.hu@nxp.com>,
	ntb@lists.linux.dev,
	Rob Herring <robh@kernel.org>,
	Roy Zang <roy.zang@nxp.com>,
	Somnath Kotur <somnath.kotur@broadcom.com>,
	Van Tassell <Eric.VanTassell@amd.com>,
	Wei Huang <wei.huang2@amd.com>,
	Ye Bin <yebin10@huawei.com>
Subject: [PATCH v3 0/4] PCI: Fix endpoint lifecycle, scratchpad bounds, TPH, and layerscape bugs
Date: Wed, 23 Dec 2026 12:10:15 +0000
Message-ID: <20261223121058.1406652-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series resolves the four remaining issues across PCI endpoint NTB
drivers, PCI/TPH, and PCI/layerscape after the other seven patches from
v2 were applied.

v2 => v3:
 - Rebase onto latest linux-next
 - Drop the seven patches already applied from v2 (pci-epf-vntb
   pci_epf_alloc_space(), pci-epf-ntb memory window overflow, PCI: hv,
   PCI: armada8k, PCI: apple, PCI: mobiveil, and PCI: brcmstb)
 - pci-epf-vntb (patch 1): also cache immutable reg_spad_count in
   struct epf_ntb alongside spad_offset to avoid racing with concurrent
   configfs writes to ntb->spad_count
 - PCI: layerscape (patch 4): collect Reviewed-by tag from Frank Li

v1 => v2:
 - Rebase onto latest linux-next
 - Drop pcie-dw-rockchip patch (already fixed upstream in commit
   cc744aa829fa ("PCI: rockchip-dw: Fix potential stale INTx handler on
   probe failure"))
 - pci-epf-ntb (patch 3): remove redundant cancel_delayed_work_sync() in
   epf_ntb_epc_cleanup_interface() and update stale kernel-doc on
   epf_ntb_epc_init_interface()
 - PCI: hv (patch 5): fold Reviewed-by and Tested-by from Michael Kelley
 - pcie-apple (patch 9): store msi_domain in struct apple_pcie and call
   irq_domain_remove() explicitly only on pci_host_common_init() failure
   rather than via devm, keeping older Stable trees safe from unload UAF

Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
Cc: Ajit Khaparde <ajit.khaparde@broadcom.com>
Cc: Allen Hubbe <allenbh@gmail.com>
Cc: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>
Cc: Dave Jiang <dave.jiang@intel.com>
Cc: Frank Li <Frank.Li@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: imx@lists.linux.dev
Cc: Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: Jon Mason <jdmason@kudzu.us>
Cc: Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Koichiro Den <den@valinux.co.jp>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-pci@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Minghuan Lian <minghuan.Lian@nxp.com>
Cc: Mingkai Hu <mingkai.hu@nxp.com>
Cc: ntb@lists.linux.dev
Cc: Rob Herring <robh@kernel.org>
Cc: Roy Zang <roy.zang@nxp.com>
Cc: Somnath Kotur <somnath.kotur@broadcom.com>
Cc: Van Tassell <Eric.VanTassell@amd.com>
Cc: Wei Huang <wei.huang2@amd.com>
Cc: Ye Bin <yebin10@huawei.com>

Lee Jones (4):
  PCI: endpoint: pci-epf-vntb: Cache spad_offset in epf_ntb and
    bounds-check scratchpad index
  PCI: endpoint: pci-epf-ntb: Order cmd_handler start and stop across
    both EPC interfaces
  PCI/TPH: Use unsigned index in write_tag_to_st_table()
  PCI: layerscape: Read populated phandle argument instead of
    uninitialised stack slot

 drivers/pci/controller/dwc/pci-layerscape.c   |  6 +--
 drivers/pci/endpoint/functions/pci-epf-ntb.c  | 15 ++++---
 drivers/pci/endpoint/functions/pci-epf-vntb.c | 39 ++++++++++++-------
 drivers/pci/tph.c                             |  5 ++-
 4 files changed, 42 insertions(+), 23 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog


