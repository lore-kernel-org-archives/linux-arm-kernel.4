Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6B6606A6AF
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZQdl919T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CpBKwWSa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VNNk5Roc0lR/0vdXvGKFhO2SI3GwPnTg/9FmP1e7sSo=; b=ZQdl919TJrT2Sq
	aobi6y+kGlf4EqBtANVB+DuioUvYOERNMigjC5ZNQJaDIP3psynkA0hW/ScWhDlOqLLmt9S7tiend
	u5pclwbiDt2Q/WBg/VTQ6K386I20oTM/TkhuORTh8tvCrIDOxvJ91v+gDLfbDztSUoRKG5vNjWDEz
	RWwFX4t0DBUy0TwKe9nbRIgUf48HdydjgSLvakhaPd8q84wq4wx/REHn79GZko8zrFSmHgdEECbKd
	aGfbyrapJWTZVB2Tpew7WGKGp4HzBxnODsKSktC3aZ4rsWPW71aMLTaxFExLvI7ZZMSQhZYGlwE12
	vA4ctwASUzgKu/uN3+/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdgx-00000008Adf-3umm;
	Mon, 21 Dec 2026 13:44:43 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdgm-00000008ATt-07pN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:44:33 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-387486ad5abso7634318eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860671; x=1798465471; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VNNk5Roc0lR/0vdXvGKFhO2SI3GwPnTg/9FmP1e7sSo=;
        b=CpBKwWSa8Hy3RnMpVpXLoqubp5fMheJA4kpGqqeP5t+6jEjMfRcQp09DKSsVQqe8BD
         cHTzJHTaw8uboHsYMlKYo1prUJZ2My5QxUcD9hc3sgpWQmYu4t7bkfxP4PgtW32RiRyu
         VNbhkMEEW7rO7o2WYYskbNF0M+sNVBnxH20VV074LcQADouAv/32/CYITGtwrepgbLv9
         CAi/SqQnse2F24pmI+FAZFniorYDThVm2OIoAbl5lSYigFmZn2aHhaHmTagXnhVhGmbH
         FE29wIkSHn94ZmxjrQXDFVV6zQclx+xrCD8V6e+OU2FzwEEpskq+h+EQMllAtG8Iztch
         iyjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860671; x=1798465471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VNNk5Roc0lR/0vdXvGKFhO2SI3GwPnTg/9FmP1e7sSo=;
        b=wsQyph08GnJbudaYAWI22eiZlBEaXFmHowlFGfTFWlPz2R0MUFsdmLkK2LqedPvmui
         FPXbSu8l5f3tD02qLPMPT64Qras50/TCQVf4sHZaQ9izZ6JsEp4yvXZt64Cs2u6E49Fi
         Y6gZr5hNnzJFPha09xxS8NdAK4kKWRpqa7xD3rkr01uQstntOIDyTjCbE9QZYJm9BqNd
         OGPGkDaHnsRO6rneJaNljsEM3vstqXzVXrSAJef3yRva3LlGQov93EivpVIlJa3VYRuQ
         sFVlZGjCo5Yqc2Q/zN81eqhg6m6OmZ26/f0XGurBE9E1g161csioyhNT9/ZGeqoFL4Ng
         y0zA==
X-Forwarded-Encrypted: i=1; AL+hErFQEuAe1uGe9UGtA/iNLaAfGUW32k+CAaMbhaqw4geg/MUQDx8soOh+dcZQR/lxBVhKtvRg2VYbpeyohLimAJ8D@lists.infradead.org
X-Gm-Message-State: AB4q+uE3lrhDcKOy3tVjHNNAKPoqW/Y7sLPZ+zhG9yox3xWyISLEKpM/
	xbzaRbpaTD7GRlStn7+XzQq/S0ur8Jm4NIOJxlYe9PrlDW8XAuEDzyvG
X-Gm-Gg: AZFdTZc2bHOP8Z1MHVBhzoTFsIwxw3dvRYB5f0NxNSX6+MThqkJ1Cgxz1EfdBvjrCBO
	ugLvq299Pg22YnCozODb4I9cLOB+sAQUYtEgmVbWc4393oChcY6NUfg8PCmYMAPbo/QMchaCFH4
	vLH9sP+Rt57mXeKM2Spj+nXROmJjLyadQBkvOVXO5TZpMkMcvGDmejFHWZcGl9Ykc7UUNNC+npK
	LF81l6ykoDU4lNhnscSTKIFlbaKD6wBeJZlspujPaNEbihgtlyVgpH+xNBXJSYaR4VjXjLOkR2o
	z2RY9ymedBRbJgJw5F/mZkqPRL8nStJKdSt04RXBM/Fk2kfh6iMIdG29sSI/qP4FSOJ4yQmPU6M
	EEZeYcmwGT72JUEzSSQKbfwPXN0OjSQ//LbBkqSGZpKzgiruDlsKR6RmlvBuKXWkoBdt853R/eR
	6pGOkoNhbATySIAoh/Obzeb4rYKPT2POVedfkar3mUGeTf13vWCUg0KtatsF4cNe3Fbmausbkqu
	0pfyB8xA/4BAzTqYy7GAnL0T/QK+KE2sEePQ557WfvNTHJoaj1JF7Xy4o2DcwMUxH8GiCsx+52J
	skCa9ECEBnc2NUVBXxAGyphaoTlsmbWRs9Wj/p6cVnhySqy0058xMdAPnw4pJv0=
X-Received: by 2002:a05:7300:f691:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38a9a024865mr11048535eec.1.1797860671040;
        Mon, 21 Dec 2026 05:44:31 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:30 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 02/18] clk: mediatek: Fix NULL pointer dereference in pdev remove
Date: Mon, 21 Dec 2026 22:43:46 +0900
Message-ID: <20261221134402.3672780-3-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054432_157049_BE01E420 
X-CRM114-Status: GOOD (  15.88  )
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
2.56.1


