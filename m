Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF722606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L90rEm+x;
	dkim=pass (2048-bit key) header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=tT848vFg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=i1Xj1MhcMrHQVV59n8PD6K2JvBjImEbjI6rANICnF6k=; b=L90rEm+xscKn86HXuxLCvgr4NZ
	OYFM7DlT9Eg9DiGpfZWTHd30uak9nDl8NgjTHCLuf9Ieia1i3E2fSBFaSBupruy2iyU3uME0psor6
	oNMD61rrNYmLSBDXUqugvhu3tJi6gu/h0974/xSFTq5kMRuedJpPQcRyg/bcQziptUM6+JmttPap8
	vYxtRuNZ+4a385Lb5aRVEUOJihNwmk2Hz/BZfObvLch75TCxQuiUPt6uawfDH3ZvUGzrznMgUWza4
	r+uEiXGMgFhrJRRjQez9dwqDPKpLhspCXRMtQxIN2eaVs0UfTdUzWzfbXrRXF6A00fgZJKeYWlOea
	P0SYnutw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2ym-00000001EZG-33Dr;
	Fri, 11 Dec 2026 15:56:16 +0000
Received: from smtp-16.smtpout.orange.fr ([80.12.242.16] helo=smtp.smtpout.orange.fr)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2yj-00000001EXk-0h1G
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:56:15 +0000
Received: from device-42.home ([IPv6:2a01:cb10:785:b00:9f13:a1ff:dc18:901b])
	by smtp.orange.fr with ESMTPSA
	id c2yXxvGBEmQ55c2yYxw1Au; Fri, 11 Dec 2026 16:56:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wanadoo.fr;
	s=t20230301; t=1797004569;
	bh=i1Xj1MhcMrHQVV59n8PD6K2JvBjImEbjI6rANICnF6k=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=tT848vFgpo3nDms+KB+/G26zuhazNS0PRKSuhLbV1mWp8i09Ih02uVvrl4JGc+Pqy
	 DTVAwgXe/icMQax1Bj8zIB02IyCzSz03ckimu2V99TI3fdQX9UUs4uevaY+e+lDkIE
	 m9JO/x7WIL70C2uB3fz/cplaM6Va35jos1aJnQOpEIPi/FYCaZefWwwsuera8TWttr
	 Zy7Adi0STBwkxjIwHBWqTtCWfUjxnca+6mWfDzzceFd5w6//7pfVGZ8UiYgwnk4XXv
	 GCfnyjUQpTDPiCnRW6jyuTC6lhUkD1MobpiuGmJWsdCu+ynOXW5bm3ynWH8rAACNbN
	 MvzT1VAA9bU1g==
X-ME-Helo: device-42.home
X-ME-Auth: Y2hyaXN0b3BoZS5qYWlsbGV0QHdhbmFkb28uZnI=
X-ME-Date: Fri, 11 Dec 2026 16:56:09 +0100
X-ME-IP: 2a01:cb10:785:b00:9f13:a1ff:dc18:901b
From: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
To: Pedro Sousa <pedrom.sousa@synopsys.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
	Ajay Neeli <ajay.neeli@amd.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Minda Chen <minda.chen@starfivetech.com>
Cc: linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	linux-scsi@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] scsi: ufs: Constify struct ufs_hba_variant_ops
Date: Fri, 11 Dec 2026 16:55:55 +0100
Message-ID: <490c9f6e5b3838237265d476dbdfe65bf4fdf0d3.1797004524.git.christophe.jaillet@wanadoo.fr>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_075613_694043_56067BA2 
X-CRM114-Status: GOOD (  15.00  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

'struct ufs_hba_variant_ops' is not modified in these drivers.

Constifying these structures moves some data to a read-only section, so
increases overall security, especially when the structure holds some
function pointers.

On a x86_64, with allmodconfig, as an example:
Before:
======
   text	   data	    bss	    dec	    hex	filename
  19751	   6896	      0	  26647	   6817	drivers/ufs/host/ufshcd-pci.o

After:
=====
   text	   data	    bss	    dec	    hex	filename
  21671	   4976	      0	  26647	   6817	drivers/ufs/host/ufshcd-pci.o

Signed-off-by: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
---
Compile tested only.

Changes in v2:
  - Improve some casting in tc_dwc_g210_pltfm_probe()   [Bart Van Assche]

v1: https://lore.kernel.org/lkml/c351653b340c576070c8654cbd626562a66b49df.1796932493.git.christophe.jaillet@wanadoo.fr/
---
 drivers/ufs/host/tc-dwc-g210-pltfrm.c |  8 ++++----
 drivers/ufs/host/ufs-amd-versal2.c    |  2 +-
 drivers/ufs/host/ufs-exynos.c         |  2 +-
 drivers/ufs/host/ufs-starfive.c       |  2 +-
 drivers/ufs/host/ufshcd-pci.c         | 14 +++++++-------
 5 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/ufs/host/tc-dwc-g210-pltfrm.c b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
index 454ac88c357d..4a7f5f5453d2 100644
--- a/drivers/ufs/host/tc-dwc-g210-pltfrm.c
+++ b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
@@ -21,13 +21,13 @@
 /*
  * UFS DWC specific variant operations
  */
-static struct ufs_hba_variant_ops tc_dwc_g210_20bit_pltfm_hba_vops = {
+static const struct ufs_hba_variant_ops tc_dwc_g210_20bit_pltfm_hba_vops = {
 	.name                   = "tc-dwc-g210-pltfm",
 	.link_startup_notify	= ufshcd_dwc_link_startup_notify,
 	.phy_initialization = tc_dwc_g210_config_20_bit,
 };
 
-static struct ufs_hba_variant_ops tc_dwc_g210_40bit_pltfm_hba_vops = {
+static const struct ufs_hba_variant_ops tc_dwc_g210_40bit_pltfm_hba_vops = {
 	.name                   = "tc-dwc-g210-pltfm",
 	.link_startup_notify	= ufshcd_dwc_link_startup_notify,
 	.phy_initialization = tc_dwc_g210_config_40_bit,
@@ -55,11 +55,11 @@ static int tc_dwc_g210_pltfm_probe(struct platform_device *pdev)
 {
 	int err;
 	const struct of_device_id *of_id;
-	struct ufs_hba_variant_ops *vops;
+	const struct ufs_hba_variant_ops *vops;
 	struct device *dev = &pdev->dev;
 
 	of_id = of_match_node(tc_dwc_g210_pltfm_match, dev->of_node);
-	vops = (struct ufs_hba_variant_ops *)of_id->data;
+	vops = of_id->data;
 
 	/* Perform generic probe */
 	err = ufshcd_pltfrm_init(pdev, vops);
diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
index 299486bff568..29f2b72a3128 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -428,7 +428,7 @@ static int ufs_versal2_pwr_change_notify(struct ufs_hba *hba, enum ufs_notify_ch
 	return ret;
 }
 
-static struct ufs_hba_variant_ops ufs_versal2_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_versal2_hba_vops = {
 	.name			= "ufs-versal2-pltfm",
 	.init			= ufs_versal2_init,
 	.link_startup_notify	= ufs_versal2_link_startup_notify,
diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 265e01467a9b..eaef2b83ce65 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -2120,7 +2120,7 @@ static const struct ufs_hba_variant_ops ufs_hba_exynos_ops = {
 	.fill_crypto_prdt		= exynos_ufs_fmp_fill_prdt,
 };
 
-static struct ufs_hba_variant_ops ufs_hba_exynosauto_vh_ops = {
+static const struct ufs_hba_variant_ops ufs_hba_exynosauto_vh_ops = {
 	.name				= "exynosauto_ufs_vh",
 	.init				= exynosauto_ufs_vh_init,
 	.link_startup_notify		= exynosauto_ufs_vh_link_startup_notify,
diff --git a/drivers/ufs/host/ufs-starfive.c b/drivers/ufs/host/ufs-starfive.c
index de7a882d29f2..b20bef98f3fe 100644
--- a/drivers/ufs/host/ufs-starfive.c
+++ b/drivers/ufs/host/ufs-starfive.c
@@ -232,7 +232,7 @@ static int ufs_starfive_hce_enable_notify(struct ufs_hba *hba,
 	return 0;
 }
 
-static struct ufs_hba_variant_ops ufs_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_hba_vops = {
 	.name                   = "ufs_starfive_platform",
 	.init			= ufs_starfive_init,
 	.exit			= ufs_starfive_exit,
diff --git a/drivers/ufs/host/ufshcd-pci.c b/drivers/ufs/host/ufshcd-pci.c
index be6ad88b4f2f..a47182802202 100644
--- a/drivers/ufs/host/ufshcd-pci.c
+++ b/drivers/ufs/host/ufshcd-pci.c
@@ -534,14 +534,14 @@ static int ufs_qemu_op_runtime_config(struct ufs_hba *hba)
 	return 0;
 }
 
-static struct ufs_hba_variant_ops ufs_qemu_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_qemu_hba_vops = {
 	.name                   = "qemu-pci",
 	.get_hba_mac		= ufs_qemu_get_hba_mac,
 	.mcq_config_resource	= ufs_qemu_mcq_config_resource,
 	.op_runtime_config	= ufs_qemu_op_runtime_config,
 };
 
-static struct ufs_hba_variant_ops ufs_intel_cnl_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_intel_cnl_hba_vops = {
 	.name                   = "intel-pci",
 	.init			= ufs_intel_common_init,
 	.exit			= ufs_intel_common_exit,
@@ -549,7 +549,7 @@ static struct ufs_hba_variant_ops ufs_intel_cnl_hba_vops = {
 	.resume			= ufs_intel_resume,
 };
 
-static struct ufs_hba_variant_ops ufs_intel_ehl_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_intel_ehl_hba_vops = {
 	.name                   = "intel-pci",
 	.init			= ufs_intel_ehl_init,
 	.exit			= ufs_intel_common_exit,
@@ -557,7 +557,7 @@ static struct ufs_hba_variant_ops ufs_intel_ehl_hba_vops = {
 	.resume			= ufs_intel_resume,
 };
 
-static struct ufs_hba_variant_ops ufs_intel_lkf_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_intel_lkf_hba_vops = {
 	.name                   = "intel-pci",
 	.init			= ufs_intel_lkf_init,
 	.exit			= ufs_intel_common_exit,
@@ -569,7 +569,7 @@ static struct ufs_hba_variant_ops ufs_intel_lkf_hba_vops = {
 	.device_reset		= ufs_intel_device_reset,
 };
 
-static struct ufs_hba_variant_ops ufs_intel_adl_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_intel_adl_hba_vops = {
 	.name			= "intel-pci",
 	.init			= ufs_intel_adl_init,
 	.exit			= ufs_intel_common_exit,
@@ -578,7 +578,7 @@ static struct ufs_hba_variant_ops ufs_intel_adl_hba_vops = {
 	.device_reset		= ufs_intel_device_reset,
 };
 
-static struct ufs_hba_variant_ops ufs_intel_mtl_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_intel_mtl_hba_vops = {
 	.name                   = "intel-pci",
 	.init			= ufs_intel_mtl_init,
 	.exit			= ufs_intel_common_exit,
@@ -711,7 +711,7 @@ ufshcd_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		return err;
 	}
 
-	hba->vops = (struct ufs_hba_variant_ops *)id->driver_data;
+	hba->vops = (const struct ufs_hba_variant_ops *)id->driver_data;
 
 	err = ufshcd_init(hba, mmio_base, pdev->irq);
 	if (err) {
-- 
2.56.1


