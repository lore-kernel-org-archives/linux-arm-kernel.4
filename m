Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A15B606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 05:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Q84Fmmz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNRV0J/c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5uiRaHL+YUYGA6plPwbyTgIbt9UOG+wN3Q1JJgFHfFg=; b=0Q84Fmmz52JTAD
	KihO2TBt5OetGKIXLNN7P+hFd5l9GgC6Vr9BmL3s3VEDdPUQXaNVUBhmEiQwWEqnff72Rl9xTbbVU
	Qh5iCOn1/UHnUObPsB+lKKG/OQDOpteVuil/2vp9AsL8g4PrzV3E47R3K9OTe3LHhbc7DS6CNumeO
	z1cEWdCchWRSz0Cu21UXBRQN7mqTPiN0JDkxW8qi+eUvTUA5bG1D92kIsktH5e1p3sHxBjvEQAqAy
	82hQ8jFE4VILU9cAEj4QOHWIGHRcPLTaSg7xSiSWY3eWLWn9EooD2vyEhurX5foG8c7IQSm0J4iZ2
	CXtxtEOA/YUZkn7GaGkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4y-0000000CTZB-2uHR;
	Wed, 23 Dec 2026 05:40:00 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4i-0000000CTR4-1Je8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 05:39:45 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so1149922a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 21:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004383; x=1798609183; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5uiRaHL+YUYGA6plPwbyTgIbt9UOG+wN3Q1JJgFHfFg=;
        b=ZNRV0J/czeFJ1o7AMlCXOsO9WKVOo1D4ZNJXVjJNgZKMJFtEZdUeIyFB9hgc79l/K2
         gNUXXO23DW+xSvZ1OtUUl61X+guwwP62thwtmSYuQKK4RpZLiKNwhA/zNrP+rosAX1AM
         mq9uUppGSzONHEEjVuM1bnyEv5QIHkoEpSt7gJbeHn5QE4QomLd9H9Vdt9/s3nsNfjU+
         aYhuza/eRlrfsEA3gvloj6pcKR1xSyMmhyhr0VXUxo4FZzkYc8vcNna/pyP/1hlz11qh
         H9x8QfUXPMoIZBkSpxcP3o0uTxYSIB57kkC0I2ED3NnfyBDUyTlshQShJfmlyD2b0wZe
         mO4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004383; x=1798609183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5uiRaHL+YUYGA6plPwbyTgIbt9UOG+wN3Q1JJgFHfFg=;
        b=iJ8a09H7DBTnVQWS4fjZRR9rq1ZqnxeGOVqBsvhrim5U/tGB9GYLJt0+EScZz7Tefi
         oFYn/n41YtED9rPsjceFnWNA/wakW6ofEo+CzZWa4x14Rr6/yh3xUCKZ9kGGUJRM5Jge
         +D8nURjvdAxnsLnbQ3CDoz6chUy4BXC67WuJPu5kFcb4Edyx7aU3gfmSAvrVzN97WxDq
         B9LzfR+tb7opreK0UXtEn+Iq2OBYrtBZtG/jqsFajh7yVZeUu9ZaD9E+YIHqcWr1rAJZ
         Hsv/npVlYmFQNhMtwcEzFPEP0H1nm3tLUMotDLwJbpN2RfBmtm+qUvy5iGME9QI+0fWF
         sH7g==
X-Forwarded-Encrypted: i=1; AL+hErHqZN7hvz9e5MC+lOEczMYvG4nZ1xeRr9GswTmXwWHbLhNBeTRn6O6J9dRBtubwo7RdZ7S7wHz4gublf0rW8+6P@lists.infradead.org
X-Gm-Message-State: AB4q+uEh6DDsr757vTe80KFL9PiZBoYIWe0ipevwqNe9tly3WhVGnA6s
	gWZgR9SVmGOYDOuZwmkTs/iMTcrQMCtYy6UUpRvzGxcqWKktVQE/nZHH
X-Gm-Gg: AZFdTZfhA2Jc75DVRN6QMXrllsQTA12YvpR1HTSz/P2m88U3UgEZWkiH8Y22fb+gzC5
	HB0uxyd8a79KcjXiyygFrGHpaF3wdP3zeAeyaHL/89mzAxiXYdlYSqcn/qwIbH19C0d/b/TNF2l
	6CL4/5TfvhGbmP7LuqajwrMO+YqandqhdkiWjKagV/fkfR3S+r2ZuZWpkhizRPFKl9QBN1pig8S
	mdCGYWq0EfeHIg/D8yeYPbN8c5pYPlu9YXcKWeGCUnpBCtGCl/IkdjWdrCrwQUrSVCt5ImY5W0x
	44Y9o5R7HHVxGuZyaZtZLR8kKRhZ2RCboCZ2eAQtFuOk2+qFqiZDLLqqwrCRObi78i5S8qACnTs
	gjT53rxsQ2DfjpaK3GLB6787p6/9F3BnxT6LtTtjLDK+F0sjGgFkI16P1tqHgSByNMa8OI6SitZ
	xv8K0zTd/dGDG2Dc4KRJinUbXVSGEtrR4Xfr74TkQDulfc9fDhiDlE6TsU75sWoPXeP734BkvQL
	TUj2gVVMwmX2CfuGAyZRN6dhgQpEqEGBpfFrIvtVFc9WFK1BgaYT14ETSnspiPyPNDHnexnBYD7
	g2nA8t7qLB1NhI80x9G7oCLM24R5D2/W2OrPVySlRmCobPGdPfaxuAPZ5/etc+IGEAboJcZ5x10
	KEQoYa0Y+jO197zFsPLJgB3gWhVmsGHHPkZlf0eJrNRVuKeytE7By3+a7QuYz26IcAA==
X-Received: by 2002:a17:90b:2801:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3bbbb7c373cmr3661408a91.35.1798004383168;
        Tue, 22 Dec 2026 21:39:43 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm21017520a91.0.2026.12.22.21.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:39:42 -0800 (PST)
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
Subject: [PATCH 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk
Date: Wed, 23 Dec 2026 12:39:05 +0700
Message-ID: <20261223053905.184995-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223053905.184995-1-phucduc.bui@gmail.com>
References: <20261223053905.184995-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_213944_356155_E1E16E44 
X-CRM114-Status: GOOD (  13.63  )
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

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 0791045bb790..e9992544f369 100644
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
-- 
2.43.0


