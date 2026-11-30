Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E7E606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 11:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f1sKInHH;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=lVd3hH8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=y1Z93Dc4kKkw+1lth6D+etVQBqYxWWK0f2WcUFYLZ6Q=; b=f1sKInHHR9KmJqzQbzRMw6d20l
	qKxncjOV499724OQDPoKh0hnGrYyLMYx3U6bpIq8SnosKUajUf2ei+MiqYuck2OxfC2J/wAFuBCVJ
	9oZOmiG64rV9YhqIFdJAs7UHZYuVywKyCt/qm6MZ40NNB/t7exAMqD5StUO1IeZlqM4IVai50FZr+
	qI+oL3ns35fFsbAKN/UQEMDxZHo9hWAlcY+f2hMiXOfK/j6hD+2I8JaLLsPTZUlKXNTF217UlV5Ea
	ZzSu6ASqQmQFM3JMRCJYRaWziUAWLp0ifOPdVwl6YVNWgIbzjIIENzWBB1YEiZzwaoSGwlviQ/xlb
	4Z/Tk+YA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzaj-00000004L3G-1wSe;
	Mon, 30 Nov 2026 11:30:41 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzaY-00000004Kyh-2QtS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 11:30:38 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so4092346b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 03:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796038229; x=1796643029; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y1Z93Dc4kKkw+1lth6D+etVQBqYxWWK0f2WcUFYLZ6Q=;
        b=lVd3hH8ktMzuGZBS2CW621/+9dEhsdGZfohRN3urMFcQ5nZ98vDNSxBAiShiEzFgAx
         dfxZlstWhnYMz1JODGQdM+086/H6Mn13DiwGH5hytlahAKGsjNJTAua3BDtLdEtbWlPa
         ZLoDM+WDZu0Oweij3v6W3avASWoLdpvh97JKg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038229; x=1796643029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1Z93Dc4kKkw+1lth6D+etVQBqYxWWK0f2WcUFYLZ6Q=;
        b=znaAEWv/zok4vRBrx4mDSGHX8QNj/a3F9TS2ymeFdcQh9rpnKquhIRAOcPsAq/zhN7
         M+JYWuJ4O0Vtvki8JuH6Fc+q2f6yk/cLzi4ET/TQMdHzr4jzPazVsrOCbHtZ0rZoGECp
         GvI+Q1BH32QbxXEKGWRfCZSU4qWydaBYq5ma1YFI5ve7I9mRXIVejoqRpQQG08ShZsk0
         nxjUEEbtPE96tvWrbFrXsa2LBBWb5g8dFG/FHlBxMvvq+SeyJRMbPWfmtzTP7hCV/3PF
         65jNB8y0bOhUaSglZ7xg0Be4dWnBxXatMrEtSPt2KcVjwBF9/QLkxhboSFiWcjSNFF1l
         j7Dw==
X-Forwarded-Encrypted: i=1; AL+hErE8Jl/8DRP/zbnNxbkSKG8lVeriBia9Eq5xX2oYDKxF6HC5rwTiDpdMCUYajbDN2IY8V5CuNcc+rXW3Kro/1pLw@lists.infradead.org
X-Gm-Message-State: APuU4Z8Z52mfLsANn9yuPZNfozX59YoBWCMpaR0ldLsZbDDFAoLesLx6
	FGWRL/DdIk2FMJLnz+4QjeEuoN73eflQU47hCo7065qP/NIr9/3Dz5nA79gf0TECNQ==
X-Gm-Gg: AZFdTZf/smjEZk5QOR3sjR8WIy3vBpwtpcAQLUQvxP6M6KY3gZJjeBQ1tVtkwhZWbDz
	58ome/Sii0YMoDyXxmdLn0iEfZPUfcr+gYXs4ebxPsFhIFjOPRbogIz26bSP8itxSiVV0+Eu/hu
	Mg+dynkNbEpJc2xnQpuFJVMAur4G7OrvwWPweqqVW/2mbgen6yzJxIeqiunbZrxwWkzT2D6LA09
	kAhmz26Xf5AD00qQFxmEtUVyUBz3Ct8iiJ8311Y79UxaKdiUbvnfNZj8nfCUt++BKufndwGRFzX
	PCQ4o7To6ng/8LLclNwB0Z0xKN9pYXi+pnMQbZn42LzJNZstNUAGLOafeXTk1vMLB3chZ3gfDdU
	OioupRXZIitHS4T/7padAvyc3v/I/fLcxZpcRgr97bE4RK/cMHSRJh3l3yMOTsa//BKkDNROqaG
	IGkP760Y7E487gX67TaA0dK5dBDbXwE1hYbBYwo3rhZbwBkU0cGAHm2ospVljXteS49ocIbOx1k
	c7DuBPuUEFBRuttvBMM8AlhY0x33DBnSgDQPxNuk/93gUL5VGy6Uyluj2vdp4gK2ZmwBfdAjRV5
	4woXcsD0ZcgFn5a6r634m1ocaw/ZzElnm2SP7HWFFQ5DPNA2OyVrqOLllmOd
X-Received: by 2002:a05:6a00:198d:b0:8b6:400d:7cc8 with SMTP id d2e1a72fcca58-8c87c672510mr30230458b3a.30.1796038229479;
        Mon, 30 Nov 2026 03:30:29 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:b6f5:1495:6b7b:77a6])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8c87285c05fsm17649630b3a.17.2026.11.30.03.30.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:30:29 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub port numbers
Date: Mon, 30 Nov 2026 19:30:20 +0800
Message-ID: <20261130113021.611298-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_033034_740189_F6AA6B0B 
X-CRM114-Status: GOOD (  17.63  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Per the USB device DT binding (usb-device.yaml), the reg property of a
child node under a USB host controller specifies the host-controller
port number to which the device is attached. On an xHCI controller,
ports are numbered 1..MaxPorts across both USB 3.0 and USB 2.0
protocols.

According to the Renesas uPD720201 User's Manual (Hardware, Rev. 2.00,
sections 3.4.8, 3.7.2, and 5.2), the controller exposes 8 root hub
ports with USB 3.0 SuperSpeed on ports 1-4 (USB3 Compatible Port
Offset = 1, Count = 4) and USB 2.0 on ports 5-8 (USB2 Compatible Port
Offset = 5, Count = 4), paired across connectors C1-C4 as (1, 5),
(2, 6), (3, 7), and (4, 8).

On RB3 Gen 2, the Genesys Logic GL3590 hub enumerates on port 1 of both
root hubs (connector C1), so its SuperSpeed half (usb5e3,625) is on
port 1 and its High-Speed half (usb5e3,610) is on port 5, rather than
ports 2 and 1. With the current values, usb_alloc_dev() (which resolves
root-hub ports via usb_hcd_find_raw_port_number()) associates the
SuperSpeed hub with gl3590_2_0 (hub@1), leaves the High-Speed hub
(port 5) without an of_node, and leaves gl3590_3_0 (hub@2) pointing at
unused SuperSpeed port 2.

Update the unit addresses and reg properties of gl3590_3_0 and
gl3590_2_0 to hub@1 and hub@5, sorted by unit address. Also copy
reset-gpios, pinctrl-0, and pinctrl-names to gl3590_3_0 so both peer
nodes describe the shared hub reset resources (matching the example in
genesys,gl850g.yaml). This also keeps the board working on kernels
where usb_of_get_device_node() does not yet resolve raw root-hub port
numbers and onboard_dev_create_pdevs() scans unmapped ports 1..4 on the
primary root hub (matching hub@1).

This issue was flagged during a review of USB OF raw-port fixes by an
AI coding agent (Antigravity), and verified against the uPD720201
Hardware User's Manual. The patch and commit message were drafted by
the agent and reviewed by me. DTB build- and dt-validate-tested only;
not tested on actual hardware.

Fixes: cde64269eeb8 ("arm64: dts: qcom: qcs6490-rb3gen2: Enable uPD720201 and GL3590")
Cc: <stable@vger.kernel.org>
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
USB OF raw-port fixes have not been posted yet. I'm still working
through corner cases and possible affected platforms / devices.

To test, boot the DTB and verify that both USB 2.0 and 3.0 hubs have
the matching of_node associated with them: hub@5 (usb5e3,610) for the
USB 2.0 hub and hub@1 (usb5e3,625) for the USB 3.0 hub. Onboard USB
device power sequencing should still work as described above, so the
hub should come up correctly. Note that on current kernels without the
USB OF raw-port fix, onboard-usb-dev will probe from hub@1 (usb5e3,625)
and log a harmless dummy-regulator message for vdd12 in addition to vdd.
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 682bcbc0b466..ad7df957b28f 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -925,22 +925,26 @@ usb-controller@0,0 {
 				#size-cells = <0>;
 
 				/* Genesys Logic GL3590 USB Hub Controller */
-				gl3590_2_0: hub@1 {
-					compatible = "usb5e3,610";
+				gl3590_3_0: hub@1 {
+					compatible = "usb5e3,625";
 					reg = <1>;
 					reset-gpios = <&tlmm 162 GPIO_ACTIVE_HIGH>;
 
 					pinctrl-0 = <&usb_hub_reset_state>;
 					pinctrl-names = "default";
 
-					peer-hub = <&gl3590_3_0>;
+					peer-hub = <&gl3590_2_0>;
 				};
 
-				gl3590_3_0: hub@2 {
-					compatible = "usb5e3,625";
-					reg = <2>;
+				gl3590_2_0: hub@5 {
+					compatible = "usb5e3,610";
+					reg = <5>;
+					reset-gpios = <&tlmm 162 GPIO_ACTIVE_HIGH>;
 
-					peer-hub = <&gl3590_2_0>;
+					pinctrl-0 = <&usb_hub_reset_state>;
+					pinctrl-names = "default";
+
+					peer-hub = <&gl3590_3_0>;
 				};
 			};
 		};
-- 
2.56.1.839.g22a8290db9-goog


