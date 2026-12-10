Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D61606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 10:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A8L6SZFr;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=G2fIe599
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7FNlsFY7oNS7OvVUWuosBZfBMzAi4/balbRd81hptsE=; b=A8L6SZFrtNZ1wIMzSlDXtXKy9R
	gFdAg4DxzqctxXEZheB+bu8A6+n+wUHrTxKBMMA8f+FB+VVxqTg3wLsOvhZa/igE5ZQHLEmThp0nc
	sndbLkuZeXCrSCsA0cKGv95Pktf0l+g0Nl6f7e/xDvLBtC0q9LaDUrDcbEM3p9I3M+2ceqvRxqK6s
	yhzPGj+tSBVaWP9gE4kH7pFcx/4nbodB9m7gF95UP1jLFFkw4vzYBcWjaU6HLofnVh/GZMOZC9ZH4
	KRCpRt42sp2GdYmTCczMBRVh190q/RBBP6/hBuKJyO539121n2gjWjSw4K272D1jh5tkGvk2QdkHm
	3WQkzj+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbEQ-0000000EXIK-2gtQ;
	Thu, 10 Dec 2026 10:18:34 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbEN-0000000EXHu-2tJM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 10:18:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=7F
	NlsFY7oNS7OvVUWuosBZfBMzAi4/balbRd81hptsE=; b=G2fIe599p3u6K2Qqf2
	xs9SBwrhDOow3a8uj0UA0Mycom798oVYExg/Eeb8egZIHOXecEy5W4dWeVBriPjk
	1QHHUI7ra6Yf77Uy932VtXjhNFOCMhR1dEnsIhTYyXcC7r6Zs4RMc4vAo289NaIj
	DhHEWvLgJ8++2zq9bLL/LrnWU=
Received: from Precision-7960.. (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDXL1BkfBprMLKNLA--.31611S2;
	Thu, 10 Dec 2026 18:18:13 +0800 (CST)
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
Subject: [PATCH v2] PCI: j721e: Fix runtime PM reference imbalance in j721e_pcie_ctrl_init()
Date: Thu, 10 Dec 2026 18:18:06 +0800
Message-ID: <20261210101806.1932694-1-18255117159@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PigvCgDXL1BkfBprMLKNLA--.31611S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF1DKr4UtF4UZFWfCF4UJwb_yoW5KFWUpF
	Wjqay7AFn7XrWfJFnay3WxZa4agr9xJFWUJ39ag3Z3ZF17C34Utry5KFySqFW7CFWkZ3WU
	Jw47t3W7CFnxKFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piMGQDUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6wWZPWsafGWGHgAA36
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_021832_460778_BE77622F 
X-CRM114-Status: GOOD (  14.25  )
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

j721e_pcie_ctrl_init() uses pm_runtime_put_sync() to power the controller
off before programming the strap settings, and pm_runtime_get_sync() to
power it back on afterwards. If any of the strap programming steps fails,
the function returns without re-acquiring the reference dropped by
pm_runtime_put_sync(), leaving the runtime PM usage counter unbalanced and
the controller powered off. The caller's error path then calls
pm_runtime_put() again, underflowing the usage counter.

Restore the dropped reference with pm_runtime_get_noresume() on the error
paths, and use pm_runtime_resume_and_get() to power the controller back on,
which also replaces the deprecated pm_runtime_get_sync().

Fixes: f842d3313ba1 ("PCI: j721e: Fix programming sequence of "strap" settings")
Co-developed-by: Nianlei Jiang <nl@viewing.cc>
Signed-off-by: Nianlei Jiang <nl@viewing.cc>
Signed-off-by: Hans Zhang <18255117159@163.com>
---
Changes in v2:
- Restore the reference dropped by pm_runtime_put_sync() with
  pm_runtime_get_noresume() on the error paths instead of
  pm_runtime_resume_and_get(), which leaves the usage counter unbalanced
  when the resume fails.
- Also balance the usage counter on the pm_runtime_put_sync() and
  pm_runtime_resume_and_get() failure paths.
---
 drivers/pci/controller/cadence/pci-j721e.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index ae29ab4194d4..4c3dda31cbab 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -295,38 +295,38 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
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
 		dev_err(dev, "Failed to power off PCIe Controller\n");
-		return ret;
+		goto err_balance_usage;
 	}
 
 	ret = j721e_pcie_set_mode(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set pci mode\n");
-		return ret;
+		goto err_balance_usage;
 	}
 
 	ret = j721e_pcie_set_link_speed(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set link speed\n");
-		return ret;
+		goto err_balance_usage;
 	}
 
 	ret = j721e_pcie_set_lane_count(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set num-lanes\n");
-		return ret;
+		goto err_balance_usage;
 	}
 
-	ret = pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0) {
 		dev_err(dev, "Failed to power on PCIe Controller\n");
-		return ret;
+		goto err_balance_usage;
 	}
 
 	/* Enable ACSPCIE refclk output if the optional property exists */
@@ -336,6 +336,10 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 		return 0;
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
+
+err_balance_usage:
+	pm_runtime_get_noresume(dev);
+	return ret;
 }
 
 static int cdns_ti_pcie_config_read(struct pci_bus *bus, unsigned int devfn,
-- 
2.43.0


