Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA0E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zrdYDI+N;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CNaNJwnI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zPntUXOplFZ7AKEhPtLAmt/RuT84BcFy8Va8Tk45Kt0=; b=zrdYDI+NMEWdcL5scr0rKWSuC/
	0WGTGgZ4/sbmmisHP9Izan90CCUCglqPnQp9MB+SlRyrCeJtnr+AYDT5ADvQCBegwCWUGEvc8AiMe
	id+uhxfmZLG+YqGX95Mm7aH/MYoqOfl9WWdrJXpDEd3PvDFftHBspTEfHbkemszTrdlT9thF9eqjE
	7IskB1VPr69br/WpfqeIafugUGnF/LKPPyPkJC5FC8fUzFA+Hy9MRf8V0zoLjM5ZgB4dAf4cKGo5b
	Yj30x4yeYt9IguUyduaAzduusLHCHj7W2bhM9kOzi0om2XecobtcYbyLRM7XKAtDf2NE8QTEScVlm
	x7bylyYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaQB-0000000ELcQ-3vN0;
	Thu, 10 Dec 2026 09:26:40 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaQ7-0000000ELZe-00XU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:26:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zP
	ntUXOplFZ7AKEhPtLAmt/RuT84BcFy8Va8Tk45Kt0=; b=CNaNJwnIYUU7AQWs3C
	qCS5saK++a+9hkhQcDas0BvgGkwihMY6Jwd2I2AgQOZ4r7Tclxri7JIGKcOktK+k
	C4g72oe2haGp2nkQqdzGfokw+6IuIUVAihxA5yWUVbCRyaq7qhSIoRokiw0cKu0O
	tsCYLcPX4UH5B9GDGulEs67xU=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnD9Y0cBprJr0lOw--.34121S2;
	Thu, 10 Dec 2026 17:26:13 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: bhelgaas@google.com,
	mani@kernel.org,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	vigneshr@ti.com
Cc: a-garg7@ti.com,
	robh@kernel.org,
	s-vadapalli@ti.com,
	linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Hans Zhang <18255117159@163.com>,
	Nianlei Jiang <nl@viewing.cc>
Subject: [PATCH] PCI: j721e: Fix runtime PM reference imbalance in j721e_pcie_ctrl_init()
Date: Thu, 10 Dec 2026 17:26:08 +0800
Message-ID: <20261210092608.1907927-1-18255117159@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnD9Y0cBprJr0lOw--.34121S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF4rKr4fCF4xuF4rWFy7Awb_yoW5CrW7pF
	W2qay7JF1xXFWfXanay3WxXFy3Gr95AFWUJ39ag3WfZr12kF98tryUKFyftFWIkFWkuF1U
	Jw42ya429F13tF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piJ3ktUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7BWKLmsacDUvkwAA3V
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_012637_261088_5ADA77F2 
X-CRM114-Status: GOOD (  12.38  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

j721e_pcie_ctrl_init() powers off the controller with pm_runtime_put_sync()
before programming the strap settings and powers it back on afterwards
with pm_runtime_get_sync(). If any of the strap programming steps
(j721e_pcie_set_mode(), j721e_pcie_set_link_speed(), or
j721e_pcie_set_lane_count()) fails, the function returns without powering
the controller back on, leaving the runtime PM usage counter unbalanced
and the device suspended. The caller's error path then calls
pm_runtime_put(), underflowing the usage counter.

On error, power the controller back on using pm_runtime_resume_and_get(),
which also replaces the deprecated pm_runtime_get_sync().

Fixes: f842d3313ba1 ("PCI: j721e: Fix programming sequence of "strap" settings")
Co-developed-by: Nianlei Jiang <nl@viewing.cc>
Signed-off-by: Nianlei Jiang <nl@viewing.cc>
Signed-off-by: Hans Zhang <18255117159@163.com>
---
 drivers/pci/controller/cadence/pci-j721e.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index ae29ab4194d4..15c50a61db96 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -295,9 +295,9 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 	 * To ensure that the "reset-values" are sampled accurately, power
 	 * off the PCIe Controller before programming the "strap" settings
 	 * and power it on after that. The runtime PM APIs namely
-	 * pm_runtime_put_sync() and pm_runtime_get_sync() will decrement and
-	 * increment the usage counter respectively, causing GENPD to power off
-	 * and power on the PCIe Controller.
+	 * pm_runtime_put_sync() and pm_runtime_resume_and_get() will decrement
+	 * and increment the usage counter respectively, causing GENPD to power
+	 * off and power on the PCIe Controller.
 	 */
 	ret = pm_runtime_put_sync(dev);
 	if (ret < 0) {
@@ -308,22 +308,22 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 	ret = j721e_pcie_set_mode(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set pci mode\n");
-		return ret;
+		goto err_power_on;
 	}
 
 	ret = j721e_pcie_set_link_speed(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set link speed\n");
-		return ret;
+		goto err_power_on;
 	}
 
 	ret = j721e_pcie_set_lane_count(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set num-lanes\n");
-		return ret;
+		goto err_power_on;
 	}
 
-	ret = pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0) {
 		dev_err(dev, "Failed to power on PCIe Controller\n");
 		return ret;
@@ -336,6 +336,10 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 		return 0;
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
+
+err_power_on:
+	pm_runtime_resume_and_get(dev);
+	return ret;
 }
 
 static int cdns_ti_pcie_config_read(struct pci_bus *bus, unsigned int devfn,
-- 
2.43.0


