Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF78E606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 09:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vdEXfPSd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AkKSyos9BpZvoQEs5FpFrE/CpK1+D9mYYxlBRKi5NC8=; b=vdEXfPSdeLEzP2
	YAaVRSuLmr0aP0dEaBLg9BkZfF9TQ7LxXsm+gQ08scrtOKVb0930/AADRsXR7qdX/TedAoOLP9G5b
	yabp0UZtMk22qPhnPOhHlJJlZtpUFlhA6FRlitPEYP/iJtPX5c9psDLxVAOYU6Mr/byRaMYpe5Yvh
	VG2r8rwsxEgbvjlzw+ga8fsPmNZfXnOlSWRLAoAjMZeCxv7b49XMIJNjM9IrTkpe0n0sWlO2CnfdW
	CcgwvzTHdWltUY1IgdLCIHQmbJBd/UEY8Ld7AwxFogMnPx/C++GZd2rX4eSNEAnJBnanGcXkOO4B9
	BNurYqZgkN8N68B+fciA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqtn-00000004Xsp-1wk8;
	Sat, 19 Dec 2026 09:38:43 +0000
Received: from mail-wr1-f46.google.com ([209.85.221.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqtc-00000004Xlk-1lxN
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 09:38:34 +0000
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso2058443f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 01:38:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673110; x=1798277910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AkKSyos9BpZvoQEs5FpFrE/CpK1+D9mYYxlBRKi5NC8=;
        b=oF/1Gq7csR89YrVj3OzkbmKS/v+iNUS40Pu8fCbSISJGzA15w5usTPphwMSl0L2pbY
         XM+fQ0Zmdf3tSe767K38g4lknq02lxw1CRn0VYwSYjoFtlRa2T8b1IVZc57IeNGPIPa1
         HqKNCBtZze1Z9+1O3BdmRh32UDNp9QAox2dUqCtEwi1ViqrdiOWMztsgFcUPirk2A9ju
         Jxy0nAthB2whb/UFVilpU11ZdK3ANFQB6WMwkzoZNKr1w6YlBUGIaezJjcSl/a+dlJFk
         fXmYju0+S76fyRF1I3hwyJ8zsdUvWxzCbrH8rqjaY8F6pNfb3UTJPVsWOgrREnYKjd8e
         RK0w==
X-Forwarded-Encrypted: i=1; AL+hErFr/AbG/KeRVBW1H5D3y/kAlK8J9ubGpcF18cmJCSzFBsTqklUDDwHFPJkyMi362M8rPTLHEBnYGWkZoijRV+r8@lists.infradead.org
X-Gm-Message-State: AB4q+uGCLwDZBzp/kJeROdNEsFEPY5B3mAGSx4ksVlXPhLyXn9YeHEz2
	qXi+1ecJEj6Z07Me+GcRs3u3v5MqTYx464voCpsSqM1ciyTsv6xDOsb8
X-Gm-Gg: AZFdTZeXvK1qod8OTxmdn58wPm80nBw1JMDgYEUbL+pgf1ncm9XLOWrteFOvCQRw1rv
	vbxWm2OxrwsQksjLZE9DBTvHzEJRAVC8p9ZtQHS31r7yXBct5PUTUAN5TlypcXEL4YtzFPixSUz
	vJXIxvMDzcLsfJ8wt+11xFfkbqeu0VwOEdB+gY3gbR3zUFozii9Hi6rHWb7ziFxxGgHgbojLy7H
	HNpOuR4A/4F6KZorIMhFr5T6JF85w9TWYhwI5hLXIzTNNNe6lKZLtU09UwPsJpB/YPTCDQqAhNj
	Ces9okPrIH3nTc22emtLoAQFzHXmI59s5GQGKksnQGcWYMJIUKjjsH+3H9t+VkgRPvv0Lg8LLxZ
	QRsk009nXdruiWAnlPeAxTQUCDl9iSabDsAJPcAL35zl6A0eS05j6kK7ILdbvE1qiqdHkeKO/KF
	beY7EQA8hWGa4i6Q5U8agY9/6TXf9muNOAwc+ukFLFjixjc4tEGyhTtN9c0vE2E5f9YSyg2K/MO
	qo+MopNYNH9pErHqcjeCRG6+SLfi1PIcfL+80XyYIVB0Run6RPqM3zsqjXTpbP6Tgk+Nj+DP5hH
	c5uDzWOcLrh9tSmGIuhXb8q50tuc5ZWNkSsWsI/3/RUkr2J7D8BDyzkIQ6ZcRh+2jvSDKC5pqBN
	WUFGj2jSxZFus0KyhI54SWfXZTHux3yByUhSLwlJZ6c1Nu48A5voiQEO4z1x7aq64YeA=
X-Received: by 2002:a5d:5f84:0:b0:4ef:21d8:f24b with SMTP id ffacd0b85a97d-4ef21d8f439mr1119197f8f.3.1797673110480;
        Sat, 19 Dec 2026 01:38:30 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm3079595f8f.26.2026.12.19.01.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:38:30 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH v2 2/3] soc: amlogic: clk-measure: enable the bus clock
Date: Sat, 19 Dec 2026 09:38:26 +0000
Message-ID: <20261219093827.1038690-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219093827.1038690-1-tanure@linux.com>
References: <20261219093827.1038690-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_013832_463793_A9620751 
X-CRM114-Status: GOOD (  13.65  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the T7, nothing enables the clock measurer bus clock, so it is
turned off at the end of boot as an unused clock. After that, every
clock in debugfs reads 0 Hz. Enable the clock when the device tree
gives one.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/soc/amlogic/meson-clk-measure.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soc/amlogic/meson-clk-measure.c b/drivers/soc/amlogic/meson-clk-measure.c
index 645da75f3675..78d73006564b 100644
--- a/drivers/soc/amlogic/meson-clk-measure.c
+++ b/drivers/soc/amlogic/meson-clk-measure.c
@@ -7,6 +7,7 @@
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
 #include <linux/bitfield.h>
+#include <linux/clk.h>
 #include <linux/err.h>
 #include <linux/seq_file.h>
 #include <linux/debugfs.h>
@@ -2000,6 +2001,7 @@ static int meson_msr_probe(struct platform_device *pdev)
 	struct dentry *root, *clks;
 	struct resource *res;
 	void __iomem *base;
+	struct clk *clk;
 	int i;
 
 	priv = devm_kzalloc_obj(&pdev->dev, struct meson_msr);
@@ -2026,6 +2028,11 @@ static int meson_msr_probe(struct platform_device *pdev)
 	if (IS_ERR(base))
 		return PTR_ERR(base);
 
+	clk = devm_clk_get_optional_enabled(&pdev->dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(clk),
+				     "failed to get clock\n");
+
 	meson_clk_msr_regmap_config.max_register = resource_size(res) - 4;
 	priv->regmap = devm_regmap_init_mmio(&pdev->dev, base,
 					     &meson_clk_msr_regmap_config);
-- 
2.56.1


