Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46045606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 18:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fhJN/Ev0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKGhbrcH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+UGSQlI+pvjE5Qwzcf02ozCZvi2u8jwIRQd7GMyROqQ=; b=fhJN/Ev097sj60
	5Zr/W+Xp03dKtdu5YmHYi6ViYrr5czbQCPbByQOawVitef2qPBkkcUKOwugBPmUmuBJYyiaD+Y37/
	2wyrVLIHGGXjSlt9Y3dtXOzu2/IxXNLo0IfbSX8wAFOQ8Pze0vMz//maR9ZsOy4PUXtR5nCMWiqRz
	6CjVV19RyNPIR2Q3ZIdVJFpHnzW2L5oU3/RekLfFkUBTKs8wNupBGVlfZpFvJiivcEsaelf8Mhf1k
	bnDJxY8djmEvv9dgEWEaNlc43/Zy44rTVpRH+5vNgxy/NgIFAyIuM0AkE0OWX5+FtiOHO54uPMGfZ
	Q4jZzDfA9Uzlb7iRsDPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGup-00000003vrr-0F9p;
	Sun, 06 Dec 2026 18:24:51 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGug-00000003vmq-1vUZ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 18:24:50 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-33fb4680717so2055395eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 10:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581481; x=1797186281; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+UGSQlI+pvjE5Qwzcf02ozCZvi2u8jwIRQd7GMyROqQ=;
        b=iKGhbrcHHL5pQb1gLyA3CuF3BGwIoG2c8GneJbi73EXZsQQuuu4zs485fecTdsjFxG
         0Yo0LxFtikq+MeOVmiYZPi/FINptAewyLai1NpGs2lvjrjGzNjawAtmgU8sEBSA3KS/s
         Xz9swI/cUjpODSym9OUs4cMvHtuvY1sWEnD5lbJYrbY0Road+x9jlgY/ZAScxX+6WxfY
         XHCYncbW45rgp5xWl9/NsNxUtQGTpV52LoqfUf9/KqzQNpZZ6qhYZlJHx+Bsh29rQY9D
         nBqEW1dIYwktMtp2sCTCT8Ql8uidKjplgc+r3n3Tz4f20IEsXrSBzHxbA07dTFGm8AY/
         14Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581481; x=1797186281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+UGSQlI+pvjE5Qwzcf02ozCZvi2u8jwIRQd7GMyROqQ=;
        b=qTu4B7yhL/boDtVgKmD4KYoPmsPbpkkRkgkO+aEQa9qO9f4AdagX/WFZ46NrEWfoto
         AVJrqA/hfIjGI4l3UxWM+XUGrtEa/kGRxKqtBWZ+h1Oq30IWbp9NkHho6xvIXZwnGIz4
         X9IlrNQceDMEu/tTT7i3HaZyLd3eON54Lszv6FsKPgk3IBq1I1zIqbzJoSMb0O+bRr0n
         cT+79HI/Yh/XdES4q04P8TWoGTopT/gDOPiNuNEh/gQf7AopZ9qE/Vs8rwCuMp0IeQiZ
         wvdEg+5APDdysnJ/QZSZ6CvKTLEEMN1bfMeUUASPdzPJuIgt1tzFSQ2nTB5rbdVkeTqP
         fp7A==
X-Forwarded-Encrypted: i=1; AL+hErGw2R7EWlTwf3ZgzBB7vZea+FHfnHQ9T3yowwu/dOHJc3hPax/gAoa2bX3XO1B/Ur271BjScrXH8WyzJd0io5S+@lists.infradead.org
X-Gm-Message-State: AB4q+uFcEk3LHxDovhTc3HDYEmtLkmj8ktzjkRzT3K0pQd4VXFYja15y
	wGcqNFau9xwENKzy6jYCHBeTO+P6kjeqAoYYEdEb4+ghALGvgxpKkRN/
X-Gm-Gg: AZFdTZfY7J5yFpH0+0TR5CttHlT9cKeu5163jjv7qbWL4Vc0EZMDX5NBkZaV7uqLctW
	HZIq91o6raFXdO8ji9OATp5syDfMNiE8ySlWMSHyD5usXtBCKDv3oYIOWqJcYLyTPks+t3rL/xW
	IS/M4Bt7PBebLIisw5HwvGNH5Z5728Jaz8hdfJaYiNQKkMfpdXZQKORBlZein5bifIJxDNoWJIG
	4KTGD/EMgGDw3GlmW15fiR8497h/8zEY0Uk3VpQtHKY1goxTckHYxAgbGOJbHWAl+CqeMIevtH9
	Rfrx4fG6p6K1DHhxkCoemD7mjjKtSGf5/U6lj5tEvSH4MKUQ7+2WuSU6ncQjE/QZIueUdh61ebR
	lMN36nB5GRm0xQLL7WWdZ7NNErfWCr/mJ6EvqchXin7bjeVQxIRTGYbHGkK72SSAUUKA62np5xW
	YgfSFV2RaSJS1/fVaryoFgp1aCZPdIFG9/7e6nDihp2MSS586uP1DwfHCzOweL0AbtpbiF9GmUY
	C/yEaFhgsAvqw9n8Azo+Nm7s7PeU8aMb4URFaMtylqjWZfTFs6n1U84iLWKdvP724J/zB9G6Y3u
	pftnFaZZRirx/1cTbmxw2zrH7h09920Czk/wpcFU0fB3aBc=
X-Received: by 2002:a05:7300:d205:b0:36a:12c1:3adb with SMTP id 5a478bee46e88-38752133efamr9042749eec.20.1796581481455;
        Sun, 06 Dec 2026 10:24:41 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:41 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 4/6] remoteproc: Add fail-closed AST2600 SSP bring-up driver
Date: Sun,  6 Dec 2026 23:53:02 +0530
Message-ID: <20261206182304.105150-5-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_102442_507515_F9CE5411 
X-CRM114-Status: GOOD (  28.05  )
X-Spam-Score: -1.9 (-)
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

Register the SSP for manual remoteproc boot and validate the entire
Cortex-M3 counter ELF layout. Block prepare, load and start until the
AST2600 A3 DDR quiescence condition is established. The ASPEED SDK
loader provides a reference for the DDR window and SCU sequence.

Link: https://github.com/AspeedTech-BMC/linux/commit/e2eb082ff25be4e8f0728ff06f9c7fe78953a7c9
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 drivers/remoteproc/Kconfig                    | 13 +++
 drivers/remoteproc/Makefile                   |  1 +
 drivers/remoteproc/aspeed_ast2600_ssp.c       | 98 +++++++++++++++++++
 drivers/remoteproc/aspeed_ast2600_ssp_elf.h   | 84 ++++++++++++++++
 .../remoteproc/aspeed_ast2600_ssp_layout.h    | 12 +++
 5 files changed, 208 insertions(+)
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp_elf.h
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp_layout.h

diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
index 70dec8c3fe4e..4f90b96d3762 100644
--- a/drivers/remoteproc/Kconfig
+++ b/drivers/remoteproc/Kconfig
@@ -23,6 +23,19 @@ config REMOTEPROC_CDEV
 
 	  It's safe to say N if you don't want to use this interface.
 
+config ASPEED_AST2600_SSP_REMOTEPROC
+	tristate "ASPEED AST2600 SSP remoteproc bring-up support"
+	depends on ARCH_ASPEED || COMPILE_TEST
+	depends on !CPU_BIG_ENDIAN
+	help
+	  Enable this for AST2600 SSP bring-up with the B650D4U lab
+	  Device Tree. It lets developers verify remoteproc registration,
+	  counter firmware validation, and rejection of manual start
+	  before the driver writes firmware to SSP memory.
+
+	  Firmware loading and SSP execution remain blocked pending
+	  verification of DDR quiescence. If unsure, say N.
+
 config AMD_MBV_BRAM_REMOTEPROC
 	tristate "AMD MicroBlaze/V BRAM-based remoteproc support"
 	depends on OF && COMMON_CLK && (GPIOLIB || COMPILE_TEST)
diff --git a/drivers/remoteproc/Makefile b/drivers/remoteproc/Makefile
index 689686de0d41..761c7ffdcd0a 100644
--- a/drivers/remoteproc/Makefile
+++ b/drivers/remoteproc/Makefile
@@ -11,6 +11,7 @@ remoteproc-y				+= remoteproc_sysfs.o
 remoteproc-y				+= remoteproc_virtio.o
 remoteproc-y				+= remoteproc_elf_loader.o
 obj-$(CONFIG_REMOTEPROC_CDEV)		+= remoteproc_cdev.o
+obj-$(CONFIG_ASPEED_AST2600_SSP_REMOTEPROC) += aspeed_ast2600_ssp.o
 obj-$(CONFIG_AMD_MBV_BRAM_REMOTEPROC)	+= amd_mbv_bram_rproc.o
 obj-$(CONFIG_IMX_REMOTEPROC)		+= imx_rproc.o
 obj-$(CONFIG_IMX_DSP_REMOTEPROC)	+= imx_dsp_rproc.o
diff --git a/drivers/remoteproc/aspeed_ast2600_ssp.c b/drivers/remoteproc/aspeed_ast2600_ssp.c
new file mode 100644
index 000000000000..955ffd30d33c
--- /dev/null
+++ b/drivers/remoteproc/aspeed_ast2600_ssp.c
@@ -0,0 +1,98 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/elf.h>
+#include <linux/firmware.h>
+#include <linux/ioport.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_reserved_mem.h>
+#include <linux/platform_device.h>
+#include <linux/remoteproc.h>
+#include <linux/sizes.h>
+
+#include "aspeed_ast2600_ssp_elf.h"
+
+static int ast2600_ssp_sanity_check(struct rproc *rproc, const struct firmware *fw)
+{
+	return ast2600_ssp_validate_elf(fw->data, fw->size);
+}
+
+static int ast2600_ssp_prepare(struct rproc *rproc)
+{
+	/*
+	 * SCU reset readback and the reset event log do not establish that
+	 * outstanding SSP DDR transactions have drained or been canceled.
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
+	.sanity_check = ast2600_ssp_sanity_check,
+	/* An explicit load op keeps the core from installing default ELF ops. */
+	.load = ast2600_ssp_load,
+	.start = ast2600_ssp_start,
+};
+
+static int ast2600_ssp_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct resource memory;
+	struct rproc *rproc;
+	int ret;
+
+	struct device_node *region __free(device_node) =
+		of_parse_phandle(dev->of_node, "memory-region", 0);
+	if (!region || !of_property_read_bool(region, "no-map") ||
+	    of_property_read_bool(region, "reusable"))
+		return dev_err_probe(dev, -EINVAL, "expected a dedicated no-map memory-region\n");
+
+	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &memory);
+	if (ret)
+		return dev_err_probe(dev, ret, "could not resolve SSP memory reservation\n");
+
+	/*
+	 * SCUA04 encodes the DDR base in 1 MiB units. Use the SDK's lab
+	 * window size and ensure its one-past-end limit fits in 32 bits.
+	 */
+	if (!IS_ALIGNED(memory.start, SZ_1M) ||
+	    resource_size(&memory) != SZ_32M || memory.end >= U32_MAX)
+		return dev_err_probe(dev, -EINVAL, "invalid SSP DDR window\n");
+
+	rproc = devm_rproc_alloc(dev, dev_name(dev), &ast2600_ssp_ops,
+				 "ast2600-ssp-counter.elf", 0);
+	if (!rproc)
+		return -ENOMEM;
+
+	rproc->auto_boot = false;
+
+	return devm_rproc_add(dev, rproc);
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
+		.name = "ast2600-ssp-remoteproc",
+		.of_match_table = ast2600_ssp_of_match,
+	},
+};
+module_platform_driver(ast2600_ssp_driver);
+
+MODULE_DESCRIPTION("ASPEED AST2600 SSP remoteproc bring-up driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/remoteproc/aspeed_ast2600_ssp_elf.h b/drivers/remoteproc/aspeed_ast2600_ssp_elf.h
new file mode 100644
index 000000000000..ad5c68f133d0
--- /dev/null
+++ b/drivers/remoteproc/aspeed_ast2600_ssp_elf.h
@@ -0,0 +1,84 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef ASPEED_AST2600_SSP_ELF_H
+#define ASPEED_AST2600_SSP_ELF_H
+
+#include "aspeed_ast2600_ssp_layout.h"
+
+#define AST2600_SSP_MAX_PHDRS	16
+#define AST2600_SSP_VECTOR_SIZE	64
+
+/* The counter image and its loader both use little-endian ELF32. */
+static inline int ast2600_ssp_validate_elf(const void *data, size_t size)
+{
+	const unsigned char *image = data;
+	struct {
+		Elf32_Addr start;
+		Elf32_Addr end;
+	} ranges[AST2600_SSP_MAX_PHDRS];
+	unsigned int i, j, nranges = 0;
+	bool have_vectors = false, have_entry = false;
+	struct elf32_hdr ehdr;
+	Elf32_Addr entry;
+
+	if (size < sizeof(ehdr))
+		return -EINVAL;
+
+	memcpy(&ehdr, image, sizeof(ehdr));
+	if (memcmp(ehdr.e_ident, ELFMAG, SELFMAG) ||
+	    ehdr.e_ident[EI_CLASS] != ELFCLASS32 ||
+	    ehdr.e_ident[EI_DATA] != ELFDATA2LSB ||
+	    ehdr.e_ident[EI_VERSION] != EV_CURRENT ||
+	    ehdr.e_version != EV_CURRENT || ehdr.e_type != ET_EXEC ||
+	    ehdr.e_machine != EM_ARM || ehdr.e_ehsize != sizeof(ehdr) ||
+	    ehdr.e_phentsize != sizeof(struct elf32_phdr) ||
+	    !ehdr.e_phnum || ehdr.e_phnum > AST2600_SSP_MAX_PHDRS ||
+	    ehdr.e_phoff < sizeof(ehdr) || ehdr.e_phoff > size ||
+	    ehdr.e_phnum > (size - ehdr.e_phoff) / sizeof(struct elf32_phdr) ||
+	    !(ehdr.e_entry & 1))
+		return -EINVAL;
+
+	entry = ehdr.e_entry & ~1U;
+	for (i = 0; i < ehdr.e_phnum; i++) {
+		struct elf32_phdr phdr;
+
+		memcpy(&phdr, image + ehdr.e_phoff + i * sizeof(phdr), sizeof(phdr));
+		if (phdr.p_type != PT_LOAD)
+			continue;
+
+		/* Check by subtraction before adding any untrusted size. */
+		if (!phdr.p_memsz || phdr.p_filesz > phdr.p_memsz ||
+		    phdr.p_offset > size || phdr.p_filesz > size - phdr.p_offset ||
+		    phdr.p_vaddr != phdr.p_paddr ||
+		    phdr.p_paddr >= AST2600_SSP_STACK_BASE ||
+		    phdr.p_memsz > AST2600_SSP_STACK_BASE - phdr.p_paddr)
+			return -EINVAL;
+
+		ranges[nranges].start = phdr.p_paddr;
+		ranges[nranges].end = phdr.p_paddr + phdr.p_memsz;
+		for (j = 0; j < nranges; j++)
+			if (ranges[nranges].start < ranges[j].end &&
+			    ranges[j].start < ranges[nranges].end)
+				return -EINVAL;
+		nranges++;
+
+		if (phdr.p_paddr == AST2600_SSP_VECTOR_BASE) {
+			Elf32_Addr vectors[2];
+
+			if (phdr.p_filesz < AST2600_SSP_VECTOR_SIZE)
+				return -EINVAL;
+			memcpy(vectors, image + phdr.p_offset, sizeof(vectors));
+			if (vectors[0] != AST2600_SSP_STACK_TOP ||
+			    vectors[1] != ehdr.e_entry)
+				return -EINVAL;
+			have_vectors = true;
+		}
+
+		if ((phdr.p_flags & PF_X) && entry >= phdr.p_paddr &&
+		    entry - phdr.p_paddr < phdr.p_filesz)
+			have_entry = true;
+	}
+
+	return have_vectors && have_entry ? 0 : -EINVAL;
+}
+
+#endif
diff --git a/drivers/remoteproc/aspeed_ast2600_ssp_layout.h b/drivers/remoteproc/aspeed_ast2600_ssp_layout.h
new file mode 100644
index 000000000000..c51442236c6f
--- /dev/null
+++ b/drivers/remoteproc/aspeed_ast2600_ssp_layout.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef ASPEED_AST2600_SSP_LAYOUT_H
+#define ASPEED_AST2600_SSP_LAYOUT_H
+
+/* M3 device addresses for the counter test image. */
+#define AST2600_SSP_VECTOR_BASE	0x00000000
+#define AST2600_SSP_STACK_BASE	0x0000e000
+#define AST2600_SSP_STACK_TOP	0x0000f000
+#define AST2600_SSP_COUNTER	0x0000f000
+#define AST2600_SSP_RUN_ID	0x0000f004
+
+#endif
-- 
2.47.3


