Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC191606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VJiHsJ3r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwqIajGH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A/ifxuW4O77zhizWYs4s7TYo5l85bgiog55/n7sd8K4=; b=VJiHsJ3rJJNMDY
	m1oiLKbHvjyUWm1pqw9V+Deo0tMuxJygBA7n0LuHV1mv7TcA6161YwFfyY4T1A0kppWp864jSWf+G
	6t6chMp7pRPn85qfwiSizleUOY8AEqBXi2+IhyvGqqBi7xRjTNd50Ng45uMVMItlMLw+3RnYwh6n8
	NcnEaTODtYSMDN2ECleyCo7f5fIYpAgY1IbIyqvYITqPOR/QV98b3ljkhGhv9l5gTqoK+MKB0rTqq
	W5uwYYTFctsOf8w//gLj3RDcAA3ZA//21oz41ELVoz4S4H25/dwRzVDocQ41hB0MJXi3o1GFEYh5r
	E6bx/kiLVtDt0nBCkdww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdgq-00000008AWa-2QcG;
	Mon, 21 Dec 2026 13:44:36 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdgi-00000008ARa-1Mah
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:44:29 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38ac0618b8fso1588516eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860667; x=1798465467; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/ifxuW4O77zhizWYs4s7TYo5l85bgiog55/n7sd8K4=;
        b=UwqIajGH0VqxFm9NPhAaCr7TE4ycj+tSdgt7QW7nM8CsAZa/KJvNaFggkGD2Q3t5EZ
         Ro9/4MRUtHJ6IG7xOW7N6RpoKhGEFF1C7xmYqDDQX7leLqd0dTlw0y2Ca06bzKNWwUbV
         JoeKlLV+hPcfMFsUHb8ngJPZrtQmNfoQl4srHqsmyLJSrgdS6RpEVEkFSzxg66lz8jmf
         QdtOQH9FFdiasub5N9+N8v8mKEaTxeD58/nIEmZCVdZwMoJrkFQmv7mcH4WZ3QXqEUll
         wyBwSd/BsqVsoiM8zghFnE4dK/hBL8HRQs+KP7Av6fQUDvopvttTz6QBqC/YIR0C+ysn
         Zphw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860667; x=1798465467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A/ifxuW4O77zhizWYs4s7TYo5l85bgiog55/n7sd8K4=;
        b=XeBp7zJsNdfm5++otJv90Yn4ierEeeXeY2QRxPjVzfQTEdpeN3Hqj5QYTRauZPHDju
         PaSLoAZU8UP5lcWEWAIK4pzZxUPU2HZuWLNdPMhXTsWjPE5YOQywv7xy3wvlU1ueY+kv
         3kslrphrPdYNvTIUJ2CjapCIOpQ+A07Ov122+0A6BUPdQ71r+m6Cu12N0eYoKHLaDhUz
         teAfJNjOB1oqKaVU5RMkayPSuzK9GzAkaHw2pAhXmlsoqKFEeF95TgjY9A21OgJGc5j0
         mf9stYOn1DrFJ2LxOApox5ixHRPrbPDAfKntWuphH+P2RR84uAshpL2HIFbi6UvSiku6
         wWLA==
X-Forwarded-Encrypted: i=1; AL+hErFfD/nhsPTbBC35Lh24MTVHaiTEfvD+TvTgujpRYBaFFvwOwIDz+g6WR1A9dreVfLFkNGhU/TzLIElkHXscp18r@lists.infradead.org
X-Gm-Message-State: AB4q+uHxhd13nGV/n8hudLtfcqdxXO1cj3x+cqAXUDN/Ear3LRaH0l/e
	+QubP6fLJsOMee7PDMcQPboZEcxfBzFCPgslZfUdcwPSD+8jSHcGc1/I
X-Gm-Gg: AZFdTZeIReIFc/xcZoLe/yJxPw2F/j7HT1W4lP/TYGqvRMzPi44Xgsf711QaFHfNLJo
	1+tWHB8shkXTfP/6HtL6YJfOBpGgRldA1/vZSVqvxok7AZ4/r95ES8jXji/vWdudubLiUtjP+0G
	btsj46wy6QHiltgSZ4HiGiPk4KIKlgJ1CAXnqTtWsD98pD9F5zwkqTLqFRE0h9JgxEHCbb4nEE3
	oS5g6DeURLL0lQ0ASPKhHnHNPZ2BVg+MTGVgWiI18HajZLdfTaGFijWxEkP1cvYUxrhXr6/M5B9
	ADO8ptjX/ajEBcWW6zuq8lwb2UGxpH/nGZuINmRFnJW9vprXS5bOk8OS7+lsjYyUJgqDqSy8T5P
	cIX71pj2b97eiw2tQ8BQKmxi7JiSnYR7CQx8EXYrqha8VdXcPGHm1t6yH5SzYSlxe4DCUUS61fM
	q/kTP1g5kDoHnoe0uVAEWF+dIVVd6h08SO/EGLx74MKszOIqiijVknRYyd/X3wPeEMo8++MYZ12
	89krUaMgwVK/5x231pvhnOXy4nJz4hmMhs+3I5xgvi4rleE5dKU+MUPJqI16tzKAOgZpPbRp2s+
	LI9zdrMxYOKCJBKaP9n7rlaj5fYmc2RaapjhaWqrjflBRVv7h+3ULny6h6xBJfXEZtjrX8JVHSP
	1tOCFNsyp
X-Received: by 2002:a05:7300:d508:b0:38a:cad0:620 with SMTP id 5a478bee46e88-38acad00ed4mr2446539eec.17.1797860667314;
        Mon, 21 Dec 2026 05:44:27 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:26 -0800 (PST)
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
Subject: [PATCH v2 01/18] clk: mediatek: Skip common MMIO mapping for PLL-only controllers
Date: Mon, 21 Dec 2026 22:43:45 +0900
Message-ID: <20261221134402.3672780-2-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054428_375164_E3A3BCEA 
X-CRM114-Status: GOOD (  15.29  )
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

mtk_clk_register_plls() maps the PLL registers itself and does not use
the base address passed by __mtk_clk_simple_probe(). The common mapping
is therefore redundant when a descriptor only provides PLL clocks.

This change was mistakenly added when adding PLL support to the common
helpers.
Limit the common mapping to composite and divider clocks, which
actually use the base address.

Fixes: 5a5a9ce0c656 ("clk: mediatek: Add PLL support to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 26e5e177929f..f5938672ba20 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -487,7 +487,7 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
-	if (mcd->composite_clks || mcd->divider_clks || mcd->plls) {
+	if (mcd->composite_clks || mcd->divider_clks) {
 		if (!mcd->shared_io)
 			base = devm_platform_ioremap_resource(pdev, 0);
 		else
-- 
2.56.1


