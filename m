Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FED606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kqRMJ9FV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hD7H/w9F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WWfk3AYGwAXuiz3+84/PxT9slkkMBd5aJiKz3W16CiA=; b=kqRMJ9FV+riEbz
	hyeecA9RgU0/QSAduiLfP6j/gA2FJQL0YkK3RtqjktAfBFr15XBShoEo2uzAv+q4p4J1AJIKPw9dH
	he7G+P8+FGpPppZwjUSVe9ucb5oFq0YHqrC/MfrkgqyVAS5Dj21xApCi7oL8MYHQFPV3/+iSrML/J
	yt9fquszzrqRV2GXFmMyp+1iDxHPFIvaDlPkdgH/6oV9sgo3onO6H6/iY7Ed3azts2eCzs9AD5Ixv
	BgT12hyHgLYqr3a2XOkcrGn3VcLCCz9qdwKeFpuYWjaaw3kdJLONmKnmCr+jbK/1D3gbKrpyvZFaD
	uKQ/BhVNnMbo1JnqBOyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8h2-000000025cW-3Hrr;
	Mon, 28 Dec 2026 11:15:08 +0000
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8gs-000000025U5-34zO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:15:00 +0000
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-ce48a9322f6so429456a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 03:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456498; x=1799061298; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WWfk3AYGwAXuiz3+84/PxT9slkkMBd5aJiKz3W16CiA=;
        b=hD7H/w9FbTULdRsXcb6/RnpLiYpLRkzmi2XuHCYt3qq96o0zc4voNXGtdx9we3LNhd
         SOpHCsLbzzWwMvkQpfHAHjnhOdbEqXQfQ5x0rptwyjACZWbrFsM4ltiXAMLFRK7DRwaw
         /3u+fqJ25vhau5HRmJ4tGG9/gG9jGZfzpD/e6FLgZMonP4VXQeFUFSs9EOPTJYc0qGaG
         P9IATRi97WzT7iagi41BHWeCvUMhi06daDJbQBn+b6qg0V918eB7C89U22m3euvEEzUE
         unWTy8d0sHDmIVBR1n8r+IziTfF2aMAZogADLPjQLJH89/LVUtPuyO9VGAvSjxUQhHeM
         d7sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456498; x=1799061298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WWfk3AYGwAXuiz3+84/PxT9slkkMBd5aJiKz3W16CiA=;
        b=tkCsb6qZLgmZNd+KpqSf9HiB6N+X9q8W3bj+Flt6iDZReQUqzEmNRo26Mm0GGL7TwK
         PqAW1G+/+g0AS5Cz4v6IvwRXtSOHEh+Fz5DwVzlHKdiluHlo6ezZv1DzMayEhXoGhp2a
         +fN8eOePimU53uGx8uUc8OBF7ZT5pmN4JJHI0FnRUU9AmLuNQ84Km5GIxBAdwIS8rfBj
         s8J5dYIX33bZVDVRv1Mgjem7qwholDCo+v2HMCGm33+jbSSkXVrz7zx/K5ShaVo2bpRJ
         Aday/92L+IR86Tq4B5SrO1Z5GA5QNM7vC/HxabE4f5iXrVHwmPfjL9/a2E/vNP7mPd6L
         167Q==
X-Forwarded-Encrypted: i=1; AL+hErFBQRUQhL+WMR4iANDKOAsJCERU6fq+P2zE5PzZOrGQsS/b+juNwvT4+HWu+vk0neQ/xU67olWv4Bks64T35XL1@lists.infradead.org
X-Gm-Message-State: AB4q+uHyAQpRKqpI5oEvUzb09ZssDL7TF7KNcTIjU9kIdX29vw01zSm6
	WyFWhT+UP+bTbFY3bc1Wil3rrxNqrnBFzSGReGVlWCIuxYxQo/GHnBv7
X-Gm-Gg: AZFdTZdIY8dz2dWYq5T3Xx9J5h3PUrd/Gs/XBxt6UaslfjqjkqwTkBYU6aA4iOyx3FX
	z4tiKk3f6v/gP+J1eZ50g080TqNsj2aijIUEG6HkxSu+t3aWVI3REwrRcKJViz3aT24vZSZhby6
	jtk3mFBBbDbzhzdoqHL7bdvJV5WOK7vwcRr0DVxKSNptYyJ4qC5J9MP6MezuI+czoB75vCU+uQ8
	xhTDS+Fz89hIceWnhOHZQgUU/quYLTVEHzyd9Vm2XpNXFj2o71UugYYbx1lhYKmpvZoiJcsaQ28
	Jp0v86NwLwGCE6lvWlBGdLkBEdCbVlnK2G6ZKrfWHPKnIWxMPte/7aCRVqnYAlXxjDr9wdRuqSx
	buyXTRW0/g2YMPt2usL4el9V336CqXERBaBjBpIZDjJ8ngD6/CpByQW0CgT45YZRhjKOMKV42dt
	ne7jQb+OW9czNshOlUy6woynSpXGPP5edZgkYlNXtKaulyyzcTPB7zBsRyQeA+pDNJzLlHeBJUr
	BRB2r67e22aIxtmO4LH8uevkqkRWZ9pp0jdd5MLbR2wuRO0FiEpmmGkqpJF09W8RTQbi4X35xFN
	vDbiy/ufwxCaRH/NZhvQWiUJqwoIHcmgtnwYs4s63vP45Bv2QVSpP56wt8nX8dgGt4q14GDBijU
	1V/E6tK9iw41McZBIRvmUQlyYCGDTpt3f3M14yVlXBqmoh0phUPUkAVpoJ55vN3CYjQ==
X-Received: by 2002:a05:6300:218d:b0:42f:2fca:38c4 with SMTP id adf61e73a8af0-430de5e70a0mr17533035637.70.1798456497708;
        Mon, 28 Dec 2026 03:14:57 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm4472905a12.13.2026.12.28.03.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:14:57 -0800 (PST)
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
Subject: [PATCH v3 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk
Date: Mon, 28 Dec 2026 18:14:26 +0700
Message-ID: <20261228111426.153806-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228111426.153806-1-phucduc.bui@gmail.com>
References: <20261228111426.153806-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031459_167052_B7064F16 
X-CRM114-Status: GOOD (  16.37  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Note: Compile-tested only; no hardware testing has been performed.
It would be great if someone with Rockchip hardware could test this
patch and help verify its power-saving benefits.

Changes since v2: 
 - Add a blank line between the two clk_prepare_enable() calls.
Changes since v1: 
 - Set the regmap to cache-only mode in probe()

 sound/soc/rockchip/rockchip_i2s.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 0791045bb790..424b7c81361b 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -92,6 +92,7 @@ static int i2s_runtime_suspend(struct device *dev)
 
 	regcache_cache_only(i2s->regmap, true);
 	clk_disable_unprepare(i2s->mclk);
+	clk_disable_unprepare(i2s->hclk);
 
 	return 0;
 }
@@ -101,9 +102,16 @@ static int i2s_runtime_resume(struct device *dev)
 	struct rk_i2s_dev *i2s = dev_get_drvdata(dev);
 	int ret;
 
+	ret = clk_prepare_enable(i2s->hclk);
+	if (ret) {
+		dev_err(i2s->dev, "hclk enable failed %d\n", ret);
+		return ret;
+	}
+
 	ret = clk_prepare_enable(i2s->mclk);
 	if (ret) {
-		dev_err(i2s->dev, "clock enable failed %d\n", ret);
+		clk_disable_unprepare(i2s->hclk);
+		dev_err(i2s->dev, "mclk enable failed %d\n", ret);
 		return ret;
 	}
 
@@ -114,6 +122,7 @@ static int i2s_runtime_resume(struct device *dev)
 	if (ret) {
 		regcache_cache_only(i2s->regmap, true);
 		clk_disable_unprepare(i2s->mclk);
+		clk_disable_unprepare(i2s->hclk);
 	}
 
 	return ret;
@@ -783,7 +792,7 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 	}
 
 	/* try to prepare related clocks */
-	i2s->hclk = devm_clk_get_enabled(&pdev->dev, "i2s_hclk");
+	i2s->hclk = devm_clk_get(&pdev->dev, "i2s_hclk");
 	if (IS_ERR(i2s->hclk))
 		return dev_err_probe(&pdev->dev, PTR_ERR(i2s->hclk),
 				     "Can't retrieve i2s bus clock\n");
@@ -805,6 +814,9 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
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


