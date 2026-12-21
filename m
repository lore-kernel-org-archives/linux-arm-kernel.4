Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A72B606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FJHk5Qhb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01yAQww+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=; b=FJHk5QhbXIl/hc
	bHwak6XsWNztMYMYArel1YPR4qTw/7YQ2D6HVukCGbjd4juNnBMGE6Cl/asu+ync7IwGCBw1e9hm6
	oZsGy98nrl2OKwPQRuFxPKwhZW0E6PLVxmHxDtpjyueAPLr8TqJZF5a+G/tJDL2iKpX86AJ+Qa1ao
	xozOYJxjXlmou27ie/P0dVF5aer0tO+R/qzjhajWUaueIJtFPHDC8Ar3QMnVnSpPOZ1M1tv2oxNHO
	E2DSJdlPRUVFbZ9AC+DREc7w3JNUkU2nHkjZXRk+iKCKaq01KGYNHoLTpm7AEC/Aw1TetvSrkhCwD
	fLJICZpNbT4fO3mXuurg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfghs-00000008boV-2Y8k;
	Mon, 21 Dec 2026 16:57:52 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgho-00000008blp-3zXE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:57:50 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-731aea7597eso213787eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872268; x=1798477068; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=;
        b=01yAQww+4jGssi97hvhrsn0Ef2wuy1N1B5a7bhzcUAdanM9l7UGHZhDommzhQGWCbe
         1BRPgoToQeUnBx92KE8WPtxC07EAgXU3zhmySDY7tQBw+oRB9ZGK19WYjlUzWN7vRJeA
         KffGLB5jcn0BIFhVYaGL1qv8hOn6c4WL1SUFKvZaLOq9Dr123t88ZXnT1TMEGyQHbITy
         X9p17Fz7J/BxcWmveynD5ovVl81lPclOlGTJgmgE9sw0QTMqhqTHyrBc0vzFhF4XHtOT
         bKYh7HIb/yf7JdnBULBWo/kWmjZhGBDJ8pQP5KAquuDI1H3OqpA+BZ/vSZ2FXKVECVhA
         cL+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872268; x=1798477068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=;
        b=vDFkCZEe+AzdAm9/BLuFS+3SRi7zOPbeUAxULuSUpq3xzYjP4KgY18sSJIgpcf0tId
         FaHqLiXsRDrfZDWveZbrrR8JSjD/DXYJlZacDJfCuIx84pd0ncDfSPQ+8M80Q4IYOYpF
         OOkFWWNbbxvbpyKLzjo1tieaKRvFBKOPQJWCEu+UW4bgDIs7TwFhL3Twdtkm+xPNu55b
         Tj+EnJ7uBURqIRmeo/RLZf60H17u0NEcx7x7lUHJ9tUahNyWOqVJk1+rc3EcDl2a42el
         OsO4LlI9M5L12VmceMRg0TRVJhBmIbdt2LuMzbMB0j0NoyNYxfmx3Nt9LgQn/ea0fALe
         fwwg==
X-Forwarded-Encrypted: i=1; AL+hErFjw9cwCtm88uiSs9tx6fdbmD0khjHN3We4TPH6JPEdhQReHZa4jfxhFzgtq6VIbfYB1UTWvZGoxorwlV0zZ2G1@lists.infradead.org
X-Gm-Message-State: AB4q+uFXOIHJJlpwGrtRrlB3GWmxvbtYt5V51RzOH0PWcT+CQMJh3ELy
	mvFVJPcLLJHX+KGpa3eQsf8DJKnLPTJarCv43ePe/P2bGfznmZkgtJOI
X-Gm-Gg: AZFdTZensPrgWPUqIq1AWhbS6G/OvxOBhho+uX4kotG/AMzj5q+rEKeAd+lj94zaaTc
	8ySza+ZjLAF826LZF+1S0fKx9H/EFL4TMfjOCApk/cxa0viwz4jFXJ9M5ro7v8joR9Q48azxTpW
	yVpiMklsIqZIJCa4Vie8r7JduQe4h2opztpyb+DPEJ1PeJAlroW3vNoGE3YyN7PDEWupgUw+Xaq
	Ier29c0ORFAquhPK21Qm/zoxShcNplrciaSCaJDzjT4losGa9q4TjN+eXj8QYoWea7E1SPMZUV3
	mo1qEagrBvIiUNMe7cc93hxcLMpFSp8EtwwthQcb9g9Wi+Ud/LTFlssrSP02HAsC8bkfWzLxMNR
	OE0j8rBQU4Mrnl1LlQTXVI9GqLblo0KiDM7ylk4QCgVRbIeW8G5HUQbz3CFBi5ti7T6OrcbFAXg
	WzCpd74De4IFxUS7q6F8+VELkh+Yh7v7k1ihTEvIKd6BcrAHNWS4SfC+sFdXR8vWMkn1R7VRLjp
	7oh2LiUDweFHJcwNPhNKLozg86vh6ES5hgh5ytXF8SvLvY7N8z8gj0Lbp346q/Jmkzxr140EjrM
	3Xa5K4RtZvg6JykvBKwHZEu/sDeW/KThz8zG9+1AYe1k+QkWXodSsyNqhd95NQ+5iaXjdmHzZ6d
	5BhhfIC+3kqBwMDyTECROBNg8zeLV3jpQBg==
X-Received: by 2002:a05:6820:3094:b0:71a:d047:6555 with SMTP id 006d021491bc7-73966109952mr370977eaf.23.1797872267804;
        Mon, 21 Dec 2026 08:57:47 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:47 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Tim Michals <tcmichals@gmail.com>
Subject: [PATCH v4 5/7] arm64: dts: allwinner: a523: Add message box and remoteproc nodes
Date: Mon, 21 Dec 2026 10:56:59 -0600
Message-ID: <20261221165702.2096171-6-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221165702.2096171-1-tcmichals@gmail.com>
References: <20261221165702.2096171-1-tcmichals@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_085749_117582_4E75D9A3 
X-CRM114-Status: UNSURE (   9.76  )
X-CRM114-Notice: Please train this message.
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

Add the message box node, with its four register banks, bank clocks
and resets, bank interrupts, and the XuanTie E906 remoteproc node,
with the MCU CCU clocks and resets, the RISC-V and SRAM power domains
and message box channel 9.

The remoteproc node is disabled; a board enables it together with its
firmware name and reserved memory regions.

Signed-off-by: Tim Michals <tcmichals@gmail.com>

---
Changes in v4:
- None

Changes in v3:
- Message box: all four banks with their clocks and resets; the DSP and
  CPUS bank addresses were swapped in v2; remote bank interrupts
  corrected to SPI 181/174/205
- Message box: interrupt-names
- Remoteproc: debug reset, RISC-V and SRAM power domains, one message
  box channel; the message box clock and reset moved to the message box
  node; reg-names sram-a3-0 and sram-a3-1
---
 .../arm64/boot/dts/allwinner/sun55i-a523.dtsi | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 78e16af38dff..d15349d739b9 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -603,6 +603,31 @@ dma: dma-controller@3002000 {
 			#dma-cells = <1>;
 		};
 
+		msgbox: mailbox@3003000 {
+			compatible = "allwinner,sun55i-a523-msgbox";
+			reg = <0x03003000 0x1000>,
+			      <0x07120000 0x1000>,
+			      <0x07094000 0x1000>,
+			      <0x07136000 0x1000>;
+			reg-names = "arm", "dsp", "cpus", "rv";
+			clocks = <&ccu CLK_BUS_MSGBOX>,
+				 <&mcu_ccu CLK_BUS_MCU_DSP_MSGBOX>,
+				 <&r_ccu CLK_BUS_R_MSGBOX>,
+				 <&mcu_ccu CLK_BUS_MCU_RISCV_MSGBOX>;
+			clock-names = "arm", "dsp", "cpus", "rv";
+			resets = <&ccu RST_BUS_MSGBOX>,
+				 <&mcu_ccu RST_BUS_MCU_DSP_MSGBOX>,
+				 <&r_ccu RST_BUS_R_MSGBOX>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_MSGBOX>;
+			reset-names = "arm", "dsp", "cpus", "rv";
+			interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 181 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 205 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "arm", "dsp", "cpus", "rv";
+			#mbox-cells = <1>;
+		};
+
 		sid: efuse@3006000 {
 			compatible = "allwinner,sun55i-a523-sid",
 				     "allwinner,sun50i-a64-sid";
@@ -1142,5 +1167,27 @@ npu: npu@7122000 {
 			resets = <&mcu_ccu RST_BUS_MCU_NPU>;
 			power-domains = <&ppu PD_NPU>;
 		};
+
+		rproc: remoteproc@7130000 {
+			compatible = "allwinner,sun55i-a523-rproc";
+			reg = <0x07130000 0x1000>,
+			      <0x07280000 0x40000>,
+			      <0x072c0000 0x40000>,
+			      <0x07010364 0x4>;
+			reg-names = "cfg", "sram-a3-0", "sram-a3-1", "remap";
+			clocks = <&mcu_ccu CLK_BUS_MCU_RISCV_CFG>,
+				 <&mcu_ccu CLK_MCU_RISCV>,
+				 <&mcu_ccu CLK_BUS_MCU_PUBSRAM>;
+			clock-names = "bus", "core", "sram";
+			resets = <&mcu_ccu RST_BUS_MCU_RISCV_CFG>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_CORE>,
+				 <&mcu_ccu RST_BUS_MCU_PUBSRAM>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_DEBUG>;
+			reset-names = "cfg", "core", "sram", "debug";
+			power-domains = <&ppu PD_RISCV>, <&ppu PD_SRAM>;
+			power-domain-names = "riscv", "sram";
+			mboxes = <&msgbox 9>;
+			status = "disabled";
+		};
 	};
 };
-- 
2.53.0


