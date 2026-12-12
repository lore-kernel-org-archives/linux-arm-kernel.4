Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3614E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 18:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qw9dzoqO;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GIGtaMUR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=THQpv62NRRi992wY1ZyedksmfGgzOxf9x3RQqJ96RJU=; b=qw9dzoqOHhmdCF
	p4Ghw6LCz6kzKTDCrxzDVr4vH2VIBgPWnnO4O0AERl1hmBcHipU9T9yBLpOE8O5IfE51aNKVzURvk
	i5+yG4ScjCq+BmxrzYOazOmz2E6yHQBUpjrN+2IbYawyozd/RQY6U0od2+X9Oy5a6Za1Bfp46XwnN
	D1lcIGgD5SJDznD/DMn9XLf4hbMeEa4oEbiRBW3sg+mFUz1JGtuRD4NwLMs6ke/SSj110fn9sFmy+
	GsGnk+ePHIKZJ6+MQVeFp8VUQmKtpZb+FFuPDbQczyD8r7//+chEPAX3ZIE7/drdtmqg7LldRWKZE
	Nzwz4nI6EmuPYSdN7tyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRpA-00000003RpH-3ZYp;
	Sat, 12 Dec 2026 18:28:00 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRnY-00000003PoA-0xPr;
	Sat, 12 Dec 2026 18:26:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797099970;
	bh=9Y/lNGTywDbL2eEoJWyg7PxV1cxX97WzTSFQJml7BCs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=GIGtaMURbNDNE0T42azwRO7FeqXJJeKk/ykhAJCOp2/mVa0B+xkL1+GgCVCHV7YoE
	 w16ummvNhdIEP5B62pXiIIp2gqEtdacIfS233uBPf5xj7b0lB9uuGxpQBfKG5DW/fe
	 JBkdZyHcVJUfmvTo2mFGE3h75e6smqckZsoTRPoaMMSVdn774jQ0hxDl9Tk2ngSvkr
	 3qXWEut8yidBrTZcF7JpNF7Xt/qVcVUwL4qi6032S6sf6gL/KIEAgtHjyLLPBKo3os
	 zpZDjZVFWezLFab+d2syRf5kW3d0eyQnf3qWhZaxBWaUl7SMNdlt/Q2XoFZMobfkQz
	 vWpTaFU5iBQTg==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1C5E017E3CA5;
	Sat, 12 Dec 2026 19:26:10 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 351B4480065; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:26:03 +0100
Subject: [PATCH v13 16/23] drm/rockchip: dw_dp: Add system PM support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-16-0570a9844237@collabora.com>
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
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1092;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=9Y/lNGTywDbL2eEoJWyg7PxV1cxX97WzTSFQJml7BCs=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcD1OCEBRbJ4w3HUm6wLDFSPZvbfEZmZU
 lGfT8CB1U8AfIkCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qayr4QAJg4jO9HIT6T002b/pPCZrhslqImPMyaHdiHnu8tSON6sPgugV2drUDDiw5RlKl5bbF
 BxMTe4u+LgtlefTHEmNXlNB83c57jFWdA7PNK+7BNltvnq+zYQEJ8Nh90w09rrvDDtqowAH3z/2
 mAMBahvImMhGE4jobK3RwYmA/fv5HAz0LtO88UzQg+I2plbj5oy4VpHVVdrc1cj/IcSgSrfuFem
 fkN132Q/xWhQ04YSiv3XaN3C75ARb50QyqafTrqvmB8eRMrRRc6BYFdYaaTIQynjKSK8paFtsGJ
 gdVHy5YATxUZrPUDUzbZrhSZ455CDkLZl5D6Ob+xU5U4XxIZAt9QlvG0mu6A1zwVvzB3nZlilw0
 bYHTDbUthr03/xkTd3pONaDlkrmzViCWMYUd6oPYlC1cU9NKMoEC7CkkziQ42D9dAvD9BFXJu9/
 O4kPq8eRcTCbsZOnm24MgMSfFTrReTW6kVr/0AYTF/sR2sdeFIOGGLJYc5CQURj+LT7Q3NAt4aP
 zhYkvx9GrzPLghS9/BI4yuPvz0RjIK6FZ0XxkK2vnDI83yi7xMJUeRnhWXzvEQWaKYjCeNs7rhq
 Ty114sDfRFWsUvZlKSaN5ORJ3Zb2yQpnnEhqXpYJapSfFvQc1d9DfaOcKw94Vov4OgofHUm3HsI
 JMuflFbfPVaUxSf5UnAsnig==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_102620_478434_0FAB82C6 
X-CRM114-Status: GOOD (  10.11  )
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

Explicitly suspend the DP controller when the system goes to sleep and
more importantly resume it properly after system sleep exit to recover
USB-C HPD register state, which is lost when the system goes to sleep.

Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/rockchip/dw_dp-rockchip.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c b/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
index 070d2a92e6c5..85f24128a614 100644
--- a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
@@ -280,6 +280,7 @@ static int dw_dp_rockchip_runtime_resume(struct device *dev)
 
 static const struct dev_pm_ops dw_dp_pm_ops = {
 	RUNTIME_PM_OPS(dw_dp_rockchip_runtime_suspend, dw_dp_rockchip_runtime_resume, NULL)
+	LATE_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
 };
 
 static const struct rockchip_dw_dp_plat_data rk3588_dp_plat_data = {

-- 
2.53.0


