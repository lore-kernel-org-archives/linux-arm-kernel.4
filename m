Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0898C60A381D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 18:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G+PFCD7J;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=d9wm4mLz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uSc2inxCbf8Z5h7gekOUazG6WouppLbHWQ93hy9WRQY=; b=G+PFCD7JKgR29h
	y3QzjjMTnKeDqFxKjKJyUwFcltQjN/OTqDU0464TnlAAReWOKNKwQCXlwHt9b9CRDwDR0XlN6/Z0r
	cxcuRjKoe4DVFXDWqKAsoYI4pfQIwL93SpNfirz4nOA4lyG2YJ/oGmMUWwc6fZehFuygHpt067uFr
	/wzZIOzSnZ+4S80OjY3RELURtR2HMCZ3VaZAm+5XZcV3tTM7EdqabScjLpyfTQ9blwb0891ZceGPM
	z+pcfVF+cTVG1qMUyHEqBJBwIRql4kHK9Gs50bh4GktQMggAgVBWONY6F1gDVdYaK4tfAj8bynTGj
	00Thid4wLladPmFbxD8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRnT-00000003PkY-2GHl;
	Sat, 12 Dec 2026 18:26:15 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRnR-00000003Pip-1m1m;
	Sat, 12 Dec 2026 18:26:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797099969;
	bh=OFWULhTEesxxWFEUOXBRwgoGmMZBA3wYOmKa+GfBiXo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=d9wm4mLz7fFN6XXUI3fX8qDrGWAEXieIV2uN8kUPnPhjWGzaFIM9ZazgYreto0OeM
	 CIPYwNFQlpRjzsKCrT6gFjvCQwXSz03GhEQ5KegKBvuY/EPfZgkl8WoZF4sj1Tw6Hr
	 x3kEj4s/FbTTW0ONVV1Oqi/qnF4pIbn0/wMhZ9CJBWq6eitNBoA7WgSDSD+0wqbhXE
	 ZGZqFIPSPvIr5S2WZLaAGifH2U2nL+FlCzCVFJ2tvG3uh5IohPi+jjhcOVWAi0xN/B
	 9X9E03+4xxtUDe9sM6VPrXHbCo75mrcLCYjf/zBB+o80Af2azVTr0B7AbqSVo6/+0v
	 /kbdtWzlClu/Q==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6F53717E15CF;
	Sat, 12 Dec 2026 19:26:09 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 2118148003A; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:25:51 +0100
Subject: [PATCH v13 04/23] drm/bridge: synopsys: dw-dp: Document missing
 reset line deassert
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-4-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, kernel@collabora.com, 
 linux-arm-kernel@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Sashiko <sashiko-bot@kernel.org>, Ricardo Pardini <ricardo@pardini.net>, 
 Andy Yan <andyshrk@163.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1741;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=OFWULhTEesxxWFEUOXBRwgoGmMZBA3wYOmKa+GfBiXo=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcCzfDw0DKz5Dnt8LDZLiymQJKfnEQGWc
 3vNBR4wSRqjkYkCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qaJOEP/2nlewL2bkuaUiAFXaipA6pjvz1HiSG/DZgmiSUUC+AUjGFW6AL8wPJ6hhxJASY0hJb
 LNqUVTQYmutIkiNTNhO2ibv+WH9POghpJldo918JZThtT3+60VcMBqoND3c8ISPWy361xVQIvqM
 GiGXgv1kfiZu5EFgdf0Uw13HxGZ21PESX2H1moRJ8W2tLBpuCehN+QJEIHNTwdm4XtES43xsqZY
 JRd8BWmW02i+TsUqmzv6C8R69rnIgHIbY//tBKMAb+lZSzbqo0ZlkgX4Rd/9eY8dGozSSIhDKMz
 jQZcRnZ7oPJe28Cu8fBSfNQXkynjMa6EIepQ+61lhga9JAq34JKAu01o2nukI9I4RjZf1wcl582
 +R1ExksMfhhFibjY7d5YHYUCukHZ0NXgaGmeQnklUFvuANaKUpToDoqMFYhRnHRnIRBrSM8Vc06
 xuWvXuWpLzp6vpY4yNYvB9194CNMM6Co1jWO+cfKkoSem0c/RM4ELonyDPUg++tFLR9CBdym6Hu
 tAw3nWg+RsCwHo58f6WNRvmyfHRBwTqUi7AWtl8NMyygCventTn0Ww9MfrDViZcspeU0N0LwvCJ
 S9C/w4JMqLdkPgqzOy/pwXcwMrbHPg085mPmEE51/4kLnfVmW5ofyPSiykUrfDJWUJSBqqjGNyw
 Jbysio8ISU9f3yfYC1+MlAw==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_102613_642605_1C0D9294 
X-CRM114-Status: GOOD (  14.12  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the driver uses devm_reset_control_get_exclusive_deasserted() instead
of devm_reset_control_get() and thus automatically deasserts during
probe, the SoC will hang when the device is unbound.

This does not happen, when runtime PM is being used (not yet supported
in mainline), which suggests the power-domain involved requires this reset
line to be deasserted.

Even with runtime PM there is no guarantee that the power-domain is
disabled as it is shared. Considering the power-domain does not have
the reset dependency described in DT, document the problem but leave
things in the current state until a better solution is found as the
reset line is deasserted by default on all supported platforms.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: Andy Yan <andy.yan@rock-chips.com>
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index c4b78f5662e3..bb5cddf9cb02 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -2087,6 +2087,10 @@ struct dw_dp *dw_dp_probe(struct platform_device *pdev, const struct dw_dp_plat_
 		return ERR_CAST(dp->hdcp_clk);
 	}
 
+	/*
+	 * This reset line is deasserted by default; asserting it hangs the SoC if the
+	 * related power-domain is still active.
+	 */
 	dp->rstc = devm_reset_control_get(dev, NULL);
 	if (IS_ERR(dp->rstc)) {
 		dev_err_probe(dev, PTR_ERR(dp->rstc), "failed to get reset control\n");

-- 
2.53.0


