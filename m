Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250DF606A325
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VB2QmebF;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=6/qUH6Vt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4lhqCV5xivBDzIbGTmrdRAhTvczNojv9sI//qHGL/5A=; b=VB2QmebFiLTduv
	hnVRsNuOFMywQoJhvDdSDkbh74+7smP1ht2W8ZOUEHL2MAyIc6YeWCGhp2r+bcQZX1pU+k71xU7ds
	Q01/6BXUFrTFRcMobNRaDeghIRL4MLwlm74nP4XPllUtDm3Ac/6bfdE/HbLIGjX8g9ZW+vpnUcyqG
	xgHN4OD9vJZ/xYvCpPtgHxGXEtpvxgZHAOC+MRcxNcEn0hkEcfuuIJOLOB0Fus4wlRWiNhuy62rJi
	DqF8HtpREtXkJMjsz3pVYZUBm6xsUE2gloHAEVHSk+dzJ/Gpcb2KMbGOKjj9kMMN/6jpyS3e3l6uN
	EjeRZ2KvSwBks29FUc8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOhz-0000000DIaX-0JsF;
	Wed, 09 Dec 2026 20:56:15 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOhr-0000000DIWG-1Zuh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 20:56:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=4lhqCV5xivBDzIbGTmrdRAhTvczNojv9sI//qHGL/5A=; t=1796849767; x=1798059367; 
	b=6/qUH6Vtm8Ng4FDosOKoHvMdWRFQDb0s8tc7gqrvCIOLyfYYW9M8x8Evq+jljR/tZw5cJjAlKEq
	rEkjNEeWFmyfgnXDGK/l6lIAWDxP+EMQfRdP4J/73WIxfM6QRqhDzlbEc6fu4e08Zr5Pu+jwAMqEI
	76Y/BvaadgP2hj5zScU/FAVE+h0EtJBfX8l/dFEpovvKC20/6ML3G4T93RmParjaAf4UgX7oOeq4F
	uUIIBszvdemJfGH2M2cJ76qH7cr1za5uRzcz2UtXCVZQWwhDaM2QFcMmGog0KO0UjUsXTMIS9tR84
	bIKGEzAXOWIWezNrihbdb8S/M7mzM6RAjzvA==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 09 Dec 2026 21:53:51 +0100
Subject: [PATCH v3 5/5] ARM: dts: imx: kobo-clarahd: Use 32K clock for the
 timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-imx6-idlestop-v3-5-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
In-Reply-To: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
To: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawn.guo@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux@yoavmoshe.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=930; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=ZCMkkcv7W15uH/C2go8d7KjpE8/v8VYZpa3j7zYurCI=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGcA3ZQG0rg45sW/V3yukUd8NfathO1qx88WqO
 YqRicxnkNyJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxnANwAKCRCEYUX6QCjc
 8bmJD/9KVeOQi8LBgWxov0H0lgpP0e9xnmmS4bwwmkeJImJQcamQbpAUHRkysp9yaVtN/9U5fjN
 PwO3kv2q8BgJuibtN+4riN/pgIK2jo4KO8rus6T8qbd5Zho1+C9vu/rUAblcewnCUlnJUQZFUmj
 Mry5ilpOlROjviDXNkd84zsr8otrudrVqA6g0+aImSbTaYiB6KF8QGPtZWzTJi9qzTpnDGeXXzt
 TF9huTDkHWEliYVsK0j1Hfl2n6oKxmkF19qx9PTjSrs5XXcIkHI2fJbRQnUcosQe4AVOLAHNRc8
 qKTPB92daSkXoToWoOG28XL5MFJHj0NP2x8jYuF9LUZh7KmSPHqfEG9WJC9azKbr9TvpN3ir2lC
 LdUTbEj8kHeTu7lfkp/3GnQYqLSnkkVI4XDTfPH4udEPydkt3r1lN9rQ1TOrCM/J3x3guWPeVZ3
 mKrTqcMX5DKXXebTGk0pPmKje1Y5f2cmW7s8fGEJ4tvOa9kTBiIPJ8clf6JrlEywOC4q0Xhe9FY
 MZAQy9glOMzWeP0zPtpUxcDqgNwfC968W2B/SA118kIYUzeOtHdRpEDD7phh/N55nC2U7jqmnJp
 VTZ4JAgKNeXpPlRtgJUn2FRlvEWufg3RhkvuaSLpzd+w7G8vm5EIr+ZHZHbA/02TcxE8XSLH40f
 kPT6PSxhZ03Sixg==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_125607_429235_DB1E9EBA 
X-CRM114-Status: UNSURE (   8.08  )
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

To avoid depending on PLL infrastructure for timekeeping, use 32K clock
for the timer. Avoid changing the clock globally since other boards
might not profit from a slower clock in the same way.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts
index 1000ee8b807aa..8baa58f914b85 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts
@@ -46,6 +46,12 @@ &gpio_keys {
 	pinctrl-0 = <&pinctrl_gpio_keys>;
 };
 
+&gpt1 {
+	clock-names = "ipg", "32k";
+	clocks = <&clks IMX6SLL_CLK_GPT_BUS>,
+		 <&clks IMX6SLL_CLK_CKIL>;
+};
+
 &i2c1 {
 	pinctrl-names = "default","sleep";
 	pinctrl-0 = <&pinctrl_i2c1>;

-- 
2.47.3


