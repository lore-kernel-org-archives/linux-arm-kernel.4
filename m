Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B132606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yOd8XX7T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPUwOcuS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ChZ/JMCFcZTJqBMEEHrccIrklqSJdnYqQGQzws3XOfI=; b=yOd8XX7Tx5OuT8
	ItF/0L9MMNWX0aQICpVKZh2A5oRuDdIl78FEO3xB4gviEGQS+pXR3UDfsg0jOfLNPIWDZ/Jp12U+6
	4CMcVoa/ntteSV/2vxfZBHdwn2R1eaE5Shj5fZnv56mYxtP0BTfCBRGcVozqOrcsp5IaL+N/zgJ/d
	6tJ8Uj7Prch42aWoG4Nhzigr1MaQ5VF7/gH9CPWkkoK97CgyuU+PiH0EBSOc+3CSMrOmOukv6pdxD
	F8Zxkr+LjOV+jWF8rjg7tj5jY776KIZvpBd9rKbOyBVabCo0CPs5PJKSolFVI5AQrccacejFMmxg2
	vTU/ZsXwOSLPGsV8gXAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIg-0000000B4by-0rii;
	Wed, 02 Dec 2026 10:10:58 +0000
Received: from mail-wm1-f46.google.com ([209.85.128.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIb-0000000B4Vc-3KDd
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:10:55 +0000
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so122598705e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206251; x=1796811051; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ChZ/JMCFcZTJqBMEEHrccIrklqSJdnYqQGQzws3XOfI=;
        b=NPUwOcuSljL9wBCaxk8XjhufM5/amD/G9IocyS9RzmCvyWUemoyz35PImJN+b5QEOI
         2v+P9Do6hKUC941sg3AGrpxmYsXAoHuuyMUsk8jwsZh2ox2xBqlIdNsUMWEQPeSvLZ6J
         YtnnT0EZZTYsZt+dIfWu4Vj34akBwVTxtW5Z6EUbUeA1KYDm/6j5rlk/DbLs/ADR9DKm
         lD/huj8Bqrh4R3acoILF8zoRr8FZIxI6z8n1PiXKI+JQmVDIfzG8Jy2N30YLHWkS4TJy
         +APQi5rGvmW0rhP5UhlKp+sZqAqJ9oGeeoBBfPPW3FrSgNsLbouF2rmAskRuNqxF2zV4
         aU0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206251; x=1796811051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ChZ/JMCFcZTJqBMEEHrccIrklqSJdnYqQGQzws3XOfI=;
        b=k3Dc7/7jkyhhRNXjUxle1Ya6nuVh7fPPDitTl1N+WyrBw4cgA+fKY9LWqF0GHQgC7j
         f/4tHfY8nhz2A59W7y6h/vo5kQRtqysq2bLCtwANwMkVyOUV9MKlcVYzf/ccnc/L07L/
         fm5XH9vA5Quoy3y1UfdMAU+eEM6xozy3nZDfeS/Amfx9Ge4RRwbjI6UkUHBXi0PD0u+e
         E4um9fMlpDWSxEDTh9Wqh0RhwQCEl+1kuyXMG+RbgAXtE1Roj+b1IAEBYfXOoVe9/Mty
         pOzQ57TxVErU/3LNbcBgMQBkP/xqZLMcRp+15ZFo2V0AnhoeICr2KMkp+iS1bvCYI7/L
         JZLw==
X-Forwarded-Encrypted: i=1; AL+hErEon6caGxJT0wCmteCQx0tQpeUP1PrOnlPT49TgxslKf/TBG9TL343THpcWKl+5ZoZ3XivJ+DTKnif5dG/spPfm@lists.infradead.org
X-Gm-Message-State: APuU4Z/FrliNrpj6NdgTyfGXh3EQ4pfzAupJbxn5aaiAkQbO5L/e0Uzt
	Dtb4ynjyWy3QgvgVCPnavGsaijaovrtw05vQHXzVnSlYto2DYC5nd5Uo
X-Gm-Gg: AZFdTZen4aCCb1s1Do5FsdM2bH+sw6liSuIsh1tepC8TthVBE73NQyRVz7LcjcPUvnV
	iCHpSahD9sA1kl3fD+XqVf1tkV2fzsiTf0sgqgINBSeiTQ1MNFEkWNalgCvPGsWiOyLTHhv5ELy
	LWO2Am4nrED75GHQByfJooe/mGU1wUviSQPsTZzTtd79OaKen3EYi9G9cxt0POnlnVflkF1OPoS
	S5OeJ5vyQ2iJzwj9pph8DRduQiqJmRxnt+Uzd9j7soWJBSdlK9c15yeDLhzKqibFZCUDgEcAJaW
	c9RXKUMfxHlza0Iv3TmTYnf27szY53OitmCDDzvi7AEtnnAkz96GjnOVZfumq6HWrPOPvkIX+VX
	O7/cJ6arTGcXrEVHKhp/vf/Q+ABRjseImZfwexkmn6hwxxunY/IagrhfGywaQGXExed/aB28DwD
	CThkEvLofQ0MYvhrVyBpiUd+r+CjW/cVEkxB9prSgjBT8tPR4sX0aR/KhGTyRz7Nj4uuYnIBT+/
	b+sV4Q16xLFC+kOD8JyaU8PXpLfin5WROjOjiEkfuQR0HNP4sDhLw6uB+97+Nap1YT4fPONrHNV
	i0y7laKBAnuWp0zfS1T+SGPZ0KuMOyp1378QFeRL1Jepzw==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr829181645e9.31.1796206251468;
        Wed, 02 Dec 2026 02:10:51 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:50 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: [PATCH v15 25/35] arm64: dts: amlogic: axg: add crypto node
Date: Wed,  2 Dec 2026 11:10:26 +0100
Message-ID: <20261202101036.116145-5-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021053_907914_D894AD14 
X-CRM114-Status: GOOD (  10.73  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexey Romanov <romanov.alexey2000@gmail.com>

This patch adds a crypto node declaration. With the
Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-axg.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-axg.dtsi b/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
index 5b8ef98f6d03..e755a019b384 100644
--- a/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
@@ -321,6 +321,13 @@ ethmac: ethernet@ff3f0000 {
 			status = "disabled";
 		};
 
+		crypto: crypto@ff63e000 {
+			compatible = "amlogic,axg-crypto";
+			reg = <0x0 0xff63e000 0x0 0x48>;
+			interrupts = <GIC_SPI 180 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc CLKID_CLK81>;
+		};
+
 		pcie_phy: phy@ff644000 {
 			compatible = "amlogic,axg-pcie-phy";
 			reg = <0x0 0xff644000 0x0 0x1c>;
-- 
2.47.3


