Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F25A606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WQAr0/AV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1rXtJAqaKlPSbdwOGLH50SAb40CuwKE571BRmqAXzAo=; b=WQAr0/AVtuEpLu
	uG6hWjI/L8jPD8X19Mofyg3uXIHImXhKzbY9VvMNAEo339qvefOPLw143PH2Q1a2CCnMY6FIh3h4c
	ZuhZfFMO7kZMEfysO2gN1+Gcu2+uMyTpCTU9aRCGHOL7wuNpXplCpLywim1GBX6MIW+cBBycZa8iE
	Gn+N6Kb46RwA68H14VsYyoB/e67gHpS60ftkLI6ayxmWu6BhTenxJZ+WdrHPDvmDPhaNmh+Mmd8UA
	3+5h/lNRla2C4rB0ddShgGfhCvLc8gwoCc+HukxbYKQ+PF4PwBog24VBXEvyA4Qfrv8hAI1HkiRjJ
	MWnDcc+BzZGSIQOa8/LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuSv-00000003Ljy-3YrP;
	Mon, 30 Nov 2026 06:02:17 +0000
Received: from c.mail.sonic.net ([64.142.111.80])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuSs-00000003Lj8-1psL;
	Mon, 30 Nov 2026 06:02:15 +0000
Received: from fred.murgatroid.com ([70.134.61.105])
	(authenticated bits=0)
	by c.mail.sonic.net (8.16.1/8.16.1) with ESMTPSA id 6AU61uL2019424
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Sun, 29 Nov 2026 22:01:56 -0800
Received: from murgatroid.com (tare.dyn.murgatroid.com [10.0.1.21])
	by fred.murgatroid.com (Postfix) with SMTP id 7716A2A60349;
	Sun, 29 Nov 2026 22:01:56 -0800 (PST)
Received: (nullmailer pid 4049043 invoked by uid 1000);
	Mon, 30 Nov 2026 06:01:56 -0000
From: Christopher Hoover <ch@murgatroid.com>
To: Heiko Stuebner <heiko@sntech.de>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org,
        Christopher Hoover <ch@murgatroid.com>
Subject: [PATCH 2/4] thermal/drivers/rockchip: Support RK3308 SoC in the thermal driver
Date: Sun, 29 Nov 2026 22:01:45 -0800
Message-ID: <20261130060147.4048953-3-ch@murgatroid.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130060147.4048953-1-ch@murgatroid.com>
References: <20261130060147.4048953-1-ch@murgatroid.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Sonic-CAuth: UmFuZG9tSVYpUKqO0ubbXK5JUqHOv+BHZeBlqIELfsfU1zpOmn7zGwJniHodLi904p8CJ1m6z1g9OBcnKSqHyA7Xi6/ULgBMgg/gT1Q58tM=
X-Sonic-ID: C;DjZijIPs8RGNuqV9W/3N/Q== M;tKV0jIPs8RGNuqV9W/3N/Q==
X-Sonic-Spam-Details: not scanned (too big) by cerberusd
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_220214_488590_BEE356F5 
X-CRM114-Status: GOOD (  14.13  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3308 TSADC has two channels: channel 0 senses the logic domain
and channel 1 the CPU, as used by the Rockchip vendor kernel.  It uses
the same register layout and code table as the RK3328 TSADC.

Add the RK3308 data, based on the RK3328 data with two channels.

Signed-off-by: Christopher Hoover <ch@murgatroid.com>
---
 drivers/thermal/rockchip_thermal.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/thermal/rockchip_thermal.c b/drivers/thermal/rockchip_thermal.c
index 5e3270396..c1615725f 100644
--- a/drivers/thermal/rockchip_thermal.c
+++ b/drivers/thermal/rockchip_thermal.c
@@ -1189,6 +1189,28 @@ static const struct rockchip_tsadc_chip rk3288_tsadc_data = {
 	},
 };
 
+static const struct rockchip_tsadc_chip rk3308_tsadc_data = {
+	/* logic, cpu */
+	.chn_offset = 0,
+	.chn_num = 2, /* two channels for tsadc */
+	.grf_required = false,
+	.tshut_mode = TSHUT_MODE_CRU, /* default TSHUT via CRU */
+	.tshut_temp = 95000,
+	.initialize = rk_tsadcv2_initialize,
+	.irq_ack = rk_tsadcv3_irq_ack,
+	.control = rk_tsadcv3_control,
+	.get_temp = rk_tsadcv2_get_temp,
+	.set_alarm_temp = rk_tsadcv2_alarm_temp,
+	.set_tshut_temp = rk_tsadcv2_tshut_temp,
+	.set_tshut_mode = rk_tsadcv2_tshut_mode,
+	.table = {
+		.id = rk3328_code_table,
+		.length = ARRAY_SIZE(rk3328_code_table),
+		.data_mask = TSADCV2_DATA_MASK,
+		.mode = ADC_INCREMENT,
+	},
+};
+
 static const struct rockchip_tsadc_chip rk3328_tsadc_data = {
 	/* cpu */
 	.chn_offset = 0,
@@ -1367,6 +1389,10 @@ static const struct of_device_id of_rockchip_thermal_match[] = {
 		.compatible = "rockchip,rk3288-tsadc",
 		.data = (void *)&rk3288_tsadc_data,
 	},
+	{
+		.compatible = "rockchip,rk3308-tsadc",
+		.data = (void *)&rk3308_tsadc_data,
+	},
 	{
 		.compatible = "rockchip,rk3328-tsadc",
 		.data = (void *)&rk3328_tsadc_data,
-- 
2.53.0


