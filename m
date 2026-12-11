Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B93606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OIfoB2PD;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P6qQqESl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uIbJxhhBNJpNwTAbfB0XsGYCfu4cRHW/5gjLfrUz6/k=; b=OIfoB2PD6oZcEsM6UIV35BGMqY
	Oic85DRE4aOtRuBh62b6b5JEwM8Ah1fsUTSKa8A+MTlYwHXhCYyQvxSTIsX43W9FSV5Od9kdKixwD
	jMr3x+w3lNmwt0bxZBKuJNwQrAeBHnZSsQ4H21EXlAHa1QS5eELTblZ7Uz7XWW/3On7oWsPVTyxVJ
	v3cnPFwZAv3rtqQGceOhhulXxTPEn+4HrX0zvFhZe9cWwK6RkzKy6cfnGZbhW7ShrJMd5+CN0hMou
	yemkNn3iLahQLAnXdOC6tCB/aAEbkmVBF2y1H/CZ113tKx+DBPVLSd7ds8rpQjObzhFXdUV2j4ddA
	rDAv2OMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvDX-0000000HYwH-2sKU;
	Fri, 11 Dec 2026 07:38:59 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvDT-0000000HYvU-3yud
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:38:58 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f037bc348dso4799085ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796974735; x=1797579535; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uIbJxhhBNJpNwTAbfB0XsGYCfu4cRHW/5gjLfrUz6/k=;
        b=P6qQqESlvz/1vx7sX+Pj8+VBaWbhtX4WM5PLl3Kr8WQgeVLQxbO1msxad3LAFJsLzm
         0j79/tmW+hsrUJljnl8HYsRCw5i9j3upARdtUC+m4v3vfd1YF5+EJr3/XS79ouWjdkSb
         SViptm2OcihccU8DXuoJjEtQLsXp2uGEoQ5wQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974735; x=1797579535;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uIbJxhhBNJpNwTAbfB0XsGYCfu4cRHW/5gjLfrUz6/k=;
        b=L60p4yzYkQlohuKyHoyjES1lEMs3ZFsLXZlHwC4pFkbjbdHgDTt33EcODOYUf9MCUt
         9Ujn0qReTBC671j098j1QDPJGLcqi6iRBSCgc03iCVHGjO070YuwEa9ey8sQviypsZmU
         KXVcfePbNdTKmbZwlb+U7SFb3Y3GekD97c0DtJV4W/O279C0Ha12vmxbksXR+AtUTV/f
         pgWmDMGysA/jBKiXCkcOgR9BZkyGr7MvC1meqplsvhCqPZMO1rf+ZgLbOmBT0GUJ1G6g
         xFRr793Xi0pvWMuFys7McLmObOSszO2Q1K1GHFwyhoa142cG4b3w+tvEjz6X7Hi6grM8
         revQ==
X-Forwarded-Encrypted: i=1; AL+hErFx3G0jg/1Lpnzzq+zLUtcNe3aX2tTDsXykX7Jdl8CaEXSGRk3X23UEwMACIAP5j1HdYBZb+q1QS28CsIHhHPiI@lists.infradead.org
X-Gm-Message-State: AB4q+uFpBcyoIz1+vHTTdjHegkXNYAZDZ8D//fv0EmsUGVg7cAPsmYc6
	fxEGbiX79YRiMjgMYDDIkkCmfLt/CuY/rtLxIvJwi/TGPOfrgHel1RZyUZZDCrrZYA==
X-Gm-Gg: AZFdTZfY23babiaxYiiisQO4zk9dBRWs2EsAslh3ySJEFuu6KQ//860rln2icDoy4iz
	FRBqo25z4emFL+GZKl/92t396tQdFhkS0kSpdKx4fQ90dq8IYDSs/nzRe7e2hdyEytUXrG2owVC
	MKOX9XW+iw/vRORpcqAc03CWk1oljPC+Xe4iBOIBZLoudErAkpWqaNV30mz48HgDGAyQlVo5BMz
	5UeQK50vlZnYHXBUEG8OIHK7TeHrLZgRsyqA2ziUHUiAG/6AzK/llJH9YvOHqiNeRbF0WVVr8ow
	Fm+VJIWvAVZOLfaNtWllHueIn/9CU26RsiMCqhON+xiw5gdBFMyETo8Cbom3KrZOVhq0ZlX4I4y
	qcyeaNZD3oUVgbAOVFcljdcqKzg7zq39e4HazdvSblS+k949kIaX7JG5MNAHq5B06M5AcsGYTlp
	KbFxtTw9YWlwEFUZFTPcs+q9VC+kzlbW9RUFc/cu2whRfbOJugfC8s7tCrlhfOnY4K2YIk33+9p
	yUtDk2SFQSze1JgeCR4nMNtXgLHgFD9UYkaqM2GnC4pDiqpaG1tpBk8K/xhQku3Zn+SWo5LSK6E
	ESYpaQ5wkONe7AvavfsOkCAHd09xf8Mrx60vcxBnz9/cQ3+X8nGpuufm1d02wVFxtARXhO6QPrv
	Chw==
X-Received: by 2002:a17:903:1ac6:b0:2f0:60c4:9d1c with SMTP id d9443c01a7336-2f47bb206f0mr19930935ad.50.1796974734682;
        Thu, 10 Dec 2026 23:38:54 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:71d2:95:b758:2c1])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f47d97710fsm10792745ad.20.2026.12.10.23.38.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:38:54 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH] arm64: dts: amlogic: meson-libretech-cottonwood: Fix GL3510 USB hub nodes
Date: Fri, 11 Dec 2026 15:38:48 +0800
Message-ID: <20261211073849.1659289-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_233856_025015_CAD68BF5 
X-CRM114-Status: GOOD (  16.42  )
X-Spam-Score: -2.9 (--)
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

The Libre Computer Cottonwood boards (AML-A311D-CC Alta and
AML-S905D3-CC Solitude) use a Genesys Logic GL3510 dual-speed USB 3.1
Gen 1 hub connected to the Amlogic G12B/SM1 DWC3 host controller's
USB 2.0 host port (USBHOST_A, usb2-phy0) and USB 3.0 port (usb3-phy0).

Under an xHCI host controller, USB device child nodes are indexed by
the controller's hardware port numbers (1..MaxPorts per the xHCI
specification), rather than the logical port numbers of the separate
USB 2.0 and USB 3.0 root hubs. On Amlogic G12B/SM1, the Synopsys DWC3
xHCI controller exposes two USB 2.0 root hub ports (raw ports 1 and 2,
with port 2 being the OTG port) followed by one USB 3.0 root hub port
(raw port 3).

Currently meson-libretech-cottonwood.dtsi only defines a single hub@1
node with compatible = "usb5e3,626" (the GL3510 USB 3.0 hub PID) and no
peer-hub property, placing the USB 3.0 compatible on USB 2.0 port 1
instead of the USB 2.0 compatible ("usb5e3,610") and omitting the USB
3.0 peer node on port 3. As a result, the USB 2.0 hub (05e3:0610) on
raw port 1 matched the "usb5e3,626" node while the USB 3.0 hub
(05e3:0626) on raw port 3 had no device tree node or peer-hub linkage,
though power and reset still worked because both compatibles share the
same onboard_usb_dev configuration.

Split the hub description into paired hub_2_0 (hub@1, "usb5e3,610") and
hub_3_0 (hub@3, "usb5e3,626") nodes linked via peer-hub, with the
shared reset-gpios and vdd-supply described on both peers.

Verified on Libre Computer AML-S905D3-CC (Solitude) hardware via xHCI
debugfs registers: HCSPARAMS1 = 0x03000140 (3 ports), USB 2.0
EXTCAP_PORTINFO = 0x00180201 (offset 1, count 2), USB 3.0
EXTCAP_PORTINFO = 0x00000103 (offset 3, count 1), with the GL3510 hubs
active on port01 (High-Speed) and port03 (SuperSpeed).

This issue was flagged during an audit of USB device tree nodes by an
AI coding agent (Antigravity). The patch and commit message were drafted
by the agent and verified against the schematic and Solitude hardware.

Fixes: a702d4f01678 ("arm64: dts: amlogic: add libretech cottonwood support")
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---

I got to use the Solitude board I got at Embedded Recipes this year.
---
 .../dts/amlogic/meson-libretech-cottonwood.dtsi     | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi b/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
index cb8b0f98beb4..9af32d58862c 100644
--- a/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
@@ -369,9 +369,18 @@ &dwc3 {
 	#address-cells = <1>;
 	#size-cells = <0>;
 
-	hub: hub@1 {
-		compatible = "usb5e3,626";
+	hub_2_0: hub@1 {
+		compatible = "usb5e3,610";
 		reg = <1>;
+		peer-hub = <&hub_3_0>;
+		reset-gpios = <&gpio GPIOC_7 (GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN)>;
+		vdd-supply = <&vcc_5v>;
+	};
+
+	hub_3_0: hub@3 {
+		compatible = "usb5e3,626";
+		reg = <3>;
+		peer-hub = <&hub_2_0>;
 		reset-gpios = <&gpio GPIOC_7 (GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN)>;
 		vdd-supply = <&vcc_5v>;
 	};
-- 
2.56.1.987.g2ec0ab4260-goog


