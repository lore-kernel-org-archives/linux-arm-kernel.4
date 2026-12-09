Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6676606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qudKWPSN;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=AqXhzyZ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QsRhDpWrib1ozZs36Hdlzxp0ZGSAHBwfaVvMC4iLpJw=; b=qudKWPSNJwbDhe
	WT3i+aVN6bqpTb/LUBr03tXXfnuQpCwxt2gYB7D0pS/0pjTO6gyQXv+FpobNyolLFAxl8OGtpnzhN
	2CTYq9b3SGy9AT+M9FSmKr0BrPeuHMNJFXcTbir4wAAWkTsh1GatY7o9DHxWJOvyZp7vR10EGnsI6
	/6ftlKTvqR8zCZA1Yktr5K0BN2MSSq1uemlyGZVt8DHjoKEfhPnYHFPrJ+xJ5wyQHV88e6vmjyxFT
	TTm6aR+t2/i7G1pJdmcJ3zLe6yZdFEimtGGVzAwb/fip0ixtV+l5DFGQVqEzKJAAF3Fhv08PF8ANA
	ohn2tCDgPxP5DttzfEyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOhy-0000000DIZf-2qeg;
	Wed, 09 Dec 2026 20:56:14 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOhr-0000000DIWL-01ON
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 20:56:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=QsRhDpWrib1ozZs36Hdlzxp0ZGSAHBwfaVvMC4iLpJw=; t=1796849766; x=1798059366; 
	b=AqXhzyZ8UxPOX+Suy4oEBaH3TYTSwWFP93GLHW58h4uqhOY4ohEborZrxGtn3nOwh20RDOxmnsP
	ZL+FPbtI5ZPN7LfdW/5lSU5Tb+2kHq87wcmCCPwsmxkVmZj1QxdF0DsLHDPrrH/LWKJvHKehs9nYZ
	Olkg7npNOaf18icJKDLHcXWWWOYTOY72BXhBrrjZr6mXnKR9lcu4sV6tEdQVYuJxXsXIYs0J5qDN4
	gPZ8UzKqGqgnDKzBfAMrZC4XpWUDKEKDeHFXMzJGL9EjVoVizY2lBni1dNXZD1u0Np+wW0ptL2j6o
	QKuQIegoefJC/Mpl2WZAaNFmrByFAl2R2A9g==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 09 Dec 2026 21:53:50 +0100
Subject: [PATCH v3 4/5] timer-imx-gpt: Allow 32K clock to be used as a
 clock source
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-imx6-idlestop-v3-4-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
In-Reply-To: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
To: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawn.guo@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux@yoavmoshe.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=3305; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=4UKfgtyXETWjdTMQAKtHITNeiqh9sH8m1vbMTK0czFk=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGcA089qx0btBhFInkcTmNZ1DhXJAxjVqExHRE
 Fl0KFT0XF2JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxnANAAKCRCEYUX6QCjc
 8VljD/48oyrYU96KcMe/ITLY7CerimReDsDO5ewBMLjnUOZmHJitpWmUc7XTTC46uk8Wybey1wI
 UcM4gN+5fONv1f8KZGoK5Y0ZYoqYlI+0dM9LH4yEV2YS/evdz1nKRVtY7mNjZeEtdoTR8jvAnOa
 4C0Gp9C2pDwM70Bkcyn3lbaBtxlKDST7B9MLNHUaLXI+cyK3Vp0nU/NDBj/SI5FCshmfdm7c0Uz
 0uSTaiv9S1lCIqlVDghjDX8p2Eqee0b1kfqgEov2pMBUnj2eI7LIT56y3IPNCZWyPJV0xlvzbjq
 S2FfUdOklqFoBzsyHgSAWqi7VRK4xu/5btM8krE+3q3Zf5nIFBGrzReMJmLBK5Z5pTbbqUOFCCv
 rkd/UdIWIpSipYfdx6EDpp2wDZ3LDZ2T/j3mDjM0YAUWxK24UBiGckmoReybNrzFL5poutlyyA9
 X/xUAHMp2gOPaD1mAoGRUkh6GVwiE8SzfPwQa9OkK0i36BVZnZf0+nEOHmgEbWO4udBwaCBFuLA
 MGfRMqVJ1LFhHaOXKi6ZsQqDy2q2b8mRQjsoSXUFj9oZrG68TQ60yhykDrEVrxwMyQh000rqsIe
 OYZceRgI8UFE2ohuUGYrL9eKY/8VgZBv3pgc4mg8oEcEg4ED36r6viKvEwzUF3400kDiRuPSYWt
 SPe+C/yn4wEFLgQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_125607_216399_8C1B798D 
X-CRM114-Status: GOOD (  17.13  )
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

To avoid depending on PLL infrastructure for timekeeping, prepare for
using the 32K clock by configuring the clock source accordingly.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/clocksource/timer-imx-gpt.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/clocksource/timer-imx-gpt.c b/drivers/clocksource/timer-imx-gpt.c
index 9637bc3551eb3..c0629e87cba5b 100644
--- a/drivers/clocksource/timer-imx-gpt.c
+++ b/drivers/clocksource/timer-imx-gpt.c
@@ -31,6 +31,11 @@ enum imx_gpt_type {
 	GPT_TYPE_IMX6DL,	/* i.MX6DL/SX/SL */
 };
 
+enum imx_gpt_clksrc {
+	GPT_SRC_PER,
+	GPT_SRC_32K
+};
+
 /* defines common for all i.MX */
 #define MXC_TCTL		0x00
 #define MXC_TCTL_TEN		(1 << 0) /* Enable module */
@@ -50,8 +55,10 @@ enum imx_gpt_type {
 
 /* MX31, MX35, MX25, MX5, MX6 */
 #define V2_TCTL_WAITEN		(1 << 3) /* Wait enable mode */
+#define V2_TCTL_STOPEN		(1 << 5) /* Stop enable mode */
 #define V2_TCTL_CLK_IPG		(1 << 6)
 #define V2_TCTL_CLK_PER		(2 << 6)
+#define V2_TCTL_CLK_32K		(4 << 6)
 #define V2_TCTL_CLK_OSC_DIV8	(5 << 6)
 #define V2_TCTL_FRR		(1 << 9)
 #define V2_TCTL_24MEN		(1 << 10)
@@ -71,6 +78,7 @@ struct imx_timer {
 	struct clk *clk_per;
 	struct clk *clk_ipg;
 	const struct imx_gpt_data *gpt;
+	enum imx_gpt_clksrc clksrc;
 	struct clock_event_device ced;
 };
 
@@ -272,6 +280,7 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
 {
 	struct clock_event_device *ced = &imxtm->ced;
 	int ret;
+	unsigned long rate = clk_get_rate(imxtm->clk_per);
 
 	ced->name = "mxc_timer1";
 	ced->features = CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_DYNIRQ;
@@ -288,8 +297,7 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
 	if (ret)
 		return ret;
 
-	clockevents_config_and_register(ced, clk_get_rate(imxtm->clk_per),
-					0xff, 0xfffffffe);
+	clockevents_config_and_register(ced, rate, rate < 1000000 ? 3 : 0xff, 0xfffffffe);
 
 	return 0;
 }
@@ -320,14 +328,19 @@ static void imx6dl_gpt_setup_tctl(struct imx_timer *imxtm)
 	u32 tctl_val;
 
 	tctl_val = V2_TCTL_FRR | V2_TCTL_WAITEN | MXC_TCTL_TEN;
-	if (clk_get_rate(imxtm->clk_per) == V2_TIMER_RATE_OSC_DIV8) {
+	if (clk_get_rate(imxtm->clk_per) == V2_TIMER_RATE_OSC_DIV8)  {
 		tctl_val |= V2_TCTL_CLK_OSC_DIV8;
 		/* 24 / 8 = 3 MHz */
 		writel_relaxed(7 << V2_TPRER_PRE24M, imxtm->base + MXC_TPRER);
 		tctl_val |= V2_TCTL_24MEN;
-	} else {
+	} else if (imxtm->clksrc == GPT_SRC_32K)
+		/*
+		 * if powered by that always on clock, it is feasible to let
+		 * it run in stop mode, too, allowing lower idle states
+		 */
+		tctl_val |= V2_TCTL_CLK_32K | V2_TCTL_STOPEN;
+	else
 		tctl_val |= V2_TCTL_CLK_PER;
-	}
 
 	writel_relaxed(tctl_val, imxtm->base + MXC_TCTL);
 }
@@ -457,6 +470,14 @@ static int __init mxc_timer_init_dt(struct device_node *np,  enum imx_gpt_type t
 	if (IS_ERR(imxtm->clk_per))
 		imxtm->clk_per = of_clk_get_by_name(np, "per");
 
+	if (!IS_ERR(imxtm->clk_per)) {
+		imxtm->clksrc = GPT_SRC_PER;
+	} else {
+		imxtm->clk_per = of_clk_get_by_name(np, "32k");
+		if (!IS_ERR(imxtm->clk_per))
+			imxtm->clksrc = GPT_SRC_32K;
+	}
+
 	imxtm->type = type;
 
 	ret = _mxc_timer_init(imxtm);

-- 
2.47.3


