Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC0F606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 21:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MGrfznlw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzg7YkiI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bBmqP69mry+lGbki19N79NWmhaQ/6EL+J2EA0Ie++Zo=; b=MGrfznlwBDdwje
	/gOYd0pacfFejJ0t+3/FuR7naoJuA4iScRQ4QUvZTNb4wndm5dozL/jsjom2H1GhFBtcCvwLKuXPZ
	mUbn1eLn9Xult9DVyaoKYDM0iIl67HKPHlD8FTTokkiZJViS9Q9KSTJWSwD77AbNIODhtbp991U0F
	BdJp4XzhDj6EtcyRZTym6jZbPTTtGk1ay5RPHBH/dYwCK71/6XPqE0wQIHHCMNXTXfc2KgwcqpVk/
	EeHkeCB8QG45OH8OskYWFlIYfJTj0Fikp75l2To8EPsD0KBCSkc83R2BfCpeRBFAFw1b4wrfdKbCn
	IekprLhDm5wkOx6pbBcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflIj-00000009GP9-2Icg;
	Mon, 21 Dec 2026 21:52:13 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflIg-00000009GNM-1gtg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 21:52:12 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1aefd1bf74aso141894c88.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 13:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889930; x=1798494730; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBmqP69mry+lGbki19N79NWmhaQ/6EL+J2EA0Ie++Zo=;
        b=vzg7YkiIyHoJWdhI00+XEkGfVcaxJKHYlqkk8uFRQL0yn1IPDO5GvAgOaYAWzWxAGY
         pbvwghUAdWdEEPiCZ3cXr0y9Ubok/Xwxsz5PUEk4WiQ3M51R3ZI4qSevEpylE457pUZk
         BiAtRO8X9F9SckHe8V08FOMNuAC5BhmPanfWqzMwlv/gqWsfi17V91y8XSx8PCtukl9X
         weZ6jvTO2gaX6KxFIwF2Ee+IXDSkVlMUdR0uCTtz4xl4+YHAi84gt87dRVdkUN6b+WIM
         11AiP+Oxjx5HTMYYU6Dz7LxndPzUXg9iaQACQAxPlAdy6Z/OQuwx0Jtf1NUVJoAlSvEp
         dDSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889930; x=1798494730;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBmqP69mry+lGbki19N79NWmhaQ/6EL+J2EA0Ie++Zo=;
        b=q0mzr3t8cWc016VoGoPY+kQxmeopsIb8IqOfyWSuAPB4hXsgxQGqjDO0WfeOA+6geF
         08POoi2w7X5eC546qPIyyKA39edm3XNDwd0pMSqEQB6e57B0RzTQvWCvN54gwwb9zioK
         DtwvvZw+vKBg6vTlrI7OM2LI9tI1gl8GD2PytKuaboFRtB/wczWGZezBycJkxEJaUK1U
         ye1YwfMBK++0qFXnNQY91FQ7DBKav9Mm+sR3KOjilzkggr2pCJ/pJMzXOnS9daNJzRns
         scCGFxcN39EVV0rTn35Cx4BSfB9Rf1sN8lUoZrRr1bBGWGoF38aRL4YRRnEwMphqAEkk
         JZ7A==
X-Gm-Message-State: AB4q+uFN2RrozWDkRT0k1E/vmBKRBKbpJiWkXyiR7t1RS3tMSKUyYfSz
	Lw8rs5E0lDjxpZK94ER2uGrN/CXoLomx0lhgPHS3BN7Zcm0E9icHmsqU
X-Gm-Gg: AZFdTZdQ92BH4i+qYh7ushSg9C1y+brTCE65GDsc4cooo4aLQ5ItSqvTu0jtmN5wWgb
	XZdt/30PmElSvc4FYrPNvu07g3WiGeMKLZCQxfRNjX1zwfMIJdyOx1iX3oUjfJ9xcIgegCgxoK/
	fDJRVYINd9Db+bNdFgKBkAvT6iud5z4Q8tEYZEg1A/6U77fffWCcpEyRK5hUUA91AY3Pfvv9qBT
	QNe2k2eNdSQEnQ8bMdsV7uXGw4PEeko3zCRLf/L/O8dwWkbyF0odo7sOc5i2r1MoYT/gk75TloW
	r0Bd0M4//37NuT886vCDJG6uQj+5fWH8fMLm9DMgkdZWghKRo8YKrRuL08w6OyKUIS3h8NCe7VE
	/BvajJ0qZ4sQ89llvddMultUujpw37gWbZL48HLxmjDHD+/dV/lC/1ZXI4FA/DAKnTAxs7QrtpR
	EQm98Ljoiv6Utsib+yAmL52aBlwOiQgXFJ0ZSj9FhKMC7sancBpwYcjA7OiVSvj/TTJ2U+wHjJ6
	S/v3LdOIh91wVzLfRGV1lYYBp/U7hMjvTKFmHAwK4yIl5GiUUdKi9M1JbdmtmoXFWVlUpm8VbBr
	19J/SmtZ9r423pjMQsTxlmux6/07ODYIh0lr8UBFqVIaDoXVdDhFg/5rYFsO
X-Received: by 2002:a05:7022:b052:20b0:1b6:1327:be4f with SMTP id a92af1059eb24-1c8b80b669emr1347387c88.15.1797889929666;
        Mon, 21 Dec 2026 13:52:09 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:52:09 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:05 +0300
Subject: [PATCH v2 5/6] ARM: dts: zte: Declare nodes to enable the board's
 dwc2 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-zx29usb-v2-5-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1980;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=VM93HH2t+Y1jF4XnpLTskujk8HKKI0SNwO3Nkis00qQ=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8dV6ltkrI1NOVwxra5JiWkp1aPw9BOK4gjh
 XQGyBDK0uKJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiI+gxAAl71+JpRhDHwddjgzZcwoJ/OmJ8/SyCy
 IRVfilwp3m1CO90Pm5YtVNdKmzNWsjjHl/js1DVbfvjgeDb8Nk2WWD3CbEptV2jaTdeoR8fT57f
 Qbefqz5nLiHIcSJQH4IrYma5gkiNYu4W0EUqwaNSk/nK8yyJICazZpsiL8aj+UEfy5ZawuiH5LY
 q+Uw/7MgJpejTU+5G6wOApjvG4IbGQ4yXcuujPgDYXw0OlQ3HE9gfSAzrgaMqE2Fh2fhxTgh2so
 Xrpwt/s2dveAvenNm9/iWMRyydYZB/T+bZXgrD1gsOu8CDYg6iZR1Wwie72+73+/rht8eEU06UL
 lmAFTXQ9cYOEstCpwJTaD4GyC4n7yBvwQTut2ITZrJRoGc2Y3120lc4F3Iwf5L/HXgdYYIOFGYc
 HYhPShTYVSvvH5e/lJlVuzX+DKA+NJquvmqqLLf4lfZJy23WtykJdDdtCvTg7ZK49aIwyuS+A20
 k0SmFtPvipuD4Ftm52SXGQxKQiNPTAPAjhxAWeT0FlX6n+oFGBovMfC9hcF3G2N/4mJgim5NFki
 bU+nlX4Tq99NvWdexD4fP8o0Z5AlTX9A4fY8jyKm/MY5ygLKH8SVWo5H8Mc3ubH2SM0NOJ4N/TT
 tz5yaHGJvjxfuiHZM29BTWQR7+hpzRUojYqty47LsyTnokYA+CBc=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_135210_559639_A786FC22 
X-CRM114-Status: GOOD (  11.58  )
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

This adds the socsys syscon that provides the power control for the
controller and the dwc2 controller itself.

On all boards I have seen so far the USB connector can only operate in
peripheral mode - including one device that actually has a USB A
connector. DWC2 and the PHY can be programmed into host mode, but there
is no VBUS power supply.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
 arch/arm/boot/dts/zte/zx297520v3.dtsi | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zte/zx297520v3.dtsi
index ebac3cd137df..2fc888b10006 100644
--- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
+++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
@@ -5,6 +5,8 @@
 
 #include <dt-bindings/clock/zte,zx297520v3-clk.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/phy/zte,zx297520v3-topcrm.h>
+#include <dt-bindings/power/zte,zx297520v3-socsys.h>
 #include <dt-bindings/reset/zte,zx297520v3-reset.h>
 
 / {
@@ -111,6 +113,13 @@ reboot {
 			};
 		};
 
+		socsys: syscon@140000 {
+			compatible = "zte,zx297520v3-socsys", "syscon";
+			reg = <0x00140000 0x400>;
+			#power-domain-cells = <1>;
+			#reset-cells = <1>;
+		};
+
 		matrixcrm: clock-controller@1306000 {
 			compatible = "zte,zx297520v3-matrixcrm";
 			reg = <0x01306000 0x400>;
@@ -176,5 +185,19 @@ uart2: serial@140d000 {
 
 			status = "disabled";
 		};
+
+		usb@1500000 {
+			compatible = "snps,dwc2";
+			reg = <0x01500000 0x40000>;
+			interrupts = <GIC_SPI 41 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&topcrm ZX297520V3_USB_WCLK>, <&topcrm ZX297520V3_USB_PCLK>;
+			clock-names = "otg", "utmi";
+			dr_mode = "peripheral";
+			resets = <&topcrm ZX297520V3_USB_RESET>;
+			reset-names = "dwc2";
+			power-domains = <&socsys ZX297520V3_PD_USB>;
+			phys = <&topcrm ZX297520V3_USB_PHY>;
+			phy-names = "usb2-phy";
+		};
 	};
 };

-- 
2.56.1


