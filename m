Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66F6606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 09:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ewflWBPR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZO+ku2/6tRunqsouBkSXKwxNJg8N30xGdFPeCWSmPQI=; b=ewflWBPRbZ6zRV
	2qzLPWMBwsjlD4jP7RKTJwEGT1/4oJU8XMjw4MvTVwoVnvUeWWNTvA+/eXOab0ioKPMjvwRe5d55y
	hMPjahxWzFKCAET/rYqhludE09dnmXPkVKHgJ3wfv3tJa0ZtE/2JrQYsswzfFDUV2CtpVA+fe/aYM
	pH6ZUqfUK9dLZXwLTfn6XiU+aAptssu8LmQG9E5KAdi2JdTadLa1K+A9BHohiqYiu6b33mU73fS2i
	Z1A4aZkXr9zsDI3rQwVvDL6XT1kXcegacZcC7pqNKLPr02Q6N9k9/gz9FdlglQe4i+6dN/Mj61BJQ
	Ix9+OYLdH9Z56jkzG3QQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbDX-00000001kFy-3D59;
	Sun, 29 Nov 2026 09:29:07 +0000
Received: from mail-wr1-f52.google.com ([209.85.221.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbCj-00000001jeU-2AGV
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 09:28:20 +0000
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so7392832f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 01:28:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944496; x=1796549296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZO+ku2/6tRunqsouBkSXKwxNJg8N30xGdFPeCWSmPQI=;
        b=TgXJyOfXjdfK3jHXlpjUPqzeqow4SxxU5AqbkDOShq1PU59as08+gTCmQBnSHZG7YX
         xRmjT7jsjAWtG56GvrS9sPsiZaRYSLs4S+Ndp2/pXa816dcxKchxcOTw4U0ca7VwTToK
         60du6TFerLqQu3yjNCW3w/O1LD0QcljVoIIDaKkR20EXEX6B2H4Bz8WDD2xNWkaDrXll
         iiOwde6uZTG8FdEU9WZSe8JCjvJs1s8a9qWAaLBPwXDizux8oUyZda0R4jQEdZ+5t3zl
         eJEoinZ/J5nKuVul6irygvf0/9lHjvVqoeNo7UXjcdIS42r/q0joAippE5sHWWpiMbYc
         kYBg==
X-Forwarded-Encrypted: i=1; AL+hErFqZegnYwd6s8rGm4uEElEWhNlE4GA85gI7Utexayy+cemU29iCwRfn9Wmz7a33Fin8bv301oqWwOR9tGVxBPqK@lists.infradead.org
X-Gm-Message-State: APuU4Z/3osnpdM0kNmIxP69IZw9U/2Ax9DqBbz7eyjWN0OshEUEpqgyu
	2H+ZKucGbQEXHOldorSS5wFMmVlTZKLNaDJPkYOmr9ohW5daWbTXKFTt
X-Gm-Gg: AZFdTZepX03VkoWyAxghdHxkgiGA3wNfGWuxyxaCtGET7NGeo2eSLyhW535Evsc9rKv
	B2DUwZYQnxuWG+votHKIYdXOphhD4UOCeVCWKxyyDPj21Z/bZ+F/YU6tDWrKzjTRDjJKg6QcgxE
	Qgpx5732pBKSZUUNAQTqcoheQtppEJMdgTpUlxf+m0yD6GHCax4GZzMgiDcVwUcHOLKi3MYNPGA
	GytzU8Zoihmy7wSy4FknE/cRsvz5edAkR4tgqx/2jWMCVK7VmCNfPQCHU3Q6A+u28xKMCzomKTY
	lpl/yR1Q7ql/iuii+6r887RJ0bYgVPEXEGY53b9/CjPJr6+R39Dlr4lOnfidZJYzfg3pp2xZlGA
	/y19VfYtfyeM0m3p5VormuXt9pVAGUvOyIfAezt0ULr3eqS3R1kIiaRU0/tijRggw9JDOE6VhBA
	/rCPE/xtrxkPgX7MQo2XShEi01jqArk+4w/ulK2ZsyNfESjk+/F086UoC/oPBFkovIJ4jr9l6Zy
	8O58DJ/MIm/7aUeRRTkjmZjj9J18We4sJRlK7tJxlZoDqgRRDFU6bni71RMOJESLdSfPgaBltTz
	fc9JFjwfc4zAc1n5WZIPS9lAI5/I1HX33rkyCi+BR7Oeqa99EINdxjgUjB790jW2wufZmETXVyY
	9QNpcDFYIe+aj8NDz4lAVao4G
X-Received: by 2002:a5d:5d88:0:b0:4b4:510c:51da with SMTP id ffacd0b85a97d-4b4510c553amr43477228f8f.11.1795944495403;
        Sun, 29 Nov 2026 01:28:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/9] arm64: dts: amlogic: t7: add the USB controllers
Date: Sun, 29 Nov 2026 09:28:06 +0000
Message-ID: <20261129092810.146043-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_012817_810567_9D5EFE9B 
X-CRM114-Status: GOOD (  12.03  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The two USB controllers of the Amlogic T7 and the USB 2 PHYs of their
ports are not described, so no T7 board can use USB.

The USB 3 PHY of usb0 is not described yet, so it runs at USB 2.0
speed; usb1 has no USB 3 port. USB 2 link power management stays off,
as in the vendor kernel. The nodes stay disabled because the board
decides which ports are wired and how they are powered.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 52e106d931db..72bfcf77afcb 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			resets = <&reset RESET_USB>, <&reset RESET_U2DRD>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			phys = <&usb2_phy1>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
+		usb0: usb@fde00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfde00000 0x0 0x8000>;
+			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			phys = <&usb2_phy0>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@fff01000 {
 			compatible = "arm,gic-400";
 			#interrupt-cells = <3>;
@@ -624,6 +650,28 @@ gpio_intc: interrupt-controller@4080 {
 					<10 11 12 13 14 15 16 17 18 19 20 21>;
 			};
 
+			usb2_phy0: phy@3c000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3c000 0x0 0x2000>,
+				      <0x0 0x3a000 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY20>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
+			usb2_phy1: phy@3e000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3e000 0x0 0x2000>,
+				      <0x0 0x3a020 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY21>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1


