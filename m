Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC92E606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XfAu5eJB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIoqqgbH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=E76VliudYm41hxWw37RHujvd2dP5W3ltEZylV2KQNyM=; b=XfAu5eJB+uJQxo
	nheutRmw4cHIiDT3q32BWbXReRYZ3AKe3rLeFnjP9Ji393iGKuyWq9dfC394RSlCbo1Wn7rkNKZLd
	iwrYcIqxrXrxH5cv4yvYyC+bCnU7x51A0EXDRr02o7y8/xTznlcWMI8b1JeOFi2sU5CztCSg3obM5
	VwLVQ9uZ8yW1oPG3RnQGvJj6wRWMVBhmZabyd6zNVcJV/o44Jo2LAC8Gcelp8xtKiYZMCssHsvn+/
	YxtPRHB7Lp4V6q6OWla1u9jJ8/H8a/oDMQ88UGaUlVMe+k/OG67MLmN6LL2d5dKxG6ebAAKRyddJH
	Dck/tsjPQFKxIHyysAzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfph-0000000CIIG-2mIa;
	Wed, 16 Dec 2026 03:37:37 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfpc-0000000CIFf-1odx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:37:34 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so664726b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392251; x=1797997051; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E76VliudYm41hxWw37RHujvd2dP5W3ltEZylV2KQNyM=;
        b=VIoqqgbH4Ie8CZkpgRHUN1E/dCbn3ilmWW+lRvuT3xkQhLjmQTGzrcdBIuIq93RZPZ
         dHEes2spduqaDfEG8iFC18+Hon6eZzad7cTok0l7AptKvjDH9OsYHR2BBTKcaY+YTh9O
         U26RTgCaSP64j+dgjKGOZPfT33Jz2s8+1wxHzranROQPVM7GjEtUhlF3Nt/3UoaJuqqx
         lF0JFi9TPwpZpzgPAYNzHu6ZXk4Wv4A9eB6wp4J6Qh8y/hysP3jUFPBsrtfNkv6tMNQz
         pOZop/mL94/BEfnBynH5I4c4zELYulfAQedfMDP6DXl7aMs6LeZ39Uk4SA+3vR9ySjzt
         xoCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392251; x=1797997051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E76VliudYm41hxWw37RHujvd2dP5W3ltEZylV2KQNyM=;
        b=lNu6W58KY2faQRA3KdKLsvvPRrOXPurMa8/2h62gz+HWPmu8SDYR2+RNN9870gv2RD
         O+O42TEYfb81TPBUpghIOfMVV4NT1ozobSV+SR2jis/ur5nGzt05gR/hqK70M7Q3QwpL
         M4CZev0yyCXDD2A64oWbiQ51qJWC/lIpBV/5KjljcnP6Ck234TRo8jC+4QXfCTomGlHe
         WIqBwVBsdvUkchJUn78gpcSfwFk92ZtpGNOXI5AUrvRFlREOBUQ7ctGT+silOxmnFmcW
         bwoYaQ7KDQ1MYVvWZiGca3f4b0k/FHaNQs/tcc6+fcevY+i0CnsTrJoEvQCs3VBhuSw0
         5PlQ==
X-Forwarded-Encrypted: i=1; AL+hErGweeOhxVC2GYwyg4Q3rp6m3sqzkiJhathM1fiUPwb1jbEbpXgCzAkqe9uGpfTlXOfgbBweudYq/nCaHRUo3h7j@lists.infradead.org
X-Gm-Message-State: AB4q+uHF9yHNO9RXUaw72rbXGVAgdlnSyMto6S3YP2CyRjnQnousxlAE
	tqVhoGS11u+bV2E6QwAQ3AxTAr50EabvCY5+4dv/Y6GcWz1k9uQWG6uw
X-Gm-Gg: AZFdTZfpCddgoMCiXARMsPkzqqR+rtkkEKZtQHZey9LgxY7cGwRHtw0NOUXCYhnAKUj
	+JkKnGLgzUc0QQE0PYoT2eMF2ghmqAHI2OCWAJhzhCq1XxkjHesyIuKt6mnPbIxNlNUp6H7ViaZ
	naA+/vVS3cS4eyL3z7yn9K9fTWc94tUh7pwZ33PkRdR8gxDItlJmWousgjh8Ukdls7FsU6h9EbS
	i+XmUfs++dHwA0hqyOmxfg0WYqpeRVfZcCG002GeQ9ZMPTMOJubkOfBQphYnyUW6O+TA7GtCcAL
	e0GMC3Hngg5npzSdhJ1Q2Fm54pL4nATUFy8cd5/tmk9MWYC7gHRjFPpDNzi9Z3+I2bE5HHG03xG
	DoStH6Ob0Hn2Pqax5zMLrdQDt37IHLovwc11esGWQ0rrqxsJ3+Kjm7w8MtDS1rucTY/0Hk+Ca3a
	2ZMPxKefdEh22vRjIyT0LeIVFtM+Q8z737vFJZHpJNn0At3pRZngTUbaXSqDpy4XrSejB+jfzq3
	gdqywyZ7msRzA/sIBze6qxxvV+JxhtotbEXZxrk0gi0Ksecs/tfbxgL3N0X0PslN+HCtmyxWGZb
	gWSCKJN1xU5kG8pNEzNA9YM6DX10tU3cVQnCrAI5WN2ypPnS7XXLZJ66yPDtE1em8Q5F
X-Received: by 2002:a05:6a00:1390:b0:8e2:80ca:532f with SMTP id d2e1a72fcca58-8f08c54769amr984408b3a.32.1797392251380;
        Tue, 15 Dec 2026 19:37:31 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:31 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 2/3] remoteproc: Add ASPEED AST2600 SSP driver
Date: Wed, 16 Dec 2026 09:06:58 +0530
Message-ID: <20261216033659.46486-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_193732_489248_B911AA03 
X-CRM114-Status: GOOD (  22.30  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AST2600 SSP shares DDR with the application processor. Its firmware
window maps device address zero to a base selected by the SCU, which
also owns the CM3 enable and reset controls. An existing configuration
may belong to an earlier boot stage, so Linux must establish ownership
before replacing firmware.

An asserted reset does not establish from the available specification
that previously issued DDR transactions have drained. Register the
processor for bring-up, with firmware writes and start gated until
that prerequisite can be established.

Link: https://github.com/AspeedTech-BMC/linux/commit/e2eb082ff25be4e8f0728ff06f9c7fe78953a7c9
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 drivers/remoteproc/Kconfig              |  14 +++
 drivers/remoteproc/Makefile             |   1 +
 drivers/remoteproc/aspeed_ast2600_ssp.c | 146 ++++++++++++++++++++++++
 3 files changed, 161 insertions(+)
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c

diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
index 70dec8c3fe4e..d739094da58b 100644
--- a/drivers/remoteproc/Kconfig
+++ b/drivers/remoteproc/Kconfig
@@ -32,6 +32,20 @@ config AMD_MBV_BRAM_REMOTEPROC
 
 	  If unsure, say N.
 
+config ASPEED_AST2600_SSP_REMOTEPROC
+	tristate "ASPEED AST2600 SSP remoteproc support"
+	depends on ARCH_ASPEED || COMPILE_TEST
+	depends on OF && HAS_IOMEM && !CPU_BIG_ENDIAN
+	select MFD_SYSCON
+	help
+	  Expose the AST2600 Cortex-M3 Secondary Service Processor through
+	  remoteproc. Starting the processor is gated until its DDR stop
+	  and reset requirements are established.
+
+	  This driver can also be built as a module, called aspeed_ast2600_ssp.
+
+	  If unsure, say N.
+
 config IMX_REMOTEPROC
 	tristate "i.MX remoteproc support"
 	depends on ARCH_MXC
diff --git a/drivers/remoteproc/Makefile b/drivers/remoteproc/Makefile
index 689686de0d41..019e3d068fc1 100644
--- a/drivers/remoteproc/Makefile
+++ b/drivers/remoteproc/Makefile
@@ -12,6 +12,7 @@ remoteproc-y				+= remoteproc_virtio.o
 remoteproc-y				+= remoteproc_elf_loader.o
 obj-$(CONFIG_REMOTEPROC_CDEV)		+= remoteproc_cdev.o
 obj-$(CONFIG_AMD_MBV_BRAM_REMOTEPROC)	+= amd_mbv_bram_rproc.o
+obj-$(CONFIG_ASPEED_AST2600_SSP_REMOTEPROC) += aspeed_ast2600_ssp.o
 obj-$(CONFIG_IMX_REMOTEPROC)		+= imx_rproc.o
 obj-$(CONFIG_IMX_DSP_REMOTEPROC)	+= imx_dsp_rproc.o
 obj-$(CONFIG_INGENIC_VPU_RPROC)		+= ingenic_rproc.o
diff --git a/drivers/remoteproc/aspeed_ast2600_ssp.c b/drivers/remoteproc/aspeed_ast2600_ssp.c
new file mode 100644
index 000000000000..ba879b0ead97
--- /dev/null
+++ b/drivers/remoteproc/aspeed_ast2600_ssp.c
@@ -0,0 +1,146 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/align.h>
+#include <linux/bits.h>
+#include <linux/err.h>
+#include <linux/ioport.h>
+#include <linux/limits.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_reserved_mem.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/remoteproc.h>
+#include <linux/sizes.h>
+
+#include "remoteproc_internal.h"
+
+#define SSP_CTRL_REG		0xa00
+#define  SSP_CTRL_EN		BIT(0)
+#define SSP_MEM_BASE_REG	0xa04
+
+struct ast2600_ssp {
+	struct regmap *scu;
+};
+
+static int ast2600_ssp_prepare(struct rproc *rproc)
+{
+	struct ast2600_ssp *ssp = rproc->priv;
+	unsigned int ctrl, base;
+	int ret;
+
+	ret = regmap_read(ssp->scu, SSP_CTRL_REG, &ctrl);
+	if (ret) {
+		dev_err(&rproc->dev, "could not read SSP control: %pe\n", ERR_PTR(ret));
+		return ret;
+	}
+
+	ret = regmap_read(ssp->scu, SSP_MEM_BASE_REG, &base);
+	if (ret) {
+		dev_err(&rproc->dev, "could not read SSP DDR base: %pe\n", ERR_PTR(ret));
+		return ret;
+	}
+
+	if ((ctrl & SSP_CTRL_EN) || base)
+		return -EBUSY;
+
+	/*
+	 * The SCU reset state does not establish completion or cancellation
+	 * of outstanding DDR transactions. Refuse to overwrite the window
+	 * while that condition remains unknown.
+	 */
+	dev_err(&rproc->dev, "SSP DDR quiescence is unverified\n");
+	return -EOPNOTSUPP;
+}
+
+static int ast2600_ssp_load(struct rproc *rproc, const struct firmware *fw)
+{
+	return -EOPNOTSUPP;
+}
+
+static int ast2600_ssp_start(struct rproc *rproc)
+{
+	return -EOPNOTSUPP;
+}
+
+static const struct rproc_ops ast2600_ssp_ops = {
+	.prepare = ast2600_ssp_prepare,
+	.sanity_check = rproc_elf_sanity_check,
+	.get_boot_addr = rproc_elf_get_boot_addr,
+	.load = ast2600_ssp_load,
+	.start = ast2600_ssp_start,
+};
+
+static int ast2600_ssp_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	const char *firmware = "aspeed-ast2600-ssp.elf";
+	struct ast2600_ssp *ssp;
+	struct resource memory;
+	struct rproc *rproc;
+	int ret;
+	struct device_node *scu __free(device_node) =
+		of_parse_phandle(dev->of_node, "aspeed,scu", 0);
+	struct device_node *region __free(device_node) =
+		of_parse_phandle(dev->of_node, "memory-region", 0);
+
+	if (!scu || !of_device_is_available(scu) ||
+	    !of_device_is_compatible(scu, "aspeed,ast2600-scu"))
+		return dev_err_probe(dev, -EINVAL, "expected an AST2600 SCU phandle\n");
+
+	if (!region || !of_property_read_bool(region, "no-map") ||
+	    of_property_read_bool(region, "reusable"))
+		return dev_err_probe(dev, -EINVAL, "expected a dedicated no-map memory region\n");
+
+	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &memory);
+	if (ret)
+		return dev_err_probe(dev, ret, "could not resolve SSP memory region\n");
+
+	/* The exclusive DDR limit must fit in a 32-bit SCU register. */
+	if (memory.end < memory.start || memory.end >= U32_MAX ||
+	    !IS_ALIGNED(memory.start, SZ_1M) || !IS_ALIGNED(memory.end + 1, SZ_1M) ||
+	    resource_size(&memory) > SZ_512M)
+		return dev_err_probe(dev, -EINVAL, "invalid SSP DDR window %pR\n", &memory);
+
+	if (of_property_present(dev->of_node, "firmware-name")) {
+		ret = rproc_of_parse_firmware(dev, 0, &firmware);
+		if (ret)
+			return dev_err_probe(dev, ret, "invalid firmware-name\n");
+	}
+
+	rproc = devm_rproc_alloc(dev, dev_name(dev), &ast2600_ssp_ops,
+				 firmware, sizeof(*ssp));
+	if (!rproc)
+		return -ENOMEM;
+
+	ssp = rproc->priv;
+	ssp->scu = syscon_regmap_lookup_by_phandle(dev->of_node, "aspeed,scu");
+	if (IS_ERR(ssp->scu))
+		return dev_err_probe(dev, PTR_ERR(ssp->scu), "could not resolve SSP SCU\n");
+
+	rproc->auto_boot = false;
+	rproc->recovery_disabled = true;
+	ret = devm_rproc_add(dev, rproc);
+	if (ret)
+		return dev_err_probe(dev, ret, "could not register SSP remoteproc\n");
+
+	return 0;
+}
+
+static const struct of_device_id ast2600_ssp_of_match[] = {
+	{ .compatible = "aspeed,ast2600-ssp" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, ast2600_ssp_of_match);
+
+static struct platform_driver ast2600_ssp_driver = {
+	.probe = ast2600_ssp_probe,
+	.driver = {
+		.name = "aspeed-ast2600-ssp",
+		.of_match_table = ast2600_ssp_of_match,
+	},
+};
+module_platform_driver(ast2600_ssp_driver);
+
+MODULE_DESCRIPTION("ASPEED AST2600 SSP remoteproc driver");
+MODULE_LICENSE("GPL");
-- 
2.47.3


