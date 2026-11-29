Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B97606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 07:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gDFP6v6l;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=WJQOilou
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gXml6NWKtz+O5KupH39/0iTiN7o2XelyyosnFgNWACQ=; b=gDFP6v6ltxH+C2
	nmm9QJrusbKlOpVE10vxXP0N7UlwXucbuiJFVR4M0kBQCSX+CRbOiM/ep7ZtUMRW+/18sT1IyXRo2
	zi+bgWMbktMj11bMwZKEl4cGZT5Y3GwFDa6L4L9zxM0KsAXoD7qvr0Gf7opm0tFtZ+So0lrEhv7oP
	/EYoCxS0Qp/uWGXRiLHSktV1rjk8WntVThdrsVy6xLInPLIqDDKrznfrdcHutHgV6Nx6H6QzoeYLr
	GWIBUMaHJswChegyPa0txpPrIhtBKdTL57kaQ2Y/AzzIQtfJ+/DLPCqcAIzCZhp0hUQMu/KR36brd
	aA2mUnhwPcR7DWQIBgBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZ7R-00000001dvb-256J;
	Sun, 29 Nov 2026 07:14:41 +0000
Received: from out162-62-58-211.mail.qq.com ([162.62.58.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZ76-00000001dg1-2yG3;
	Sun, 29 Nov 2026 07:14:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795936456; bh=gXml6NWKtz+O5KupH39/0iTiN7o2XelyyosnFgNWACQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WJQOilouR7+1j4LAA/JjQHBXciiU9obi8W7Sh7Lgy+GaM6KOrlBbw/fAThDAlAtZ5
	 //4eRqCnmXFFOEaFtjJ6LZLxXmunGPhMwVX2lRZ+XcPKiIzBg8pKGIFHGNkGh+JcDm
	 AjwFXM9s3i9JZAWPRrhJaAagc8a2rbin2ZrHlrNw=
Received: from radxa-dragon-q8b.lan ([2409:8a7c:822e:e151:387e:72f8:fd6d:7686])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 3839D4C8; Sun, 29 Nov 2026 15:14:03 +0800
X-QQ-mid: xmsmtpt1795936452t3q75q042
Message-ID: <tencent_6C8F4D1FC13C132AAC5E8C52495606EEB208@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoel/+IxxE5kHVn9mQzvPlJZdcFN2UVLb7ptpTP+b0WUS9sv+C3Df
	 3YAEApEaED8VeCnz9d+P+LZjQeKo+h+nl/M0uekomL4Cp2BoSIH/4UJ1BftiSqbo7DznyuhJIHA/
	 cSLKlvwLx4NLnn55QFls5xye6AkF5J/aBfI2TBRuvoTs9QOgzE+sSuyRDvqsHFLn8LIsFzvAXz6A
	 xPh+gDLhpaLHSduX+vFotwxFpd02a9FdU+bLFcKWGXAm1oNFbKAHiznF589bT/bkRJc/MZjjiuVQ
	 NmmO2J+14qvEr27dr/5G1tapbsMrhovGl+J8j+iZGMtRbpKQe1qqeuBp1W7omO37Av9rNlbnTKu7
	 MGfRtoTDSZR0L8OC9U4w9Szsm942PL4Dfl68ix2nMhl/TPvS1FwG1VJOJVw84FPzd80jdu51MkBQ
	 +ESDxOyHmLAb8WybRTqiXVJa7AQ7H40sCV65RTV4Udi5hL4VE7JhvZ02kSIbT1OyANl05JMeX9YR
	 IivlOMAtI+Dx8jER4v6fR/GLoZH6W5WFs2SO6nW7IibgdCkae6qRdarPEvbxU37+d2tb/oV9vSKd
	 kWMGXjm5bu/kcTHMBBs9SSHWVtHqA2Npl9VCBgZfgzKX4C+biyS9pkkHVtRnZw5rmUwTemwtAyaW
	 RwxkrlHzwqzJUJJQ1XEqHHEwXstJ44uDOTvHe+Ikut9FMRH9gICkkOu803dVDtJ9ptiBagX54aja
	 uTc/rwMDIBhcOnIwUdS7LTiH4GlX4Qau9Mlv3FIjmGYXs7qj6gEIiGoz8ohTQx06JvMwq491xSQm
	 9MQdlWUcbB02OCyrh4XrLMXYkjNDH4SLe6gR68gTpibVs304JpF1rTgUItRn1b9doHMzzJnoWHEO
	 rF/ldegDn/316RxcF0XtrDqnjQHdnqXXBW8TA6Fao/IYGRKDj+sCqKiCUIS8EH8pnyP8O9Gc2cV9
	 I0qRrKUMPdlzd2aSuDoAQJ573uHs2MLRNr+nIUAHfCMp4qNfnMWGCpVcvWzxm1pfY7HoIiN204lj
	 F8C8AfNAmTq3e9iWd4UYKFGLO9RTpT9ldBvLJ9lFuCenvbz+6+uEQWGLc+r48R9Mfit6Vi5g==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Abduwaris Nurmemet <daabu@qq.com>
To: linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: rockchip: fix SDIO WiFi on the Sakura Pi RK3308B
Date: Sun, 29 Nov 2026 15:14:03 +0800
X-OQ-MSGID: <20261129071403.4890-4-daabu@qq.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129071403.4890-1-daabu@qq.com>
References: <20261129071403.4890-1-daabu@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_231421_289015_82D6C489 
X-CRM114-Status: GOOD (  10.43  )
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

The AP6255 (BCM43455) SDIO WiFi module is connected to I/O domain 4,
which is supplied with 1.8V on this board.  Without describing that,
the bus is left at 3.3V and either fails to enumerate (mmc2: error
-84) or only works at a very low clock.

Describe the 1.8V domain in the pinctrl node so the Rockchip pinctrl
driver programs it before the SDIO controller probes, and allow the
bus to run at 50 MHz.

Signed-off-by: Abduwaris Nurmemet <daabu@qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts b/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts
index 3473db0..e0c1c8e 100644
--- a/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts
@@ -135,6 +135,8 @@
 &pinctrl {
 	pinctrl-names = "default";
 	pinctrl-0 = <&rtc_32k>;
+	/* I/O domain 4 (SDIO) is supplied with 1.8V on this board */
+	io-1v8-domains = <0x10>;
 
 	bluetooth {
 		bt_reg_on: bt-reg-on {
@@ -193,6 +195,7 @@
 	non-removable;
 	no-mmc;
 	no-sd;
+	max-frequency = <50000000>;
 	status = "okay";
 
 	brcmf: wifi@1 {
-- 
2.47.3


