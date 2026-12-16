Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9632606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2suCOqJk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGobiNlG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:CC:To:Message-ID:From:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BuP/ItuVB4SpVgfYxlCA9YsExlicFdhMrEwOpknvQ28=; b=2suCOqJkm/xd2MX3KvXo2pNmJs
	ZGTqqZW9fvbhLW0BnjV4iYY97qj8WDX34IVM7MAl1mUPDSnMP/BHRcsDTyJXOojhoYC7d4b3WSLBC
	9CSlBVdC0FMdgjLrkAiWesDUj2Ic9Te8Eds7+R3ypYRNN/TOX2UVAxePMwHdWPjXaIgz6e6woJwkf
	IFB+8rfYiB4qeCJ/o9Z7Q88/15m1t5VUSpecUJkQRIHD+l0MPJrZCDYpuYlSZdrGF8aAsg3nd7Ub/
	VDbbFCKw5TB1hQ+Dw9nPzGXVpd53s0ZySH+V5yA1Nj/nzHspyGUk7onCmEzdSPt8cbtl2OFwAG5Lo
	rQ+XSt3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrUc-0000000EICy-1noa;
	Wed, 16 Dec 2026 16:04:38 +0000
Received: from mail-lf1-x12a.google.com ([2a00:1450:4864:20::12a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrTD-0000000EH8z-1tux
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:03:17 +0000
Received: by mail-lf1-x12a.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so1548405e87.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436989; x=1798041789; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :message-id:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuP/ItuVB4SpVgfYxlCA9YsExlicFdhMrEwOpknvQ28=;
        b=FGobiNlGQ8is1XUvAipGEvVfk9jYL3bJRW5WaRTySkE+3CtiiF3xGuq1nMHHQXPW/c
         QvsWO4kB79xb3fsCLfUaymGSlz9J5bYa3tb4Xftts9aBtwVDgJQkXHKqaddUahfh43Pl
         y+ZgxeTV2lEQ+pXbiUPazzdBWj7dqd3HTiCAZKZZzW+8xEO5qMa4CXvnJYipWy83gqx1
         eonxoSfHrEpfbREv/cs+t+jA8R2PJxnNyXnXjXnen8sUEa+tFK5yIRW+KzX47JJ79Reh
         /IgDxn5aefJbKFcfQ8GUNy+vN8ZwxS0QHKxTQZnGh/f783T05GnQ4CuCPN6xPqc3MEuo
         IOiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436989; x=1798041789;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :message-id:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BuP/ItuVB4SpVgfYxlCA9YsExlicFdhMrEwOpknvQ28=;
        b=DJx50tBl4OH/Ah+3GkjOjOu1s/luPm2e/WHwpJFdNUdjSrkWauQ6jV3pbjwAzyOQEJ
         BgaUMRw6hGsVDHdCU8xPjVVzkWeNAGFjDOBqc+2rCBpmCKPdWVwHYhNaxKM4dYtOKd6k
         WDM/rBCWsYfubWymW9SyxRJatzkluC6xfLyIKf6crOybkHCrnD85H+SZMkeN+NH0KGDG
         k+3fG4DPZ43uGlM1zQ6bowt0uA1Dopy0TJQ2smEoJZh0PmClHkpewFsZ6UMmtmfLKQVu
         PU7puF1p2ewCeTS0BbbB+PMKGr8JAR4eFivzd15m78k1deDkn5cWUILvkLFjA4M1Ri9Y
         IWbQ==
X-Forwarded-Encrypted: i=1; AL+hErEjeq1TFJtyJ54gzpfmxlWCOPXBfjtYcEOQ4FqqJo39LFWusWbnyPflJSwRan6R8FnmQMAExfT2lx163O387cYu@lists.infradead.org
X-Gm-Message-State: AB4q+uHcaqA6Ai4yR7/QztpOTAGSkQF8/9Bq5mJsuCpQyEUXDyOQGy6G
	a5rx+Qfp+9V3vY9dpcy/Pi7Qf1klZOTCc8Xoft4WW6SLefJBMUq42dT4
X-Gm-Gg: AZFdTZdtUIb/w2vheS+HnO+j5BJ4HoxCYYpwLjHgaXQLkTya3JyrBuTgHM9TKm4b42s
	WqQ9z6gpWSBmJ3uhY5lniXTRYAjTRQLnApOVuBtnR/EE3OvfiD2f+8fnMOUWMM+gLuEYn7jMxj/
	x3OjgjlmY6AUxYnGPOJit+/TDdAgbOs/BUdhCmDXgI3qqtph9spTW+8viIU3Ff6UyTfkpn7xV3O
	SqqPzkFsMRrVPg6LUFmCgN/LcASapCast9hDvvNMro1hMcS+DbwHH+obdab+GCgw1kIJx66C/N1
	K7ieHpvhmFL6TGqDSJscZz0nK5Q7tUypqhJLRwkfo3gwu0nAg5mXfIF+yWACoG3Orfgct8T2VHg
	gV0mytTXnSKkcZZ/S4U0l8Afcd5AbJKUQC8931knz6gEBzxQwdFGAUHVnq1kH6403rIeIu2IbST
	LCnhwfEE7KRj0COgg+/RiV+uk286MS0sl73nSl6Lw6KFncS3lH7P1PhI2rsvj/ONY1/rSwfhxKd
	Bb5k/+lX2cCQNoUBM564mB1zZt8Dv/uGpomZtKUwfNZq5AeiO9Dsrp4r5TcSspf73wv1AJFXjvl
	mrPqRUiSGY7EwAp4EEWtvhSCHuyFurpgkU+rrR+pnOUlrSzW+v2J8j0Yxg==
X-Received: by 2002:a05:6512:6485:b0:5c1:445e:280a with SMTP id 2adb3069b0e04-5c54bde0a34mr894694e87.14.1797436988893;
        Wed, 16 Dec 2026 08:03:08 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5404005b0sm1295932e87.35.2026.12.16.08.03.06
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:03:08 -0800 (PST)
Date: Wed, 16 Dec 2026 23:41:04 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <162956978.20261216234104@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
CC: Alexey Charkov <alchark@flipper.net>, Jonas Karlman <jonas@kwiboo.se>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi NEO3 Plus
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_080312_392546_A5BA3A3B 
X-CRM114-Status: GOOD (  18.05  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NanoPi NEO3 Plus routes the USB 2.0 data lines of its USB1
Type-A connector to the OTG port of the USB2 PHY used by DWC3.
R3922 pulls the ID pin low for host operation.

The USB_HOST_5V switch supplies VBUS on USB1, but the DTS assigns
it to the separate PHY port used by EHCI and OHCI. As a result,
VBUS depends on that unrelated port being powered up.

Describe the connector with usb-a-connector and use vbus-supply
to let the onboard USB device driver enable USB_HOST_5V. Set DWC3
to fixed host mode and drop the extcon reference.

Fixes: 6782665f70d6 ("arm64: dts: rockchip: Add FriendlyElec NanoPi NEO3 Plus board")
Link: https://wiki.friendlyelec.com/wiki/images/a/ae/NanoPi_NEO3_Plus_2601_SCH.pdf#page=15
Suggested-by: Alexey Charkov <alchark@flipper.net>
Link: https://lore.kernel.org/r/CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com
Signed-off-by: Nikolay Vostrikov <anergo@gmail.com>
---
In v2, move VBUS control from phy-supply on usb2phy_otg to
vbus-supply on the Type-A connector, as suggested by Alexey.
DWC3 stays in host mode without extcon.

v1: https://lore.kernel.org/r/6b204aeb.f2bb4143.1bef7e.878e@mx.google.com

This patch is based on the Rockchip v7.5-armsoc/dts64 branch.
The onboard-usb-dev driver (CONFIG_USB_ONBOARD_DEV) controls VBUS.

I tested v2 on a NanoPi NEO3 Plus (RK3528A, PCB 2601) with Linux
v7.4-rc7, CONFIG_USB_ONBOARD_DEV=y and the stock USB2 PHY driver.
I kept the VO bus active with a separate workaround for an early
boot failure.

With the port empty, usb-a-connector-vbus was the only consumer of
usb_host_5v. A DN2101 enumerated at 480 Mbit/s and an RTL9201 at
5000 Mbit/s. I read 64 MiB from the SSD after hotplug and repeated
the read after both a warm reboot and a cold boot with the SSD
attached. I did not test the Type-C data path.

The DTB passed dt-validate with the Rockchip board binding from the
base commit. The existing W=1 warning about /soc in rk3528.dtsi
is unchanged.

I used OpenAI Codex to help check the schematic, prepare the DTS
change and commit message, build the test image and review UART logs.

 arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
index 26f7aa4fe1ae..c12758832ede 100644
--- a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
@@ -43,6 +43,12 @@
 		regulator-max-microvolt = <5000000>;
 		vin-supply = <&vcc5v0_sys>;
 	};
+
+	usb-a-connector {
+		compatible = "usb-a-connector";
+		label = "USB 3.0 Type-A";
+		vbus-supply = <&usb_host_5v>;
+	};
 };
 
 &combphy {
@@ -78,7 +84,7 @@
 };
 
 &usb_host0_xhci {
-	extcon = <&usb2phy>;
+	dr_mode = "host";
 	status = "okay";
 };
 
@@ -87,7 +93,6 @@
 };
 
 &usb2phy_host {
-	phy-supply = <&usb_host_5v>;
 	status = "okay";
 };
 

base-commit: 3130811628a9e030116ea98c9802da48f3a0ba19


