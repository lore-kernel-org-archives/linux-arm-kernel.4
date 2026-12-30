Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A3C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EkUpHyA7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HOoO8+AHVn3RERPHC+V6e1eItiUnEs99DK6ukAHl81A=; b=EkUpHyA7VlamAi
	9yRJ0Mw4fPT5qypmdm6XInhqT2CmTQcl8ljaPUzxIONmHkqZFGDoDthHI7dlWIQb+HdbvyQXrrdFA
	OfqGvsS0k6djouf/BEhvwQUisvuB/8qFBt32whfx2DLn63QZ14UaL/XGg7yylRmYYDvhfe9yJ+TFM
	rISxxX1uLztYpioHlf//+XH/3ayWUF32IAZshymA1QOZeehtwjdIHP4ef76R2hq6uaOD7Gj4xOOT0
	3ZQ4lDY4hAzWgUPQQUvcizpTzsvkZro3hKqelek0Na49CIgEhnaKmYUyuQnA+AmZxYaBEDBIyJtCn
	mVGglJhnmCxRjzK1KHtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirNS-00000005UAI-0Kx6;
	Wed, 30 Dec 2026 10:57:54 +0000
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirNN-00000005U8z-1qlf
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:57:52 +0000
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
	by hzbj-icmmx-6 (Coremail) with UTF8SMTP id AQAAfwDnlL2p4zRrkUcAAA--.330S2;
	Wed, 30 Dec 2026 18:57:45 +0800 (CST)
Received: from localhost.localdomain (unknown [218.76.62.144])
	by mail (Coremail) with SMTP id AQAAf8DwS3Km4zRrDwYQAQ--.50S5;
	Wed, 30 Dec 2026 18:57:44 +0800 (CST)
From: Cui Chao <cuichao1753@phytium.com.cn>
To: Will Deacon <will@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Wang Yinfeng <wangyinfeng@phytium.com.cn>
Subject: [PATCH 3/3] PCI: ecam: Allow reusing PCI domains for Phytium host bridges
Date: Wed, 30 Dec 2026 18:57:42 +0800
Message-Id: <6baf20d11c3d2bd92bc41ad5504290997f814949.1798627369.git.cuichao1753@phytium.com.cn>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <cover.1798627369.git.cuichao1753@phytium.com.cn>
References: <cover.1798627369.git.cuichao1753@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8DwS3Km4zRrDwYQAQ--.50S5
X-CM-SenderInfo: pfxlux1drrlkut6sx5pwlxzhxfrphubq/1tbiAQAFAGs0CkoFAAADsd
Authentication-Results: hzbj-icmmx-6; spf=neutral smtp.mail=cuichao175
	3@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoWxKr4xAw15XFW3CFW5Gr13XFb_yoW7Gw4UpF
	WkCry3Cr48JF1UXw45C3WDXF15WFZYkFWUt345G3s2vF1avFyDKrWjgrWIkrnrArWDXFy3
	tFn0va45Kr48JaDanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
	DUYxn0WfASr-VFAU7a7-sFnT9fnUUIcSsGvfJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUU
	UUUUU
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_025749_611058_ECFB0FB7 
X-CRM114-Status: GOOD (  14.48  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In some GPU P2P functionality, whether the GPUs
participating in P2P belong to the same PCIe domain is
one of the arbitration criteria. In the existing DT-path
solution, a uniqueness constraint is imposed on the pci
domain of multiple PCIe nodes. This prevents devices
belonging to different PCIe RCs from reusing the same
software domain number. Note that equality at the
software-level pci domain does not equate to the final
P2P arbitration.

Allow PCI domain reuse only for host bridges matched by a
vendor-specific compatible whose DT resources are guaranteed
to be disjoint.

Reasonable resource partitioning does not affect the
global uniqueness of devices. When domains are the same,
as long as the physical resources of two PCIe nodes (RCs)
such as ECAM, bus ranges, mem32, mem64, and IO do not
overlap, (domain, bus) remains globally unique, and the
BDF of all devices is also globally unique.

In addition, the ACPI path directly returns _SEG without
performing a similar uniqueness check. In the ACPI
specification, _SEG is a purely software concept.

Device tree example:

 pcie0: pcie@80000000 {
        compatible = "phytium,ps-pcie-ecam", "pci-host-ecam-generic";
        device_type = "pci";
        #address-cells = <0x3>;
        #size-cells = <0x2>;
        #interrupt-cells = <0x1>;
        reg = <0x0 0x80000000 0x0 0x8000000>;
        linux,pci-domain = <0>;
        bus-range = <0x0 0x7f>;
        ranges = <0x1000000 0x0 0x100000 0x0 0x10000000 0x0 0x100000
                  0x2000000 0x0 0x20000000 0x0 0x20000000 0x0 0x10000000
                  0x43000000 0x200 0x0 0x200 0x0 0x100 0x0>;
 };

 pcie1: pcie@88000000 {
        compatible = "phytium,ps-pcie-ecam", "pci-host-ecam-generic";
        device_type = "pci";
        #address-cells = <0x3>;
        #size-cells = <0x2>;
        #interrupt-cells = <0x1>;
        reg = <0x0 0x88000000 0x0 0x8000000>;
        linux,pci-domain = <0>;
        bus-range = <0x80 0xff>;
        ranges = <0x1000000 0x0 0x200000 0x0 0x10100000 0x0 0x100000
                  0x2000000 0x0 0x30000000 0x0 0x30000000 0x0 0x10000000
                  0x43000000 0x300 0x0 0x300 0x0 0x100 0x0>;
 };

Co-developed-by: Wang Yinfeng <wangyinfeng@phytium.com.cn>
Signed-off-by: Wang Yinfeng <wangyinfeng@phytium.com.cn>
Signed-off-by: Cui Chao <cuichao1753@phytium.com.cn>
---
 drivers/pci/controller/pci-host-generic.c |  3 +++
 drivers/pci/ecam.c                        | 32 +++++++++++++++++++++++
 include/linux/pci-ecam.h                  |  3 +++
 3 files changed, 38 insertions(+)

diff --git a/drivers/pci/controller/pci-host-generic.c b/drivers/pci/controller/pci-host-generic.c
index 9e85c6e9b425..3e063e8b85c5 100644
--- a/drivers/pci/controller/pci-host-generic.c
+++ b/drivers/pci/controller/pci-host-generic.c
@@ -65,6 +65,9 @@ static const struct of_device_id gen_pci_of_match[] = {
 	{ .compatible = "snps,dw-pcie-ecam",
 	  .data = &pci_dw_ecam_bus_ops },
 
+	{ .compatible = "phytium,ps-pcie-ecam",
+	  .data = &pci_domain_reuse_ecam_bus_ops },
+
 	{ },
 };
 MODULE_DEVICE_TABLE(of, gen_pci_of_match);
diff --git a/drivers/pci/ecam.c b/drivers/pci/ecam.c
index a9b3bce2492f..bca3ded8e8a4 100644
--- a/drivers/pci/ecam.c
+++ b/drivers/pci/ecam.c
@@ -11,6 +11,8 @@
 #include <linux/pci-ecam.h>
 #include <linux/slab.h>
 
+#include "pci.h"
+
 /*
  * On 64-bit systems, we do a single ioremap for the whole config space
  * since we have enough virtual address range available.  On 32-bit, we
@@ -221,6 +223,36 @@ const struct pci_ecam_ops pci_generic_cam_ops = {
 };
 EXPORT_SYMBOL_GPL(pci_generic_cam_ops);
 
+static int pci_domain_reuse_ecam_init(struct pci_config_window *cfg)
+{
+	struct pci_host_bridge *bridge;
+	int domain;
+
+	bridge = platform_get_drvdata(to_platform_device(cfg->parent));
+	if (!bridge)
+		return -ENODEV;
+
+	domain = of_get_pci_domain_nr(cfg->parent->of_node);
+	if (domain < 0)
+		return domain;
+
+	bridge->domain_nr = domain;
+
+	return 0;
+}
+
+const struct pci_ecam_ops pci_domain_reuse_ecam_bus_ops = {
+	.init = pci_domain_reuse_ecam_init,
+	.pci_ops = {
+		.add_bus	= pci_ecam_add_bus,
+		.remove_bus	= pci_ecam_remove_bus,
+		.map_bus	= pci_ecam_map_bus,
+		.read		= pci_generic_config_read,
+		.write		= pci_generic_config_write,
+	},
+};
+EXPORT_SYMBOL_GPL(pci_domain_reuse_ecam_bus_ops);
+
 #if defined(CONFIG_ACPI) && defined(CONFIG_PCI_QUIRKS)
 /* ECAM ops for 32-bit access only (non-compliant) */
 const struct pci_ecam_ops pci_32b_ops = {
diff --git a/include/linux/pci-ecam.h b/include/linux/pci-ecam.h
index 044f67ced6ff..9bb3b021e177 100644
--- a/include/linux/pci-ecam.h
+++ b/include/linux/pci-ecam.h
@@ -84,6 +84,9 @@ extern const struct pci_ecam_ops pci_generic_ecam_ops;
 /* default CAM ops */
 extern const struct pci_ecam_ops pci_generic_cam_ops;
 
+/* ECAM ops that allow reusing a fixed DT PCI domain */
+extern const struct pci_ecam_ops pci_domain_reuse_ecam_bus_ops;
+
 #if defined(CONFIG_ACPI) && defined(CONFIG_PCI_QUIRKS)
 extern const struct pci_ecam_ops pci_32b_ops;	/* 32-bit accesses only */
 extern const struct pci_ecam_ops pci_32b_read_ops; /* 32-bit read only */
-- 
2.33.0


