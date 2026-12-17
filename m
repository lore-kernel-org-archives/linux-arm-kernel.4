Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25B8606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2nIX4kjW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBUDu9BR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wRY8S65yQtl1dyToZvJ7cE2zPL5YztsXGXr8tppKcN4=; b=2nIX4kjWiyxZDO
	UlOrTJzROMh8WWvZj7tD6dzJr3109vYSZTI+2/yZU1zdbZqJn9HS+28cRkjvDbVoCjLRHyd0hhWk3
	02HBnfkNf8Re+NjFEninB9rY0ejyTlLDWhCxdV7vzK3PSNnnqkXGmPjB+CiDTyMpKEcDniydA6aCR
	vKnMAghfOUREGdCtgisNe9DIWooF2Pzvcycm2AcfGZSQEeWLz0CxoFkRCmnGYiSywRt7tQaaZVApr
	qRsiqes0EG4kl+dwblUibpH/Jo91/q5xPboChAIGmp4SRnpCyOAo4JjUg70pLhJYAIQNfFrT7Py7F
	0+rRMavxWuYj48jjvRxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEKN-0000000HNK0-3azB;
	Thu, 17 Dec 2026 16:27:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEKM-0000000HNJV-15Mk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:27:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6AF6A6060C;
	Thu, 17 Dec 2026 16:27:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A79AC1F000DB;
	Thu, 17 Dec 2026 16:27:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524853;
	bh=wRY8S65yQtl1dyToZvJ7cE2zPL5YztsXGXr8tppKcN4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TBUDu9BR9ssngCm6ZsA32SG5nIqiDXrfPsVQLvwMuI94m7LTTmubaagYTJmbMaKdn
	 6vmPoG/JsFkaLoXLQbgE1JyDz83o8frAj6SKvnCAQPItPz0XL1xfxaVPWXbNqdQf9S
	 ZLNAwHG7jsVF/vtvOk+4zIeyfblmF9a3BgxxAltuzyyMtPDfxF8wxAukDCxePEIQLp
	 w8BKZzYjSyPYDF9uI1TmsunjHyDJgPIdkkjw1dUYKI8cYo9J3EBOBwSJDFMw/1TSkJ
	 Z5HwzIt8whk1B9sTRWs5uQZhM4C/DioG0JetOeX//nFSFkNHYHHbdc5RRQFqUOt6LD
	 n/UWw7JBt4RAw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Peng Fan <peng.fan@nxp.com>,
	Pengfei Li <pengfei.li_1@nxp.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 5/5] thermal/drivers/imx91: Return -EAGAIN when disabled in imx91_tmu_get_temp()
Date: Thu, 17 Dec 2026 16:25:34 +0000
Message-ID: <20261217162622.3203486-6-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217162622.3203486-1-lee@kernel.org>
References: <20261217162622.3203486-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the thermal zone is disabled via imx91_tmu_change_mode(), the TMU
is stopped and its runtime PM reference is dropped, allowing
imx91_tmu_runtime_suspend() to gate tmu->clk.  Subsequent temperature
reads via thermal_zone_get_temp() (which does not check tz->mode) then
access IMX91_TMU_DATA0 while clocks are gated, risking an imprecise
external abort or stale data.  The same stale read can occur during the
brief registration window before thermal_of_zone_register() enables the
zone.

Track the current thermal device mode in struct imx91_tmu (initialised
to THERMAL_DEVICE_DISABLED in imx91_tmu_probe() and updated in
imx91_tmu_change_mode()) and return -EAGAIN from imx91_tmu_get_temp()
whenever the zone is not enabled.  Because change_mode() and get_temp()
are serialised under the thermal zone lock and imx91_tmu_change_mode()
already holds a runtime PM reference while enabled, no additional
runtime PM calls are needed in imx91_tmu_get_temp().

Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
Closes: https://sashiko.dev/#/bug/linux-366503cb-0dfd-43b0-9c97-f75af5382e66
Cc: stable@vger.kernel.org
Suggested-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Drop redundant runtime PM calls from imx91_tmu_get_temp() per Frank
   Li, add Suggested-by, and describe disabled-zone clock gating
   accurately in the commit message
 - Rebase onto latest linux-next

v1 => v2:
 - Track tmu->mode and return -EAGAIN from imx91_tmu_get_temp() when the
   thermal zone is disabled

 drivers/thermal/imx91_thermal.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
index 081e9f812886..b5d3d5850a1d 100644
--- a/drivers/thermal/imx91_thermal.c
+++ b/drivers/thermal/imx91_thermal.c
@@ -78,6 +78,7 @@ struct imx91_tmu {
 	struct clk *clk;
 	struct device *dev;
 	struct thermal_zone_device *tzd;
+	enum thermal_device_mode mode;
 };
 
 static void imx91_tmu_start(struct imx91_tmu *tmu, bool start)
@@ -111,6 +112,9 @@ static int imx91_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
 	struct imx91_tmu *tmu = thermal_zone_device_priv(tz);
 	s16 data;
 
+	if (tmu->mode != THERMAL_DEVICE_ENABLED)
+		return -EAGAIN;
+
 	/* DATA0 is 16bit signed number */
 	data = readw_relaxed(tmu->base + IMX91_TMU_DATA0);
 	*temp = imx91_tmu_to_mcelsius(data);
@@ -222,6 +226,8 @@ static int imx91_tmu_change_mode(struct thermal_zone_device *tz, enum thermal_de
 		pm_runtime_put(tmu->dev);
 	}
 
+	tmu->mode = mode;
+
 	return 0;
 }
 
@@ -244,6 +250,7 @@ static int imx91_tmu_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	tmu->dev = dev;
+	tmu->mode = THERMAL_DEVICE_DISABLED;
 
 	tmu->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(tmu->base))
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


