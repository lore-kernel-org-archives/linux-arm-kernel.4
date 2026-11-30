Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEC0606A6A2
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kPt1qzsd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GfcRQ8d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=; b=kPt1qzsd6gr8VQ
	cqFRpHdSrN7Ppz89jzAKki4RmLs0OyO9Ubgwg9dtGtVY/c2SscKcgR63k6lVjwfAeH6uc8dz3/fxy
	00iNkblLvsedYOGwQlQ6lNLOhqNs3rMX/aUHG4e7Q4D2ZLat72B1umuzY9+I242nPq+tzh8HLtIzP
	ZWka/4n2GtGiMr4JLoRz7/+IaSVQO2a++9gW/MCCS/eZRHjgj3IVunqRndF31+b8rVRVitOzduFQO
	3Zg9+nZrMBWpKVSKqqadrWyxkXOhSRek0z2O3xW9jL1KZxRAxTHCqV7TWISA6WaaEpJluqRPnvmjP
	O9B2FISDbYqrtcmyjOHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXv0E-00000003RRS-33K1;
	Mon, 30 Nov 2026 06:36:42 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXv04-00000003RLR-3aiW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:36:36 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cddc250d815so3787427a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 22:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020592; x=1796625392; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
        b=0GfcRQ8dKrSSFGpx0nnXPgi5iL6iS1gwqc3Yc3WZSM3UtD0Sowu64G0AvtTx83dlly
         fHjSX9gAYyDoehj/AGyfxlQ2JjgJgyLfhu7l2y3odQFN8MG1AgPbSbHNBO7nqNNQI5Ii
         55Ti1/nKv0XF/tlPeQpsqF3/Lw8V4nV8GMhSkcQyGxJLBrONDDDIU4nqki3+M26Z2kw+
         EpUNKcj4qw/TcuwJyGWiGGP2+/6R1FCoFwzpJf6TwM2L2ygD0MWyJLQytJhxspYpqDi7
         Ow5QgVWREUc4uYEjab7m6N3y5746EdnB4V8+tuVPxo1MyXT3l/Uck4mnOG4uMJF7iAKU
         bTeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020592; x=1796625392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
        b=gPNWholwTD59XSIK14T53xuXpFlu8q5Th2S3akAGaSz+8irLugTp7VYRGbZqp1hbmx
         wqbPiosxwX9KD5iFnKpn3O2NXUM7FWhh4dmTaZAx+n+Bo4mngms69ViH2ztyc+TQKgs+
         s3RDKYWpNzZdXXjp/YKHbcy22TiolQ6+YANXNbxXC1wwbJ9RtMI+95oXSDTue/CFPGqk
         31byEFh9x0bw/+rDlPS/4Da9ngXhALzB7V72jjIQym8YK6cL3oOBi7DT29BnYPZRWWDZ
         N3w0XfIiwFVcFnFEXmNlZ4+syadlhCcAhu/Aohcbfb1bhLPdRJh7yLEg9xfqaz0WjNDq
         xUcw==
X-Forwarded-Encrypted: i=1; AL+hErF+a8H6n0sftf4w0w3wBx/ELD+nhRNn+IKUm5ht+Nhioe9yXhcPGZrjt6kXis+xTWIG+bsGj28xQVc76rzeiDmV@lists.infradead.org
X-Gm-Message-State: APuU4Z+wfbIZ3aWHWGWYWTESlkSW+ucOZPWalGJ5Lp1cBnBme6Z0MkMi
	O2lmFPsgPIhybcjQaaR3cItXW8Lvv19cA20EHTTG1d1bdzc2VFrDPLS3
X-Gm-Gg: AZFdTZcZxEQKea61POlM6yYyW4muLdpamldvgS235dwLfCGux7hOXXSDMMs4s6ytzXw
	HYuiv8QUc8cyMmRpuLIS86Fol+qonApkq0+Gmb4Nh6DxAEUVgEP4fjYW7QxiGxvNKZV0Xfb+jf8
	uWZv1XeVXcuSL7N9hAzNz0UMBrFAWB3N/XloajG5OV8KhH5uDudewbXlkjIKTpcdV3KS6qomT8W
	/bKGNUvPFzuG4FutNZ9oC9axolyGxQJdyFlFhIE54A6QGg9dUe722xlNC5aqbuyuu6dppN+u5xB
	yhz7cFde1vxzkHKbjYZVmJ9oAr0SRpNra7WXsZaF2dPp2aJXuvzJiZawDH/kjn7c+FB4HSVRZzg
	XyAepBMafOD0s46sK+t9Hz5GHBBsaI/IbCd/37hNys/Mc8vWIGWPZHtfHetEJ7JsQSqJ6MF3A5B
	G5E6bB5qNTAt9MPB3AY5gG0fwclk6VY8c/v1JS+/wht8fVIathutkVCOmso5NfYTmY2KSdZ9l8a
	0lVXUSy1w/pRh4Av/R2pDkXrkCsEpc5fIMBSmDEV899+eL/6Guaw89WWVzbJnPr15lBQQBbMhZj
	2zkkpbNaIZJgnUcbT0lZh6S0KcrPwn4L41iHuDDtvbp3xT5g
X-Received: by 2002:a05:6300:2201:b0:3eb:b9e1:4341 with SMTP id adf61e73a8af0-4014ed57644mr34522094637.67.1796020591936;
        Sun, 29 Nov 2026 22:36:31 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm17596096b3a.4.2026.11.29.22.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:31 -0800 (PST)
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
Subject: [PATCH v6 1/8] phy: core: Add common helper to add phy phandle device link
Date: Mon, 30 Nov 2026 14:36:00 +0800
Message-ID: <20261130063607.294823-2-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_223632_901257_8E829896 
X-CRM114-Status: GOOD (  15.37  )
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

It is very common for adding a device link for phy phandle
for device managed phy helper functions. So add a common
helper for future reuse.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/phy/phy-core.c | 46 ++++++++++++++++++++++++------------------
 1 file changed, 26 insertions(+), 20 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index 597e6b234f5e..b7550ca37e66 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -606,6 +606,27 @@ int phy_validate(struct phy *phy, enum phy_mode mode, int submode,
 }
 EXPORT_SYMBOL_GPL(phy_validate);
 
+/**
+ * phy_add_device_link() - Associate the phy with the device
+ * @dev: the device consuming the PHY
+ * @phy: the PHY supplied to @dev
+ *
+ * Add a device link with @dev as the consumer and @phy as the
+ * PHY supplier.
+ */
+static void phy_add_device_link(struct device *dev, struct phy *phy)
+{
+	struct device_link *link;
+
+	if (!phy)
+		return;
+
+	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
+	if (!link)
+		dev_dbg(dev, "failed to create device link to %s\n",
+			dev_name(phy->dev.parent));
+}
+
 /**
  * _of_phy_get_with_args() - lookup and obtain a reference to a phy by of_phandle_args
  * @args: of_phandle_args to the phy
@@ -805,7 +826,6 @@ struct phy *phy_get(struct device *dev, const char *string)
 {
 	int index = 0;
 	struct phy *phy;
-	struct device_link *link;
 
 	mutex_lock(&phy_provider_mutex);
 	if (dev->of_node) {
@@ -833,10 +853,7 @@ struct phy *phy_get(struct device *dev, const char *string)
 
 	get_device(&phy->dev);
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 out_unlock:
 	mutex_unlock(&phy_provider_mutex);
@@ -912,7 +929,6 @@ struct phy *devm_of_phy_get(struct device *dev, struct device_node *np,
 			    const char *con_id)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -927,10 +943,7 @@ struct phy *devm_of_phy_get(struct device *dev, struct device_node *np,
 		return phy;
 	}
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 	return phy;
 }
@@ -982,7 +995,6 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 				     int index)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -1006,10 +1018,7 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 	*ptr = phy;
 	devres_add(dev, ptr);
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 out_unlock:
 	mutex_unlock(&phy_provider_mutex);
@@ -1059,7 +1068,6 @@ EXPORT_SYMBOL_GPL(phy_get_by_of_node);
 struct phy *devm_phy_get_by_of_node(struct device *dev, struct device_node *np)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -1073,10 +1081,8 @@ struct phy *devm_phy_get_by_of_node(struct device *dev, struct device_node *np)
 
 	*ptr = phy;
 	devres_add(dev, ptr);
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+
+	phy_add_device_link(dev, phy);
 
 	return phy;
 }
-- 
2.56.1


