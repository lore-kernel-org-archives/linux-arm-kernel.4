Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F032C606A691
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VVxNRjpM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=; b=VVxNRjpML5fXdz
	lTPyAKIIuLk+rCdmpB1lOsfofCIr9nKcO6xWpXpFgsgAG4U1p7FCOYkaXJPo6CgQFzNN9jrv4MbVB
	WJBNUQXHUQSx0qyFLtW6AjDm7NiWciOJParnLO1dtfxPDNi//03pcKFJkmE2F6NmLfjsGi97TkEsy
	XHEfPd9UGAD3qqMr82LKixiYu0qAG9sbW2CsoJqAVr9lSO1jJ7q5k9F0YdAK/zTIie6ilXnsRfuJT
	apTlufp3f4kNIZbjrEoBRF38oN3K6LvLZYYDLY4P5R0MJVcNfgcDjZHMHP+vZJR6vKFSzyZ3RQ/Py
	4knSUToqfX9M4z62DL5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSd-00000004XD5-3YJd;
	Sun, 13 Dec 2026 10:05:43 +0000
Received: from mail-wr1-f47.google.com ([209.85.221.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRi-00000004Vcq-46dw
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:54 +0000
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1805208f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156285; x=1797761085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=;
        b=iy1JyfDmi5uHPId9t5/FE2ZAZucFaLtdBLVtRbuXGFdeEFeC6sgYzG4+l1aoe3fMxS
         kXjLDNvJcRVnupybqqc73rJrkzBxKq4MiZq+kVZ0nqKEAOwmX9Grclflb6vcYuA33/Mr
         1Sn0Ek8xMLAKuqeitCjUZDhwPMiztjYRM04g82y+67gXVw2PLD0H/J2xJ2PF2W602DVu
         aBUcIHLduCNUlzHivVdRXxw97ktFj0892ki87AOqOGwOk3ayUhXMkbcq83FRo7wOsZjX
         dizyAVT7oMGfohkmtiRbVryfoSZRdeMZletyDnMtJ4zQeHsHEjQoLOmCNx8G3SXp1vi/
         9WZQ==
X-Forwarded-Encrypted: i=1; AL+hErEsL83FrIRgkIqjF41NsjgSzhGCaPjHuxDlXbVP2TCFb8BIxHSf1brEV+vv/5EAHG+5CVo2iaQ2PgjOw/rvtznp@lists.infradead.org
X-Gm-Message-State: APuU4Z+7x5I4lyeNDACOaQRcyqhydfpUMJugE8Y4mUvCTcavx2i8QFsb
	tB/NhZIczXbNBr29tkIRuerVdtUp5kpq63JkgH6euPPMSUeGKB4CVhE3
X-Gm-Gg: AZFdTZfOfDf3QedMl7w6UU/KEYFfW/0ywBObk0AHnI0cavsQfzGA9nb/kUmv2Kdi6gp
	5Od/8Kgo/1kUpt4+zbIW/6TR+Z8hy1uMAUbKlCnYydM5NyEI8PNRIwb2HrvyOcW/7CBHFygA+1s
	N80W3OP68TnLeXRJ9i3XBUHnwESs96je0SR7h70VN6df1DMeCgR4RdXT4/FmsmNCYq37p5zOzKe
	05JM5k9fs1kKLK192Y99S02I6MJb4rBwTm3CPs7RAjpVwNq5+ggmFc+svfJEAAKnQsZypTV2Yt5
	MF2/wmtwWcRRXiDxo0VNL7ICYvy1yjx/jNWwRSGk9SLLCm/qomAMDBgUr/UXDEDjG3ini+Ll9yt
	mRgqWgyA/43+rUq2D0MFqWmL0C/l1YL92+ljoYhULNlkDWtceLf2xBGYKynrfQzKJxiAj8XFq/K
	n2WSpoOxGU7R5sTnMbEV5cMXVJrw9ONI9bit0mxON+rsKX+NlK5UUmX5COzc02bbkfvH+0LXkv3
	lfzR8EYORQMUy/Gvb5ig5Hke4tqBzHGcHQiy0DhS1rJi3BuPUA4dRf0jOLquPSiiR5rCwDJXtQc
	aLG/aTRY63wOsYP0LcnpeGBWElK/+3PkqIN95sqrwkH4gRz7jmWlDAxf13iY58f1CDdwjZV+4XX
	9IGL4hoXtNEmDNOsQrOrijoha
X-Received: by 2002:a05:600c:3b09:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bc368d1299mr57301385e9.32.1797156284932;
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 18/22] arm64: dts: amlogic: t7: khadas-vim4: enable HDMI
Date: Sun, 13 Dec 2026 10:04:17 +0000
Message-ID: <20261213100421.907799-19-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020447_117137_393A6ECE 
X-CRM114-Status: GOOD (  10.38  )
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

Enable the HDMI output. The display allocates its buffers from CMA,
and the default 32 MB is not enough for a desktop, so reserve 256 MB.
Keep the pool below 4 GB, where the default CMA area also is, so that
devices with 32-bit DMA masks can still use it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..7409f3b51d89 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,15 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		linux,cma {
+			compatible = "shared-dma-pool";
+			reusable;
+			size = <0x0 0x10000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+			linux,cma-default;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -475,6 +484,10 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&vpu_hdmi {
+	status = "okay";
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1


