Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B89606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GBcus2VK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XGTJUUp+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+9fWBD6js12X5Dj7NrUAkvd/lsc4Cts33izoloHwGO0=; b=GBcus2VK+AK5qc
	roELr50RfivJVsiqL0LRvBTn0MqKuo0i3+EtsLtBZ4YPY8ckIKMfsg4G5CWjCZdHh+G12RVtZIWAt
	qheLt1opMu7dG5+jU/R9Y9A/+SHrYKZilXUSIoNa0Qv7ue8BMyaAJivlHka/PbGBSCfwHWWqG1bbR
	nDVvcdJR2J//GtiFvhGry6rq8h9KzAQ03vLjYmm27w7iMn34u6o9TyR+zbm2o+Fv3PAEBJMXgFH2p
	hmhMBTzLRbMFjh79ZWcHEEBNny/W+VYP2E1XAWR2Ek2Z9M+uzpbkLMsSLGy6rpb+Cime8cC0E3f3T
	1NHIhExFBjKf33WRvOXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1i-00000001QVE-0R0X;
	Sun, 29 Nov 2026 01:48:26 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1M-00000001Q0L-39az
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:06 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-386c71feeeaso5997615eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916884; x=1796521684; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9fWBD6js12X5Dj7NrUAkvd/lsc4Cts33izoloHwGO0=;
        b=XGTJUUp+PwMYSuUVJd9ytXPL3XtjiPxyKZFjbtB6hL9JR3Zc2+exVn4rtTVFwDJ6Qz
         tUQCwjQuFsSecFVyDt17fqeBhFjgz/5VtRhAVEEaQuQo5Wefsmi444kmF2Vj9rIzZs76
         BDYdBW2D10DZOHw0Wlki62qGdvBRSC+58TcDKVKdxpq2xDBzd9YsSYA4pULj1e7/f6TB
         voNqHJfZuP2dQMKmCX/UMeSEQQO/7cZlEvUQ/yD39b/6GdUHY5XlxxmjqZNOh6Dm9JMJ
         XHbIPLzR7JkpYrMWBo6RkFCNOycEZwDm9QKA0ss2WPRoo3heCjSzz1DbVhiUZjZSX3Zy
         UECQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916884; x=1796521684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+9fWBD6js12X5Dj7NrUAkvd/lsc4Cts33izoloHwGO0=;
        b=i28akbLz+qqgzCm4VxllBtwM+L6PMjxmLfSoL/mQR875LpxSGn1qt4/Ge05gf9YerK
         tKnSGt2+82ca1T4HzaIwEk9Uhb5LNadaAPazYIfb1oTzxpr4vFvGYcChiFvpCcwPjgEW
         JlCK9vP1i+Mv3ynrPY2J28/JA5LXmpwavS/SkttLUmfa9HaBiD66x6kLfCSrejhn40in
         VHNMQYxaySDZTf3H4G+ffQ21LJpnAl5j7AQG4Y5PDSYnbuR3MgGo93hpOnH1Trr9yMqg
         B/ttM6JG/zVKPVdFLhW3jGVVHRCti5CsKWSEA6CbQ6RPoyidCtzB6EYc2PW9+jHQ9Tdi
         qa6A==
X-Forwarded-Encrypted: i=1; AL+hErEDXOOs4md0mg/IWUPlAJtokRX+CoyiqZlkpcD24FqHWCn0IQgGWf1S2uEPTy4Ppur3oGzdmS13cmVDEiNH81TY@lists.infradead.org
X-Gm-Message-State: APuU4Z+Q5MoGliqdhCRhj9GuG7s2JjCTSjwyfKCtDUCwV3Zvw9qxuwjU
	dbZL/8t8oB0ypFt080ACSexxmGw7Oo9j42K6LvZBgyq94ZhfFRJfhRO3
X-Gm-Gg: AZFdTZe5G1rB5zIXEUTxE5vsJ58T6oTDbJ8sY92FSHBTXdH82ed3dT7eAdSF+EaUTCM
	en9jEAoO3IVjmEAECWz5BVX/RVyzRRT2Yt1k7SlrZJ1PRzyQNXOCPBodsYRSE26j0wahRxWiuxb
	D48AVXw4+Bu65ZC8owWCWo3+0juLYRueWVZpAz0zsnVTsweyjBXpIqx1hLPU5Jq+8yWzUev1FrE
	pYh1R6BJ8Xd0FDWln6xtBEPT9PQOXp4dDZs9/NMVCPp7/0gFBqE7ArFDqW+fLHLQNbf5Hf1lP5r
	t7+kaO4SFY3ZiDAIK6w4HwATsuZzyjMWgWdgVxVClygIFO2uMEECPrDruJLM/iED1P8YCb/YnGP
	ARGothdqG/Wma8nGEk7vzouRos6rv2F4PgvfTlkOT8IrT+Pm+s5i9Pvu4G4hDWz6wjP1mEg2czP
	/7wIn54IQPvkcSKFeIF47jBgCq1IpgO8/0LDHpZxEzbQ+Fa78O3ARd/CYB14LOmfrY/6n4il1gp
	1rQAtk1Z0hV1oVz5yKYCCXc53J0cR74i/bksbXhs3E/AE9Ye0tIHtSn2KxIgmg5oBN4XWThXUaV
	MzkLHvZZhZWx3FsgRke64JLxmhS2BsMMKTH7m0qhAw==
X-Received: by 2002:a05:693c:69d4:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3856c6b41eemr28013008eec.4.1795916884067;
        Sat, 28 Nov 2026 17:48:04 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:03 -0800 (PST)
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
Subject: [PATCH linux-next 09/33] clk: mediatek: Reserve missing MT2701 audsys clock IDs
Date: Sun, 29 Nov 2026 10:47:21 +0900
Message-ID: <20261129014745.3375923-10-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174804_814552_6DC719C9 
X-CRM114-Status: GOOD (  10.36  )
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

Migrating the MT2701 audsys clock driver to the common probe/remove
helpers stopped using CLK_AUD_NR for onecell data allocation, causing
out-of-bounds registrations due to missing dummy slots for
unimplemented CLK_AUD_ASRC11 and CLK_AUD_ASRC12 clock IDs.

Reserve their IDs with dummy clocks in the MT2701 audsys clock driver.

Fixes: 0f69a423c458 ("clk: mediatek: Switch to mtk_clk_simple_probe() where possible")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701-aud.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt2701-aud.c b/drivers/clk/mediatek/clk-mt2701-aud.c
index 533d35614661..54659bc2e3d6 100644
--- a/drivers/clk/mediatek/clk-mt2701-aud.c
+++ b/drivers/clk/mediatek/clk-mt2701-aud.c
@@ -82,6 +82,8 @@ static const struct mtk_gate audio_clks[] = {
 	GATE_AUDIO1(CLK_AUD_ASRCI2, "audio_asrci2", "asm_h_sel", 13),
 	GATE_AUDIO1(CLK_AUD_ASRCO1, "audio_asrco1", "asm_h_sel", 14),
 	GATE_AUDIO1(CLK_AUD_ASRCO2, "audio_asrco2", "asm_h_sel", 15),
+	GATE_DUMMY(CLK_AUD_ASRC11, "audio_asrc11_dummy"),
+	GATE_DUMMY(CLK_AUD_ASRC12, "audio_asrc12_dummy"),
 	GATE_DUMMY(CLK_AUD_HDMIRX, "audio_hdmirx_dummy"),
 	GATE_AUDIO1(CLK_AUD_INTDIR, "audio_intdir", "intdir_sel", 20),
 	GATE_AUDIO1(CLK_AUD_A1SYS, "audio_a1sys", "aud_mux1_sel", 21),
-- 
2.56.0


