Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D1B606A338
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fnv+D4fk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqF50WSh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EMqN+IFNYURMesNr+LjjzQIs+Cme0Z0anVgZfx0xMWc=; b=Fnv+D4fkREw/mD
	yF2r109dypvA6O8Rv6/Ty/bvjwqjtkF/KpcwEHkyhm1SF4jfFmRbgvXBE6B1H3ToauO/yv8RBXuiW
	PeKEKSwOIM/OjBWsC+nI4uN+GW3bha29WeyOA8RsF8E48ZFWYZMzzF7dW5G9KU5xURFFsLiJXMdTI
	5aYjLYpDNTMmi831uzCcrnDDQmKC5ONxAdYUsYpM6/kDCRGqNzmapy1vXT+VKRRInDXn0uhD3f1Gc
	YUR63jwcboIC00er3/R6NCkW7y9TjEUE2WPZByZWD8J/oko1JTHWHUQha6Wk+XUoR2nUi0JiG4OQP
	A18f7/EePnLBdvXeBXkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc19V-00000000tpm-1v1w;
	Fri, 11 Dec 2026 13:59:13 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc19F-00000000tdm-2GkU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:59:00 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bc20334795so8507835e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997536; x=1797602336; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EMqN+IFNYURMesNr+LjjzQIs+Cme0Z0anVgZfx0xMWc=;
        b=SqF50WShcPW/VXCiVK2I1rHxFciCH7tzXVhyo3dw6dSWvgH+NOsyGTIeOwtmsQlMzs
         gmiUOjJmuYCTs4WK0aNIp0TRNND7rUiLnUyrr5n5+QudgLMEArANzZh2sGH13Jh0SAD8
         a2WLwVEc9ZzlV01U3Y0kBeDJTBbByE29Rp9fyWGG84GYB8UMrvrv+JjJk+BT3Zz6bB1c
         pJLRV6KfVzUgvpMlFGgOISdZluKow+Qox7A7QZZfxbOM3H3ihxD8GC/j83e1h3+Nw+Ik
         ifC0kwR09SiPXaDKGaFUDls4rzl+ywr789LniEFbwlYnrM5s8sPzV/JkhI7CBAqLKnGD
         4JEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997536; x=1797602336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EMqN+IFNYURMesNr+LjjzQIs+Cme0Z0anVgZfx0xMWc=;
        b=t32k01cJKWzhQj/wBDJtom6AZZZNrOYso+Q7iiVLSnKKVPJRqtsHZJ4qlk+uDoTZ7w
         OepYUS8bZhrE64LsbymhOPAGRUPsSif/ZaITy/+RO5FUncLV4r2h5KHgRcSJS+HmCkjM
         2ACYPhSiEHFc5M6CjqW+haxGaKD0c2pu73vfgU/DTsRFBWsr6d1IFtDsBlPZbgmLt6AO
         DAyxaAoupVG3WqXO7RQoAMPzJoLujF9Z+/w//llAY1qqxPPSgVX9Cq4Hy/k6gzTyzngL
         HYYHWy0W9NMOqYEXgeXz7kI1VPa7hlaQp8GIEHSC0BtOOCTKWfk8Hl+3TmlJKD8qnuzp
         Lu1Q==
X-Forwarded-Encrypted: i=1; AL+hErFkjt68zk7qxnTrt4EWFd/KALXXe5u6o0pNOnTtNdeZyLVr4Tl51bUIBeRZUTBqEiJUQcpv05q85IBRfskukiS6@lists.infradead.org
X-Gm-Message-State: APuU4Z/lKZUvYKJynAiujD9Ak/CmG5zd4fCYOqpvYX3DW0JB128Lx1td
	dLhpuo8h4AWyEqKai0vCRVlLh5+AH8Bmf62FZvt02BuTmswdpohCqIkS
X-Gm-Gg: AZFdTZfR+zsmMreeLkby8Ykh3Fs/VlXAOndu3ERRaDh9B40nRLwHYnEif46fPwh1Aet
	tCs0jfNVt93KZqI9h1DMVk4NzNpWB3tMfVH7JA/vMj8T5pwN8kMi0i+PnL5tdgSZFqRww+n6QrT
	i+T7L413R2gyA13zxAYcYI5fiI4kij2D07a3zBFT8hmXGObj1+0Sh08fqrkc5ROBSWmcLsFD40K
	8UfpZJKi4gCr8oc4NAn2e8vjBoYVGISuQTbPb68eUkTqbxRODzhFsIWnP7IMZQ1vgH6g/M3xB1l
	Xm+hCP9+kM/HbqIogfaEuRQMhy2Y2g3kLU3J6Ker5fQTKB5Xlm3XxSRgDuIgzlxQPkBA6b6ZU0i
	Gjn1CpaJz5ONwGJW0F/N0DQfS7muSZLR+lODSjWc1zI6QE/C0iCmZsIks79MMEZSFlwM+W+eHeQ
	RAS8RpPi1poYQ6dSdF1Y59FKZTrn5TkKutn0TmEzkh/ZTE/MsLFJ5oDD8SEvWRtwYU4AvAyW/ze
	GZ6XOqyX4f3lLCeRqqsL5jLIzQjCPzAE+x7MgKSzEUnOYdvd16AECO32I6WXtl0lMsuV6XXOBkI
	PVUoFfKByJazL52PMDVM9HS9aoI7UPHb52FkWu7iK7iP32aIqGk=
X-Received: by 2002:a05:600c:6215:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bc27b66898mr59300755e9.18.1796997535419;
        Fri, 11 Dec 2026 05:58:55 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:55 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 8/9] ARM: dts: sigmastar: v7: Add sizes and ranges to sram
Date: Fri, 11 Dec 2026 14:58:36 +0100
Message-ID: <20261211135837.1216279-9-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055857_596680_CE497A02 
X-CRM114-Status: GOOD (  10.75  )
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

From: Daniel Palmer <daniel@0x0f.com>

Add some missing properties to the SRAM node to make the dt
validation happy.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-v7.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
index db661e189eec4..e50e4000d1eec 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
@@ -187,6 +187,9 @@ pm_uart: serial@221000 {
 		imi: sram@a0000000 {
 			compatible = "mmio-sram";
 			reg = <0xa0000000 0x10000>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			ranges = <0 0xa0000000 0x10000>;
 		};
 	};
 };
-- 
2.53.0


