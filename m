Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FC6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jcaX5ItI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fouHNzMe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:CC:To:Subject:Date:From:Message-ID:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5Yf77yGZOHNJAbSkKyNgQPT9HssNNpCQor1jilmSaW4=; b=jcaX5ItIhi0eDeFtl1wTf+eoBK
	6zxp2/jhWAQjqm9EovqfoEPQTJVhzcslkHvfB1f004i6ffBPyIjLdDtKEq3/igviY1YHBeWkezGgY
	f1C9ADCyd23CLyTIVS7RGAEnYkaT0pyBu4+ZQK1C14vFZTXKOwu7BxZ0UkgyxCN+vSO04WRcJ/tsl
	+ihM7mDcYGQMDKAqV5DFXzp3vPnp+R/Dj77gjKE4NSbF9A3V+k0Qc3w4FTrUyt6BBB95E2hKv/8c2
	4oiH4N/juAVdXloBz4qBvdkO3EDzRzwNyZXtv89IpQeOZe6OIPQj4dA5s3AkIS5wsYh+RZQqcO25X
	AzAKEhyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCE6-00000008nCN-2DtH;
	Mon, 14 Dec 2026 20:00:50 +0000
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCE2-00000008nAH-24vO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:00:49 +0000
Received: by mail-lj1-x22d.google.com with SMTP id 38308e7fff4ca-3b03abeb440so276441fa.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 12:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278444; x=1797883244; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:cc:to:subject
         :date:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Yf77yGZOHNJAbSkKyNgQPT9HssNNpCQor1jilmSaW4=;
        b=fouHNzMeBZdtj0ZxHahQUz6CLNbl7AxadA0eh4Zf2qSxMFh6ld2i5qwGyIiUUvT+mU
         Ekm8q4ldsmY4RtgjTKTsyRT4gDGxKqrRQgktX9Uqmd6W4hcOjPk3hHVLqu9cS60D5KdN
         PES2UAud6/UDZztBLu4sLOrTasCvWg5GPvRijADa6fwNPueGhNAINgBXAkCcC9uilWiJ
         zwOvY2Qq/1poqzwUb29WdAzcbkSbnqffby7/kdLt7Y2bLaSet5ndaZJNKZTQkOQr3qdP
         MxHfChKDSk8mEkTlkGY/AKZJ47+vwpfTpxLtVMgbhwgViQjEHvNt37QJ8dBz7hWthfmp
         6d2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278444; x=1797883244;
        h=content-transfer-encoding:content-type:mime-version:cc:to:subject
         :date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5Yf77yGZOHNJAbSkKyNgQPT9HssNNpCQor1jilmSaW4=;
        b=eGlRoYF80GC6e5TQy6VZyLWOIFfDrhAiiqwIGR+01/CM2N8O0kLsXwEG90y99iO68K
         wq6Z7mti9BKFXvSbgdjgKkhBTL/ekRbWKUK9InK49H0oYZDx1Apf/fE0FEi0rqytvdK8
         qvtYMxTFHRFdcxUciTbWngyl09Igwd9a8ZV4hPfCDqGhPD6D//2AsgT/yveSnBFWWirw
         wKF1sRTJPELBrlQx0SWTxpYK5jXkBmK7+dLghZK7U9pTwGfJ8rWLD7JSygVALJDYWESA
         RAsdNykDE+P6JZDZuK1pTBDzhCkVeQn8Dn0LX3GooIU3DgHT3PG83mccYoJ/bK4C7s8d
         /fIA==
X-Forwarded-Encrypted: i=1; AL+hErGy1M+MSgqXM7YAag2mquSTEPwJ4Pzf8EApO0GbcTsRaZfkNG3ynUULUafWcW9slVnobZoLLn3PV0cNMV32g3n5@lists.infradead.org
X-Gm-Message-State: AB4q+uHGDt8D6sbxOg+qTgvpj8DHwUantzCYjwR1GzaACc3eM2p0tKSh
	mxCpgK5wURE6MrRPd058dzXSPzmC4G/JCMD2ry24U0KyC50rz4aariaG
X-Gm-Gg: AZFdTZcfO+lmzEB9Z9y6Ej+tXmrh22u+NXhItnllgELmEV7y7n4ZqewbT665EcfVMVE
	kA6mqNZFsSL0dcjh6Wf4LDz5GDN9kBUg468ocRxMjGjedTdW5FEulLa6WHRTKvEjzHOumAEnO6u
	KuvK1W4tudtYT6asgNvQwateYYxdl8PosB9txryRKBNaASe3sK1erM0Z45Wg/gtbopCYaZOsHLQ
	Klqf3+lkyuHiZgILC1HwPh5JFLtOcYazGM2fv81QRQHV01kCiVQu2/7Ird6LOmyviJ/brnMf98D
	KFV+o3JFmaXzNm5fOxV51VxE67m5pCdZyKz9JWXyF6O2U1XJ3GKNdupnXWAxNVGGkxYsnadRK8c
	aKbXPQOIyGgBl36ZiweWshS8Jx4mmEGmBufW5hzgXprOyAG0K3i+AJELt6x+T2gUQl1Nq1XIkWY
	2k3VBO8xx3UYO+5Ro4RDFALAtKXb0rO1yv0CictxlTa24Sa9LgsKYmiO0p8x8L4t62KBXjDt/uQ
	VKze2JxTvSNaaGfblu1NXK5SLdzXYAUlI5uPafVb+GOF1jEyBKbgW/p42dgniyWigDaY7hcjglf
	b+DpxOGxR4pLgS2Wfng3oGwY4vl0l2Ec07/5
X-Received: by 2002:a05:6512:2214:b0:5bf:ce24:b1a with SMTP id 2adb3069b0e04-5c515f571fbmr2003255e87.12.1797278443622;
        Mon, 14 Dec 2026 12:00:43 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51aff244bsm1539643e87.78.2026.12.14.12.00.41
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:00:43 -0800 (PST)
Message-ID: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com>
From: Nikolay Vostrikov <anergo@gmail.com>
Date: Mon, 14 Dec 2026 23:59:54 +0800
Subject: [PATCH] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi NEO3
 Plus
To: Heiko Stuebner <heiko@sntech.de>
CC: Jonas Karlman <jonas@kwiboo.se>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_120046_641723_26D19C60 
X-CRM114-Status: GOOD (  16.94  )
X-Spam-Score: -0.5 (/)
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
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The USB1 Type-A connector on the NanoPi NEO3 Plus is wired to OTG0.
Its USB 2.0 data lines go to the OTG port of the USB2 PHY used by
DWC3. R3922 pulls the ID pin low for host operation.

The USB_HOST_5V switch supplies this connector, but its regulator
is assigned to the separate host port used by EHCI and OHCI.
This ties VBUS to the wrong PHY. Move phy-supply to usb2phy_otg
and configure DWC3 as a fixed host without the extcon reference.

Fixes: 6782665f70d6 ("arm64: dts: rockchip: Add FriendlyElec NanoPi NEO3 Plus board")
Link: https://wiki.friendlyelec.com/wiki/images/a/ae/NanoPi_NEO3_Plus_2601_SCH.pdf#page=15
Signed-off-by: Nikolay Vostrikov <anergo@gmail.com>
---
Hi Heiko and Jonas,

I based this change on the Rockchip v7.5-armsoc/dts64 branch.
The schematic for PCB 2601 shows the SoC connections on page 7,
GPIO4_B5 on page 9 and the connector and power switch on page 15.

I tested the Type-A port on a NanoPi NEO3 Plus (RK3528A, PCB 2601)
with OpenWrt on Linux 6.18.67 and with Linux v7.4-rc7. Both kernels
used the standard USB2 PHY driver. A DN2101 enumerated at 480 Mbit/s
and an RTL9201 USB-to-SATA bridge at 5000 Mbit/s. I tested hotplug,
SSD reads and a reboot with the SSD attached. I did not test the
Type-C data path.

For these tests I kept the VO bus active to work around an early
boot failure. The separate RFC is titled "pmdomain: rockchip: Keep
the RK3528 VO bus active". This DTS change applies independently.

I built the DTB on the Rockchip branch and ran dt-validate on it.
The only W=1 dtc warning concerns /soc in rk3528.dtsi and is
present with and without this change.

I used OpenAI Codex to help compare the schematic with the DTS,
draft the change and commit message, and check the UART logs.

Thanks,
Nikolay

 arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
index 26f7aa4fe1ae..24bd7ce98760 100644
--- a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
@@ -78,7 +78,7 @@
 };
 
 &usb_host0_xhci {
-	extcon = <&usb2phy>;
+	dr_mode = "host";
 	status = "okay";
 };
 
@@ -87,10 +87,10 @@
 };
 
 &usb2phy_host {
-	phy-supply = <&usb_host_5v>;
 	status = "okay";
 };
 
 &usb2phy_otg {
+	phy-supply = <&usb_host_5v>;
 	status = "okay";
 };

base-commit: 3130811628a9e030116ea98c9802da48f3a0ba19


