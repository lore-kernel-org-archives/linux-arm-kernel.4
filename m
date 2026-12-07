Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B12606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w3gUkIIl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B3Tmnenj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lNdowUjq5OzhLZU4n1yL5cb0Vv0Dtm7LMIdnTaD8frM=; b=w3gUkIIlbto2/OAAErOki+0jDA
	303vgN/71XedS+HPQ6TiyovPGG8eFimpBv5hRRDb0AbUxBHMB1z4iyPGivdqIDYMeKMtkZsCbOVMW
	6kxfy15bvq4xwGgY9mUVvNUtB67UYVDxLsuRumKsmDW3pGKR91kDrpOXQ9C0lRZ5la85FszZGbswe
	tUlkdBZ1tLBjsyhdBhWOnFMvJw6R1c6T8iZvqk0PnkupWbacajmEG/2z8b5k61baZH2m9yjpi80/e
	Bvi4FLtGUN6wR0UeRhjmlxfy7taWoMxanrYZ7Rx/TGRZbh6v6u89tfa6lcVKq4EGENt1iVk/rAWNd
	udD4YZLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXUC-00000005WqC-19Bx;
	Mon, 07 Dec 2026 12:06:28 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXU9-00000005Wov-2Iyf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:06:27 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso37016905e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645182; x=1797249982; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lNdowUjq5OzhLZU4n1yL5cb0Vv0Dtm7LMIdnTaD8frM=;
        b=B3Tmnenj5jTvXY0AHPNz7gJMhSPnZesRZDk1sAjlrAQ2tcYCrNoeGPBV5BT2N3jpUD
         T8fh9auGt60x3lAsEV27Zh1a8rOxnJzwzZ0d19gwXzSjtOXUn+0NPUZPmNLGNbQWivAm
         EQfJBIioiaYhJ2BRmreb4oMkHuIlMnr9K+P5zU9KSb3VIUWREUekGpYFscdGtSd3FsyD
         dWROAK/mXZnb4b8Ylfj0IFOXSRtZ7KiJm14Ma44fGXs48gUV8KSlSEwA2SqIBq1AJZ7j
         PhJjeqkjAhBXoGCMNzLgCvTnJpWvAIX4Fp/X5eopC5Gijb5vkCEr+bUJZouQkPYKjR+1
         AeBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645182; x=1797249982;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lNdowUjq5OzhLZU4n1yL5cb0Vv0Dtm7LMIdnTaD8frM=;
        b=QjMQU0DU/BJzQ5xWULFaFx1wi56DadqO1XBzIy4lv/XC48zCExTCDX6UlhYEMPIHBB
         M8ggJaZapMQnrL4DyxiRMdhjVrTJp42Wx0H5B58FDcIFNpZE7MdB1eObkyj4xXpLv4O6
         BY2DDRxxmaz9xt8D9jpAcsLkufHLyyHfSLu/XLreTAP2/ZJN1m+bBjka/BdoT/Pc59oA
         mZtIuJw+AdUjPv2wWn7gf6gTHPs1u6q7HwiBoUHzcAHz5Ma+a81RWtmnlxgUop722tsY
         n1NuoXaUKoD32Y06ea+58DEQEKdt3WwodlZ6ZZAQlfczvtFUT7K83PUth0oNvci778QF
         3MPw==
X-Forwarded-Encrypted: i=1; AL+hErHPpDo4KSK9v3blmuhu7W2YyyjV+1O8DgYaH8nQPH8z6Dc80/3fBT9BSvxthzzMKX2OLzV6+ybN64A5OPst3PGD@lists.infradead.org
X-Gm-Message-State: APuU4Z8XLA0fx83VnovQnooX1SVVGNftm1Tf0tfPwH44BWt6V3NutfD0
	Y1iIqwMqULl1f2XreYXFUWMzm/SR0nKnOtEuTFtORkxV4a0QWsodh/hH
X-Gm-Gg: AZFdTZcGYrT+iyjYtm1futs0BCGHU8ffLuW0GaGTr0aD2hE4hoH60Ie/+n0ea4lqVU9
	8hIU9BRkGCFi5bHWSQXDG1x6IrtkB+MLNtWsF/Qp0VDtU6JtpMpF3uuCb8IuE8ezx976qwPlyGQ
	RwtpJynIolfZXIWBgqdAIXWN39sLkLFi8/O0eC9grnC8sHXDAPnyT6xhv4dWCG/diZiic12WHhI
	VUGcouVBz99dG+BA7LjEv3mKBRVEj/75Jl1BKhNxmbImozB8VxRPWeZzcYESOXPnXmAm6d6ZVNm
	eBqH5DZ6eiM3+Dt/BfCr1CPgIQ1pPyIuoc7UDnH1Fo9j/7y5/kN+AnYbfNSu6Bjt4doWoo9hda1
	kyJYftDReqA2T9McaDpKWavoOATjmYe2mtk9iGFOYMDTVxhHZIHygVaydIcDMWJepDVJphaA57Q
	5WjWCSSYIoQXcGrceY2fSpF8zxcwf2mGMfmoNyyoONF4ZKCiSsG+r84R6S4W+p4JfEdyd6pKtbc
	791RIJqZk9BKbflRj0YN1z4Bq3NKEiHcCu07zlDwW7y05pkVPhW8X23yevnIeUF8Q/V53k8VUqR
	E5t/rTgSmJGZmGA1atE+oHy2WLjTnvfx5A6JNGXCRAYoCVzmKsZU/G+1zG0hMP6MnKycKWKeu5h
	qilGQVRphIaJiWkx8MzeVvlQJezc2
X-Received: by 2002:a05:600c:4e52:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bbeb8512bemr220204205e9.3.1796645182066;
        Mon, 07 Dec 2026 04:06:22 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm413161715e9.3.2026.12.07.04.06.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:06:21 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Subject: [PATCH v2 0/3] arm64: dts: Add Verdin iMX8M Plus display overlays
Date: Mon, 07 Dec 2026 13:06:16 +0100
Message-Id: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADihFmsC/42NQQqDMBBFryJZd0qMYk1X3qO4CMlYB5pEkhIU8
 e6dCt13+f6H93aRMRFmca92kbBQphgY1KUSdjbhiUCOWSipOqllAwWTowDk194vEGIAazwmA5G
 fl9kyJDRuA6u7Vk7OqrpvBNuWhBOtZ+kxMs+U3zFtZ7jU3/XXuP3dKDVIvqTtGqu0bqeBlcbhe
 rXRi/E4jg+mvetz4AAAAA==
X-Change-ID: 20260903-verdin-imx8mp-non-camera-overlays-ready-c9640fdc2183
To: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040625_621378_D74432EA 
X-CRM114-Status: GOOD (  10.25  )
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

This series adds device tree overlays for display accessories on the
Toradex Verdin iMX8M Plus SoM, matching the overlays merged for the
Verdin iMX8M Mini:
- DSI-to-HDMI adapter based on the Lontium LT8912B bridge
- Toradex Capacitive Touch Display 7" and 10.1" DSI

The Makefile entries build the standalone overlays as DTBOs and add
ready-to-use composed DTBs for selected carrier board and accessory
combinations.

The 10.1" DSI display shows an unstable image since commit
4af021a97773 ("drm: bridge: ti-sn65dsi83: Remove NO_HFP and NO_HBP
mode flags for LVDS stability"). With that commit reverted, the overlay
works as is. The revert is posted at:
https://lore.kernel.org/r/20261204-sn65dsi83-revert-v1-1-8c20f86fa254@toradex.com

Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
Changes in v2:
- Rename the overlays to the same tdx-panel-cap-touch-* scheme as
  applied for the Verdin iMX8M Mini and SMARC iMX8M Plus
- Drop the NAU8822 BTL patch, replaced by the shared imx-tdx-nau8822-btl
  overlay:
  https://lore.kernel.org/r/20261022-imx-nau8822-btl-v2-0-b4221ed43650@toradex.com
- 10.1" DSI: correct the timing comment, the timing is unchanged
- Describe the 7" and 10.1" DSI display backlights in the overlays,
  without the module-level backlight node and its enable GPIO on
  SODIMM 46, which the Verdin DSI Display Adapter does not connect
- Rebase onto imx/dt64
- Link to v1: https://lore.kernel.org/r/20260907-verdin-imx8mp-non-camera-overlays-ready-v1-0-ca0c63c2994f@toradex.com

---
Ernest Van Hoecke (3):
      arm64: dts: imx8mp-verdin: Add DSI to HDMI adapter overlay
      arm64: dts: imx8mp-verdin: Add Toradex Capacitive Touch Display 10.1" DSI
      arm64: dts: imx8mp-verdin: Add Toradex Capacitive Touch Display 7" DSI

 arch/arm64/boot/dts/freescale/Makefile             |  24 ++++
 .../dts/freescale/imx8mp-verdin-dsi-to-hdmi.dtso   | 102 ++++++++++++++++
 ...x8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso | 133 ++++++++++++++++++++
 ...mx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtso | 134 +++++++++++++++++++++
 4 files changed, 393 insertions(+)
---
base-commit: f6962059b46e1d39e868407306a18b44170c2267
change-id: 20260903-verdin-imx8mp-non-camera-overlays-ready-c9640fdc2183

Best regards,
--  
Ernest Van Hoecke <ernest.vanhoecke@toradex.com>


