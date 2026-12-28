Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F075606A683
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nsaql1wZ;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=8BgEFVfb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7lOK0gbRTC5HBnlveSVtN2wCbX08Qb92IhP0Vu596Hs=; b=Nsaql1wZhRWXSj
	oWBYA/cy1zGbvhGDKEFx7wBuBnEkFQHwHaSjM7v2xmybfIIO0c2/0yRs1MyDpnZAVWXWBCFI7I2HE
	j9G+/jhN284V2gEOCK9LhSZUdIzLvZthY+/lTn7EjY8+h7f84IE8WKuSN6SzhbqUf2bQI/ReCo3P+
	7diTIebzuXBWgWaDsjKjBS0n4A2sGji4CWOmQtTdoGD7qsEKhBB68NuHEBWk8MCLxbD7F1ZyA8xGE
	H0a3BdK/4oA//T/imZTvFBANf+YcR7+9334i3eku1YI+185GpcsFWdtGQWwm3uACFiK/+uKZTbQ6a
	+jni0Ne5N3Ru7VzhdnWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8eK-000000024dg-0lZV;
	Mon, 28 Dec 2026 11:12:20 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8ds-000000024R0-1ABn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:11:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=7lOK0gbRTC5HBnlveSVtN2wCbX08Qb92IhP0Vu596Hs=; t=1798456312; x=1799665912; 
	b=8BgEFVfbfRRSukvnfUsPKkElqlSwmJrte1Gkho9zc78TtXbMFzXZo9Izrq3Ox4m49Y9mDAugxHV
	Q92L6hx/RjroPLLQxiqVWAuhpRro2h5pimHnmYeNdSflRWkCJQQ5jsR6hPCeCwFJf55b0ri2WdFbY
	BA3N6k6DWAz4iVKJACAYC9gI+HIwBjWpMRSiJ7iZ1F9pwsTDjXfveLXBsn9yH0dgOf3t/s88YvBpr
	vLlneU3ZBQbpTjxqRJww5SdesDRXkeSq6auqMmYNxNHgdnVZLb+DOWJy+aNg0G10RF9fbop4fACFu
	XwG6o1dC2DPoTltdUOxo6Yc85VBT3Y42VMaQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:09:59 +0100
Subject: [PATCH v2 06/11] drm/bridge: tc358762: make LPTXTIMECNT
 configurable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b2-panel-via-bridge-v2-6-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
In-Reply-To: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 hns@goldelico.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1743; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=xr/BkHpfzp80uFGKPHE0JC2k5mRGx7OvulTbwDUQ60w=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOiJtLqME9lOD8JZqGj2vdeAN5gOS/yHIBLn
 qPRIOd8fL+JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDogAKCRCEYUX6QCjc
 8SUEEACA/CiTO0AYPvsV/wPXbAGDqHcr9kYobgeCOlENy9h/lRv/GKKrga73o3NYUD4FijQ9X43
 z15NgaM0oyuw/i4wvNpTX8O/hGgoBdv4ZHL1bTZQluZHjNLli2o7R1s6fkjWaeCm0DWi3+yA13K
 Sn0jI3haXdw1A2nWPIr6h3gUB+/sgGebzwy19pZP9M/i+7Qah1XEKitrcYkHEGuM6orNXAHaszJ
 z2Qz8peJlMHrOtKGXf0gV9voLGDt99wxQi4gUyR/qYLiNsx69FoPRzqKih2YZgnXS6DCwAaFrrR
 YycM+1tfNAgGK808HYqNSbTLs713XqrTPBmnenOIsQYiA4C3HVZ2fUCrnSiFY/9mm59slwfI0HA
 LHU6S4Y4WAqmFGYPbPsov8phjs2V2O0F9DZLgmqQ5Q+p8UKmXtCNnd5u31tOPcP9XfR7BiFNvc8
 QS1zL4pfRjF+LBAd41zFz9bPi9odGe0VFcCemI9WCGDdEaLckmtJUakV2/YmV2tI9mbljlT5fkL
 b4dZuQ5U9QcouN9sRw9vJLJEc86hwl4iOph7HcrI0V5qAQdRDshrRLUMOAYnjOkw+aPkHJbGTCN
 m15DpORhbzBz8cwM9RIj8tueOfOkkQBeAlhi2zqaZQoUSQEzp2zNnGJvDiP1s8ITEXnJeIRZ/MU
 Da+emnCD6br6HLQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031152_324841_9A9B3116 
X-CRM114-Status: GOOD (  12.49  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Epson Moverio BT-200, reading back registers does not work with the
default value, so make it configurable. Real meaning of this value is not
known from public sources.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/gpu/drm/bridge/tc358762.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/tc358762.c
index c5ddfce549bfb..929d330a86188 100644
--- a/drivers/gpu/drm/bridge/tc358762.c
+++ b/drivers/gpu/drm/bridge/tc358762.c
@@ -16,6 +16,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_graph.h>
+#include <linux/property.h>
 #include <linux/regulator/consumer.h>
 #include <linux/spi/spi.h>
 
@@ -98,8 +99,6 @@
 #define SYSCTRL_PCLKDIV_DIV_2	2
 #define SYSCTRL_PCLKDIV_DIV_3	4
 
-#define LPX_PERIOD		3
-
 struct tc358762 {
 	struct device *dev;
 	struct drm_bridge bridge;
@@ -111,6 +110,7 @@ struct tc358762 {
 	bool pre_enabled;
 	int error;
 	u32 lcdctrl;
+	u32 lpx_period;
 	bool use_vtg;
 };
 
@@ -225,7 +225,7 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 	tc358762_write(ctx, PPI_D1S_CLRSIPOCOUNT, 5);
 	tc358762_write(ctx, PPI_D0S_ATMR, 0);
 	tc358762_write(ctx, PPI_D1S_ATMR, 0);
-	tc358762_write(ctx, PPI_LPTXTIMECNT, LPX_PERIOD);
+	tc358762_write(ctx, PPI_LPTXTIMECNT, ctx->lpx_period);
 
 	if (ctx->use_vtg) {
 		struct videomode vm = { 0 };
@@ -340,6 +340,9 @@ static int tc358762_parse_dt(struct tc358762 *ctx)
 	if (IS_ERR(ctx->reset_gpio))
 		return PTR_ERR(ctx->reset_gpio);
 
+	ctx->lpx_period = 3;
+	device_property_read_u32(dev, "toshiba,lptxtimecnt", &ctx->lpx_period);
+
 	return 0;
 }
 

-- 
2.47.3


