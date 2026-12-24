Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FC4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 14:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dl46Lux9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNqFicTr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0Q+nfZtEbP0T8r84iGLrqcGJQm46eMcD3Acn1JoaHv0=; b=Dl46Lux96Zbh89Ol6lw39TpMav
	drpv/+fnICD2aaGNAYKzr+iVNEqDmqdLJwu9uIPmt+PRNLOX17b6mT7YCwRVSRNpmur2tj8X/o8W5
	5taYMaOYJ+ZswLEQW4BWvwgMzxPK+fDyZ/Bqt7zWaZTFzi6dDCPqqWDX5m7OPbGJBWKRhOykEoPoO
	PDBuStLp3UMnavSq2j9F1etXyHNbJxksASqqdKr6RTV9IFV421tZmNHw5jXT0fSzSfoEMC+vQVXcC
	QFtphKCO7yA2Cbuo9NkVGIeWSxdiZ8gP6/7rsCtcpZBvPxaABozSBqvSFeiPQji/ncBk5mX2F1BeM
	yxvRrXIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkGM-0000000FJNf-1vzG;
	Thu, 24 Dec 2026 14:57:50 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkGH-0000000FJN9-2eKW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 14:57:49 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so1484780a12.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 06:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124264; x=1798729064; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Q+nfZtEbP0T8r84iGLrqcGJQm46eMcD3Acn1JoaHv0=;
        b=qNqFicTrDU+63toi7EFJvEWBb5NvxxWIz8Xp/QyJQdFc8fH7gs6k2Hn/xSpmdAv+xo
         IeorBCU7W/fiw8DNRp0GDEm0Rbr+XFrBOFS9BWLt52yLO03UIrAD7DTfX/7AGsv0LJu0
         Fn+gXUvRX/biTl6vQke3pafJZRbHVuba32boTbKEtHM6LrfkmTK+uyhl9NmEoWvaZATy
         w5YVJgFdtIcUovblxWsDIJ1m2veP2vGZ645P6GCDeygIkcBlWt89vihF8qKVaRm45vM7
         iqJly1W8n2ClAPxxi4X8rVi5FDndr6Kpwr6zRuMenAMYkr/B+fsXuYQGsI9kNfRRj2Ub
         PxHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124264; x=1798729064;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Q+nfZtEbP0T8r84iGLrqcGJQm46eMcD3Acn1JoaHv0=;
        b=z+bGvSCG4xQZfacgTmo1rts0qf/CLivgGiBVEJm1VzdTr/bMEo3V3VWLjzU5lcfwel
         3cNF5VYu178mC0eQchbUWBwOASRLo8hc7gK/wrBKKrhcPnoi5FYl3JSVb4+8et0kwDSK
         L3vyWqbdQcXBD7WWRkVeR6fDMzZshXDfu3RrPQb/xeXBfGpuKRvOyhcYAINFRg27eVid
         81QLdDR2gU0zxecYxBQ49piTpW4P8P6Mp7N+9MI2vPiW3+0p76Q3jVi33Ab8LIdayCPf
         7vzFX479Lg3DLN+ZsLg+iroYe+z8N9WL19sTL359fIcSlouOj1txs5eqlmtdlKHr1Bia
         +eyw==
X-Forwarded-Encrypted: i=1; AL+hErHB7SxCSoKvm+GC9tzl6vMRYA6Zzj/De2z2FuQKup7+tcpPvWRXRhfKvQb+2vhLOu96xVZzKtf8Z8Dra7z9SKIz@lists.infradead.org
X-Gm-Message-State: AB4q+uGlRiVAxYuRicI+VFO00oO4Y6eSZuCfoAasBqwYATrhBAWyHZ18
	X9UZtlQcNlZoFln5zxq14uoQuDyF4a//nc1/tETLRuG4KUYASydkzEHA
X-Gm-Gg: AZFdTZcM8OD6Lb06gepIqw9Hgv0UdhY2ipCIG4wV8U5t22cCaYZQegRCZBEqKPQCu71
	wup4mpXEcnxWykLlso7RjCpNpmbWb6KqTQjz3dXXTLul6Et+THZmY4U48C680jAlnN12bOAEsER
	axIq5K1/Nw7Wo0cfRCGbbk/rsaV3MoS4tkUMG7bspwvMYdeUrqZRmFFqDeYTksKaWGw5oa0kGYc
	Rik56FdzBibSs1UamGPapGuYr9StbH+WmLV/AwWiNDSwe3jl6/ly1DPDb3Z4gDtukIsAmNXOsTT
	M9eldeYiD+3lFOL3Q52YnziQECLK/FSwKpbNz2nAY+C6KSL4I+FUQz9Vmao9cr3uNPRmuT60x1Z
	DelhKmIxwXPHvQ0IM/Mhk3ylqqs7zsauxE5uKaj3OInFsgt6ank2dzXk/NeLZa+OAcjAlKnNTec
	Ucqd5K8XY3gmL0NefdmP6NgZ7jm66yJqSLCuKTqgd+NIMZcJUVWpXm+ugOakBNltmPLNUotWIu/
	n43K+kkHAn8veY4Q7eUagfx1jVIF+N8Nu+09rT4BLqUNdURc0DUrIQ7yYzFqJaXGJPKGsKvemqv
	WcBpQSx8Fy6EjOogf1yuwsAP9K3j+bfSWsijzrHwVhMGDu/w8oHGp/UW2jFY6u21/B0xg50oWj0
	orG1SB1VNqEB+PW6EL56jAT4FLAOzotpb3Ip1xI7t5Ibado31jSE=
X-Received: by 2002:a17:90b:3f4c:b0:3bb:aa61:3bf7 with SMTP id 98e67ed59e1d1-3bbbb486d31mr6884291a91.19.1798124264271;
        Thu, 24 Dec 2026 06:57:44 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm23778185a91.1.2026.12.24.06.57.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 06:57:43 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v3 0/2] arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
Date: Thu, 24 Dec 2026 20:27:13 +0530
Message-ID: <cover.1798123859.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_065745_706172_72CE0580 
X-CRM114-Status: GOOD (  14.09  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for Google Tarkin, an ASUS Chromebook (CM1405,
CM1406) based on Google's MT8189 (Kompanio 540) Skywalker platform.

Tested on an ASUS Chromebook CM1405

It depends on the Genio 520/720-EVK series v4 [1], which adds
mt8189.dtsi, and on the MT8189 pinmux header [2].

Changes in v3:
- Dropped the hw prober patch, it is applied (Tzung-Bi)
- Use IRQ_TYPE_EDGE_FALLING for the GSC TPM interrupt (Sashiko)
- Use bias-disable for the eMMC reset pin, the pull was already off
  (Sashiko)
- Dropped the vaux18 and vsram_proc2 always-on overrides, mt6359.dtsi
  already has them, and the vrfck one, it does nothing on the MT6359P
  (Sashiko)
- Fixed the comment on the always-on supplies
- Link to v2: https://lore.kernel.org/r/20261211133756.18950-1-sinha.aryan03@gmail.com

Changes in v2:
- Rebased on the Genio 520/720-EVK v4 series, which now has the SPI
  nodes and the watchdog label, so those two patches are dropped
  (Louis-Alexis)
- The SPI binding was sent on its own and is now applied (Mark)
- Picked up Rob's Acked-by on the Tarkin binding
- Link to v1: https://lore.kernel.org/r/20261128141443.13065-1-sinha.aryan03@gmail.com

[1] https://lore.kernel.org/r/20261211-add-mediatek-genio-520-720-evk-v4-0-4f5a980f5f61@collabora.com
[2] https://lore.kernel.org/r/20251205064357.13591-1-ot_cathy.xu@mediatek.com

Aryan Sinha (2):
  dt-bindings: arm: mediatek: Add Google Tarkin
  arm64: dts: mediatek: Add MT8189 Skywalker platform based Tarkin

 .../devicetree/bindings/arm/mediatek.yaml     |   4 +
 arch/arm64/boot/dts/mediatek/Makefile         |   1 +
 .../dts/mediatek/mt8189-skywalker-tarkin.dts  |  62 +++
 .../boot/dts/mediatek/mt8189-skywalker.dtsi   | 438 ++++++++++++++++++
 4 files changed, 505 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker-tarkin.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
prerequisite-patch-id: 7aeee7d452186b3bc1c11722b7ddb7dfbae7d396
prerequisite-patch-id: 7f2d960cde2f0e0a307721150e83b7b05b9a60d7
prerequisite-patch-id: 056bc0dad2858fc30824fcaf2bc55c71ecf4a22b
prerequisite-patch-id: cbb095d95655a5f03ec66e163313544cb6f684ef
prerequisite-patch-id: 2f24de41c48d02650f513b1f32d8a6538b70993c
prerequisite-patch-id: 3496dfffde507d9e03bf5fb33722e6151db089f9
-- 
2.46.0


