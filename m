Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64813606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dienpZyE;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=QuRN7vvU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e4a1znRIJHgplyS9vg5DHmENVNeVLrdenvRvjpRsBmQ=; b=dienpZyEIiU5xf
	O2Wr8ZpoJQ/nWVvseXkPP39qOZp8w8heprjpr/RhizljOsSxHoxs7sY8kEQ535Tag+qFbdh5EJ3VD
	boHw25hWVXPFk64VGAsnjAajcwhGd2Nj2URYSJJOu9HMolgCBUIaYgqGeYCRER0KDbRR2a1zhDTpo
	CdoNThJXz2xGUcSs5fGCFsqDO1MaaKvVEyH3rZeyaglhgoz1Lw7lzqwsTkNtr+UJrvXsQwwx9M41v
	cJT023RJilsdB1QtM22amkGJttd7tg3jzccroKTN9w3iyBCQu3z+G/ve5/W97Hi8XZWk/dWZsD077
	KVpcjCmOBiPTQ4UtLClw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8eK-000000024f4-2QaI;
	Mon, 28 Dec 2026 11:12:20 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8ds-000000024Qy-2Zw9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:11:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=e4a1znRIJHgplyS9vg5DHmENVNeVLrdenvRvjpRsBmQ=; t=1798456312; x=1799665912; 
	b=QuRN7vvUdko0mj14g31KTkg2uVq1G99Tv7dtorEvFJ6kqjTPobRv29Ft1DltMuO+nfR/4YSOmuw
	aVtfMJQ4aMIEj5su6CS8HEzduDXI074x+I8s5rBTDKuuNcPNMqoNWJzOQubRlPwGqzfFKkE0CFJAA
	zGAJ7++8biZen3BosxvToUrnxitSuLl2F324GoKH8GMNgfULkx+1PPwT9lu0I3yc4hmNu7gvZgtsa
	gqtrRuvrGzbZrihCFRou0wDh5a3GcclTNj1+cxL8KS/3dCLuqLaqgHurXiqR4DBlgAvYSruh1HwUP
	g0u+lpcdD818kGYMHaouFFdupl7h23bgGzeg==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:10:00 +0100
Subject: [PATCH v2 07/11] drm/bridge: tc358762: read back ID register
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b2-panel-via-bridge-v2-7-d33db8c0c0b5@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3144; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=OCHUoG5s8JHeQJqVIBnxjz5RnKpHNpyw/iNeHG/EUUY=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOmlhRPrIdncXl2YIfyN5iqOZ7DhFDlEjjY0
 P4S2oaCO5KJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDpgAKCRCEYUX6QCjc
 8et5D/9C8NRK6dnP3g2bJ1swAvy93fWR++5C+LMjXclKhKd0W+xD9vZ6UN1qv8GPOYK5u2Krgl3
 +3pP3AKbSfQh0G01RKRRatQ1TQ+TL6gKaCkfT+wCmLTy0JR6LJtHIzzu6sBskzRnPRntMHyk57x
 mRYavu5wY+WmkNLweAZtsct8g5+3iovFxYAKFz8dSR1ZbRd1uOWPGq5daAwqCkkYZyK8ntBbbI7
 nB97AIA9luZG9qYCHvTGfFs9/DeUm3TzUoj3bfXsc3seQXOC3LyyuNcyEyUgcjxQQ31+qKfR40y
 JeezyaywsdpJq+7oWi7kUYq7BBZPxgR1DOmGpkuVbxgQh64eR+vEmLcXpGkcJpZU025++e1qNnN
 GXiX52OfapfKr994c6mS/aG/APduDWYAlm2HEdXMBNqUi4nXqBTBGop0LSu40T7RUM/ztU6Va3M
 SegvfZcslSZlm17RS+r3VFoR1mo87mq4wLktZfYCZ2uQckMg2myTWN2YvhW39/PYxSid/nJPoKc
 Voc39nXU28ppjAWQNxQK8ZyhvEv6ktuVXeAFmKAyM3BgSjhe0DG8Y61dDqwbz1BTI8iZFT6fuAl
 /yYbizaC6ja47+oFILPIMncMfKBFiYFZw/MJS/0idC9Q5OR0WjzCK89M6q5lvejnUtfZeSAqOS6
 yHyiwjW1GjQ8yuA==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031152_659979_AA6E3D70 
X-CRM114-Status: GOOD (  13.90  )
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

to check if reading works and in preparation for the PLL setup, read back
the ID register value. Also this produces better errors if chip is not
connected. In the Epson Moverio BT200, the DSI busses are on a (probably
not hot-) detachable cable.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/gpu/drm/bridge/tc358762.c | 40 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/tc358762.c
index 929d330a86188..26278729a4823 100644
--- a/drivers/gpu/drm/bridge/tc358762.c
+++ b/drivers/gpu/drm/bridge/tc358762.c
@@ -52,6 +52,8 @@
 #define DSI_LANEENABLE_L0EN	BIT(1)
 #define DSI_LANEENABLE_L1EN	BIT(2)
 
+#define RDPKTLN			0x0410 /* Packet length */
+
 /* LCDC/DPI Registers */
 #define LCDCTRL			0x0420 /* Video Path Control */
 #define LCDCTRL_MSF		BIT(0) /* Magic square in RGB666 */
@@ -99,6 +101,8 @@
 #define SYSCTRL_PCLKDIV_DIV_2	2
 #define SYSCTRL_PCLKDIV_DIV_3	4
 
+#define IDREG			0x04A0 /* Chip and Revision ID */
+
 struct tc358762 {
 	struct device *dev;
 	struct drm_bridge bridge;
@@ -122,6 +126,27 @@ static int tc358762_clear_error(struct tc358762 *ctx)
 	return ret;
 }
 
+static int tc358762_read(struct tc358762 *ctx, u16 addr, u32 *val)
+{
+	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
+	ssize_t ret;
+	u8 addr_buf[2];
+	u8 buf[4];
+
+	put_unaligned_le16(addr, addr_buf);
+
+	ret = mipi_dsi_generic_read(dsi, addr_buf, 2, buf, sizeof(buf));
+	if (ret < 0) {
+		dev_err(ctx->dev, "gen read failed: %d\n", ret);
+		return ret;
+	}
+	dev_dbg(ctx->dev, "read return %02x %02x %02x %02x\n",
+		buf[0], buf[1], buf[2], buf[3]);
+
+	*val = get_unaligned_le32(buf);
+	return ret;
+}
+
 static void tc358762_write(struct tc358762 *ctx, u16 addr, u32 val)
 {
 	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
@@ -189,6 +214,7 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 	struct drm_connector *connector;
 	struct drm_display_mode *mode;
 	int ret;
+	u32 id;
 
 	ret = regulator_enable(ctx->regulator);
 	if (ret < 0)
@@ -212,6 +238,8 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 	 */
 	tc358762_write(ctx, LCDCTRL, 0);
 
+	tc358762_write(ctx, RDPKTLN, 3);
+
 	tc358762_write(ctx, SYSCTRL,
 		       FIELD_PREP(SYSCTRL_DPIDATA_IO_MASK, SYSCTRL_DPIDATA_IO_4MA) |
 		       FIELD_PREP(SYSCTRL_DPISTB_IO_MASK, SYSCTRL_DPISTB_IO_4MA) |
@@ -287,6 +315,18 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 	if (ret < 0)
 		dev_err(ctx->dev, "error initializing bridge (%d)\n", ret);
 
+	/*
+	 * This generates an ack with error if the device is reinitialized
+	 * without reset, ignore the error here, the second read should be
+	 * successful.
+	 */
+	tc358762_read(ctx, IDREG, &id);
+	ret = tc358762_read(ctx, IDREG, &id);
+	if (ret < 0)
+		dev_err(ctx->dev, "read id  failed (%d)\n", ret);
+	else if (id != 0x6200)
+		dev_info(ctx->dev, "unknown chip with id %x\n", id);
+
 	guard(mutex)(&ctx->spi_lock);
 	ctx->pre_enabled = true;
 }

-- 
2.47.3


