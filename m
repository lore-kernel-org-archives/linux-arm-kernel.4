Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCDC606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DV/dj35F;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=c3NIz05P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/2oDd0BkXhePqSNaRr9XgiP/Ndw7e+UldDjkcl+ZkEI=; b=DV/dj35F5TT5dG
	X10O/C3Y1VmCnXacb002pH5xNpFSfpkXxr+BT/juCN+DAx0Tx6+o78FP8F7yJSHtX4qOv9ahnTC5d
	t+HGPeGJsS/XGt1ydXkqUGcHz8MIpeEJpE/Of6iT6VSPeD+YoWTnz2P3NQX+BIRQ6Tpv9oZVv7trd
	/OMpYMXe4z8UyDFLN39vWSPRdc9Ej7/hzazA6UeAInvbASxdGC34eNHhUUmw4Z5Z3NVN0+6sN7o4t
	NYJH2HcRPZbb26MJOhhVSJYvUjdRtjPMj5LIPbJ3Re4looscnPsoPT7+70sZ01n6a3sjKQzokTE4a
	gCCy0m3VY+ntn44q/GEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6Ad-0000000BRuD-1joo;
	Tue, 22 Dec 2026 20:09:15 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AH-0000000BRhM-0yww
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:08:55 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c55e785b41fso187448966b.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970131; x=1798574931; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/2oDd0BkXhePqSNaRr9XgiP/Ndw7e+UldDjkcl+ZkEI=;
        b=c3NIz05PzAl+SxClqUvypY5AakgDoBnHx23HJAdTJvBRXTtgui6q/18MLkc3a3oxhr
         20Pz9o2Dso4EBJjmrYtc5F0eBL7F2eq3X514cA4xIbgSZd5x8k7aijHVr1tywhYJLaG5
         2ESI27NyO8T9kBwWfhxSrwTe1x31X8RtJXEL3uSNlN29pl+Q/8tIYnnBdbfZLUC+Y1CH
         y9il6hRzQbP2DMey2yZhy9FMcvYEoYOWsmD6eNy5TiptzZ/K0s2BdsUKB+avsn3saniG
         1fg/wJFYkMSaqUuYcqi8kJUyor44ENnWUd9kkGqDJRosIUcmNsn/ZfHyxO+lInIaOyDu
         ZfrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970131; x=1798574931;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2oDd0BkXhePqSNaRr9XgiP/Ndw7e+UldDjkcl+ZkEI=;
        b=lxc4Wa4waycGDWWCOAoHSpcOaaAsiXhGrjVezCzzCMmZ+DnaBwKS8tVBThxoM5Qrlf
         38jmeMSv/Zpq1abTmrbsTqr1bYXeSUmiu/95DnLbcHQVbaPjmeMTKEMgwY3yiltFOxGq
         9r7TxGur49PDCriv+zZ4Z+EQH/U/mQLQMR4SjfO21aSGTfuld208CQOC+FM1koUwOX6R
         ATqQ5QOlv3Ubv7GRqz/v0f7mzEv+kooWFpIGDPtotwOLJCpS2fVuR57oxcs2LL+nAWMJ
         yKV4aVHmo6nPU3fCJPD38Yhz62MEjLNNGcXuHqrOx0AE4c6FEcCjYcoTiTTZTfGGSkX2
         8MBg==
X-Gm-Message-State: AB4q+uFpq9pEbddbPOH+4BB9MxO3ViembDhsPG2ZpQQ3ywaRsgLln3Ac
	s11xMtTeTfpx6S1EzCIp3KHZlLne7AHxOD+1NLkaALtnfJjCGe7u8IlzOdxTYyXFzYs=
X-Gm-Gg: AZFdTZdeOI2/Da8XHGjTY4oal57Tt+vSwWGQw9maBPQ/bIATUCIgJN9fEVWakJxC1Y0
	QGhUuyG1zlGmMp7pU8hknOseUPr7ihymRrog+acTSJSi1VhGe7JUB0ce2ekiJtitAy44rhpEwFs
	rUmvo35Pma3jGIh5w4Ox/swnMmbkjsQ1i0Ewf9oBhIglSaRNbd9cd71t3d4F14wMi30FyQzikMC
	aAPGVbgbsrhtDuocTzvb7E8yn0lZpPGbRy6n3ox67ZKPtUC4PW4G62tEyFY1JpBhCsRoAA2jJgq
	85QivExRFf30XBvyT1o8lLRdBtQb40pEkWMkynAf5EHofJ8+z9YvwsI00hS5CYzj5vhlaq+tVWR
	5wziAxkL71SUFUf8945I42zcA7s6UDGg+sCfl1kmFlqQkIBa7m0odWffSCbqWRozjdFQhdX4z8b
	WzH2J2IorzjgRx6IhSwKxCZo1tU0OujtJIKyewEngCoI8RjltJeMcKMshVJa5AwYEGI5+PE7rYJ
	wMaRiqP4lBGKWKiLnC4kWEgoeICb231dCw9kmPPO6UjG5OZWtObwH09xIp5T4cD/zTfs1rMlPEk
	0cnT3ESWEEyW5oJ8tjFerrGUWy0CGpT4flXTYRim/Vus0gREy7v71ou6rzEqOR5jxpvqselbt/d
	VX0ECJAcYVxqjgzmnHsnS9ZFGlCqRRSGozU/rkII=
X-Received: by 2002:a17:906:7306:b0:c59:890d:92dc with SMTP id a640c23a62f3a-c59ea825042mr219394666b.39.1797970131595;
        Tue, 22 Dec 2026 12:08:51 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:51 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:45 +0000
Subject: [PATCH 3/4] phy: phy-google-usb: fix runtime PM enable order
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-lga-usbphy-rpm-v1-3-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
In-Reply-To: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120853_292160_DC63880C 
X-CRM114-Status: GOOD (  12.89  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The USB2 and USB3 PHYs never participate in PHY-core runtime PM.
Without fw_devlink=rpm adding a supplier link from the consumer,
gphy->dev stays RPM_SUSPENDED while USB is in use, causing
google_usb_set_orientation() to drop orientation updates.

This is because google_usb_phy_probe() calls devm_pm_runtime_enable()
after devm_phy_create() and devm_of_phy_provider_register(), while
phy_create() enables runtime PM on child PHYs only when it is already
enabled on the parent. This ordering also leaves gphy->dev marked
RPM_SUSPENDED despite platform_probe() powering on its PM domain, lets
consumers call phy_init() before runtime PM is enabled, and causes
devres to disable parent runtime PM before destroying the child PHYs on
unbind.

Parse clocks and resets first so they are available before creating the
PHYs and are released only after devres destroys the child PHYs. Then
hold a usage reference with guard(pm_runtime_noresume)(dev) and mark the
device active and enable runtime PM with
devm_pm_runtime_set_active_enabled() before creating the child PHYs;
the driver core triggers the post-probe idle via pm_request_idle().

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 102382a9bd13..c28d6f080840 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -587,6 +587,19 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 	if (!gphy->insts)
 		return -ENOMEM;
 
+	ret = google_usb_phy_parse_clocks(gphy);
+	if (ret)
+		return ret;
+
+	ret = google_usb_phy_parse_resets(gphy);
+	if (ret)
+		return ret;
+
+	guard(pm_runtime_noresume)(dev);
+	ret = devm_pm_runtime_set_active_enabled(dev);
+	if (ret)
+		return ret;
+
 	gphy->insts[GOOGLE_USB2_PHY].phy = devm_phy_create(dev, NULL, &google_usb2_phy_ops);
 	gphy->insts[GOOGLE_USB2_PHY].index = GOOGLE_USB2_PHY;
 	gphy->insts[GOOGLE_USB2_PHY].parent = gphy;
@@ -603,14 +616,6 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 				     "failed to create usb3 phy instance\n");
 	phy_set_drvdata(gphy->insts[GOOGLE_USB3_PHY].phy, &gphy->insts[GOOGLE_USB3_PHY]);
 
-	ret = google_usb_phy_parse_clocks(gphy);
-	if (ret)
-		return ret;
-
-	ret = google_usb_phy_parse_resets(gphy);
-	if (ret)
-		return ret;
-
 	sw_desc.fwnode = dev_fwnode(dev);
 	sw_desc.drvdata = gphy;
 	sw_desc.name = fwnode_get_name(dev_fwnode(dev));
@@ -630,10 +635,6 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(phy_provider),
 				     "failed to register phy provider\n");
 
-	ret = devm_pm_runtime_enable(dev);
-	if (ret)
-		return ret;
-
 	return 0;
 }
 

-- 
2.98.0.rc2.307.g244b56dba8-goog


