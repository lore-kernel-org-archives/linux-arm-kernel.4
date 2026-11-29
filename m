Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06573606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kqa5IgqR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEnVUwGO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=; b=kqa5IgqRLcFQBc
	/ZGGVVwnJtLvHZcdEgXIXRmVGsYl2uNPz3I2x8PNUr2tNnHdzd6+ELQC/k81xJ/gKowAJDywvg4Y4
	HOTS9QM0eb71gw2QN2j6CRfuylWOVQbdgiS1oW6ksEsg42ZgCjVx81YDhq1meY/cCPNhguzyJb9Ix
	kCNRZdf4Mlybpgo6RZAeddVpG2ETdH2LOG8fnbzb+0NBP7XUTeEd3+ezpcGB8RFSaYd/+LcuWq7F2
	jTI+I0OFrWrOqBcaNlA6hiQfD/LWcL+acAaWi7kS8cUmx/PT0dUQO+s2ZsRcpSfVKUsqogHoiTUu7
	SvnjfBU/FMjINZjwe9og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1C-00000001Plr-47Me;
	Sun, 29 Nov 2026 01:47:54 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU18-00000001PiJ-3Oof
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:47:51 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-386ab9ab619so13392920eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916870; x=1796521670; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=;
        b=YEnVUwGOS1nqP7Jkb4mvOJrOcEOTm4Jhig1pq/2yUMCpYJEQ9hgGEdvTPFSlYZFQ1n
         UUQqdQWKluRMuN12al31IzNZA/+Uy7pPkN/xnlpanUaWOX3OiZBEwQ2G2WBOsLT/hxAZ
         XNO9+D4NINCzKJPl7FC+/zNtxgr5lOxjKik/dv6Sdv97YlwFnwmjILJKbKiVZ1I4Y7Tw
         /TgbaMIUd50UWjMfDZcbpiE6gGesROkgb1u302AJY0L7z908KRXRDwLywrnvglnEgqj5
         qcMw1kcUN7OEoC2hnmCEeKnq2oTgboHGAI9Vi9NEp08OmQ2jXe60810EWwU2f7OGS9Yg
         3izw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916870; x=1796521670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=;
        b=zlJpUzrPW5WEzu2+k1MVqrsvWbp+q0EKaUrR+eBClLA/WAG1XFjWpMfUk5G3a81LJw
         d5zoKAwWv+xNnQVrzU/OpiRbQ/QDZZ3P7noYoCFZnBF/u4byB37LXsq922tZ2jFIlfCU
         oT2PWoZG3xScPGlCC7vUARJ0onOipTBPIqGXCZj1O4wDlaIQXeMboksok8P7FsQvEDS8
         H0Au9jYxyuu72oI+kCBDlgPlp2OX35aRyZxWRqrC2Pm4PBzOTz57g93HLvsYawjx6HlY
         uU8ZuUmALI8afSkTWVs+i/xpbu/L7xY5+rRpE0MnRky8o1p1acdA6hi+jmhSNXY7S/nd
         2qpQ==
X-Forwarded-Encrypted: i=1; AL+hErFcqNVdDEtWLo9qb+eC5uVfdmvfVH5C2g5lViPTjmaNi29ggG/P5MIjaGeiOWphrCyI14+7uWP4VVvye/dZ3o8i@lists.infradead.org
X-Gm-Message-State: APuU4Z8lzlu3A2Hq+2Ch87OMz7lUTB0QMBjygsq9oXvN6KHujOpt+m1R
	4ReyTvkWdyPDrx4wMv44FZj6zVy6xuLyMzIceHeOZF/zVpgvUOjfKofQ
X-Gm-Gg: AZFdTZeeymGucANFIGeGWfKQNee3Y6fFGl/VJ1pqurOKRt0+QW/E+w0z+/f3tPEtll2
	jqrul9t7VrbBLFXI0AaR/NZ0OVieX1dWIiulkQzX+le1aoOwEooiXE9miklRy0TBrTDW2Y1lmlx
	ZNUzcvC+5O8yHwzlPN3DTnM5YL/VA0jHvqGEsriGJrniy+L6KqUA+Ns4ijaBSh4Tqa9z5n3h/Q7
	6LTO4x8pznsII6MFxSbFNA/ZzsDKum3UaKELS1U0W8S0PL9/YdIuuyFO9/yl4XMTwx3uJLZimMI
	0GvYmtgklUoz5uTB497I1eU7aB/eLjfVzykBSYM5zXTjvTAlyFc3SBRVUZ4634iw3MkN0nQ37tK
	dLLTKcQrJY+DEwtvzbHRgctnDtqEgjaJobRdE77wBWWqhCYLQyc3sqhkQIjLBIhU03JHewSjgPW
	rw8zNZ494jqRRRGRGtY4P/ICabAE3Q2XlWG10LLWwaXteTmqac2x0UOQgXJwOaaGxveSnO5a+4+
	fEzi9GtiBgBHV929acV+z8LgKrcXDGha2k0yXpHgeQwg+mC7vqg/l3aKhDMs0DBaUQGdDK/c8AT
	utinBjTpGs4VmfoWIjLKoeeUbe/I8yyONeWUjU/ODOlRgkn9/epQrzPzJ0VGnPA=
X-Received: by 2002:a05:7301:5093:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-386992b3f3bmr24948499eec.38.1795916870224;
        Sat, 28 Nov 2026 17:47:50 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:50 -0800 (PST)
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
Subject: [PATCH linux-next 04/33] clk: mediatek: Pass node to of_platform_populate() in common probe
Date: Sun, 29 Nov 2026 10:47:16 +0900
Message-ID: <20261129014745.3375923-5-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174750_853905_22233BF5 
X-CRM114-Status: GOOD (  12.68  )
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

__mtk_clk_simple_probe() passes pdev->dev.of_node instead of node to
of_platform_populate(). When probed via mtk_clk_pdev_probe(),
pdev->dev.of_node is NULL, causing of_platform_populate() to populate
the entire root devicetree.
All drivers which use populate_children are probed from Device Tree,
so the issue is not currently occurring.

Fixes: afcec47eb847 ("clk: mediatek: Add child-device population to probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index ab1adcb0085f..604d3a7d21b0 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -612,8 +612,7 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	if (mcd->populate_children) {
-		r = of_platform_populate(pdev->dev.of_node, NULL, NULL,
-					 &pdev->dev);
+		r = of_platform_populate(node, NULL, NULL, &pdev->dev);
 		if (r) {
 			of_platform_depopulate(&pdev->dev);
 			goto unregister_provider;
-- 
2.56.0


