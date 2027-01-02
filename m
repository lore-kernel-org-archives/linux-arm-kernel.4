Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296C0606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 14:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aUg5EA3f;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ALhxAW1X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=; b=aUg5EA3fnSwMZx
	h7XLo6TNtmUCsAJfuR2dedsv1poMnzjrr+zV7vWDFSKxnMfaRob34mAZOJYA5L8swPEBRQjMZlA+L
	Xx7Q9lR78EdpRTO89BVXAZz2CEa8NW3f2VPIHE7+JEBpA3yMgtfUxbHtwXA6gcnh47pHsYWY/ZZe1
	yztg2v6RZXJal8+p7TL9EqVbruC3ppYkAYTJ1gxKoVvUnxEAfBgaiPO1Qm/KjZSUz8/CpPExJkSgS
	YN9C48a/0wPCRnAOezu35gNhp0jfIwBf0giZvcKjjswa9R1sdKIzRUUboFI8byQNmuxNW/3K13DLj
	/bZfiCVvS8EOTacTvbyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzjf-00000002avt-1asf;
	Sat, 02 Jan 2027 14:05:31 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzjd-00000002avG-05bg
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 14:05:30 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso63245505ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 06:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898728; x=1799503528; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=;
        b=ALhxAW1XlvD+Y8Mxl6SI+tpXaY1K8IRjUd8obp2L8DK4q6zr9rUhRUUk22XiufFdD4
         sIKfZodwADubPLApyulCDv6Mdw47ov8hCgnvl2I/cd+Hp8I379PKTkP4M4Yk1qyBynYI
         aaMKnczOiGavpJVIX+D8olsDNyTZOCe+1IyeHXZu5olunOM5oznDIgNkWY1SZTew9B9X
         vWNDjSaU4cdS+gdT4jyyfn6nBlfranYIcaFDzw6JhKRWcRCQsfX7X1cE/aeRWYaAJY9j
         KCGsQBI0gVh6gOag7vlVEksUYKXdWZOfRd7uJdBM0gFe524k5+S6wK1gi5PvdpxuJhsZ
         1gnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898728; x=1799503528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=;
        b=1Df5fKusGBCwXvgLSF6rJEGamAOk9QYc9uYOEKBdJLY8n0jFRFMnaLWOwjflA9J/P4
         donkGHq1MyFSZ7aDGfPyYPrXVyKZf7ax8Q4UknZveGr6/r2CU6ixRxzvOrJU5gQV2TAC
         oja+Q8r3IoULnwLzV1U3eGU1KQdYxUoaA3hQE2v5aHBIwoyhAVzIrYWk0fOhmGL44em1
         7Y4mQ4YuhadzrEi42RbCcHHffAKYsV0D5nBqOau0wwJOhY+TBSz5YcGvGvYFknFdwdvG
         6cT88dnfkXMhOK34d7D5Ec+u6dstOqBKNzgoPU/fxuJXVp2tjxNtRRwOBcAjyQ4buMz+
         TB7g==
X-Forwarded-Encrypted: i=1; AL+hErEIPxljWOZZxx8mi6ZoK6cxukS7qSmKc2g3iOVpY3X3OtdPrTsN4B5BiTOEhVV9WaULWuk0bT3SGjhCBSOVtFri@lists.infradead.org
X-Gm-Message-State: AB4q+uFw9FaWdh/5g0LvlqUFC6zl+w5r1RrXcBn+iVOjsLvS72IWekQK
	3ZPqbjgTwEWl231BZHTIMI78vZvrFwDw7VxQT+WKdhNCVI5e+ZFZqMtS
X-Gm-Gg: AZFdTZfw+z2yy5gmSywKjsePdhC30rE7SEB3GrisOfam1e9Xy6S1M60tASNy4gS3Kxq
	IqP64EXbrCZ7DpKNeWqsYT6IlgzZ7/FVdYmTds6/qwA/8ntWSNMnAPrA0ALwQl8lvwZuDDIq+P/
	e3ygwHniHEjhr+c2Qy5sjcVLM8P6eA1z5DNfQT3UGcrNIT2UL6eZNJsagz/xAQsCNboInwJHzsp
	gbcmlZYAIiblz1WsFdqS+q2fYxER/Tj3BW1PQ0aiuUKgkRno/96m6WowKMI0VY8bZSDXsojZf89
	PB7tK9BuF+GHedqitFDY5ez82IKrR34OtSpSAQkrI94AvdmRHbcEBD8kA6iMIczsXlt6p5kkLP6
	MjYseugBXcrf9GS3V+X6e9cvkjKvpAmkToaIn63hL5OJyqrmz6Pbbfpv+kXcLMe4z72QWL4Nsf3
	K6qTOlDBzOJuzLlDGt5YyRhjAjBKDcXL30lIe3NCIYCZyEnlfI9K/hJJprtkhcyKUcLskDLGFB8
	iiag1Crs7D7Dtp3kUkwonErzr16mR/bUoEkMDGY+eH/0exycgvk5pBeUy7VFhgavW5TvcXZ5XSo
	IzpzvWRbHL9Rbv15ocONeKMA8RErcAGdHwEMRGbgpb/9vk84AhljYspAvmzg1olYCFsY8U6L/G7
	FTE4lkzxJ25Q+YWCRwOLUXxK2nvAq37lAyLzNCCVRVpIUCrBh
X-Received: by 2002:a17:902:e891:b0:2f7:20be:acc8 with SMTP id d9443c01a7336-2f7722ff46cmr273049835ad.34.1798898728189;
        Sat, 02 Jan 2027 06:05:28 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:27 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 2/7] mfd: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:03:57 +0800
Message-ID: <20270102140417.1204477-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_060529_066184_BB1F7013 
X-CRM114-Status: GOOD (  19.24  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BCM47622 has the same PMC3 keyhole interface to the Power Management
Bus as the BCM6846.

Move the cells to match data and add BCM47622 specific data.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/mfd/Kconfig           |  3 ++-
 drivers/mfd/bcmbca_pmc3_pmb.c | 38 ++++++++++++++++++++++++++++++++---
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index b2cee8a493d9..e72ee103fca2 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -209,7 +209,8 @@ config MFD_BCMBCA_PMB
 	select REGMAP
 	help
 	  Provide shared Power Management Bus (PMB) access through the third
-	  generation Power Management Controller (PMC3) on BCM6846.
+	  generation Power Management Controller (PMC3) on BCM6846 and
+	  BCM47622.
 	  This driver provides a shared register map for the power-domain,
 	  clock, reset and hardware monitoring drivers.
 
diff --git a/drivers/mfd/bcmbca_pmc3_pmb.c b/drivers/mfd/bcmbca_pmc3_pmb.c
index c49bf3de8d48..f25b6b8bfc2d 100644
--- a/drivers/mfd/bcmbca_pmc3_pmb.c
+++ b/drivers/mfd/bcmbca_pmc3_pmb.c
@@ -18,6 +18,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/workqueue.h>
 
@@ -49,6 +50,32 @@ static const struct mfd_cell bcm6846_pmb_cells[] = {
 		    "brcm,bcm6846-pmb-pvtmon"),
 };
 
+static const struct mfd_cell bcm47622_pmb_cells[] = {
+	MFD_CELL_OF("bcm47622-pmb-power", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-power"),
+	MFD_CELL_OF("bcm47622-pmb-clock", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-clock"),
+	MFD_CELL_OF("bcm47622-pmb-reset", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-reset"),
+	MFD_CELL_OF("bcm47622-pmb-pvtmon", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-pvtmon"),
+};
+
+struct bcmbca_pmb_data {
+	const struct mfd_cell *cells;
+	unsigned int num_cells;
+};
+
+static const struct bcmbca_pmb_data bcm6846_pmb_data = {
+	.cells = bcm6846_pmb_cells,
+	.num_cells = ARRAY_SIZE(bcm6846_pmb_cells),
+};
+
+static const struct bcmbca_pmb_data bcm47622_pmb_data = {
+	.cells = bcm47622_pmb_cells,
+	.num_cells = ARRAY_SIZE(bcm47622_pmb_cells),
+};
+
 struct bcmbca_pmb {
 	struct device *dev;
 	void __iomem *base;
@@ -228,11 +255,15 @@ static void bcmbca_pmb_stop(void *data)
 static int bcmbca_pmb_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	const struct bcmbca_pmb_data *data;
 	struct bcmbca_pmb *pmb;
 	struct regmap *regmap;
 	struct resource *res;
 	int ret;
 
+	data = device_get_match_data(dev);
+	if (!data)
+		return -ENODEV;
 	pmb = devm_kzalloc(dev, sizeof(*pmb), GFP_KERNEL);
 	if (!pmb)
 		return -ENOMEM;
@@ -263,8 +294,8 @@ static int bcmbca_pmb_probe(struct platform_device *pdev)
 	if (IS_ERR(regmap))
 		return dev_err_probe(dev, PTR_ERR(regmap), "failed to register PMB regmap\n");
 
-	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, bcm6846_pmb_cells,
-				   ARRAY_SIZE(bcm6846_pmb_cells), NULL, 0, NULL);
+	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, data->cells,
+				   data->num_cells, NULL, 0, NULL);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to register PMB functions\n");
 
@@ -272,7 +303,8 @@ static int bcmbca_pmb_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb" },
+	{ .compatible = "brcm,bcm47622-pmb", .data = &bcm47622_pmb_data },
+	{ .compatible = "brcm,bcm6846-pmb", .data = &bcm6846_pmb_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_match);
-- 
2.98.0


