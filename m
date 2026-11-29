Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D944606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 09:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YgrXcYmw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=; b=YgrXcYmwuM7a/y
	g1310wf7XVDtXHQhvSaFUOKFcQhFER3wfAmuPr3YSXyiyWEB21W6Qn9qrTT8PngOZX+MNuxm2QBmF
	RCQw9lSJycJ5rPfD3+3vl7IJmSWCEG7dyItg4juLHufz7lwV+6nQhkvCrhG+UFfp4mmjZ0ambQV4J
	RH3qGnULoaJ4+NPZze4k0PHbXMRpd9hpRRIiGo2choy08gIbLvgDnMDxGnuaIeqlnmxPmbI8+ONDB
	Nyk7oNrByVP+jQjWyBXyqrTHcf9UBonPw+Tqc1HFRPSrLvfFbyvmmHQQmXP6zkILhVUKjO3RAgwfR
	9JPwIOIVgjwqtlB3T3pA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbDv-00000001kbi-2pCN;
	Sun, 29 Nov 2026 09:29:31 +0000
Received: from mail-wm1-f52.google.com ([209.85.128.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbCk-00000001jf6-0Qft
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 09:28:21 +0000
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so77293865e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 01:28:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944496; x=1796549296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
        b=REjtLMoLVBK+u8v9lMXTC18INLS0QMM4x1psK08yzGSad+mmRcN3xY6qI4iLAdqZ+C
         auRGnK6+OYSvL4sVWj2cGi9aRKZ5rSvIMzk8/P/TOvO2dj0vhmhFmycVJVE2Vr+jegrx
         Qk4RalvpPEgGmOI+Fd4iqoE6fTI7Ho6I4w5a65etA9pRTvkwhAjyWv84470S75sHSBlp
         32NDcpw4Qg+yVGj0KwqXvTSJvCZQwv0VfL/0UV8f1LObZmhz158RvhT+H5vt39HCWAbj
         usU2zmw6j4kQW0j7idSe5ruoiaFvbjlKjMLE9+bXYBSopMAV+8JZFSLLROlY5Ai0zTsr
         nL7w==
X-Forwarded-Encrypted: i=1; AL+hErFpUW477ugCID7tMOJV0/aEGvBCzYy/WuBsypVp2UlVcryQZnc1d89ARzt9gSRKhWCWyK1AsMwbg7VdjwZd/5Hn@lists.infradead.org
X-Gm-Message-State: APuU4Z9xilPAcGBKbmGGVaSfNTqQllvwxXJ2C4Yicw8LdPUl69RZ3YNF
	gthtfWrMpq8e6C0yXwWOFhAo8d9r2619CvYZy8i15CfCYth47OJXFL2/
X-Gm-Gg: AZFdTZcWrFruuPvbnU/9akE7bqyBPWmfl09yuBoCiioXiP0EymBNaYo+L2CL6IHICx0
	vgYyPSX55mXp5vxaVwzbs0lGv/oc8CUDE21uWdIPPZ3lg2Xz7VuXtl9lBCxcBM0v/UavYOiUidx
	dGWVuUkFcf2UBM+/YOyQmabXRfWd+YRRe4BpH3yKJ9wWhnuKxIZZtimKBZMz8ftBnb2E8e+TATo
	ltOv+fv1FfaVw+x/Dn4KJcnstRo2ON15hUyorI8W9jXHiH89BpB79KfxCCb8oGbBAF3+x6jg3cQ
	ETUZd5yspy21J7EDfaK+UOG6vBjZCI2ojUMll7mpUbDw2wLxahUSPc7d6N5syKqEdlH1BFnWm7y
	8cNYdf1gdjYaEjBlaLHvGWgFCVClAfJEyYBwWDDESivO0BX5JvA3celH06mzpm0ojNAYvLfOHw5
	FiKn2ZzU5r+j7stwUxN7MVeQORinvtkxpa5nWswddnv/WXPWQSODhd8//GCKshrc2cdakqEVJ6w
	3P0N20uHeMVi4E+tK0z9A1PvDf1UGLV+/+9fs9t7UNTx+7x0Zo8mhuiyQ6CC/1+BZ8HuC5AhSs4
	M3m3ICrFosX/FPAgxmTpPEZl3UtIuSabl45Ucb2AlO+V4oDFkuiD9m7ZTSSUV6hszl8ezaHUoMl
	MHgr3B1KedIlnshoyZL5ZFfzY
X-Received: by 2002:a05:600c:5249:b0:4bb:665c:a078 with SMTP id 5b1f17b1804b1-4bb8893a89bmr604758265e9.28.1795944496191;
        Sun, 29 Nov 2026 01:28:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.15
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
Subject: [PATCH 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sun, 29 Nov 2026 09:28:07 +0000
Message-ID: <20261129092810.146043-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_012818_196769_D08CAC94 
X-CRM114-Status: GOOD (  12.51  )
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


