Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51386606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gx/Hn/Az;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddDTSUAI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=; b=gx/Hn/AzxBjRYG
	+hiRGgBH4nzkpeBKv5vllUDTbm9SPeXTNMveIAUjMBF4d53oNWytt4HCrjeCOnwxvrIsy3byWRnY/
	7QcAXVsJAbl9KhfA7QzyWoCvnvswugaAA8/e8m4Wqz/TFFHCCbNJw8IRuQDtyJzsNsI98d82F5VF3
	XhH21VyEioutKP2S/VoKpl0VmxK/Nccpd8rwHkkPx9+X3jexvRndRcLPyMHRguq59/YkBQq04jM9b
	4qiXFHVtALDO0eXV0eYVijYPZk6LHAHBUc8m68RVHcbaL77qcn9lEgcRYvcH4c/0KH/494h5KfKXP
	TfjJusRwYPxdWZOsL60g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1C-00000001Pk2-19fE;
	Sun, 29 Nov 2026 01:47:54 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU13-00000001Pft-2idK
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:47:46 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-3866a784546so13040853eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916865; x=1796521665; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=;
        b=ddDTSUAINQ/LwrBvWhJnP2snmtJh7kbpnn0lWBLRwAY/SjNxvbKy6g0c1DqWPj5nAJ
         uuI2wXMRXeEILyQcuXhLw3xlvC+V4uCljLzGQNSzXpcjBhOCNK4GrzEJX+aMgApLCGsZ
         QY6x4OhTB9IYBgyf2irlym2xU8/a0myIol7bBfiSt7zunuGG12B2P5lG6Jlkdd9KazaQ
         Mg1Nk51xhK4bMi1kGy0HpXhQhm7h5zmG3FIa16kqbSnVxlcM1vPzDYinoxqIsQJcxKfB
         dy4o8jGWFc9BhQp5eyt0yqsW0X3fnrDmggAO2S9rdT4OcQ2vf2gq8oTKcYr/kFUEN50G
         oj7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916865; x=1796521665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=;
        b=asIb+COlkIuJ4FAMo/nLlIEgYTa3iAxK0jlhG1pIlEbHa/mw9V2CE7EQWtMe0Gb5bm
         vQzBRYNT54gRTBjJkXop6lThowK2xmcEBu4XAmMKiFbjpBHMDYcuzn9qhg5qpw3bQO4f
         BSijTATNJb1oNsqQnn+j8JoIQnqSGQBU87LoRt0Gcl0VqludfVDtDP4MbmlH/dSCMygr
         LBUIJpnowteNMDXHIql+gqZHgRT5tVkRBuHxxrxKrQhNAGrhxzG0i3aVA1dwsZd2OYtT
         IWeQIBZGaa0+lg2y49cKFrOnmtPIhiV2d3irTxVLEqRvIqq2sFiIeqA417kHRvkXck4N
         kYfQ==
X-Forwarded-Encrypted: i=1; AL+hErH7hh9l6q9U29ewj3gYv/4iEF6QXnEcggz03u0RRjdJA85+aidQtJiQccKlg0Dk5KmYZSZ98gkuPC8wxIv2y3Pu@lists.infradead.org
X-Gm-Message-State: APuU4Z9AtprqURoGctIDicnRxABzaOyLzTg4u/iKguhWr494NF4EV1oo
	ySQAuwW4G/EcQa8bPOCR4wRjM2dRLujOrxe5w18J3t9SurUWHbezrAUt
X-Gm-Gg: AZFdTZeKCttSfK2cB4c9WOnQhsqqQRH2ak4Go6y1cC5l+9Bw5O98RX+0+uWQqPhKYj9
	kdzcWPPqGF6VQt8wO2CfUHqpmq9Ep1vdzbGy2cEBw2qQkFsrrpmoji9vTmhdo6WhklNVZXEJRs0
	p6vMjEXVtqfd9NIaXjp3Ms8Zqe+6NPKGAB3mqfnCFX6x/UcipAV+WsuU7sfaKEy9OwhFxsgLkqq
	//hbjKBXE1YyF6MOUNLmUacPaW89w4TqCXDyyCrT3MjuJVsylHWi450gSSiXinDwPQaSRfNla6L
	1vTkF8/epg+hPKq9iLGBN7fQplV9nrZEZlaVaVyJaZL2m0CjN3a6I0U2ISg7EqocellXte2xuAg
	BInq/Mr+j2r0C9Ggg/yXdZahcoteGB54cLKxhcefhmYPlNGBAr6DaBd85EZUsthIMaQ5oRwly4i
	UrRWhAGn8jstA9OdVlbOBk3GECDzv3ScGz+p8k4lveWKIwDONHxKP6PZcp6zf5PZkn+xk4N81+e
	wsQ8TTaUa0VdLDgELTNSTFbrou6+jzQGtefr9vujzCMK1WIACl8gSaz7tAZ6tLAOLXFXuosxEFu
	y8D2BTNR1+qirZ0gU79n3FhBkRbqlcDCeBjkMW1GSg==
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id 5a478bee46e88-386b1004ac7mr22231249eec.11.1795916864695;
        Sat, 28 Nov 2026 17:47:44 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:44 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 02/33] clk: mediatek: Fix NULL pointer dereference in pdev remove
Date: Sun, 29 Nov 2026 10:47:14 +0900
Message-ID: <20261129014745.3375923-3-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174745_698537_323D2FEF 
X-CRM114-Status: GOOD (  14.97  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__mtk_clk_simple_remove() only calls device_get_match_data() and does
not fall back to platform_get_device_id() to retrieve mcd,
so when removing clock drivers which are not registered from devicetree
such as mmsys, mcd becomes NULL and should cause a kernel panic due to
a NULL pointer dereference.

Extract the descriptor lookup logic into mtk_clk_get_desc() and use it
in both __mtk_clk_simple_probe() and __mtk_clk_simple_remove().

Fixes: 252091242404 ("clk: mediatek: clk-mtk: Introduce clk_mtk_pdev_{probe,remove}()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index f5938672ba20..5d8bcd09c9b5 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -466,25 +466,34 @@ void mtk_clk_unregister_dividers(const struct mtk_clk_divider *mcds, int num,
 }
 EXPORT_SYMBOL_GPL(mtk_clk_unregister_dividers);
 
+static const struct mtk_clk_desc *mtk_clk_get_desc(struct platform_device *pdev)
+{
+	const struct platform_device_id *id;
+	const struct mtk_clk_desc *mcd;
+
+	mcd = device_get_match_data(&pdev->dev);
+	if (mcd)
+		return mcd;
+
+	/* Clock driver wasn't registered from devicetree */
+	id = platform_get_device_id(pdev);
+	if (id)
+		return (const struct mtk_clk_desc *)id->driver_data;
+
+	return NULL;
+}
+
 static int __mtk_clk_simple_probe(struct platform_device *pdev,
 				  struct device_node *node)
 {
-	const struct platform_device_id *id;
 	const struct mtk_clk_desc *mcd;
 	struct clk_hw_onecell_data *clk_data;
 	void __iomem *base = NULL;
 	int num_clks, r;
 
-	mcd = device_get_match_data(&pdev->dev);
-	if (!mcd) {
-		/* Clock driver wasn't registered from devicetree */
-		id = platform_get_device_id(pdev);
-		if (id)
-			mcd = (const struct mtk_clk_desc *)id->driver_data;
-
-		if (!mcd)
-			return -EINVAL;
-	}
+	mcd = mtk_clk_get_desc(pdev);
+	if (!mcd)
+		return -EINVAL;
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
 	if (mcd->composite_clks || mcd->divider_clks) {
@@ -668,7 +677,7 @@ static void __mtk_clk_simple_remove(struct platform_device *pdev,
 				   struct device_node *node)
 {
 	struct clk_hw_onecell_data *clk_data = platform_get_drvdata(pdev);
-	const struct mtk_clk_desc *mcd = device_get_match_data(&pdev->dev);
+	const struct mtk_clk_desc *mcd = mtk_clk_get_desc(pdev);
 
 	if (mcd->populate_children)
 		of_platform_depopulate(&pdev->dev);
-- 
2.56.0


