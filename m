Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D814D606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 03:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vQf40JPe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELIVC5WK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0iwaWleJOR9p7yC2vPXTZAGM3PuiBIugn6GTV140VRY=; b=vQf40JPeZQMUPuaNWdNPEgWire
	z5++zZvHZNjPdTas/aTP5NQPK29ZjlKTxdV1gysiFVrPRpc1OfxMWNVAvsPJJyV9imJG1Yc2NBA/k
	JDTp+XCfpKaWOlSb7ObYHD6u7RsoTNWnA1AK5+beEzDynuoRZ+VMG1i78KhqXOZ7bk9f4Lv7voK6K
	j4nS9KyyKrPOmbOLn0PRY1Z4J/6CtwvglTXu9j0beS5oFDKKZqnqJ3cDXlte51GEGiwBUQeu5g7vJ
	kTwKEQ/6lRCTZnbyIajHJJ89tPbNi+KpFH8v/7I/QKNC1hn8Sku0yNS+FikTWsitARNXBra8kjx4a
	Dqnt+2eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf7sq-00000005fbt-435y;
	Sun, 20 Dec 2026 03:46:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf7so-00000005fb9-3vIf;
	Sun, 20 Dec 2026 03:46:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ED84060D0B;
	Sun, 20 Dec 2026 03:46:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797738409;
	b=VjoMzJG6ZOYl8gRU9NCfWUVzppRwGxg+IWN0+HS0QUDcDSA9OHiY7m0vwzGc4zblm5II
	 DhDoKnZKGZY7gJD1ROdNZQTRdo2kezafMLSWbzYRdwBez9b+I8jNOFIMjXF+2QGMFaISH
	 bAA/maJ1VvJnWS14JlFyolIlNT36UQ74B18Ab50aj5dpJ2X5yTmzyZ5e3ExlMwGI1H8dD
	 8DukNlUwR6Rif8a+yjBq9/BUugxytOMIDbb+R4ms0gymVfHvhpnZ5ILV1fk/SgKPCtgmP
	 u9DuYriyizYH08WqAXxqsIPnB6W8biScC34HVyTkhJ2/dcqLNTw57+JTFHWk7XbEV5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797738409;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0iwaWleJOR9p7yC2vPXTZAGM3PuiBIugn6GTV140VRY=;
	b=WzTtnpeyf6QEmVExS9iVtcGJREx8bX/2pdoyJyZ41CDUCPlzORcVU4ipxDTuRczWcdMV
	 RFX1Aaoy9NTLzizfb8Y3Dg+nquhvZhGfWL3SKfvd+XvD6WNysNDZQkKwb0NPfzugD8hUk
	 b5x2S54nsIt7gq6RiIyeCSEYMxzVfScGI/mJV9rLlX0u82L9WolSInx0y9K6MGuWGZgfr
	 8D+LT0Ydv0x8S4y3X/YLfb2Re5y+nZruhJLotx6cFAmwIZQzMPYWCOp/fgy2VDVKFMVSJ
	 UG2oRpb1u4D00SXx8ffP8Oh8pV3fWmG5GQX+KDZyg2lY+uqO0eoxugYPBJnwgv8TTBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F21A81F000DB;
	Sun, 20 Dec 2026 03:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738409;
	bh=0iwaWleJOR9p7yC2vPXTZAGM3PuiBIugn6GTV140VRY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ELIVC5WKrD4G4WhmKqyMyAQ5NSvP8nQtSMD6ABucUmvlrKVXojTn2i9hOop0DFqV5
	 FrUeGREmpiHaqcYzjO0R1n25n2YcA+dSYDwgB8dlrXnH7EvWoj6Yqf/CXT/kHr+ufb
	 QZBjRuPAHkVYt2uUvFFrHn/BOhIj5t7GnE7BmjHETSw6Q3vMKKxPV+UI4u5x8b/LUd
	 ms9n9+DxMRSa0QnnLEZmrCM7SkcTv8hzLBYl5iXgnMH6GtiMK0ZRPKMyGOPBKeL9kq
	 Nhgz0RAHXWMHcBAeeKqAP6B4oTkdIJxMLH1/+Xq5Hic0BwXm2uc/za9hjZHKlSZkFj
	 dUesn5ZWLB4+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B03555AEE;
	Sun, 20 Dec 2026 03:46:48 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Sun, 20 Dec 2026 03:45:11 +0000
Subject: [PATCH v2 2/2] gpio: rockchip: Add RK3572 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-add-board-ok3572-c-gpio-2-v2-2-7a10394f32d8@qq.com>
References: <20261220-add-board-ok3572-c-gpio-2-v2-0-7a10394f32d8@qq.com>
In-Reply-To: <20261220-add-board-ok3572-c-gpio-2-v2-0-7a10394f32d8@qq.com>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: Ye Zhang <ye.zhang@rock-chips.com>, linux-gpio@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797738406; l=3463;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=0a4ZfOFuc27dksw8aP/v9w2ORKiJg1o2HPACjOi+J04=;
 b=+IQkKkhNC6tlHvAWnvi2cHnd916kQzFevqKbp9YHq4tGHN/ru+oysgjdjKqp9AucfcrPTfiQ5
 FRxVeDZs4TDCdICBum0l6y23rwHmIDl2h/3xIVEcyPYmtQfLsar0RaU
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: 1579567540@qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cunhao Lu <1579567540@qq.com>

RK3572 uses GPIO V2.7, which shares the GPIO v2 register layout but
clocks the debounce divider at twice the reference rate.

Use the hardware version ID to select the debounce divider and
calculate the maximum debounce interval.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/gpio/gpio-rockchip.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/gpio/gpio-rockchip.c b/drivers/gpio/gpio-rockchip.c
index 25e46f5af8bb..16aeb3828a45 100644
--- a/drivers/gpio/gpio-rockchip.c
+++ b/drivers/gpio/gpio-rockchip.c
@@ -35,6 +35,7 @@
 #define GPIO_TYPE_V2		(0x01000C2B)
 #define GPIO_TYPE_V2_1		(0x0101157C)
 #define GPIO_TYPE_V2_2		(0x010219C8)
+#define GPIO_TYPE_V2_7		(0x01074D2E)
 
 static const struct rockchip_gpio_regs gpio_regs_v1 = {
 	.port_dr = 0x00,
@@ -203,7 +204,7 @@ static int rockchip_gpio_set_debounce(struct gpio_chip *gc,
 	const struct rockchip_gpio_regs	*reg = bank->gpio_regs;
 	unsigned long flags, div_reg, freq;
 	bool div_debounce_support;
-	unsigned int cur_div_reg;
+	unsigned int cur_div_reg, divisor;
 	u64 div, max_debounce;
 
 	if (bank->gpio_type == GPIO_TYPE_V2 && !IS_ERR(bank->db_clk)) {
@@ -212,13 +213,19 @@ static int rockchip_gpio_set_debounce(struct gpio_chip *gc,
 		if (!freq)
 			return -EINVAL;
 
-		div = (u64)(GENMASK(23, 0) + 1) * 2 * USEC_PER_SEC;
+		/* GPIO V2.7 uses twice the clock rate instead of half. */
+		if (bank->version_id == GPIO_TYPE_V2_7)
+			divisor = USEC_PER_SEC / 2;
+		else
+			divisor = 2 * USEC_PER_SEC;
+
+		div = (u64)(GENMASK(23, 0) + 1) * divisor;
 		max_debounce = div64_u64(div, freq);
 		if (debounce > max_debounce)
 			return -EINVAL;
 
 		div = (u64)debounce * freq;
-		div_reg = DIV_ROUND_CLOSEST_ULL(div, 2 * USEC_PER_SEC);
+		div_reg = DIV_ROUND_CLOSEST_ULL(div, divisor);
 		div_reg = div_reg ? div_reg - 1 : 0;
 	} else {
 		div_debounce_support = false;
@@ -653,7 +660,7 @@ static void rockchip_clk_put(void *data)
 static int rockchip_get_bank_data(struct rockchip_pin_bank *bank)
 {
 	struct platform_device *pdev = to_platform_device(bank->dev);
-	int id = 0, ret;
+	int ret;
 
 	bank->reg_base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(bank->reg_base))
@@ -668,12 +675,13 @@ static int rockchip_get_bank_data(struct rockchip_pin_bank *bank)
 	if (IS_ERR(bank->clk))
 		return PTR_ERR(bank->clk);
 
-	id = readl(bank->reg_base + gpio_regs_v2.version_id);
+	bank->version_id = readl(bank->reg_base + gpio_regs_v2.version_id);
 
-	switch (id) {
+	switch (bank->version_id) {
 	case GPIO_TYPE_V2:
 	case GPIO_TYPE_V2_1:
 	case GPIO_TYPE_V2_2:
+	case GPIO_TYPE_V2_7:
 		bank->gpio_regs = &gpio_regs_v2;
 		bank->gpio_type = GPIO_TYPE_V2;
 		bank->db_clk = of_clk_get(bank->of_node, 1);
@@ -692,7 +700,8 @@ static int rockchip_get_bank_data(struct rockchip_pin_bank *bank)
 		bank->gpio_type = GPIO_TYPE_V1;
 		break;
 	default:
-		dev_err(bank->dev, "unsupported version ID: 0x%08x\n", id);
+		dev_err(bank->dev, "unsupported version ID: 0x%08x\n",
+			bank->version_id);
 		return -ENODEV;
 	}
 
@@ -812,6 +821,7 @@ static void rockchip_gpio_remove(struct platform_device *pdev)
 
 static const struct of_device_id rockchip_gpio_match[] = {
 	{ .compatible = "rockchip,gpio-bank" },
+	{ .compatible = "rockchip,rk3572-gpio-bank" },
 	{ .compatible = "rockchip,rk3188-gpio-bank0" },
 	{ }
 };

-- 
2.53.0



