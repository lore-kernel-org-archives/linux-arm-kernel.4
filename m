Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EAE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B4HqXwSP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDREVSEf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I7weoS2/fZ5rbPTQ0Oy/xWM+ZnCcvyB4Svr3qikNM0Y=; b=B4HqXwSPlUWEq0
	Z6LtZwolMDXxIqR1yFKGjHO651TRGNO2ehJA9kVEWNZHEkXFzABqvIbidK/2ncI1i9EW+fVMl7h/j
	DQr3bgcQqIP+Kg+n8iVb3rnNx8baaxwcrN5fqXsjgngrPS+o56WiqvM+Qahg6fd2CTTWj5rA+TkZ1
	bysTWR+58zOGkoFvjgnPxnWxwejd5eJ4YIGTOCKbJ7WfoJONVZSjSdo6XHd54mCtW/m0cWoQObPWK
	YTatfy6JOff7VPog6pBCGFmLliox9Rt0AJnmWQsQxeCQXL+WTgLrLgp/Jn2rPFv4IYTDV6REqF4Ad
	gwB0GoJyF2dvO2Bm/WrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLoy-0000000DNIU-1zbn;
	Wed, 23 Dec 2026 12:51:56 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLop-0000000DNCF-3h6Y
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 12:51:49 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38ab8092b33so2934851eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 04:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030307; x=1798635107; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I7weoS2/fZ5rbPTQ0Oy/xWM+ZnCcvyB4Svr3qikNM0Y=;
        b=KDREVSEfTWJKj74jRkaqB7FG5olNAunaU0berkh/zM73rafiXWBTMllrm/FHRClJFS
         V87CEz2CROY9i1gOzIudgbT/NoSP3zprFj9NmO7N39ykVhayueEXcm7lVCvpnYFKUEkB
         sn1QWa2ubVvI/ysnGFMto+DiDRH9XSaJn5k9QThg4G1HcSHJjmobzC2cB370tYzK4yMJ
         ERKQv9TfO6JkcuPjhiXcF4RMhRaflXbtN1Ek29MKJNfQ4KxtQQ3M9qrE966ZrvFw1nm7
         KpzGkGx/MVP8vE4lpjo0puSCrWuzsVhL0RCTwnYe8aB6+jgZQMRlfOLIqzts7X68Hb9k
         C5tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030307; x=1798635107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I7weoS2/fZ5rbPTQ0Oy/xWM+ZnCcvyB4Svr3qikNM0Y=;
        b=Buis8fOGncLHK/Co9YXAmAL03PCJpt/Jaif/yFEEKijjpYLrDltP4BRDDNjllmK5bZ
         oDXx7TonEJZP5LNdxmxLyCv/MRSoazuBghBoqdLLUkgNTqQ8vmG9eyvirlowvqL5wjgs
         a1UlQvATtW8rhjU/GS3M8znX2yWbbkTO1/3CVvPZHQiWevTpq92tMFLxEb0zIPIr6JQW
         Tl16aWRLq+310qhts8XJ0P1Tf/pNRdbfhTl9PFdI5LOfw7B+X9H1pE2cQeY0FU8UF4D3
         CD+wyEpBNibJpNwnbJjQRw0DIz+R0zzScDU8wMLhSjSKRXS7JhNLfvG8EchUb82c3UET
         MtHQ==
X-Forwarded-Encrypted: i=1; AL+hErHtO38JCbD07s6kJ0nEAMzPZQSEPMhVDNWTiQ8f//uo8JOwQyMpj9DFVqUogt+y0GrIZltE/acYVLyIeuUwdWBh@lists.infradead.org
X-Gm-Message-State: AB4q+uF0fBKLxo6w8TwmdCoYrWsj5OJxmyW4M/juZvtE1rsENG7toCV0
	bpWv2iwGthl9K5AP+yVl/gPYaybs3Yc8O4Kg0Lc4Y7xL+vZzDxk2Mqs3
X-Gm-Gg: AZFdTZfIdrHzmuuegPT0e16QbppnITHqSSsx1uxUccltP5HW4krntakqpZmCQZGaCCY
	CfbhdfH5Xjcce9zNr1vISYkCW3q7OCSkoGELzqRqEhW1Uz+OcohyG1RmGjknMQwCyP0crCa/9oo
	SakxrjhUzadFqxQ907/w5MxTCs0Ve5gd9PumStCfOJ499oBXQ3ylKYFJdE2jqmd8Afku5Y7yOJf
	IO3SeGtb94AZRmCmVz75EWwOnyTigrLi6GyfEc+0ygcHTlLElGlhj+F41WLfI9lWFEZIjVUxhXd
	3m+zpoe7nqGiR/saEC6j9/DMNaDalnhUZjr9EUsosCiU8+qpMe0JNGOGd22622ruTc6MUy0WuU9
	3L8Y8B9uzlgoTCDeI1TS69QpnHs3EL9lDW38E5fkEa3SAFvsoKWi8dwEaIZN1OQi2AzerayfRqs
	724ULYXwA08NDlPiNoc0iGm+W7aImdQ/PHYMYZ4QwgSud6M2d5H0qTDDZ4itc2OiaJ2ROh3JAo6
	9Yq8/9t3Rf60lLJ3DIn9/MJwf444e6rlDXEHPvLSnLxV46bUVwyJUEjnMKxiFJCn3QgUiW6O2dO
	DWQjyIoDWLPzt4V+NAMAmPzQo3LmJ4+7BVxG+00ZxKimnlz8JlcMIyUdNpQl40kFCfIwkkT+tBh
	A833uADMLSdVsVaB+IjZUSDh/fzvvRmuTR/M8SMvSR/k2vzUVU87M+SDvMYDH+wRZJA5K275NLb
	/tqf+KCzLBP5dVF3qA4fG73d0JimU1waTTiq6FaVxbJdhTC7s=
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr6869103eec.14.1798030306826;
        Wed, 23 Dec 2026 04:51:46 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm40318833c88.15.2026.12.23.04.51.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:51:46 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk
Date: Wed, 23 Dec 2026 19:51:05 +0700
Message-Id: <20261223125105.4862-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261223125105.4862-1-phucduc.bui@gmail.com>
References: <20261223125105.4862-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_045147_954978_601215DF 
X-CRM114-Status: GOOD (  14.44  )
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

From: bui duc phuc <phucduc.bui@gmail.com>

hclk is acquired with devm_clk_get_enabled(), so it stays enabled until
the driver is unbound, even while the device is runtime suspended. This
wastes power.

Get hclk with devm_clk_get() and enable it from the runtime PM callbacks
together with mclk, so that it is only on while the device is active.

As hclk is now off until the first runtime resume, set the regmap to
cache-only mode in probe() to avoid accessing the registers before then.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1: 
 - Set the regmap to cache-only mode in probe()

 sound/soc/rockchip/rockchip_i2s.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 0791045bb790..0aa0c1410e29 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -92,6 +92,7 @@ static int i2s_runtime_suspend(struct device *dev)
 
 	regcache_cache_only(i2s->regmap, true);
 	clk_disable_unprepare(i2s->mclk);
+	clk_disable_unprepare(i2s->hclk);
 
 	return 0;
 }
@@ -101,9 +102,15 @@ static int i2s_runtime_resume(struct device *dev)
 	struct rk_i2s_dev *i2s = dev_get_drvdata(dev);
 	int ret;
 
+	ret = clk_prepare_enable(i2s->hclk);
+	if (ret) {
+		dev_err(i2s->dev, "hclk enable failed %d\n", ret);
+		return ret;
+	}
 	ret = clk_prepare_enable(i2s->mclk);
 	if (ret) {
-		dev_err(i2s->dev, "clock enable failed %d\n", ret);
+		clk_disable_unprepare(i2s->hclk);
+		dev_err(i2s->dev, "mclk enable failed %d\n", ret);
 		return ret;
 	}
 
@@ -114,6 +121,7 @@ static int i2s_runtime_resume(struct device *dev)
 	if (ret) {
 		regcache_cache_only(i2s->regmap, true);
 		clk_disable_unprepare(i2s->mclk);
+		clk_disable_unprepare(i2s->hclk);
 	}
 
 	return ret;
@@ -783,7 +791,7 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 	}
 
 	/* try to prepare related clocks */
-	i2s->hclk = devm_clk_get_enabled(&pdev->dev, "i2s_hclk");
+	i2s->hclk = devm_clk_get(&pdev->dev, "i2s_hclk");
 	if (IS_ERR(i2s->hclk))
 		return dev_err_probe(&pdev->dev, PTR_ERR(i2s->hclk),
 				     "Can't retrieve i2s bus clock\n");
@@ -805,6 +813,9 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 		return PTR_ERR(i2s->regmap);
 	}
 
+	/* hclk is off until the first runtime resume */
+	regcache_cache_only(i2s->regmap, true);
+
 	i2s->bclk_ratio = 64;
 	i2s->pinctrl = devm_pinctrl_get(&pdev->dev);
 	if (IS_ERR(i2s->pinctrl)) {
-- 
2.43.0


