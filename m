Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD89606A330
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qOKUPOJB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C24gi+dd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=atNmt3CBEFmzkUldXes7gCukY9bLHXTjO4GcIhDdQpg=; b=qOKUPOJBsgi4fl
	eogizU4NWR3ItkP4w8rASlrSTOBCtUrYNppBuhJ5SYQ49LZCaO6y8xYK0w9x7jlZf6zshRqlEVFvX
	2ijUZ7PfPfqbyqC+bXd05g7xmVMn38TXXjoJUjgVTrIa+MuVPozWxvq195batUPtP1UO4pnDEM3v0
	9DM9iXE2tgRH8+EjyfLUBTJ76nAWp96qrWuFvrxS5MKabT2cTLnsVhq83o6yQl21PdDZFRVb2p4pm
	C3aAAI/dmczmatoaPdRCw9A2T+7a+rS0v+NaHZYOLKfA4Ds2BUFt63Kra0YFm9sPNHyNExIamyrY4
	sOXjrmvTaRpFFM0pHdkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHx5-0000000CACm-2KZQ;
	Wed, 09 Dec 2026 13:43:23 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHx3-0000000CABA-3QbT
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:43:22 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so920330a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 05:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823801; x=1797428601; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=atNmt3CBEFmzkUldXes7gCukY9bLHXTjO4GcIhDdQpg=;
        b=C24gi+dd03g7V/8KnH2dq4t4DiPv6sVJeqj0X9GpNdJ6e8wnzjUb/1KaEYetVdK4Kz
         uqwPayEkLhvskVi/3D/drrR5I/7QTmlmSqbXrRGsWYKIhPzJ/DVsasMJoWHhJNNoLc3C
         HpTrLbvrEdEY8PYmcyMZP3ra9MQSFNzV6xTzZtvnDMTpebVqx3GmnFbVKgykiGvtD+a9
         xlWX5KwLd7lataWw4JMUffbsLtvpSiaJmaVZ8/xMNU9qctV9xautlIUCTuZm82BputYz
         Zw29SeLVCEG6R/IFCCp5KxRhZZKYJ7QytXafBYLhYfVF+3K/V/f7uBUVXGYHj+d3srjN
         wptw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823801; x=1797428601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=atNmt3CBEFmzkUldXes7gCukY9bLHXTjO4GcIhDdQpg=;
        b=btBISZnvuN5hIxIqA7RWxRjocn2JrEKG36Hu0vsTyrjIhM7y5OQZfdrUmRrY4fafaU
         3oHSTghqV823L9u1qsPcknilSG2VCk/yTmSljBqogziXCwMFpKis8nRVedCPYqy8dE7Y
         kIXelpjVszuv7/xTxaJcYuICXbkrjKddh6dfVag3yPF7RwKUJRirfSZptLXF7/Nuhi7t
         RweoNld9GXmSAEhtXDureCu1ZbPnVG8imr2rtnJL0RR1aVz4EraPs+v89Wop5f1amJQc
         UuxePiS7NY7rXUHnY7RNpdRowtNQQTsanzRlDPGv+4lcyzkBD5BfemfeIBVqNkX8pWcB
         AgKg==
X-Forwarded-Encrypted: i=1; AL+hErELFLG02AMoiOOy68jBzIF8vI82saCLbDj0npkvCbMgTY66Is5ipMgSGmEDqlP0N0ctey93IsEaFK9QGgAF8lUn@lists.infradead.org
X-Gm-Message-State: AB4q+uGqsc0dhre0nhFLA7a3tAm4FzNB1gt1mPoR5SuEGxGAp9/LTDIh
	CfHE3mv8HASVTNr2V5RYLTdgD1oTP24cga2Xw25E3fzcKm29Pm962NGZ
X-Gm-Gg: AZFdTZd245Kte08n/UN6WgjMa/R+BrVq3rsCeWThV5RJj4fGYW2fGTJ6OJhqA93y5bQ
	wXY2PwKgT5k9lX14CBv4tftyK/Kh01gsE0TexvmfBGcEzjHaqHZ5t7X71jGfHyr0H5g9OfIwQmO
	de86yGyKxiy4JVXSVduVWRppI0uZpm2YSbshM8h0r2TEXdirD355+Fkzo0hdWhcNTvQmi3gpFh4
	RGZSek9J40Xi1YPVrdOg139v1TuV73zBTYM23BBcM9NGKE6hN3oOfk/CpxTGUrSCoH/nGeeHDcB
	yeCxm5zqshfo2Smwzk+O2iseWQ+SLQMkrixUVSRo/etStbU5nRQ/5IpG8n/cH98YHjvtTGve5ip
	p8O2Ry/92eeRDIaitqiAKSKa42p12pctAgPfqIlqQe7GD4Q9NPVX/VUZ6DUo5LrRSdoZbE9ZBRo
	/IdJLS7bY63WGUISWNgmld7cWj+sK/QeJqSpti3A8HtUj1H7d3MV9rAeoDIQ3e34fUfY1In4UEw
	us/08a5vc/daqJD1tR5DWZ5eEc1RrBX8uW6GYjlcxcF74q/9z0vw15bUZueilb0jA6lteK8pHF6
	cU4QPzfvJO1Q3fGjaKp2cgxVjB0F9BjdkIABl6jLcdlMIBXI1rKnUK7aSMVWDrjYLtrcxZeu5pm
	wJQRDEL3/4Lxe/ApLLMAQDouXEGxCi1IOO/XvrNYSWPI=
X-Received: by 2002:a17:90b:52d0:b0:3b7:e593:e076 with SMTP id 98e67ed59e1d1-3b86f319842mr2232573a91.9.1796823801016;
        Wed, 09 Dec 2026 05:43:21 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:20 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH 3/3] spi: Handle runtime PM resume failures in setup
Date: Wed,  9 Dec 2026 21:42:49 +0800
Message-Id: <20261209134249.28957-4-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209134249.28957-1-s921975628@gmail.com>
References: <20261209134249.28957-1-s921975628@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_054321_865072_C5F68A8A 
X-CRM114-Status: GOOD (  14.22  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These setup callbacks call pm_runtime_get_sync() without checking its
result and go on to access controller registers. If the resume fails,
the controller may be unclocked or unpowered, so the register accesses
are unreliable and setup still reports success.

Use pm_runtime_resume_and_get() and return the error instead, which
also leaves the usage counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 drivers/spi/spi-fsl-espi.c | 5 ++++-
 drivers/spi/spi-rockchip.c | 5 ++++-
 drivers/spi/spi-rspi.c     | 5 ++++-
 drivers/spi/spi-s3c64xx.c  | 5 ++++-
 4 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/spi-fsl-espi.c b/drivers/spi/spi-fsl-espi.c
index 4ac8f9b067835..568c9ceb853f5 100644
--- a/drivers/spi/spi-fsl-espi.c
+++ b/drivers/spi/spi-fsl-espi.c
@@ -479,6 +479,7 @@ static int fsl_espi_setup(struct spi_device *spi)
 {
 	struct fsl_espi *espi;
 	u32 loop_mode;
+	int ret;
 	struct fsl_espi_cs *cs = spi_get_ctldata(spi);
 
 	if (!cs) {
@@ -490,7 +491,9 @@ static int fsl_espi_setup(struct spi_device *spi)
 
 	espi = spi_controller_get_devdata(spi->controller);
 
-	pm_runtime_get_sync(espi->dev);
+	ret = pm_runtime_resume_and_get(espi->dev);
+	if (ret < 0)
+		return ret;
 
 	cs->hw_mode = fsl_espi_read_reg(espi, ESPI_SPMODEx(spi_get_chipselect(spi, 0)));
 	/* mask out bits we are going to set */
diff --git a/drivers/spi/spi-rockchip.c b/drivers/spi/spi-rockchip.c
index 2cd2af3eb28fb..cfba4d712361b 100644
--- a/drivers/spi/spi-rockchip.c
+++ b/drivers/spi/spi-rockchip.c
@@ -809,13 +809,16 @@ static int rockchip_spi_setup(struct spi_device *spi)
 {
 	struct rockchip_spi *rs = spi_controller_get_devdata(spi->controller);
 	u32 cr0;
+	int ret;
 
 	if (!spi_get_csgpiod(spi, 0) && (spi->mode & SPI_CS_HIGH) && !rs->cs_high_supported) {
 		dev_warn(&spi->dev, "setup: non GPIO CS can't be active-high\n");
 		return -EINVAL;
 	}
 
-	pm_runtime_get_sync(rs->dev);
+	ret = pm_runtime_resume_and_get(rs->dev);
+	if (ret < 0)
+		return ret;
 
 	cr0 = readl_relaxed(rs->regs + ROCKCHIP_SPI_CTRLR0);
 
diff --git a/drivers/spi/spi-rspi.c b/drivers/spi/spi-rspi.c
index a1e5fae8563fd..a11170ca0c46a 100644
--- a/drivers/spi/spi-rspi.c
+++ b/drivers/spi/spi-rspi.c
@@ -945,11 +945,14 @@ static int rspi_setup(struct spi_device *spi)
 {
 	struct rspi_data *rspi = spi_controller_get_devdata(spi->controller);
 	u8 sslp;
+	int ret;
 
 	if (spi_get_csgpiod(spi, 0))
 		return 0;
 
-	pm_runtime_get_sync(&rspi->pdev->dev);
+	ret = pm_runtime_resume_and_get(&rspi->pdev->dev);
+	if (ret < 0)
+		return ret;
 	spin_lock_irq(&rspi->lock);
 
 	sslp = rspi_read8(rspi, RSPI_SSLP);
diff --git a/drivers/spi/spi-s3c64xx.c b/drivers/spi/spi-s3c64xx.c
index 46501ace39c3a..5946fa84a882d 100644
--- a/drivers/spi/spi-s3c64xx.c
+++ b/drivers/spi/spi-s3c64xx.c
@@ -1004,7 +1004,9 @@ static int s3c64xx_spi_setup(struct spi_device *spi)
 	if (!spi_get_ctldata(spi))
 		spi_set_ctldata(spi, cs);
 
-	pm_runtime_get_sync(&sdd->pdev->dev);
+	err = pm_runtime_resume_and_get(&sdd->pdev->dev);
+	if (err < 0)
+		goto free_cs;
 
 	div = sdd->port_conf->clk_div;
 
@@ -1054,6 +1056,7 @@ static int s3c64xx_spi_setup(struct spi_device *spi)
 	/* setup() returns with device de-selected */
 	s3c64xx_spi_set_cs(spi, false);
 
+free_cs:
 	spi_set_ctldata(spi, NULL);
 
 	/* This was dynamically allocated on the DT path */
-- 
2.34.1


