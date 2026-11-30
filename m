Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23C4606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=42yjmRyf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGliyvz9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hTiPLnuhm9c+sQTiXQOQx7ZKb4J6MdJg30zjhBmPJWM=; b=42yjmRyfXi7ZMV
	OHy88sR2zW5xh9JxJns+p7kIJThVafolGdUxmCnMM68QLLa+sjji8cavzq4DdW+EzGH4vASKTxf7T
	S8SH+jYtQrh2aIe2lmnbnZ8X/uPaY0OKrwBNL5TiUAYMnDdvELkbNkWUCdXtL6pBme6lJbCrNDtOc
	hTJ34MIpkGplow1cyRbhpJIrtBMPbUwYOnPwdViAitXeHjKTjD1jz58mKQvWYe7OnYaerYGvKV0aX
	UeEFM6RnkwmT39/DSZiBd/oC80Wg3EjcN7Z8wZOIkMMcUG0nw4meSDvWMFNquqKqqNH/wyHd5OrIQ
	XYv6k0+9wl7SgdmTtEDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXv1X-00000003SAF-04aG;
	Mon, 30 Nov 2026 06:38:03 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXv0V-00000003Rf4-0Z6Q
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:37:00 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1447323a91.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 22:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020618; x=1796625418; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hTiPLnuhm9c+sQTiXQOQx7ZKb4J6MdJg30zjhBmPJWM=;
        b=GGliyvz9u4rzU4AQGK96tmD8zVm8UVLaxB6r7Izn2SveZ7qTH2OVUjX/su5H5xnSbg
         mZuu/qZbxJ+4eO0jc/GrEa60nwGlQ0BinqT4/izzp+zWeThpB+d++gcYJ9ZKbsa1/aob
         M4ZMZETu1JJbL3W7SkTXC61M4AVOWVnnJ1vpj3dGHFULWEpfvG214GBeuNQ8b5w9qdUC
         sT0zhD+zrLPhX2upmO+tM0yxmrF3pR7VR6jgwoM4rVg9KWTJyba9cSemiA6GzgXLu4y8
         E7XpSrZaCoXC93Y4XEYl+oKye+MFLvGQJk1bIDZzJuT7rCQ++yzxLphmAzEXIsYauH4A
         jbkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020618; x=1796625418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hTiPLnuhm9c+sQTiXQOQx7ZKb4J6MdJg30zjhBmPJWM=;
        b=KxZ92EU7ZVJB/FyyVCgWV1ynztjgWROmb8KSKtISRFuy8IicLBQebEREKILkMie5NY
         TzomXN3UQXCEXD0Ng6NDwYR3orHwhWWlU4GGYTuwnifQBLPGYFI+ib/rKEgIzgoRfqjT
         06EmyVZlpm45Om96Y2RkySGjFdyjw0ol+UlWrbG3sDqYECnNBLkrSTDYE3fqbdgw8b3O
         Lc9CWA3EOPszlR/pkrbo1jOkSUozllN0LHtObK3dY0Xx4cexC98LN3/iV62sWfU42qqh
         uRRm6jBAguNXhcwhydkJw+9KAVUxiHvYpcxb1ZffT1L8XNNVFujpGMnrcLn5sURFJJpW
         o60A==
X-Forwarded-Encrypted: i=1; AL+hErFMg0WgIGe/cmZ0scu1Bfi/MYDSZLsWzeFJrKAH3vwf1jK1ntQBVdb909fuPjTQnK/ppChfaQN2W2hsObO6ML1y@lists.infradead.org
X-Gm-Message-State: APuU4Z/vUefS8AlbYsxOWtmICMb6yVL4wDVl52rWNnMhRenZ4J0t87XL
	EjUfzHoZApCosvR52/AU1xMS/fCsZcaU6268sfOL2QiED0trY0hNPjlG
X-Gm-Gg: AZFdTZcX+kSEgN3rC4Px0MUlVqf4YHFeXQ8o+dHOgCh0/kCtctwT7BvfESRs1l9djqg
	MamYRLd9cV97j8l6I7iaB67qn7FjBd0fg1J9RSblkSzzhUGC91SnffTdy0JjSkeHUHWsc2QbDlT
	9irq1ve60TlNbuBDLKRhBUT2qqG5fnUdF34n6T3e1E7ogYFx/QcrISn2XB3BSuBx4m/tO/zlVkS
	j/OS5QqT5iKHW3LbWXhayaCeV5BbJiuVJ0KRA5NluVbFuXVIOZ9TdVnSVtB9gQBaqTfE3pWTwGZ
	Px51zr/oWM/QqR+5mcP2N3tlmQcG9GSC35a87UcGBiMVrW9Ef9RU7zl4ca4I07ojR9bw/ZkXR82
	p6Vv9XCUALX8k/gl2CEBy0sWzsx5MpEsZkPQivtjvI8mQQ4hNYdz31zh9l5JOQwHe2OsXPxLdje
	jHWdBY17GS8pnHXJdHqgWs1RuTb0mtC3OFw4mcfwHhBxU/RE4Jm6AGwfJJGmlyIKJiJZvQTzKUX
	wPVRpCDcqBddoEf9AVzXufXtgxEkQiCQKni54oyQ6IXh3Cx6FEPeY+rf1ZCFyO2qgA8kKnWXXSo
	aMEJIvm8hB4+YiRNcczByDUkVpI=
X-Received: by 2002:a17:90b:5109:b0:39e:6a7e:ee18 with SMTP id 98e67ed59e1d1-3b41c9157acmr31814233a91.36.1796020618200;
        Sun, 29 Nov 2026 22:36:58 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm50581729a91.9.2026.11.29.22.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:57 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 8/8] ata: ahci_imx: Use bulk PHY APIs for calibration PHYs
Date: Mon, 30 Nov 2026 14:36:07 +0800
Message-ID: <20261130063607.294823-9-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_223659_199005_49821501 
X-CRM114-Status: GOOD (  17.90  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently the i.MX8QM SATA PHY relies on the first two HSIO lanes
for shared impedance calibration. Store these calibration PHYs in
a bulk array and acquire them by name with devm_phy_bulk_get().
Then process it in the lane id order in the imx8_sata_enable().

The document of this controller shows that the PHY will enter
calibration mode only after it is deasserted. And this deassert
is performed in the PHYs' power_on() callback. As the init()
callback only enabled the clocks of the calibration PHY. It
should be safe to use bulk api to init all the calibration PHYs
before powering on them, as the bulk api can preserve the power
on order.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
---
 drivers/ata/ahci_imx.c | 54 +++++++++++++-----------------------------
 1 file changed, 17 insertions(+), 37 deletions(-)

diff --git a/drivers/ata/ahci_imx.c b/drivers/ata/ahci_imx.c
index 6aaa18e29abc..3f7856eb4f08 100644
--- a/drivers/ata/ahci_imx.c
+++ b/drivers/ata/ahci_imx.c
@@ -25,6 +25,8 @@
 
 #define DRV_NAME "ahci-imx"
 
+#define NUM_CALIPHY		2
+
 enum {
 	/* Timer 1-ms Register */
 	IMX_TIMER1MS				= 0x00e0,
@@ -66,8 +68,7 @@ struct imx_ahci_priv {
 	struct clk *ahb_clk;
 	struct regmap *gpr;
 	struct phy *sata_phy;
-	struct phy *cali_phy0;
-	struct phy *cali_phy1;
+	struct phy_bulk_data cali_phys[NUM_CALIPHY];
 	bool no_device;
 	bool first_time;
 	u32 phy_params;
@@ -428,30 +429,20 @@ static int imx8_sata_enable(struct ahci_host_priv *hpriv)
 	 * Initialize the first two lane PHYs here, although only the
 	 * third lane PHY is used by SATA.
 	 */
-	ret = phy_init(imxpriv->cali_phy0);
+	ret = phy_bulk_init(NUM_CALIPHY, imxpriv->cali_phys);
 	if (ret) {
 		dev_err(dev, "cali PHY init failed\n");
 		return ret;
 	}
-	ret = phy_power_on(imxpriv->cali_phy0);
+	ret = phy_bulk_power_on(NUM_CALIPHY, imxpriv->cali_phys);
 	if (ret) {
 		dev_err(dev, "cali PHY power on failed\n");
-		goto err_cali_phy0_exit;
-	}
-	ret = phy_init(imxpriv->cali_phy1);
-	if (ret) {
-		dev_err(dev, "cali PHY1 init failed\n");
-		goto err_cali_phy0_off;
-	}
-	ret = phy_power_on(imxpriv->cali_phy1);
-	if (ret) {
-		dev_err(dev, "cali PHY1 power on failed\n");
-		goto err_cali_phy1_exit;
+		goto err_cali_phy_exit;
 	}
 	ret = phy_init(imxpriv->sata_phy);
 	if (ret) {
 		dev_err(dev, "sata PHY init failed\n");
-		goto err_cali_phy1_off;
+		goto err_cali_phy_off;
 	}
 	ret = phy_set_mode(imxpriv->sata_phy, PHY_MODE_SATA);
 	if (ret) {
@@ -465,10 +456,8 @@ static int imx8_sata_enable(struct ahci_host_priv *hpriv)
 	}
 
 	/* The cali_phy# can be turned off after SATA PHY is initialized. */
-	phy_power_off(imxpriv->cali_phy1);
-	phy_exit(imxpriv->cali_phy1);
-	phy_power_off(imxpriv->cali_phy0);
-	phy_exit(imxpriv->cali_phy0);
+	phy_bulk_power_off(NUM_CALIPHY, imxpriv->cali_phys);
+	phy_bulk_exit(NUM_CALIPHY, imxpriv->cali_phys);
 
 	/* RxWaterMark setting */
 	val = readl(hpriv->mmio + IMX8QM_SATA_AHCI_PTC);
@@ -480,14 +469,10 @@ static int imx8_sata_enable(struct ahci_host_priv *hpriv)
 
 err_sata_phy_exit:
 	phy_exit(imxpriv->sata_phy);
-err_cali_phy1_off:
-	phy_power_off(imxpriv->cali_phy1);
-err_cali_phy1_exit:
-	phy_exit(imxpriv->cali_phy1);
-err_cali_phy0_off:
-	phy_power_off(imxpriv->cali_phy0);
-err_cali_phy0_exit:
-	phy_exit(imxpriv->cali_phy0);
+err_cali_phy_off:
+	phy_bulk_power_off(NUM_CALIPHY, imxpriv->cali_phys);
+err_cali_phy_exit:
+	phy_bulk_exit(NUM_CALIPHY, imxpriv->cali_phys);
 
 	return ret;
 }
@@ -844,15 +829,10 @@ static int imx8_sata_probe(struct device *dev, struct imx_ahci_priv *imxpriv)
 		return dev_err_probe(dev, PTR_ERR(imxpriv->sata_phy),
 				     "Failed to get sata_phy\n");
 
-	imxpriv->cali_phy0 = devm_phy_get(dev, "cali-phy0");
-	if (IS_ERR(imxpriv->cali_phy0))
-		return dev_err_probe(dev, PTR_ERR(imxpriv->cali_phy0),
-				     "Failed to get cali_phy0\n");
-	imxpriv->cali_phy1 = devm_phy_get(dev, "cali-phy1");
-	if (IS_ERR(imxpriv->cali_phy1))
-		return dev_err_probe(dev, PTR_ERR(imxpriv->cali_phy1),
-				     "Failed to get cali_phy1\n");
-	return 0;
+	imxpriv->cali_phys[0].id = "cali-phy0";
+	imxpriv->cali_phys[1].id = "cali-phy1";
+
+	return devm_phy_bulk_get(dev, NUM_CALIPHY, imxpriv->cali_phys);
 }
 
 static int imx_ahci_probe(struct platform_device *pdev)
-- 
2.56.1


