Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A4C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 01:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GH6HXzxO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTZi6Bkz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jiDMOFwbWObJhFQsASKWyvM0gnmZhzZ/vp7pavTJT4o=; b=GH6HXzxON3rt0OPD9l99SSPieB
	G76BxuNbtrnH6qiYFcKLOtdwseI+ydw9nHky6Q8mtDX98paTUwYBIupMlRPeR1BdHg6deki5IOvcI
	6JaSCM+VwMX/SVn4zaaVkIj+KUb/fWxCIIoO68UaKJSjLM6tMmcBT2IQ4GXoMJYa9omSBIC3e7p1/
	leb3Z0hUUu4QGjvZ+3sqFJOU9B03sTSXRc8+0Pu95/URohv+Vdnllo/COtL61oO8rGPHNwQSp4RFV
	rvxk33WlHdAvQm7gF++ZD4emArbhW4QB7uwA3TjRVaVkz90O6YTw8Qo1sb3mb5jQgGBKWu7zW0BIS
	GOZefqcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xej67-00000003sTr-0GhN;
	Sat, 19 Dec 2026 01:18:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xej5A-00000003sDO-2Z3k;
	Sat, 19 Dec 2026 01:17:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1775F40B1A;
	Sat, 19 Dec 2026 01:17:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797643076;
	b=2OGX/W31l1hkLw/WgUG3IiJ/K13UVPzGdcgDXaLvhjqVcCUNoBef5diMxD6k44A/hTIU
	 n0LwyEio8hhITRaNUsbHhqa8LA/dJPgOkp4IjxyUh93/JL1GOfO3CMw7BsBe8Uv9PVRDO
	 GE/8/bi6FFytu/z7ow5phKNvCdgG5tnkVPHgrr7ZnhDSQrqOc3nRX7m/DQHoTcodu5WQo
	 8iCEACFCKB8SycNDH3LbhjGRItZWOrfv8soFR2P4qctQLLPaNkt+Bt0yHX63HgAO8cQdy
	 08ttItuHOFB5YebDVixmevpDbH3FQ8gjBsIrdufraFCG2wPOYZmOd/PTlYNNANOhqAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797643076;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jiDMOFwbWObJhFQsASKWyvM0gnmZhzZ/vp7pavTJT4o=;
	b=fEevxai/OqmHFniIdssEzG1BlV7fk+MZWtfu5Tooz/1JHNJcVeYDjKHLqyjMxVismBRB
	 cNoFnkMV/+FBnfsOS9lbtM6z3teT1a3EDNn4HD8w/wxEd2FOccby0KzZN758vCE9TWO0K
	 M9FF04+o02lmVzaGzHbQj6Tb/LbIwSUuHN/c3k5P8fXDQ7X+wDya1B9Gh+C7EQ3eKTKpj
	 b28XNz56uAyVYfEQDeODFblR88dAnU62D2s4Q7jpWTJz4iPGRZ0C58hAl4cEgApZd6Ilh
	 cjb3hJR2sMLlgy3tdC0kziiE4AWWMTTCLoeeZd8SoEDxxRJ6gLeygFHEk64q45q8yCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 572981F000DB;
	Sat, 19 Dec 2026 01:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797643075;
	bh=jiDMOFwbWObJhFQsASKWyvM0gnmZhzZ/vp7pavTJT4o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gTZi6BkzEePU07T2NRzSsXT6jqNw0Gg+QvjQkp7xe6uDFZvDf4XA7ezydRZHbr4zb
	 W3WAREu5PPEC0FQbJ49mylopREO8PmMa4/r4YP90wFOOGhL36H9plC6d1W7YFrUle/
	 MMGrbygRhM9kd/NlN38enO5N3BSTUG1R3bT47Zs2mHNve3+opwn1zmAObCBONVwE+m
	 VT7YNzrD18/OPv2bCPTncFlBfrNXQYI+obTqhi0ESi5aeKou8Srqpl1BULIJjdx8F8
	 9jlCZ3tw3jpJ6dJ3czZ9LLWCx42vbr5MvGWkoA50L2eDvD1/tHZW9o4GVejs7aqlIj
	 Xu7A6A2nTUaJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF75755651;
	Sat, 19 Dec 2026 01:17:54 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Sat, 19 Dec 2026 01:17:51 +0000
Subject: [PATCH v3 2/2] PCI: meson: Add system suspend/resume support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-pci-meson-suspend-v3-2-f4496cfb7be6@iav.lv>
References: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
In-Reply-To: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
To: Yue Wang <yue.wang@Amlogic.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Andrew Murray <amurray@thegoodpenguin.co.uk>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Lucas Tanure <tanure@linux.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5484; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=IUUXt9TjbA5EgjYlQXXGLllPoUIFjA6rj0Fma14Mj2M=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmqtx1fhQoJf1dZEz874te76xwNiotFtS6lbH5YLC/vc
 UmbJWF+RykLgxgXg6yYIsuEQxq3MpZc/evvYf4AZg4rE8gQBi5OAZhIQyDDf++DfT6cOw/VX+rh
 efy+LIs3NtQpTei5JGMKd3OD7M2SrYwMr1YbdGvsm3GsO/mAfP6MvVVMH8/oPnoZfP3sRq79bv9
 cGAA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

On SM1 the controller sits in the PCIE power domain, which genpd
switches off in the noirq suspend phase.  The driver has no PM
callbacks, so the controller comes back unprogrammed and the first
config access to the Root Port after resume hangs the CPU.  On
ODROID-HC4 (ASM1061 SATA behind the port) s2idle never returns.

Add noirq PM callbacks that call dw_pcie_suspend_noirq() and
dw_pcie_resume_noirq(): suspend broadcasts PME_Turn_Off and waits for
L2 if the link is up, then calls .deinit; resume calls .init, programs
the Root Complex, MSI and iATU registers and restarts the link.

Set suspend_poweroff when the controller is attached to a PM domain, as
on SM1, so that suspend enters L2 even when D3cold is not possible.
Without one (G12A, G12B, AXG) suspend takes an active link down only
when D3cold is possible; that is not tested there.  When
suspend_poweroff is set, also set broken_l1ss_resume, so that
pci_suspend_retains_context() returns false and nvme shuts the drive
down instead of leaving it in D0 across a suspend that takes the link
down.

Pass force to dw_pcie_suspend_noirq() in freeze_noirq, as qcom does
("PCI: qcom: Power the controller down when hibernating").  Without
suspend_poweroff, freeze otherwise returns early, pci->suspended stays
clear, and restore_noirq skips .init after the image is loaded.

Send PME_Turn_Off through the apps_pm_xmt_turnoff bit of PCIE_CFG0
in a .pme_turn_off callback, so that no outbound iATU window is needed
for the Msg TLP.  Bit 12 is apps_pm_xmt_turnoff in the description of
this wrapper in the Amlogic A311D (G12B) datasheet, where bit 7 is the
app_ltssm_enable the driver already uses.  I have no AXG documentation,
so the bit is not confirmed there.

Tested on ODROID-HC4: s2idle, suspend-to-RAM and hibernation.

Fixes: 1f8607d59763 ("arm64: dts: meson-g12a: Add PCIe node")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/pci/controller/dwc/pci-meson.c | 56 ++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
index ddd9d703c279..68776b346408 100644
--- a/drivers/pci/controller/dwc/pci-meson.c
+++ b/drivers/pci/controller/dwc/pci-meson.c
@@ -26,6 +26,7 @@
 /* PCIe specific config registers */
 #define PCIE_CFG0			0x0
 #define APP_LTSSM_ENABLE		BIT(7)
+#define APPS_PM_XMT_TURNOFF		BIT(12)
 
 #define PCIE_CFG_STATUS12		0x30
 #define IS_SMLH_LINK_UP(x)		((x) & (1 << 6))
@@ -368,6 +369,8 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
 	}
 
 	pp->bridge->ops = &meson_pci_ops;
+	/* With suspend_poweroff, endpoints are always reset in suspend */
+	pp->bridge->broken_l1ss_resume = pp->suspend_poweroff;
 
 	meson_set_max_rd_req_size(mp, MAX_READ_REQ_SIZE);
 
@@ -382,9 +385,24 @@ static void meson_pcie_host_deinit(struct dw_pcie_rp *pp)
 	meson_pcie_power_off(mp);
 }
 
+static int meson_pcie_pme_turn_off(struct dw_pcie_rp *pp)
+{
+	struct meson_pcie *mp = to_meson_pcie(to_dw_pcie_from_pp(pp));
+	u32 val;
+
+	val = meson_cfg_readl(mp, PCIE_CFG0);
+	meson_cfg_writel(mp, val | APPS_PM_XMT_TURNOFF, PCIE_CFG0);
+	/* Keep the set and the clear from arriving back to back */
+	meson_cfg_readl(mp, PCIE_CFG0);
+	meson_cfg_writel(mp, val, PCIE_CFG0);
+
+	return 0;
+}
+
 static const struct dw_pcie_host_ops meson_pcie_host_ops = {
 	.init = meson_pcie_host_init,
 	.deinit = meson_pcie_host_deinit,
+	.pme_turn_off = meson_pcie_pme_turn_off,
 };
 
 static const struct dw_pcie_ops dw_pcie_ops = {
@@ -410,6 +428,9 @@ static int meson_pcie_probe(struct platform_device *pdev)
 	pci->pp.ops = &meson_pcie_host_ops;
 	pci->num_lanes = 1;
 
+	/* Genpd switches the controller's power domain off in suspend */
+	pci->pp.suspend_poweroff = !!dev->pm_domain;
+
 	mp->phy = devm_phy_get(dev, "pcie");
 	if (IS_ERR(mp->phy)) {
 		dev_err(dev, "get phy failed, %pe\n", mp->phy);
@@ -458,6 +479,40 @@ static void meson_pcie_remove(struct platform_device *pdev)
 	dw_pcie_host_deinit(&mp->pci.pp);
 }
 
+static int meson_pcie_suspend_noirq(struct device *dev)
+{
+	struct meson_pcie *mp = dev_get_drvdata(dev);
+
+	return dw_pcie_suspend_noirq(&mp->pci, false);
+}
+
+static int meson_pcie_resume_noirq(struct device *dev)
+{
+	struct meson_pcie *mp = dev_get_drvdata(dev);
+
+	return dw_pcie_resume_noirq(&mp->pci);
+}
+
+/*
+ * Stop the controller even when D3cold is not possible, so that the
+ * hibernation image never holds a running controller.
+ */
+static int meson_pcie_freeze_noirq(struct device *dev)
+{
+	struct meson_pcie *mp = dev_get_drvdata(dev);
+
+	return dw_pcie_suspend_noirq(&mp->pci, true);
+}
+
+static const struct dev_pm_ops meson_pcie_pm_ops = {
+	.suspend_noirq = pm_sleep_ptr(meson_pcie_suspend_noirq),
+	.resume_noirq = pm_sleep_ptr(meson_pcie_resume_noirq),
+	.freeze_noirq = pm_sleep_ptr(meson_pcie_freeze_noirq),
+	.thaw_noirq = pm_sleep_ptr(meson_pcie_resume_noirq),
+	.poweroff_noirq = pm_sleep_ptr(meson_pcie_suspend_noirq),
+	.restore_noirq = pm_sleep_ptr(meson_pcie_resume_noirq),
+};
+
 static const struct of_device_id meson_pcie_of_match[] = {
 	{
 		.compatible = "amlogic,axg-pcie",
@@ -475,6 +530,7 @@ static struct platform_driver meson_pcie_driver = {
 	.driver = {
 		.name = "meson-pcie",
 		.of_match_table = meson_pcie_of_match,
+		.pm = pm_sleep_ptr(&meson_pcie_pm_ops),
 	},
 };
 

-- 
2.53.0



