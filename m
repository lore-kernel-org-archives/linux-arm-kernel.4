Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87551606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 07:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WaHL3i5P;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p789wmBH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=; b=WaHL3i5PbbjU3q
	NLNArmgv8ueDjtB1nSeVYYJXew2uCTCl3wpVVle6AXWhKA52moHEH8c47Cde3alVx6nMHsupmMUGq
	FgQcwFeF5/QQ9yRfTiNUWb+g0L/X8BHHdCJCEIeazacceQLY1pyOgoTA6FYdUgrZbBT29LzD80euN
	JKgrHbQAY5NIPLQ/m8kqrcqcEoVmCchFMYsZhaRKOxyfQMccQa/nI9Rfz53sT0cAAhHEtpbpKP8Gr
	z2CP4KFiNz2ANNajWtTYeYL2Jsr3VgE80o1t3urSu54Mu0dxGdkMsrg0VcSSa7azvbJNADrWFSqgn
	cQd8eAtJ5myp4tDpPYdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdKi-0000000EcVC-29Fq;
	Thu, 24 Dec 2026 07:33:52 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdKg-0000000EcUa-0xN3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 07:33:51 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38adaf3b69aso2787987eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 23:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097629; x=1798702429; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=;
        b=p789wmBHI7Tdy+ImIrGmgqIMPt99C2IiAlqZ7eSP6DrU4IqUvRWpatjMph52E/Wnof
         YMp2iaS2oVuXyNniiq8PoARfgZr3+TKlUO0fxBRmhH1Alme6t0/2ksQuDK2KAAvTPZEV
         b3GGNCKwzF/wbBRdOk/rsUx80d2FWAZ24MtEfVjJOY5fi68Ak+r/AfoGCk+iRsRymZmY
         XgbTsymG+FJpKya6EXYYIuzG9npNdwaBZicHw2KYOyGHtLwsWKEeT/TeZ8IWm3gsyT7+
         5QTQlEWtggJH2q4yADETK9oa4HpFBw4wXWkDCU5UGlczeMeJXdkI09v8vEO47nfTy/gA
         aUrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097629; x=1798702429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=;
        b=TJGmnnCc0p+hpWjkBOh4uyI8dJTnjx3NKUymJwXJeid/67InqBVAGGL8+D1wWzVn8i
         U1wDiU5SXD5ABPjbsuH8l1Kxd2TwpjqTr6bt7Y8wJMLVMh+8htDYDTecgYPKVN2x9fa8
         DDf7o6njhv+oDNUj63SbGRFTnEjwxDkhc0Eli0M3D0fgonp/k1E/aUaCRLBSZNjrY40S
         2TRX93QE9fY7tpon9LoD8t4fCoJMwnOfClE3y8pmC/YftuXcOrLV7glWp6RAVy+VZAyd
         BBHK8XtQhi6J8ThVQpDSl7CDv81V7RmsvbgJXvYr3jeLRRyX7oCDJmMvb1elxQFHn5Nx
         1rMQ==
X-Forwarded-Encrypted: i=1; AL+hErG4tuA0dJrAH0fDPL362Pwqvmy9d8XIpn8RFxdjYUZglHOPLvbFFngTQBCqeSzKdrJjn4cvJkJ/Dbd2h/LBtSq7@lists.infradead.org
X-Gm-Message-State: AB4q+uGUhpD1UKO3KheVDQ3gPuFEDN3fAVahA/cVhqOV0nYTN/k3l7/u
	3uLKJUvvwHidkQdThijs3kn0BpaefPxD+soKaOgk42WhDxvrm/Tw1ADM
X-Gm-Gg: AZFdTZcCIwaZi4ezSM6c6fX2u2Vln/6Uz4s8nh0E64k4Eoq6SgH2qQF3PfDeXPSLj5G
	HytYaO7AIoKEqHycYDqRihUA0awj9wVa+4VQ6olc2fXiOoT8K49L7x8xSN3xDcV+/PMa0PwrinU
	Z3FclZ2dqdA3iYq/Uu/uGJzXgA294xs0XsvvtWobXaXMXoXgHHT9Luhso5eDKlKSXepFN7/ZNdC
	g5X30ggGN3mttf3trslOZ0PTjjnYLA901U2YphCEXdg6n28JHQXclkatKXiJyUI6Da2U5y/h3IZ
	G15s6f7ZIiZvDnPkKNB4aEV1SdEb+w6EBcjzSW4ZJXYjFUGbdWEy/lFnvQfkJdahbJCENoc35cf
	zJ5uLxZljD0F/4uZyi822r1RxXaqmIkgqcym3CTLakdA1RMqM4mJtj/VNvamRG6p0CmMxmKx9QG
	hcuxw8kc1xOTab7IzizXZssGq5cTTgVgM1t/j8wcRVgn0rtjzy9HIq1a4MUqBiLeB+7O5PMtkp1
	jsqA/1/WEvyYTp3e61JuTNp6pJ5W9YIyJ/O60HIH3FFLfB+v9lFeJyTXVOX33Negl3PLwNNKuf1
	L6Nnrx+CDcLNozPRM8FR5ms1mzkZDDWgahlUOprPQu4Aso4kT74DprJkT/jd+2NdmM/G06/ZHIV
	76wpoLhB8kdzIYMqKyYzTAEiOWQ1FXdW9tB2Fz58SsKXnW7r0HlDVvk4zBGptdVAylA==
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38b1822abadmr11175056eec.7.1798097629194;
        Wed, 23 Dec 2026 23:33:49 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:48 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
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
Subject: [PATCH 2/7] mfd: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:54 +0800
Message-ID: <20261224073316.285601-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_233350_275608_FB63B332 
X-CRM114-Status: GOOD (  18.24  )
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

The BCM47622 has the same PMC3 keyhole interface to the Power Management
Bus as the BCM6846.

Move the cells to match data and add BCM47622 specific data.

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
2.53.0


