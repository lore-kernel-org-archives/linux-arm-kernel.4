Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A765606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 10:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CAhnv+wK;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=G8+mmN5+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J/8UWfm5L+0DEqlCkGwmbSkyoUKcg9PHO7LGihVbz8I=; b=CAhnv+wK/W3ybJ
	nyULmcnUIKAxJHokneXA1BcoiyagCzgRO7sLWMheULZt1coUSUmbydSg97kNwbUKe81Bn8zwAE2T+
	MzLXiz49u9IxnhUu7mTNufd1rOxFtSMz4dTskELo9y6XcQg+YPyCeUzsXF24nHMqmTaSG4dW7fbq5
	MzD470TsT/zwMwZGb40kgWrFgMLOVMGnKTtOh267qKwusdLfBJDzexHjScjNdNvqWS2x2mHAbp0bL
	codkG+GO2InO53GxmYIw+u7ZWswVwdv34NheaR7QxXl87FDdc/v/HDdWhOAOU3Kd55pIusReEj4Ah
	98puRxrASq4O/BKB09fA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjD1T-00000007BIj-0fTD;
	Thu, 31 Dec 2026 10:04:39 +0000
Received: from st-2004d-snip6-2.eps.apple.com ([2a01:b747:3001:201::2a] helo=outbound.st.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjD1B-00000007B1C-0gm3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 10:04:22 +0000
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPS id D4481180020E;
	Thu, 31 Dec 2026 10:04:18 +0000 (UTC)
X-ICL-RepId: 01a2cb8e-bc11-7dce-9d0c-46d2b4dbdde7
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798711460; x=1830247460; bh=J/8UWfm5L+0DEqlCkGwmbSkyoUKcg9PHO7LGihVbz8I=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=G8+mmN5+mtfM/49VAvrHxB+5/RJ5Xsde97nh0cJsLnndDRjPkJW/2ObAFEtQARZXr8Ecy+mu1D2VtnBpczNUbNa45BMPp8gKxiEsV5P0smDBZZ/CVrs8KJaIip8cUMZPrd8NpBLD8DQZdb1C8zVXX3l9pgaFJXKgtDKmMUHXSK2MpPwZ6atF+S4os7w+0ou3tGkDHQbybzn+f8Frpv4UqVHrLYIkUHSLObXGg+NBMS9/A+QiOpxbZNvFNaAJ/oqpHf0roUqjj1XiiExupU2xbw+aaQ2COcnAhtWlB+9tO0aySaINUvfYw9vRfMHaPndMlCWPo7u9/RtIAbJR42dY+g==
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPSA id 9B1001800200;
	Thu, 31 Dec 2026 10:04:14 +0000 (UTC)
From: Yating Zhou <tingsyscl@icloud.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yating Zhou <tingsyscl@icloud.com>
Subject: [PATCH 6/7] arm64: dts: hisilicon: hi3660-hikey960: add USB hub and HS switch
Date: Thu, 31 Dec 2026 02:03:12 -0800
Message-ID: <20261231100313.16933-7-tingsyscl@icloud.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231100313.16933-1-tingsyscl@icloud.com>
References: <20261231100313.16933-1-tingsyscl@icloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX0ntuQo500ZNb
 POEOnmspEOQ8Hh1OCNfzzZloeQc0QOy2WeFdccr9p+hl+ulEMpKnvM2/ww5RD2L9jN9um80mROm
 nojWVSYhyrnM7td/Ku5VfzMzVbA+qtA=
X-Authority-Info-Out: v=2.4 cv=UazE26SN c=1 sm=1 tr=0 ts=6b3628a3
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0u88_lx4zrEA:10 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22
 a=yT6sIdzOf0r-iBnXWO0s:22 a=v3ZZPjhaAAAA:8 a=i-FTMLlg2u8-AjkkGrYA:9
X-Proofpoint-GUID: N17KGa7lnnSbRe6V8Ax3Avx7GS42WRqM
X-Proofpoint-ORIG-GUID: N17KGa7lnnSbRe6V8Ax3Avx7GS42WRqM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX0FaU8Lx96+H7
 beT/1dtyvMka1D6bt7JYaJGNJYZc9pn1LeU6+jVG6urWvazyW/KgfLI5J5T3laDzcpZaS0UMsYG
 0OxKBRxmFT25JvOd66piIPQmgXgubE1hpTF3BPEwFs6HtsI88ECLvQEJ1jq9OmNgogcj9Lml5CH
 BLXJ5ceENQqxycsULd76NSCR91cZHEd253hB8i+JGc0IeiXLYQQT9uuAGAHI3aiTh2j9xIYJWQt
 CaiKsV58IljoZNMkGQ8NLCNq6IR0bHbE8mFO4ilPcDnSoMM2q/uQvjn0VFTLXHdf59BpqfcDB+x
 k0lrG6m0KWfG6IYCoKfB9X8Bvbh18mGyjC+Z12DKBYyNI3pLnAM7ztYCiVl73s=
X-JNJ: AAAAAAAB6pdv61cFskIwFRVFsWelmL1tdaOtQzskr/rIw/KxN75zc1svxSPQDzBdQRilqo
 gK41XT8Xiy+ctk16xxGibmPFMqKasaKC6m0plNuEH178MNkTrpWMP4PxMPdQzMcaRV6jus
 DhYxxtMxloeb15TQj04bZbsqOej7LsJ3Tq0B8XotW3TFTokZw102UADvaHuhB8wsVePHPU
 AaVLN4XJdcke3yWPWW0hEhK43VC8gx0MTH/rekjHPDy75TXF+P8H5RIPEo8C2BfnYvtvG+
 j7De6Fma21vlggRV/X41Nzbt8kcRtN4bnpAyQdm9kD+M1BjGMAETa9hYsa/BAXkZT8DKcq
 ux6wS7YoMlKHA6QTjVxUNlrDx0HjUlJu9Zc6m8J9PZKSMxV7MW+Xx4q9ECchXtjvGYPFxR
 sZmJj64uSdmw7xS3wosT8z6HEdwP6DiD8OohT6JOj/xYnRbUpJvY6qKNeXEW4mOYuiSSD9
 jRFzDZoNIsKVJ83X1N3a5wRhKJvTm3+MHokhFuOzY9Z/pSmvUkBGWPh1l2Jlnu8BvBPqmF
 SkxUe4Ggm0f5zDJBx1dEcB18IVk5Lxgyk1AuB5opvDr+M4IWeXy/0z9Pvo55ZnCoGhVtQt
 DLNHpEMozQXxncJwAPIWE2h19+KPHje8t4aoXxyCU1a6DI8S4JU2jFCQo8UzINP0hu0yVt
 om8We1PVfzX0cXuUuyQMlk7WZVP3PjhbWJkRY0D3ehzASm20RP6qCZ9OpjOhQKpZlmsjf+
 HP8Bs9gDu7DkY955JIVB1FkBZPkn4Gw9pMA/Zu2PFL6RfBFNaTIGAzvxje1FEcznRcyqRh
 1U1DyW2pnHZXpwY49R3ekrk/NHFtwHeImJt2cZo6g03ZlgkiTKZP68S0eEHnUFdfJ86IFi
 CMceKiHea/e1SyM/buPOpbcVCTCaBcszADe/zWaSePoWhkL+eyWH8nBpwg34kiDXZw
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_020421_285306_88FB67E8 
X-CRM114-Status: GOOD (  10.57  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the HiKey960 USB board circuitry per the HiKey960 rev A
schematics (sheets 17-18):

- Add regulator-typec-vbus (U1701, GPIO_202_VBUS_TYPEC) and wire it to
  rt1711h@4e vbus-supply.
- Add regulator-usb-hub-vdd (U1802 3.3V LDO, GPIO_046_HUB_VDD33_EN) and
  regulator-usb-hub-vdd12 (U1801 always-on 1.2V LDO), and describe the
  onboard Microchip USB5734 hub (hub@1 / hub@2) under &dwc3.
- Add usb-hs-switch (U1702 onsemi FSUSB30, GPIO_206_USBSW_SEL) between
  &dwc3 (port@0) and rt1711h connector port@0 (port@1).
- Drop the unused usb_con_ss / dwc3_ss endpoints, since the Type-C
  receptacle J1701 has no SuperSpeed pins wired (SoC SS lanes route
  directly to USB5734).

Signed-off-by: Yating Zhou <tingsyscl@icloud.com>
---
 .../boot/dts/hisilicon/hi3660-hikey960.dts    | 98 +++++++++++++++----
 1 file changed, 81 insertions(+), 17 deletions(-)

diff --git a/arch/arm64/boot/dts/hisilicon/hi3660-hikey960.dts b/arch/arm64/boot/dts/hisilicon/hi3660-hikey960.dts
index 27fb08d34..246ad404b 100644
--- a/arch/arm64/boot/dts/hisilicon/hi3660-hikey960.dts
+++ b/arch/arm64/boot/dts/hisilicon/hi3660-hikey960.dts
@@ -177,6 +177,62 @@ ldo16: LDO16 { /* SD VDD */
 		};
 	};
 
+	typec_vbus: regulator-typec-vbus {
+		compatible = "regulator-fixed";
+		regulator-name = "typec-vbus";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		/* GPIO_202_VBUS_TYPEC */
+		gpio = <&gpio25 2 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+	};
+
+	usb_hub_vdd: regulator-usb-hub-vdd {
+		compatible = "regulator-fixed";
+		regulator-name = "usb-hub-vdd";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		/* GPIO_046_HUB_VDD33_EN */
+		gpio = <&gpio5 6 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+	};
+
+	usb_hub_vdd12: regulator-usb-hub-vdd12 {
+		compatible = "regulator-fixed";
+		regulator-name = "usb-hub-vdd12";
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+		regulator-always-on;
+	};
+
+	usb-hs-switch {
+		compatible = "onnn,fsusb30", "gpio-usb-hs-switch";
+		/* GPIO_206_USBSW_SEL: 0 = Type-C (HSD1), 1 = USB5734 hub (HSD2) */
+		select-gpios = <&gpio25 6 GPIO_ACTIVE_HIGH>;
+		usb-role-switch;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb_hs_sw_common: endpoint {
+					remote-endpoint = <&dwc3_role_switch>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb_hs_sw_typec: endpoint {
+					remote-endpoint = <&usb_con_hs>;
+				};
+			};
+		};
+	};
+
 	wlan_en: wlan-en-1-8v {
 		compatible = "regulator-fixed";
 		regulator-name = "wlan-en-regulator";
@@ -535,6 +591,7 @@ rt1711h: rt1711h@4e {
 		interrupts = <3 IRQ_TYPE_LEVEL_LOW>;
 		pinctrl-names = "default";
 		pinctrl-0 = <&usb_cfg_func>;
+		vbus-supply = <&typec_vbus>;
 
 		usb_con: connector {
 			compatible = "usb-c-connector";
@@ -550,16 +607,12 @@ usb_con: connector {
 			ports {
 				#address-cells = <1>;
 				#size-cells = <0>;
+
 				port@0 {
 					reg = <0>;
+
 					usb_con_hs: endpoint {
-						remote-endpoint = <&dwc3_role_switch>;
-					};
-				};
-				port@1 {
-					reg = <1>;
-					usb_con_ss: endpoint {
-						remote-endpoint = <&dwc3_ss>;
+						remote-endpoint = <&usb_hs_sw_typec>;
 					};
 				};
 			};
@@ -665,6 +718,8 @@ wlcore: wlcore@2 {
 };
 
 &dwc3 { /* USB */
+	#address-cells = <1>;
+	#size-cells = <0>;
 	dr_mode = "otg";
 	maximum-speed = "super-speed";
 	phy_type = "utmi";
@@ -675,17 +730,26 @@ &dwc3 { /* USB */
 	snps,dis_enblslpm_quirk;
 	usb-role-switch;
 	role-switch-default-mode = "host";
-	port {
-		#address-cells = <1>;
-		#size-cells = <0>;
-		dwc3_role_switch: endpoint@0 {
-			reg = <0>;
-			remote-endpoint = <&usb_con_hs>;
-		};
 
-		dwc3_ss: endpoint@1 {
-			reg = <1>;
-			remote-endpoint = <&usb_con_ss>;
+	hub_2_0: hub@1 {
+		compatible = "usb424,2734";
+		reg = <1>;
+		peer-hub = <&hub_3_0>;
+		vdd-supply = <&usb_hub_vdd>;
+		vdd2-supply = <&usb_hub_vdd12>;
+	};
+
+	hub_3_0: hub@2 {
+		compatible = "usb424,5734";
+		reg = <2>;
+		peer-hub = <&hub_2_0>;
+		vdd-supply = <&usb_hub_vdd>;
+		vdd2-supply = <&usb_hub_vdd12>;
+	};
+
+	port {
+		dwc3_role_switch: endpoint {
+			remote-endpoint = <&usb_hs_sw_common>;
 		};
 	};
 };
-- 
2.47.3


