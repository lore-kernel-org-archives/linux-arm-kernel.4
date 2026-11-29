Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FC9606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i99uCaEL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTo2WaEb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=; b=i99uCaEL8CZg/2
	P75XGUB2Bb0/ywD32F17WTysRx0XPRKkQARWeC/g9Xe6papTSyD97ncpPAPjoxFW9PCW119PSeF6A
	pJIHP7cDpddx7KQljhP/tgYSdhVFj8V8cKMhUhflLvPjuHOZZuT6a29OcU6a4q3CE7onbqJz9OGvS
	ol+KaILLandiZyEwH/azScNDr4bAKDYhmApeO7XfrZ3PwMFyblb/bDrTNKfflqqt+RHOWGovygHHv
	7IdXYs3yqzeRbYZKO2PscwaAtVXQNN3Yhmlfnbo92i+WVNf0Q+1Zp6SLpxnI7sI0JXcrAGvN4nPif
	iJY1rDrZZkAfWVsRKuBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1i-00000001QVO-0zLb;
	Sun, 29 Nov 2026 01:48:26 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1P-00000001Q5L-2RBA
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:08 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-33fb4680717so7708194eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916887; x=1796521687; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=;
        b=nTo2WaEbV2J4g2gKlB36GAin4kLyzW+8Prk13iILtAqlI1uuEL9GYmAefU3/bVcusc
         Rr3RidNbL1eZAnbOydQBw6V356IGVF4dxZnexogkc8bQdBlasm8Jg25wMtSuvmf67RcF
         ZqHqANIeoOf24B5oXjk1bSF0a1kGiFBrrZKj32uG9WsmCe6xyK//+unNy8m653OTND/T
         oPujeUmDgNdH3/jauC+5lvHbnpkhziLf2/aGz9hoWicCRFHA9rQ70jOMBdyLyasKTHwJ
         92hmPU5ui038ulUEvmfd7Nhaqm7Wem5XTWELXhS0+PH1ATbcJJy8OFjXWzKcUVGrCoYN
         bADQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916887; x=1796521687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=;
        b=ra/EcNwrtS7FBb8klf60HtB93EhssA7au3A3SHdd5bJiQ8XuDz+qX6neZ2dg9K73DS
         o6kKxQYP3eTeAauCKemwj1Kgi+3vKjF0yE/BEkK6WIIvaodQgofdXMVVA9juQqHT59b7
         Mr3RxVbM99BfhI+2CsGeh6Y1Rl4syv6V+g4pfGdRdkrmoK+4bwdTy0HDj0NQ14GFgueC
         XNlblRPsB6bpcEXbeZzbXWBHU9eZmCM1LGqpnLjh2V7n+Z2tn6Ww0H6LUEV2c1EiFoMd
         SHXHp6ll34odBe9Whor8UkE9xmozQJ2X/dXF6HDJE6NAhAIfKomyFUUiwQF5zK/nw2ZL
         O8Ng==
X-Forwarded-Encrypted: i=1; AL+hErGdH5dGQT8iibXjaTWFQ0eBRSY0Ls/Y7eehzoGr+VJGHMrLw1Fa6PwykKt695uoQZ5f5RrwPp0TyWCU1NzVWMTR@lists.infradead.org
X-Gm-Message-State: APuU4Z/qbVOzpkYhNe4okivsJyqQCj++ROjQ5js3LN7S1ynW+n2GHXxR
	rHRT9SGkEaQkqxR4cnc9twanGcUC8/QWIN89/MWtfAQyS5c5a9e0GX86
X-Gm-Gg: AZFdTZd55iniM3pAVqqPVE5icMw5vbBJUD0ls169y480EKLLRmphl/v+7rmlGMgKmFB
	aGHcDfdwA85hX72gIzInau5hCJsAEk38QZOdRkbEnC3rZdMJUrLQPd5UoQoYcQnzETkhuTNTPKh
	TcJltn9Al75YoANRaDpS/Z+gog0ahWh3Xd4xfJXETJgah/hg8vAeY0EE25X4ph6/yBOypCvt9V0
	7uToQdZoBVxTldvEyFhG3u9+Tvqs84xEX9WRGfVWhS70xk2WlYs9DpU2d6DiwUFaPS3KAoAw9YX
	Z/TPAne/cX8D6eadkZ1lPtjRigcN5VxyjXkFVYeH/Ud5mgq/9NNJYFpTB+XzI5KYcXRD/HaxE5y
	fFDw6bfJ/wb3QKdMnu315VrxqKrA/Ot6wUhpAb1B1iiYSOClub3sVgWXLuTJMkftsGOL8llh269
	jwDpi1xELOzIL5FQtvWjlCgsWakIpXgMU0Ge05DuE9poji/6TG9pMnvo+9mt3aaVJKqGTe94QPN
	KclkfuH0zoGVtcTfH+p8KiMZgKXF8Xi7RtsQV1S60z0yUdaYePQGyXxwN/dhUyXntuatIBBRySA
	sDdL4K/w4iL4Nd46cdmOX/AuPkOYPep6EjZQ/jKGwA==
X-Received: by 2002:a05:7301:240a:b0:386:cd71:b714 with SMTP id 5a478bee46e88-386cd71ce89mr13741108eec.35.1795916886856;
        Sat, 28 Nov 2026 17:48:06 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:06 -0800 (PST)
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
Subject: [PATCH linux-next 10/33] clk: mediatek: Fix MT2701 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:22 +0900
Message-ID: <20261129014745.3375923-11-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174807_633014_7F10484F 
X-CRM114-Status: UNSURE (   9.64  )
X-CRM114-Notice: Please train this message.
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

Migrating the MT2701 topckgen, infracfg, pericfg and apmixedsys clock
drivers to the common probe/remove helpers stopped using CLK_*_NR for
onecell data allocation, causing out-of-bounds registrations due to
missing dummy slots for ID 0.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt2701.c b/drivers/clk/mediatek/clk-mt2701.c
index 73df452e1cfb..0db3af1a478d 100644
--- a/drivers/clk/mediatek/clk-mt2701.c
+++ b/drivers/clk/mediatek/clk-mt2701.c
@@ -638,6 +638,7 @@ static const struct mtk_gate_regs top_aud_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &top_aud_cg_regs, _shift, &mtk_clk_gate_ops_no_setclr)
 
 static const struct mtk_gate top_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
 	GATE_TOP_AUD(CLK_TOP_AUD_48K_TIMING, "a1sys_hp_ck", "aud_mux1_div",
 		21),
 	GATE_TOP_AUD(CLK_TOP_AUD_44K_TIMING, "a2sys_hp_ck", "aud_mux2_div",
@@ -680,6 +681,7 @@ static const struct mtk_gate_regs infra_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &infra_cg_regs, _shift, &mtk_clk_gate_ops_setclr)
 
 static const struct mtk_gate infra_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBG, "dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "smi_ck", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_QAXI_CM4, "cm4_ck", "axi_sel", 2),
@@ -742,6 +744,7 @@ static const struct mtk_gate_regs peri1_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &peri1_cg_regs, _shift, &mtk_clk_gate_ops_setclr)
 
 static const struct mtk_gate peri_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "peri_dummy"),
 	GATE_PERI0(CLK_PERI_USB0_MCU, "usb0_mcu_ck", "axi_sel", 31),
 	GATE_PERI0(CLK_PERI_ETH, "eth_ck", "clk26m", 30),
 	GATE_PERI0(CLK_PERI_SPI0, "spi0_ck", "spi0_sel", 29),
@@ -874,7 +877,13 @@ static const struct mtk_fixed_factor apmixed_fixed_divs[] = {
 	FACTOR(CLK_APMIXED_HDMI_REF, "hdmi_ref", "tvdpll", 1, 1),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixedsys_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = apmixed_plls,
 	.num_plls = ARRAY_SIZE(apmixed_plls),
 	.factor_clks = apmixed_fixed_divs,
-- 
2.56.0


