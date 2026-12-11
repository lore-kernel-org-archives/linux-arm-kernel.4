Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6397F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cJeHcbZy;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DcX3Z4XP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=; b=cJeHcbZySqACEH
	10RLxGWt4e6wK0kcSFdH0EMZvz1K2aMNm7cWjrRq1Les9dadKZFIsUn1vJjsBzSgW18l52rQm7CZx
	q98nFAfviOB0k4vpDwyrnYDh7nK2cszk2pRRo/x21F4ufScgqXzOSkwoG4XVxZO1kW3Qf0SF8QRtG
	O3uP5lIY/QaxG4vQBAHdedkaDW0kdDnGtr8smSiVwDlyfYY/MTHZCra9cdVwLsso7DnsrfqwQ4L+r
	K+5wABMG3jScjjfbSiT4sH17c1y+L05adV42P0LrHNKhrCjlcYW2o5PKSuiwbDW42VhMiyGKfwENA
	OICWdNZwcVaubVJ81hjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSc-0000000HatV-0qPz;
	Fri, 11 Dec 2026 07:54:34 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSM-0000000Hab4-2keN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:54:20 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso5144245e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975657; x=1797580457; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=DcX3Z4XPKgxOEt2cWqxHcjDalFhO++bJ2iohlKSIm+AmR8mLdVRtqpIliw0mhAWYEb
         ze9NFwVWCDuzOFpNgmo26RFUf+STGAOXEFoASlXVNeD2Ze8xPeecV24lOBACdtIJJmq5
         PImK67J7MaCu2O4EnQU9jk6vSxY28Cp80yUKOsLhTQpnS/21i1iqMbtv4ijym7pJR0EV
         dSoffY6MNbry5y+88Rdvfyd3OWRGIXU2ARwVIXXd1+tDgS8k/2IwW681eRZuWnnQ4erM
         eyXQY6IOsusoj1SYW2Vm3TbftLWPBXtpId0o3VEyYGfJ6ms7vf/SkUmeczJ1lMn7c30/
         h7aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975657; x=1797580457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=G07GPiGis84KG3dRlwUDr7hsmyZthCiz2PtAbLZ7d8EnqoHCKOBIEMMXhhA0DkKj6g
         2jAPPM4BRS2wJH+nTD2lyPUdv+3nUyJxNAnJMXAt9/zLVxLtmpvb0rKsZte+UT5PTEH6
         MJSWriICI5X479YPUAgvehtFuBZVXVe3cxg+3PE9ZzHwxzSxEYtJzn+4zxVfx8zzXe61
         yFkdiRhptYr+Alcag51LzRQtlXzLro9P45MF1tgeZcQoA+CFnbGO9+AcZMTqXS27rCLU
         nOms2uOX5/kfRWOwsE2IzZbAI9A/xbqLxo6G0LhOUMJ85uL3b1zYfzlboyFX9q5izaqE
         UZaw==
X-Gm-Message-State: APuU4Z/7RpS2cKoYEJByU2Ncflt7HceKtPsJ2Z57VQ1pyUMZHp6ew0az
	9XC6BPYFKZvi+hSh7UOzN7zCXpymSgitGyhlH11pzsLjIKX2i3svN1OCrQ6yyZ4RhZA=
X-Gm-Gg: AZFdTZdLGwKYzB/alZZ/41UueUx/TB60O1TL8w46I1W8eUF+UuauaczCd2KFk1r0H8e
	SWHQxFlC6n3gshqk1TMvRvytM694pZuO/816x3PRdbT/Gvn9Mx3kiz+Zu0Clk/jK8atSHmdsm1b
	vaF55sy9P2/iTGYOLNdvwpG17+aJjlxXZm7BF2qX//4p6j+tPZobkDzq+VdnK2kx/abvIoP6WJ/
	pRmBm17ibFemqDEuM5o5hhNfmKuc0KA5IJwYKKaB1nJPqeqCUOWnXA/0ahGZQJhhLeczgVnEo3R
	MHVYxmEFQ8VNV3S1Sd47sG39CCgOPRd93GZuqXOhBk6jQIM6/DnrdBTap55Hzu7JvVU9tAS8egc
	GAJpaaO8PMA+w4IPA06lW2VAhP1238E69f36iVmIYd8mZSXXmnyskEXhBzThrStUNzQ+JeRzEhU
	TXY4QTyaHWdYEQK/hZsIbasItkJZ/BCWxAJBj6Rw9bAS2fq/nWxhpcd1C49XMcKz0nVZMNm8P+P
	QesYV8JKeJoE7SH0Rb5FlkdPaV5JgMTk1tR6AGQqQVhdxXyCH2ywGMRqlVKguOQ552AVHKrqEBz
	Z7BW6eA2axf03YVH+ob9AJDfKkq8GrCFrbmwdOi5GikE2+2eLYv9dUjWg1hZNKuO1hl5+7+3mlY
	3BEZgtHtCMUOtlpMkT2qewMs5yPpelZ8=
X-Received: by 2002:a05:600d:2398:b0:4bc:1d21:f1ce with SMTP id 5b1f17b1804b1-4bc27a59149mr18522435e9.10.1796975656789;
        Thu, 10 Dec 2026 23:54:16 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:16 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:05 +0100
Subject: [PATCH v3 3/4] arm64: dts: amlogic: s7: add the peripherals clock
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-upstream-s7-clk-dt-v3-3-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_235418_703664_F7DD357E 
X-CRM114-Status: UNSURE (   7.93  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the peripherals clock controller of the Amlogic S7 SoC family.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 79bfa03ced9d..d692b77acd32 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -162,6 +162,40 @@ apb: bus@fe000000 {
 			#size-cells = <2>;
 			ranges = <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
 
+			clkc_periphs: clock-controller@0 {
+				compatible = "amlogic,s7-peripherals-clkc";
+				reg = <0x0 0x0 0x0 0x49c>;
+				#clock-cells = <1>;
+				clocks = <&clkc_pll CLKID_FCLK_DIV2>,
+					 <&clkc_pll CLKID_FCLK_DIV2P5>,
+					 <&clkc_pll CLKID_FCLK_DIV3>,
+					 <&clkc_pll CLKID_FCLK_DIV4>,
+					 <&clkc_pll CLKID_FCLK_DIV5>,
+					 <&clkc_pll CLKID_FCLK_DIV7>,
+					 <&clkc_pll CLKID_HIFI0_PLL>,
+					 <&clkc_pll CLKID_GP0_PLL>,
+					 <&clkc_pll CLKID_HIFI1_PLL>,
+					 <&scmi_clk CLKID_SCMI_GP1_PLL>,
+					 <&clkc_pll CLKID_HDMI_PLL>,
+					 <&clkc_pll CLKID_HDMI_PLL_PIX>,
+					 <&xtal>,
+					 <&scmi_clk CLKID_SCMI_ACLKM>;
+				clock-names = "fclk_div2",
+					      "fclk_div2p5",
+					      "fclk_div3",
+					      "fclk_div4",
+					      "fclk_div5",
+					      "fclk_div7",
+					      "hifi0_pll",
+					      "gp0_pll",
+					      "hifi1_pll",
+					      "gp1_pll",
+					      "hdmi_pll",
+					      "vid_pix",
+					      "xtal",
+					      "axi_frcpu";
+			};
+
 			clkc_pll: clock-controller@8000 {
 				compatible = "amlogic,s7-pll-clkc";
 				reg = <0x0 0x8000 0x0 0x1e8>;

-- 
2.56.1


