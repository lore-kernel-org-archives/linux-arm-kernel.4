Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8650606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pvvBgnLi;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=0d622LyC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AJRpZ7YrbMoLT9mTkBCiT/cm7EjjS/K860GTdNx155M=; b=pvvBgnLiYXgNh6
	dT0f3+8wRjGe+LSlxhLcFEQG4jrzKpUPVT119ruuJ46rfGCDYn+sg/b3RuTxq+6pVo1MW6gd+s+L2
	ByQGQTEIb2sHN0mqP7AdO7xXAwF9SOcxbbIFV0bz8sfPES4WHJ98oqHg2DSzlYgSuBFL3FUC8KO1A
	40BciZ2yj6ncGg9cI/4zdW8eV2OPA5ZJBV1TgmxnKM06v8rU+xLTwYCJPfCHmS/KTUKDOJeu9xi/i
	8u65okRySL+yerAwlg3mYY4c3PhcRKJ6PtU/mOudLyGiIXgFc1PfU/1N2R1RpnaSYPzn4Aa2HLAwr
	lcC199ngFdSLR8LwNEhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOhy-0000000DIZw-3P0c;
	Wed, 09 Dec 2026 20:56:14 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOhr-0000000DIWI-0XqS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 20:56:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=AJRpZ7YrbMoLT9mTkBCiT/cm7EjjS/K860GTdNx155M=; t=1796849767; x=1798059367; 
	b=0d622LyCoiz5WrIk0iht13/juRXjDEDeSPsvefDOh92GipsuZDOdFbYLaHFsYzWg3CwGoAkALWQ
	BnV5CRL0zzhouGRdy20EWlkY0Z5e4BuWOrUcM0jIVBjUcwytu7XU0IHgppcP/xeTUvOM0PhWGxBRG
	qnCRsH+GW+H2lcpC9YfSgawMbKhc3mEa5fCAhk/R6ZOQIsBL1X4r+RtVLSNEGRaHorhNo8wAAvk4D
	l9X9/rrhVx2xdv2bE0ehPaSuy5bxaAdB2Jk+trmPH58bives/XF8WGal66mXtoIfBRHzHtlpZfc4l
	+SOJFzPZs1NSOkzLu5SESmC3nhOkx3WXzQUg==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 09 Dec 2026 21:53:47 +0100
Subject: [PATCH v3 1/5] timer-imx-gpt: avoid UAF if requesting IRQ fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-imx6-idlestop-v3-1-802ae284208c@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1529; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=ngE0cqog4+OCRUWY/RdAO4I3Av0ll1ceWHi8uVUaofs=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGcAqKwl9uHOZdPJ6YCnKIK2KDe8yjFeJFWgj4
 ayJTL0JNdCJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxnAKgAKCRCEYUX6QCjc
 8be6D/41344wlzVxZMLC4CacN/jbD9DD58jkxsr6Ou9iUhmR7Y0hy4V+gD8FRmgg9WlDUa1cel3
 JhhODfr7YVHRW4EqIhXhiMxxa9/2pkqFzPYDDlI/KAumbI4Mmc3jQlaL7EvEiwQ0aBUnRmCPh5b
 08wKjUSwLMiA4LVhVfhM5JLxuORmEunHyXwsZddL+/PRPp+ln81RWWd6dEZh9iwlsdunG3j3/V7
 0qKSjlhxfreSGLhhNF87Jd74RL5fxJAl6bw3svKGun34/6yNFA0Dd4DdICBc4w8QMWXnMSihwky
 Y5cuMFIFDV7H/nNwcfczFr3gzrpGyUkTRyXuF03Ku0raADFgwwFnHkGoJO7IecjDRUpg/+VcT4d
 UVZxHCOrEyxAjiVYpPc62HkcerA2ud7IhVc67l3wJiT+NWVdeRl7q6BX0C86sC+qU3ly+8eOhCE
 mf6GNX9jUIXdEpOLcP4WEWr/gHzrFrUtYn/af1tN4DhJ6Oz5z0oS7IFfYj7XdctjYqGcen/4oT4
 BepgsFUm+gofeCSm2s7WSDDp1rk2tVg88fS//nowp2pMEHfwWuzMDgsM+V/rNqiX0E7Z1o22bBK
 D0y0p+cMfqjaaQ6L9VSJgq9BvdmeEWzAKPqad3ju6B/qtAs5Kt5hJqcTIT8r9P9pX9gHB+dg4ZR
 dxNJfUUQFkKWkIg==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_125607_210138_C1E055BA 
X-CRM114-Status: GOOD (  13.01  )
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

If the IRQ cannot be requested, the clocksource is already registered but
imxtm is freed. It might be used from the clock source.

Fixes: e510d2015d38a ("ARM: imx: move clock event variables into imx_timer")
Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/clocksource/timer-imx-gpt.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/clocksource/timer-imx-gpt.c b/drivers/clocksource/timer-imx-gpt.c
index 8335bd7f8c6ce..9637bc3551eb3 100644
--- a/drivers/clocksource/timer-imx-gpt.c
+++ b/drivers/clocksource/timer-imx-gpt.c
@@ -271,6 +271,7 @@ static irqreturn_t mxc_timer_interrupt(int irq, void *dev_id)
 static int __init mxc_clockevent_init(struct imx_timer *imxtm)
 {
 	struct clock_event_device *ced = &imxtm->ced;
+	int ret;
 
 	ced->name = "mxc_timer1";
 	ced->features = CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_DYNIRQ;
@@ -281,11 +282,16 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
 	ced->rating = 200;
 	ced->cpumask = cpumask_of(0);
 	ced->irq = imxtm->irq;
+
+	ret = request_irq(imxtm->irq, mxc_timer_interrupt,
+			  IRQF_TIMER | IRQF_IRQPOLL, "i.MX Timer Tick", ced);
+	if (ret)
+		return ret;
+
 	clockevents_config_and_register(ced, clk_get_rate(imxtm->clk_per),
 					0xff, 0xfffffffe);
 
-	return request_irq(imxtm->irq, mxc_timer_interrupt,
-			   IRQF_TIMER | IRQF_IRQPOLL, "i.MX Timer Tick", ced);
+	return 0;
 }
 
 static void imx1_gpt_setup_tctl(struct imx_timer *imxtm)

-- 
2.47.3


