Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD75A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qeSY3MPW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4DEPHJB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Fwu2MOiG9gLc2jw4AzyD4Xb2/eYe2sZcjzrFZOXVefs=; b=qeSY3MPWgimZmm
	aSXsJh20ezcqwooC0uxPDtnLfHJBqwihDGuFSkSml1u0ZCQlqLaRn91nDHYtQFJx2U8bhKAksLSCn
	+n4KJZ6cGpaIzORS58DTbUo853Y9dAy3EEY0ROgbGjKAtTt95q8q5RRKo/rd20UMFNF2a+PUqmpd2
	Re+xOhbQsX+nsyA052l/34+3yxA+y0dqzOahOx/0avVMKO3bQuP4Ujrq3LybGeU9j/D7lCyp7eBqH
	do+jrT7LZiqcELidyj8hJ8WezhIJ1GCTTmbydKTKV49cXA1uO/NprcebAfg7+mGsyaUKjhgk/VMK8
	eojvp+4za9FoyBR8nfXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQm0-000000000kI-2H18;
	Fri, 04 Dec 2026 10:44:16 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQll-000000000fr-0ZPU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:44:15 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso358884a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381040; x=1796985840; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fwu2MOiG9gLc2jw4AzyD4Xb2/eYe2sZcjzrFZOXVefs=;
        b=S4DEPHJBinnFV8pt8DD+lQCV05t1MpLgRbdKLd6lAQiF9rkLiwpwM6NWvTITqavt8j
         Oa1iBmu9M8bfR9tn/Brb5s3bckBniTW7i0wVt1JyySTC5pVuOHxGC5Vz6Qx7JQmAVWNF
         i+dEBZX7gammhxu7M6giZbOCeL0gHMd9t/cGJ061VoKHVzyifyYa5iEi+pRC74hoZtbW
         TqFCJWvLIpkdhTr5PFdN/aG1JJrP0wzZKd8HwKy6/KIjFuBekSy2cYzVzvsfNVwQAFAo
         tWdFaAPmSOetd+UKof1U1qOJPQgDasAyRZffa8SShN3xS57+hg/WK00O08UtELGYgnBm
         aeGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381040; x=1796985840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fwu2MOiG9gLc2jw4AzyD4Xb2/eYe2sZcjzrFZOXVefs=;
        b=HcxdatfGGi9pSX+hlgIQkOcwpF6tfOu8ssYAwE9ZfSppiou0yyWQM3aeQgAIR6OCLS
         N4WJEHu52o6DcIBVd0/WDf+sREJ7r4GcSM51TMRduCZaTOrVAutfgVemWIzEw5+QpT1C
         Wjh7Bl9GgyEnGfhrWV7fiFPa+O9PXCRTujOQ1Na8ssa3x2PS0ORDEEa8YOrjkKm7VOwo
         Qh7SGZ9A6mpmi3I4REps+9WupGtSJo+5L/JuWfV0MzlSnXFuHgDQlvszkdwjPnd1TkLD
         CxavrdFE2gOozTe2Zpfk5b1BEfOhUNj1LuUySXwah19CRg8RIcSgrghlqTYMaYmhWryu
         FZ9A==
X-Forwarded-Encrypted: i=1; AL+hErEFVdtAxcOhx36ic8ApoxxNWbQUCqs82zmpfEIYPZ4HHct0g2c758t5m99JUtasXw+4P5xNKywSv8S3LtwlSfr/@lists.infradead.org
X-Gm-Message-State: APuU4Z8O4IPUfjYs3XNhT4Z7YOqonQ218Ub19Gcx9TNfz9O+wG/O9nYI
	WCfzGyoaTNe2uqvgFCkBWSRA6DdcSSuBnGfbCLnOwK4yRSw01j/bZxy4
X-Gm-Gg: AZFdTZdqjE7DiiFP8lR/5mpX/0Z6gI2xGJdfwEh0s87UJVzFVHcqRHLbup/IPz9K++C
	SDBSLCkC5Ei/aVHtaL4VNSYzeAS9GIzpD//xtq7ac3tPlDaoTBxEMB7MDeiCwrJzuokMqA6ulZh
	XYEpUtO4lEPFBD036wk5BWTLl/a7mxInWWlBPc8/ukAfKZ5bjCxFifSQj5ZB9PeS7kBb7ZfDjcb
	/L/F6/X2dBRS+8nVLeonVtcmSNYEOb8DP+aKV0kkiVe1I3xMGhuZ5bNNoNal79Ll45XM/FmJ/Hu
	E3MjHRtcaXy2Qo70rlJwCxGgCC+ctOMti/U6KCEk8guj8yAPFxvfdZH8CFEx3Bh12JiQbymgk8Y
	oHnq3sujBcdWlnKCpTGU7vNTQcQbnG/j15gvAoblm5Rm4/WlFF93RU32yT7/5xFFPcmDcxu6KJk
	7Zmv+0N3sbf3KjM3rX3CCZ1ozGxqvymorQSqbv/I22+T6Nz9G2zzvuuhA7q/LLmqXpZ7bZ9o4vf
	GlmzOWvIUzO8ZSn/WJMepocRwp6zhA+5PD3FdZpBioH6dcT5tH+dF4Mxy5QI1Dwzlpeoaca
X-Received: by 2002:a05:6a21:3301:b0:400:9acd:e3eb with SMTP id adf61e73a8af0-41561642613mr1814951637.37.1796381040201;
        Fri, 04 Dec 2026 02:44:00 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12a8d1edfsm399280a12.29.2026.12.04.02.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:43:59 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Vasily Khoruzhick <anarsoul@gmail.com>,
	Yangtao Li <tiny.windzz@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	=?UTF-8?q?Juan=20Manuel=20L=C3=B3pez=20Carrillo?= <juanmanuellopezcarrillo@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v7 3/5] thermal/drivers/sun8i: get calibration data from two nvmem cells
Date: Fri,  4 Dec 2026 18:43:04 +0800
Message-ID: <883618c8962e1457a9dbefe500ac9ceefc4cc67b.1796378254.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796378254.git.iuncuim@gmail.com>
References: <cover.1796378254.git.iuncuim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_024401_660307_1E8E5BE8 
X-CRM114-Status: GOOD (  21.30  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The A523 processor has calibration data in two nvmem cells. To be able to
add support, the ability to add data from two cells into one array must be
added.

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
---
 drivers/thermal/sun8i_thermal.c | 81 +++++++++++++++++++++------------
 1 file changed, 53 insertions(+), 28 deletions(-)

diff --git a/drivers/thermal/sun8i_thermal.c b/drivers/thermal/sun8i_thermal.c
index b11aab0ff..72ede1bb2 100644
--- a/drivers/thermal/sun8i_thermal.c
+++ b/drivers/thermal/sun8i_thermal.c
@@ -300,43 +300,68 @@ static int sun50i_h6_ths_calibrate(struct ths_device *tmdev,
 
 static int sun8i_ths_calibrate(struct ths_device *tmdev)
 {
-	struct nvmem_cell *calcell;
+	struct nvmem_cell *calcell = NULL;
 	struct device *dev = tmdev->dev;
-	u16 *caldata;
-	size_t callen;
+	struct device_node *np = dev_of_node(dev);
+	struct property *prop;
+	const char *cellname;
+	u8 *caldata = NULL;
+	size_t callen = 0;
 	int ret = 0;
 
-	calcell = nvmem_cell_get(dev, "calibration");
-	if (IS_ERR(calcell)) {
-		if (PTR_ERR(calcell) == -EPROBE_DEFER)
-			return -EPROBE_DEFER;
-		/*
-		 * Even if the external calibration data stored in sid is
-		 * not accessible, the THS hardware can still work, although
-		 * the data won't be so accurate.
-		 *
-		 * The default value of calibration register is 0x800 for
-		 * every sensor, and the calibration value is usually 0x7xx
-		 * or 0x8xx, so they won't be away from the default value
-		 * for a lot.
-		 *
-		 * So here we do not return error if the calibration data is
-		 * not available, except the probe needs deferring.
-		 */
-		goto out;
+	of_property_for_each_string(np, "nvmem-cell-names", prop, cellname) {
+		size_t len;
+		u8 *caldatapart;
+
+		calcell = of_nvmem_cell_get(np, cellname);
+		if (IS_ERR(calcell)) {
+			if (PTR_ERR(calcell) == -EPROBE_DEFER)
+				return -EPROBE_DEFER;
+			/*
+			 * Even if the external calibration data stored in sid is
+			 * not accessible, the THS hardware can still work, although
+			 * the data won't be so accurate.
+			 *
+			 * The default value of calibration register is 0x800 for
+			 * every sensor, and the calibration value is usually 0x7xx
+			 * or 0x8xx, so they won't be away from the default value
+			 * for a lot.
+			 *
+			 * So here we do not return error if the calibration data is
+			 * not available, except the probe needs deferring.
+			 */
+			goto out;
+		}
+
+		caldatapart = nvmem_cell_read(calcell, &len);
+		nvmem_cell_put(calcell);
+		calcell = NULL;
+		if (IS_ERR(caldatapart)) {
+			ret = PTR_ERR(caldatapart);
+			goto out;
+		}
+
+		caldata = devm_krealloc(dev, caldata, callen + len, GFP_KERNEL);
+		if (!caldata) {
+			kfree(caldatapart);
+			ret = -ENOMEM;
+			goto out;
+		}
+
+		memcpy(caldata + callen, caldatapart, len);
+		callen += len;
+		kfree(caldatapart);
 	}
 
-	caldata = nvmem_cell_read(calcell, &callen);
-	if (IS_ERR(caldata)) {
-		ret = PTR_ERR(caldata);
+	if (!caldata)
 		goto out;
-	}
 
-	tmdev->chip->calibrate(tmdev, caldata, callen);
+	tmdev->chip->calibrate(tmdev, (u16 *)caldata, callen);
 
-	kfree(caldata);
+	devm_kfree(dev, caldata);
+	caldata = NULL;
 out:
-	if (!IS_ERR(calcell))
+	if (!IS_ERR_OR_NULL(calcell))
 		nvmem_cell_put(calcell);
 	return ret;
 }
-- 
2.56.1


