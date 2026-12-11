Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9AA606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=njnps9x6;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=SDssy7c4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oT+SO3Grz+RECdBuXMeHjoZOh0NFjKAG/FIwSfOLmiI=; b=njnps9x6MVDYgs
	y5QoESTSOAV+xYxhElJFyMJpyKZM9YfM+UtotvB5+0JAPo99jwpl7ybOAN5A8Hwr74UdF9qtSWeNH
	wAhVkB4DRulq4mNOxr8REXRDuCVMQNM3+rCktpWvRNPP5IOBgDSlTwvsemMrkgc9SIdF5JbAg9+eR
	KWhi5QEX2QuK75D7bmIg1gUmwK2lVe7H0bgfaitgWxbUUyuPavs+bNMEYCZjFL5cJEibWQVcX/tcy
	g0tSNUAK3sf0i2gVq1B9sCYBmPZBRZFnazcQRxyIZUBTbHlOP6yYc2GN9Zf3FtwizNF5Y9zuQfBcw
	tv+E3f9z2VhgjousH4uQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc17Y-00000000t2p-2JJ5;
	Fri, 11 Dec 2026 13:57:12 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc17W-00000000t1O-1L2v
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:57:11 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so9516375e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796997428; x=1797602228; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oT+SO3Grz+RECdBuXMeHjoZOh0NFjKAG/FIwSfOLmiI=;
        b=SDssy7c4rSkdjxiQyhuzVRs4D/Qx81Tg1r1xe94qV3fDw1ZaVJIWh0JKYgKTdjWtH1
         bN1r5aGepJIYsAOs6IeKhQj3yCEHvvwdbGXNCeTsYWK2w9VNPAKreVJkcb/EB5ZJysh9
         Lsp6jSysthFD1qtCMFHwsvTrrVWbcTcM01q+c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997428; x=1797602228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oT+SO3Grz+RECdBuXMeHjoZOh0NFjKAG/FIwSfOLmiI=;
        b=xwKp8dbhLFg7EcN5Jfj0MnjaxEo05y3uDfgvtDvdDdud4xUXEfOaj/HdUeQJZCtAJt
         SD/2+obdVPu9aH7PyDI0Dz/12hvDntpi/dX3h5WeARnelXC11x0pegip2msv9fn5Zu9w
         6K9RaknrEjo+jzpV3WwfIjnvBL+1hwAqpAkRJ6R4i3XDTnOefZpgxf6W3KnKjKfIOnq/
         dt59DGlGdJTBbwd/9RX/Loi06ZxnZj9eevJawAw1Ar1JFSNb11vx2m0L6WpET+T0WFKq
         O7awDleQQ1xsRBiLKs0Bzj8XtmE7xyKSIrzjQ2dD/GaHjEtktdSBJz6lcXJ8pEv7Qyku
         5dlA==
X-Forwarded-Encrypted: i=1; AL+hErGRUjldU8qYEdO8F6LfmboHmQ85WsBuf6zoxQhbilFU37UhSWsa8WIuSk6eYpbi6SG+gDlopbXoA9LGlbrfPilK@lists.infradead.org
X-Gm-Message-State: APuU4Z/nBgbWmlgfp2e04308JvSNuDFFR2P8lplyeHGBzs8Y6El+Uh4j
	Ka1zBPzDJ8f/YUTsniIQPQ3vcY1qTmKV2lvQphZyimlZs59iHGlalrTV/8Anf4OFQMw=
X-Gm-Gg: AZFdTZeSy1vXbdQrEHE6eBXOtWaJxw+2UvdpR4moVDhHHi5xlpgNkVrKAGNNHqb9YCN
	JyAqbj+bFRUvd+zp7HK77cCSAuJkjEu8iXx1/DX0BcQ8RyJ51EyCEb52XEWxRkHcDhmgo7lEXdm
	gmqQehPbNwC7YTKuDrKZh32QEA6NCiJlmBqw/mWvWhOlcC56NBzBGghu6n8XfL+0nXV0NdSmuIo
	mijumddC6z0cVMLqq2fNWGNylsd+co69yqQIW31UoVP8CUSgrX3ZX8CmFGSFpF3eF/wnizSA2pf
	lmpA4Yv1Q8AviVnwWwHrRMtW5DuPxTiJZdU6DKgxPzUbIqLr6uMyxQGTF6jTibrpASUKlhAwQ9e
	6PegE2L23QhSe6u/AfY7oHPglT3wh1DI6LqVMNXwDHHYUPxd/tLzLrzPNNwP+QgpdCNcm4zlCks
	vf2RQOsqfOMDYRisqZeuFfIk3/dTQBIxoUarMPS1HVVyFtGTfPkskjjrn1Xvd6nUlp6um9+6e06
	SLibD1BhmiUfltVPuLMAsludEDD5miJewS5MNNZiSi/IiM2gIj5FD2yCjrPDT16fXB/DBztKBd3
	Hvqe2iZ2y0ULZLuiH3tI3xt/RWFZggpmKpOebBEdahWpOCSyr96kQQIDoiK8ZEuGgJZbKV/+e3H
	vbieQnIym7y0tGvxPSvi3THGFAXPdZIg7o69CvQwhNg4z4fSdc9zQnLdNwLCY73p43zHqToQJ8q
	RVpXgpWbHTqvH+ZfBpXtYhE7SY9Q==
X-Received: by 2002:a05:600c:c104:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bc27a3d82fmr49533315e9.23.1796997428205;
        Fri, 11 Dec 2026 05:57:08 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm5867247f8f.33.2026.12.11.05.57.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:07 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity
Date: Fri, 11 Dec 2026 14:56:54 +0100
Message-ID: <20261211135659.1610084-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
References: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055710_373428_79618BB5 
X-CRM114-Status: GOOD (  12.36  )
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

The reset line of the panel is active low. Fix it.

Reported-by: Maxime Ripard <mripard@kernel.org>
Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v2:
- Drop the Fixes tag. The patch must not be applied without the
  driver fix

 arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
index 98dec3c42060..5e4c3f00412f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
@@ -96,7 +96,7 @@ panel@0 {
 		backlight = <&backlight>;
 		dvdd-supply = <&reg_3v3_dvdd>;
 		avdd-supply = <&reg_v3v3_avdd>;
-		reset-gpios = <&gpio4 29 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&gpio4 29 GPIO_ACTIVE_LOW>;
 
 		port {
 			panel_in: endpoint {
-- 
2.43.0


