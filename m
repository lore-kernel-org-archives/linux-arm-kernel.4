Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CEA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 08:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H622oKlR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReDLqapc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WgIPpn6cb52ejDq+/dMazlB6NFQJOc+Eq7u5NZ21au8=; b=H622oKlRWaDfWsVatASghAMPqX
	AiwMu/iCByYZBQBk+Z3HbrWHJHgazHCSZriK82v5Cu32SMQDqW5iyoqfUJwJO6z1xG8+eT/0RSh99
	vXZRcEi5B9puCd2OE+em/PGL5ruIDp4OoPC3/f5j+RZ9XcsWtM/4Ptdy/CZYUB3vr95TLewQ5VSfm
	8EIZqCPMdMOHBFlkpfy9X4yFGDEMmUIyr//nuuDlnZSgJ/rT7Et4My3J8Yc0G0m1kiXzfCTCvO+uN
	qlJxjnhO9vEVy+85xfxutyY3YhkQzmPKEX/GawyYE33hVV8yu0iGjnJSXXpCUeJXLBQdf9QVNQSEc
	1sOg2GAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIKn-00000002frn-0RoD;
	Sat, 12 Dec 2026 08:20:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIKf-00000002fnt-3zYG;
	Sat, 12 Dec 2026 08:19:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0975B6134E;
	Sat, 12 Dec 2026 08:19:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797063592;
	b=BUmgfZcEZ68Cwwh0Y8FSah/fmbUybuTe6n5EvlWGgVxikofalRJOnkbLVHXhtXHbtB/K
	 DL3GA2M7VEe6oi+1+KwflWI5eNz+nVm5SiQeHoTe+Ift9JOctx1u++uozGsFP+RJDmCtp
	 RxvECOi7Y73sPxG3e69/yhLUC/TOsw8OQMY0czIRvJ+GTr24FjCnbgd358HsSbRziWV73
	 VjZ+u9Gr/GpzH6e55TjCKLyuRK9/TeZ5OsmLLEtyJ9yDv1/oQnpc5f6LRZY2Bl6yUnIzE
	 PTDVK+7KtPTthxmlTK3lNJhwOO3go00ocbLvxbTFlKWO/1vZyIAx2us7xyNT8NndUBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797063592;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WgIPpn6cb52ejDq+/dMazlB6NFQJOc+Eq7u5NZ21au8=;
	b=LVcx1mVJN4dGxUVVYEwb/EsfOo98fwXl/Fy47EpWmnusvBMhs6l5hDmUw9s6W9hk7Azv
	 RtkXl59fFcgB3to4va2+cHVf+D67P+htMF03Fk0Hgb4f6t2YyZnBc33ybSgRNngWNNhoR
	 G+6m/WxzOUI5pkYx/LYSiMwlT+OyG7uaD1q6O1a+d2xr1wXcnee2HyZmrKenaheKfmMXo
	 nuK/WfZGobwCXzI/w1Stc+Jms0i28WZXyDUH41kL+Vxp2sj00NkDGWrEprDxrmMcqyumw
	 TFa0pmByrvLG/TV4cECI9i//63cqFtq6WdcrNa5a9XAoLwcuMa8rS3rwadEzs7ub6Tg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 60A391F00936;
	Sat, 12 Dec 2026 08:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797063592;
	bh=WgIPpn6cb52ejDq+/dMazlB6NFQJOc+Eq7u5NZ21au8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ReDLqapc/oMFpmLG2a14vqynvXvgBV8q3JuKkiwVwOCd8PVte3HfqFy228JKf6ZnY
	 cXV4XELsLHetZUYOppmgqVDU2KxwPkrhxnYIBwTaxGgYPTEEAnKK0RY5XlKHxfQd7y
	 jwwrzoO+rzDH1tPSEFV/e+okbrsnWRrnJgBongIw0NviYKAeJCddi/L7ubn2mHzWdx
	 ToAwnIRfmnXtrw0BVZ9Q9AhdOPY4vFYl0oJLJH9OvjuxmHYHiNSNAsx7sID3mAhCoD
	 pEfZhXwhLjN5Sjs1XWyAUJHvZmPmbNKfsyTDSUFQMMd8ouwGZL6s/1B130yZh4cCfD
	 H3aE7q9PzfL4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B367F52D3B;
	Sat, 12 Dec 2026 08:19:50 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH v5 0/7] PCI: cortina: Add CS7542 PCIe host and PHY support
Date: Sat, 12 Dec 2026 11:19:48 +0300
Message-Id: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33QzW7CMAwA4FdBPpPJcZM05cR7TDs0jguZoEUNq
 zahvvtSdoCBtqN/Psv2BbKMSTJsVhcYZUo5DX0J7HoFp1G69Hmtvb79xPkjvAufSwagZPYpn4f
 x64onvfQBITmtqVLBKM61NaROnERNWqEyHMUS6mjQbHfHNh1eeDjCMnyi/zkV3lnftA1HDNI98
 uqe10+8Kjygq31t2brYPnJz44T2iZvCXUSNOpDX4dfyc/G8b/udqBSXz/x1A5GRyjbsXeNhnr8
 BIag+8XsBAAA=
X-Change-ID: 20261123-b4-cs7542-pcie-224e359c8698
To: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797063589; l=3476;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=KwmdSAJDVvrsM8MVtugb5lRSTNbPmZ8H7rtaY9fQaUo=;
 b=CVRW66iAc/kNNIiUtNQGPOuIeHZ4TFIxI9bkQC19vLx0wklrJBTDFw9o34qw3wrXnB2sJi8DU
 JX0MxFQkxtoCVunv/vHRzr0Dd27NlnzuxLu+cSQP0uwAaOX4E3IsFpp
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the Snow Bush SerDes PHY and the DesignWare PCIe
host driver used on the Securifi Almond+. The first two patches
export the common MSI dispatcher and let a host explicitly reuse a
live link when registering a new Root Port bus.

On this board both Wi-Fi cards share PERST# with the USB controller
on the third port. Retraining a Wi-Fi link on host rebind can leave
the card inaccessible. Resetting all three endpoints also disrupts
USB storage. The new host driver keeps the two Wi-Fi links active
when their buses are removed. A rebind recreates the windows and
interrupt domains and checks for a live link before scanning.

Changes in v5
- Limit the binding to one Root Port and reject extra properties.
- Make the examples independent of local clock and reset headers.
- Use the reset framework for the shared endpoint reset.
- Mask the application sources before requesting the parent IRQ.
  Synchronize dispatch before releasing the MSI domain and free the
  parent IRQ before disposing of the INTx mappings.
- Use level handling for INTx and leave disabled assertions latched
  until the child can service them.
- Reject nonzero Root Port devfn values and arm Link Down after
  initial training.

The series applies to v7.4-rc6 without board DTS changes. The test
kernel also included local clock and reset providers. The reduced
clock v7 series does not supply the three PCIe gates. Their parents
are still under investigation, so board enablement remains separate.

ARM builds and DT binding checks passed. In a RAM boot on Almond+
I unbound and rebound the two Wi-Fi hosts individually and then
removed both before binding them in turn. Both radios scanned again.
All twelve passive scans on ath9k saw networks and INTx activity.
The xHCI controller on PCIe2 stayed bound throughout 167 direct reads
with matching checksums and continuing MSI activity.

OpenAI Codex helped review the v4 feedback, draft the driver and
binding changes, prepare this message and run the board tests.

Link to v4: https://lore.kernel.org/all/20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com/

---
Fil Dunsky (7):
      PCI: dwc: Export the multiplexed MSI interrupt handler
      PCI: dwc: Allow a host to reuse a configured link
      dt-bindings: phy: Describe CS7542 Snow Bush SerDes
      phy: Add CS7542 PCIe SerDes support
      dt-bindings: PCI: Describe the CS7542 host controller
      PCI: cs7542: Add CS7542 PCIe host support
      MAINTAINERS: Add CS7542 PCIe support

 .../bindings/pci/cortina,cs7542-pcie.yaml          |  165 +++
 .../bindings/phy/cortina,cs7542-serdes.yaml        |   67 ++
 MAINTAINERS                                        |   10 +
 drivers/pci/controller/dwc/Kconfig                 |   12 +
 drivers/pci/controller/dwc/Makefile                |    1 +
 drivers/pci/controller/dwc/pcie-cs7542.c           | 1098 ++++++++++++++++++++
 drivers/pci/controller/dwc/pcie-designware-host.c  |   27 +-
 drivers/pci/controller/dwc/pcie-designware.h       |    2 +
 drivers/phy/Kconfig                                |   11 +
 drivers/phy/Makefile                               |    2 +
 drivers/phy/phy-cs7542-pcie.c                      |  237 +++++
 11 files changed, 1624 insertions(+), 8 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261123-b4-cs7542-pcie-224e359c8698

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>



