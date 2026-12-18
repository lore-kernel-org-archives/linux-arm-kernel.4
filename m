Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2D4606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p4zUmT7T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsCgPX/g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UPE7KbInjUo1cJauyFH9j44D9EVgrUBKZZnH3O5cS5g=; b=p4zUmT7TnMxrG6
	FfMK7Xl5pMWv2dix2FJ95nAd0rKMmVnhnzMuhdhCtWEQ91zdG8aHors1ZoA7XBcHCAsgsrJV9OLGS
	hM/Jg8ZppllXJaUkTtSgq2LBmIHK46/bULewWUK+lZbDIkhwjhxi7o17kSTf/RWqfDiJw+inCoBSb
	X69cepjx85CVl3Rt9Lyp/PrumA7gHxI2+6n+ToJS5Yoa89HNwhqEA50oa9XDLGp74zzjYLmZGoqFw
	q6Mp0qHY8OyHaVNvfLn1HFS+x9+3B+6+6tMb8uD3i2CILSxXsYPKYrAGLzcq0Bd5apjRzpscBw+lc
	aS9CHrPoZjMjYAJjjcFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYWW-00000002hWl-32bS;
	Fri, 18 Dec 2026 14:01:28 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYWL-00000002hSB-21xK
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:01:18 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-3282db206d3so4888364eec.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602476; x=1798207276; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UPE7KbInjUo1cJauyFH9j44D9EVgrUBKZZnH3O5cS5g=;
        b=FsCgPX/gFFhC4I+sBE6liIcchXyQBuwm7VBdSyWKEZEwBAmeOF86q+/g2Kqn7UDX55
         oUSgmvQ1qf14nEpSnv8REpiBVYRs9RXNNNSx8+TMcWsXPQnEg3cYk2ush9dpsUKRwiCD
         4tn5MORQtT155WOL42+L4gM/NbbKfOqeIHvn3X41QcJba/Y6j6FNlxBy9HmCShvC6QQw
         UdO2jPsQnK/RDTxqguMHAXsKUTUDUJcP+PARBaVpXYARUDpRCUWWI3XpmpOIDoY/iDP5
         oAuH7J6PAr5xEb8IcHoAiSDYdefQKFt7t0FLN+IEEWk+x6/kaOV1zg0okz/dg4KCEHte
         00RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602476; x=1798207276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UPE7KbInjUo1cJauyFH9j44D9EVgrUBKZZnH3O5cS5g=;
        b=WW+a/tV9dqaw1mLVKpIWjb5B2BT3UiOBpI3IQgxIyeuHtC//nR5eQ0rDr38WqDiDWo
         RuFfvEb6+B0ZavSzMPSg6vkyumN5Ehm+/xHFEpOH9rOUJd45kR3+/64B3FwCMDFua4m5
         w378ISeormtkgIVPkbHZ0HP77uRriPlffo2/A3bzgX3VMyYnaZJF1RMta+n8NM4meIaN
         AIfN264P32vYWTW+DJYdIB78YVebnn9HRCQhd8e/9a676vv7uiEoipW8UPov25yQFT1j
         dpqg2o/cAOwESRpQZnlsZKZzVHO71TdWacW49G3pS6dKerCJmi9agQgtNxiRzQMuw7+Q
         /aWQ==
X-Forwarded-Encrypted: i=1; AL+hErEZOVKHpM73SuypQzTiJAVvnZ+6NMWNvKtBHMcnsAJZjeUsIFXK6Cv/2NdDtUsxP3q3vEn97z6kj3V5rZ7T2/Tw@lists.infradead.org
X-Gm-Message-State: AB4q+uEvTpBy4Sm5XrukRiLhmjg4LwOUpMJPyER2+AFCXxR/ufIZ5+wJ
	0f3ge/CfTym9Y8NVlXbGLOEjxeVHkvchxs9u6Z4ZgBTSKGPRTLRNyAoU
X-Gm-Gg: AZFdTZeh/OTe7VQQGb7If/mpHKVt9KsJL0TBiVNHGQUmXmFuNbfgFEwgntBrjxwwc55
	JT7TAv2Nfg5UP4tr6Uebk8bkDdZ9dlDtbUlqrS2pO1c3PHQTQ7dZsAhnfdfjf8WvI53B08hmYEI
	Jx3iHN2/iYmdbyP9fDiUYx9cEvEhf5U0GLAWczaXrV3zmDOGFudsx0IvosXzy8zb7ntjPuutQWk
	eW30NV4vSmziIZ1AIhed9xX5yNgNTfdLAEbf+DkWWmK0LaQ/rsL6wkG31qayVr0LvUveZ8YPyvr
	iKRc+earOOPx84riJlWVq51nRwD/bmwW2ct0MKRSoiCn0MqTtRaUDVArB/y+lzdPw1iJOMc/ay/
	QnJ0EChwUoLgkRp5oG1PjBZ+1LS8cTad10bNVGckjZXhbwCB4I8FacFVdBkt4yG85R1deyFnrqs
	ZcuNxxJpkmU3d1rhCn8Ap6oQeJMiXyb2A5zs/IcuutjsEmQSFlzCvLeNQJm9Ua+C9TZpBKZXYD1
	Yd6Vs2o1Lz1FIiwfaTiRttPriwGeuD5AbzfGofjFyOXr9YY+uXMIQ+mqhqC6yjWrgV8mBpy6ikw
	P3+YHjnMksm+0qkbrxz38iEvPtZG/XwwTWu8fzRIBAN0KKwrur9ZCD2mcOdSUqUR2D5nyiFxLmr
	NRmR0DuvL8TQzXSP00GzQ3BxGSnWkjrxUiXesXzMe/i53
X-Received: by 2002:a05:7300:a2c5:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38a725f2b25mr6978600eec.19.1797602476373;
        Fri, 18 Dec 2026 06:01:16 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a801:4013:6475:f87e:217f:a218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm32284403eec.1.2026.12.18.06.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:01:15 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	alexander.stein@ew.tq-group.com,
	maudspierings@gocontroll.com,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 4/4] arm64: dts: imx8mp-tx8p: Target existing Moduline display endpoints
Date: Fri, 18 Dec 2026 11:00:54 -0300
Message-ID: <20261218140054.34765-4-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218140054.34765-1-festevam@gmail.com>
References: <20261218140054.34765-1-festevam@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_060117_528970_DF6423B4 
X-CRM114-Status: GOOD (  10.28  )
X-Spam-Score: -0.9 (/)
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

Both Moduline display overlays repeat port@1 without its reg
property. DTC reports unit_address_vs_reg when compiling the
overlays with W=1:

Warning (unit_address_vs_reg): /fragment@4/overlay/ports/port@1: node
has a unit name, but no reg or ranges property

Target the existing LDB and DSI endpoints directly and set the
panel-specific endpoint properties there.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 ...-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso | 10 +++-------
 ...-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso | 12 ++++--------
 2 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso
index 23e4bf64b28b..85d12f952b78 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso
@@ -84,14 +84,10 @@ &lvds_bridge {
 	/* IMX8MP_VIDEO_PLL1 = IMX8MP_CLK_MEDIA_DISP2_PIX * 2 * 7 */
 	assigned-clock-rates = <0>, <1054620000>;
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&panel_lvds_in>;
-			};
-		};
-	};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&panel_lvds_in>;
 };
 
 &usb_dwc3_1 {
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso
index 0b969c8c04db..ec3c2421c3ed 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso
@@ -144,13 +144,9 @@ &mipi_dsi {
 	samsung,burst-clock-frequency = <535000000>;
 	samsung,esc-clock-frequency = <12000000>;
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			mipi_dsi_out: endpoint {
-				data-lanes = <1 2 3 4>;
-				remote-endpoint = < &dsi_lvds_bridge_in>;
-			};
-		};
-	};
+&mipi_dsi_out {
+	data-lanes = <1 2 3 4>;
+	remote-endpoint = <&dsi_lvds_bridge_in>;
 };
-- 
2.43.0


