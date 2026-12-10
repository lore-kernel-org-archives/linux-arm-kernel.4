Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F75606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jgTGIN20;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=S1FMl149;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M7fPZW6o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=; b=jgTGIN20pATKjV
	gNNyKfggCnW8Ij3vYGylrMDafYxCbNPQ6H8qRgJbyJp9qogv/5YbP2mTVMM6vs78GebZ1Q2ua4Pck
	tqX6W8bOST7eh10ffH/0/yc3whA/cuSl2guEaWe02kzXpDzJXr9UoQ61iVVMN43myKNreMIOkLrMP
	xLfay5j3vA3OGQMfYJeO00YytJ/Ta+C+6xp9qx9nRAVEsyVih/U6gJnKh++E3dHFERuLpt7OhT3uZ
	yXKSkkzlZPryRF5XIeoYL39XDDgx/6YPBFpA8nPLI9J+9/IdMHtcIpCtiF8eIF/4Wn1fw2XKd59+m
	gHaZCUODuhs39KxyEQ3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbp-0000000FdSa-2x8h;
	Thu, 10 Dec 2026 14:59:01 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbj-0000000FdLO-0xXW
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 10 Dec 2026 14:58:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=; b=S1FMl1490RXums/KLOptVx8e0a
	wu0RZEz8NKPuDUpLrshugI+QZ1bj6SBu722exMx17JtSQyE6Vubnd9UsbRP5ZscxvO8duNeNLLmtP
	4SZOa063TLEVlwNmpKneMpcZydAe5zej0Wr5WHBnedxIX+Jv0bwFz2G2SXKPGT2D/hlNkseYxQaR/
	+n+o3/eNkWKBLWumJanrn/N2KlHSMVRhj2DWiGd0yBGp1egr0L1buKjIbUL4Az45C2mClougBa0H4
	sx5VBY1qg+0bzzHc8lgUvbYHdDkPtVMHf9X4b6PTMBXlcyP/aE8uvRAlcvNegwXb+6y85uw6wnDma
	oGUbnuCA==;
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbg-00000001mYw-1I8P
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:58:54 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so679591f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914730; x=1797519530; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=M7fPZW6oaEp1UNL+fnSCIHB0hlLEtcM5QvhAIlLQ+OoM6mnrZxp65POCK1u0VE0SpB
         0SOLO5axk01lAespCZiIPgdjFy7fa35qhupX/ym//RaNejq37YWwfKjDlmY2LM0TYTTP
         p00DzFmQF94Nh5pR3zmvQqkt7TnfK7FbpF6eDo5jURx/buvg41aJRUROlxI4naH9VEdQ
         KMM+5rx4CZMrH/9eb+47N3jnBH3ICuvYFm88ou/MRL5CrPakAyFrgSLVc8Z9wO1l2RGB
         yLF9c9AVBOCyfZV3j5prxQpEK4Gfr5rA8mI2OqbBU0dkmOtNUaQPbGWidv78rmwCAgDy
         S0iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914730; x=1797519530;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=r5pTmzhD9S9m10lRE0tMLlwJ73w4v8woZ2bnTIal81s7a2KVBpPHM6PZXC+dK3tT9f
         f9qWtQEVH31i0kdROYJcLeFI1StVVQ9v3pvoK6/YRDp7rYCg6otjX+FqRlNo+1SolR8x
         1rlZSQ5xFEyYl4XT4d3cTWQf5xUOfGiedzzF2yak5VG8qmfEtQA8C17uYckfUO9lU7cz
         +vg+2R2HkYsxacJoCoUQKMQglvXp7Kh+whRK974uEyohjNmm/Iuz2jZ84S3UJJgEnXhl
         K2HyQRM1wmk9q5tl8TH+F4tf0XW7CqLClSxDEOTPOyYSrKH0A+mkro0Mm/xnsIPm4t5r
         0a4g==
X-Gm-Message-State: AB4q+uHfFC4+H+vWg3dQdpl0mNIH9HH913ubl0d6A4akPUZBOdLOWy3t
	6ocd+GgdKQ9Jq1Gm+LJ1mE1BX6z+UlvaSS/1F8Ow0S/fJXI8WfrHGTw9FgOUsIastuMCRLT3OiC
	ozYMvcio=
X-Gm-Gg: AZFdTZeROFIL44fVuvP6jBFGihEUcHbrFay4UdJZ2lAi5EjSIzXvcMeOsmM0sDnEhgS
	pIWvNNxJu9vlSNP4jlvI+LljATBPGaITT7Men+bCaRX9eWwWIguY2NO7BYOcH+daVtzscZced/0
	/Q04PZKOfY/x8F7Ru4YYPoOjbn93XAH1rKr6OUwTvzxTXJVqeTqupm8ydd+xVMrQMvRlrZzN6dU
	Ra6QRqQrdX0Qdtc7LGSIFWBh1v7d8EByJW4D1NkEb96XlzNzk3F2tyZ5V/sAIqypo2SSf5WgFvn
	8UbBZmnGtaw55CsJUcgbMZFl3QL9L1f5bOPr9TQxeZrMsbAAZq5+zfoGQ3pP4G808qQU/Fi8Ozw
	/P+U1lFtubSBfJxnxOzBoYUMQRUMArLDhfWPpeL+ga8criDMnG6NJxlvtasGg3PNUicumqh1Oxw
	ic1uZQ4LQ5g2r7iTLp6rdudH75cvTEKgYrqb0sSa2iptb4CK+KI7nDhDAyWBaK3/YJjU0NPry+l
	SmKhCHPApcMxlj/KkdbDqcHzPem+liQg1JvfDyAStorZ3I4lno6Vs3FMOgVqDIhNH3Tbo5/Z4lp
	iUGZMkNSgn7vmlM+wxDQROi8gk37DHcx6t3oP2LeTSjkhupdMCR2REbAkVWiai0N1c1jzR9hDpj
	EjTrrY9ZFr2eKU1L87SqywL+V4BMs3eZAWRIo
X-Received: by 2002:a5d:5d0f:0:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4e04940be3dmr10978814f8f.39.1796914729943;
        Thu, 10 Dec 2026 06:58:49 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:49 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 15:58:39 +0100
Subject: [PATCH v2 3/3] arm64: dts: amlogic: s7: add the peripherals clock
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstream-s7-clk-dt-v2-3-1b6840d5905d@baylibre.com>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
In-Reply-To: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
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
X-CRM114-CacheID: sfid-20261210_145852_539619_22D1B29C 
X-CRM114-Status: UNSURE (   9.22  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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


