Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF31606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I2njPqve
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=; b=I2njPqve6KgXZb
	t5noUk2Ovo1QyXcRM89YopCvAFSSzAzarQW+cjjWopHwKjkGALlg7D14JgWfsawFhps2onsQ4l00b
	i8PHL8KRIf3kwVOWSw3SipBKnFrYjZrWQbMRGhDZBjc+G1nCwpCraGjgozsmiu0cuolsKaZ0//zax
	Dx28xmOcFx+BW4ieznwgGKCUMjsJy8/dLNiSp8ETKUomZRZJXEZ6ESvm7sgy/UUknCChpALXkypYC
	aTpxsBZT3uf2FfJPD70C8MlcEyiCdQumCdam4XXhMjTechvOaTWIEJA90x6nZcRqqKkBKW+rpbKga
	d+FYM08ECUjpJOfWy83g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNz-00000002qXt-0lWS;
	Sat, 12 Dec 2026 10:31:27 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNe-00000002q8y-2PjN
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:09 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so13988665e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 02:31:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071465; x=1797676265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
        b=svbeAr4vl6eARRZA2V/AmB2GzQ+1nR13msCtzPfiZ1Y0JoO12w8DplxOxH8ut+gdOJ
         zaMeVX/DXj6TveoegZbjYmSrKsXN1vM3xyXN3/dMBu3Q8SL1XTg0V1yKHf4fcSEewxcK
         JWQxbWN29RCBGxYbGW8P7wWPd6EvUSZ7CyIVw6ZU6RAOX4LawLgsgVv/PmgkXvq62w2j
         DWB+Zxa/OA2HvDDbVJ8hTQYKjmTmncHhll0RrMqv9Bp8UL20OB3bR58mmgk5fOujt1QN
         O+PcMeww/kGOrkrInXfMjVKuhVy058ku7gc1iwIh3QgqdA1erF2L99pvucwVfM8UEl9q
         4dhA==
X-Forwarded-Encrypted: i=1; AL+hErGrffvs41Tfjg8uiWQ03CfEfSvw3kHMKXGQnBlaGFDN48u7b8xDSFf+pFkbPnpgfz82bq4j55D4KvOhlRrG0zNi@lists.infradead.org
X-Gm-Message-State: APuU4Z/K4LJF1rlWnWyXOd7e2Pjv8+tzC21j7FQMPAHHqm329k6RPQsN
	3JTlBnJ1jDavyggF8cWf8kfi/M37eZw6Qzs4sRdjHh2pY0fch2yJh9eJ
X-Gm-Gg: AZFdTZfqicjIgQ2ZsnJt0IvB0kH/WqcaVpYVDLMAEMECndo5Q44aSRGLLDeAGIqmTQB
	sxcbwF59vTJaKRG+UFE6hcnSZDHFCGyukXlelkr5CBr6M5Ahi9YhR5+325eAWcUBxT8kDGF/jlt
	PP8Phw7JXCe1iRtYZnj3xcfMXaWCo4zXqj5e143tTzE7T0ybEfl0KU9gqA2LvTvnmW2RQvExDY7
	gwXwQFEPwhBjSe8PrXxmywc5ls5oOtHsvmHeSEkB4NV7Dd8JjY3FFmjlUQU4OZZIVWQntv47W2H
	eOzA30P+imZIzazFf3EcWA1wAMRmh6hoQp6bk56gGPSP4YF6uzVjtcbUs3kbBmRg9hWsX/GdKUU
	JUyPomBfTIU1jOk/51WM+ug1G/cg5ZvZpRaHtpAqGBWQAyaEv2f0ZjwcDfbJEnJ7BbIJBguwVsT
	rKBp98peETQed0v6+1YxGj+jGCvWdhTxwwHy849T6PvD2jtzROYHA/7rf6Tw8g1Cvy8PU2wyikr
	xK2Shlw94CGashbVjd21/LSe4tZznPvqi9vIUbWxUO/x84qQDd2rfWmd1jeFawfQvPC+9XMSUfd
	Fo0LxH/6SYomjMyH3mEF6+GvA/T080LjfjtIg0F7qxHpD5wEWIJvg0fRLtVmrLASKbThWIJ+WGn
	1S6JDJRxeYSzOur1BtJrXIsye
X-Received: by 2002:a05:600c:b8d:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bc36816e4amr15178765e9.1.1797071464954;
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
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
Subject: [PATCH v2 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sat, 12 Dec 2026 10:30:52 +0000
Message-ID: <20261212103055.170862-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023107_068927_97A73EE8 
X-CRM114-Status: GOOD (  12.27  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

None of the USB ports of the Khadas VIM4 work. The USB controllers are
not enabled on this board, and the switch that feeds 5V to the two
type-A sockets is never turned on, so a plugged device gets no power.

The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
be a device, which is not supported yet. The board takes its power from
that port and does not supply 5V on it, so a device there needs a
powered hub.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..31868a1b4d4f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -475,6 +475,20 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&usb0 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb1 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb2_phy0 {
+	phy-supply = <&vcc5v0_usb>;
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1


