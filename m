Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5B1606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BJ6czyDa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Wp+2uRrJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=; b=BJ6czyDaU2HuMn
	ukBd6Rvrt1m32qiPnBpA7pdwAiuvxnhIOT9YH6Zg71WDkAWM0GoKPcLHndY376rLXBW8FE83slzcI
	iHXx3MhUmlNCKDjkW07qZkt4AQfSQuPJvSQXRoaO8fH+JJXYIpb9brXuEn8ckXE8KJMYXWUMd5chQ
	kddJGMwRtrfNIgZFbccs3EsavEaTTBobizfOTBZwDT8ZDlqEvDQADRRNQAN1kqrWbJY78IJyblLlU
	7Ry20bn2m5x3YwRgCmP3CpJrzp5wU0G3DXInUXB1hbiyBo2S7ICyFva7CvU6gS/RoozpNG5codiaN
	LvOzyTC7hsRcixfwQQPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSQ-00000004WoG-46dU;
	Sun, 13 Dec 2026 10:05:31 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRo-00000004Vnr-191y
	for linux-arm-kernel@bombadil.infradead.org;
	Sun, 13 Dec 2026 10:04:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=; b=Wp+2uRrJxprTIeVhTswyVHWoEf
	OmuJhbyB0UV0zhQZPRN01/UIxxdCo+IDNcY0SgyrIpG9SW64A2JdMq+lVrC9OinTzNwuBktYeE90m
	1JXLvtJTu+x5N1RPgaqbpP6SMzPSUjW32ccZSM7UpWXJSa4sOR7StKHm1Pkks+u8mg9wA8Q2kUv5S
	ziuLrslkv0OFqttN3L6zVo/1kZqbrdAJByNCNRt3eFEJ+nTO8w6ZXW0wSLH0E8SYiPcfNQ49BCcuI
	z9LaVskPW0/qAsTHHUNPLgpFEleo9x/NgBajjm9XR4fEw8Q2fHsHplF788v+hjZ+VtpYRZoBMpz7M
	NqKCsNHg==;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRk-00000001VLw-15lh
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:50 +0000
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc36c77c23so4488935e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156286; x=1797761086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=;
        b=YSx9bdw9JPD8BhCjaqXjv3XY+P8yFNgdF3NrvyKNND/Rho71HbUmTcD/NyUqy0l7Ml
         08/b7axPbf4Fl/CdBp+3/egiZ7hzE6PT35XwYP6XDAYeHrpe3q87vp5YG4EgQm/HS7IG
         yqnCtES6YhUnw6EKajd9rr5dM6NmIbs4Obus160G0sBWx3x/b7PrLSoITpE7B9OevA1p
         0vmv1es6DYSMfrivHK0FKQvpv3hZZ/E2t7z7Ry+2D6uwS1ZODzRXaKCLDipIb379PvS8
         eNfhfmlQvpRNo/8qah9F7TFimVxeOzTGTfpWkVZOtMOF1oQ+8pNP7iR5NDoHaecoHkNS
         U/hQ==
X-Forwarded-Encrypted: i=1; AL+hErG6Ytt4UwDRuvzOAexa4SbGTV6+c6LR4Ny91LM96t3lkQc8F+qe4wEoIeulBg4QccLmO9jsl16MVD2FwV9XRmlk@lists.infradead.org
X-Gm-Message-State: APuU4Z+iT4Cs6XCyfoKyNK3gIiVqG1FUIQDKayvIPtaYJkS++urIw/C6
	tkPirioSReSw6g997mwF45xGJJIIAyartNN+fg5zV8pKvtZt3ekLZTS2
X-Gm-Gg: AZFdTZeOhSrkqh2gWV93mMvTMt5qw6ummJZY1nN1tKoNxcxFv+rGR+vVImJ9mEeKDk0
	vuCQs6L+0EQInMr/m5k0exbeuxfAJaJgvevAzThPPMJG6MQwP6z4m3WSkKdnpFYFc58PiSSaqU4
	EDWR+GMjvr7KTcAgIV7MghSJ/XvCXB2/6+67rfg5FY9i4jRrcNhkU26gzrJjSvEEf0HRCdhch/s
	VtnzQYq396e2XCnXjAJBRJNZZ8mucVcRtRAGLaysVCR8YemOfEB6lz35UarcvLsj0X3KjAEaVVt
	UdXnB24ZhIFPLi8slKW36g9Xm9LZzioTVyjNrJa+R3HNyALk+9kGSR2B/cjS7HAfFU7JAmEzFQW
	/4HdcRJqTSOebGZxNdkh/Om19+eCTL71yVTrXCBSxnRNBDrbKzBmdfuw4FyKFqtpGQPjI9mjapN
	scjungbjSw8f2k1xdMa/aOLYKT9gEEA5h7/M4P9yye58gyYeGoTzdMR3eLZDXaLnODNVxDy6cr4
	qhjqgJnD+27ek2Y13scPtZ0vhi6G7ZAZpsx81+vJwvxsxsB49IBCu5637O172WLKbZb0OTwj/DT
	/p2a/NXvTqM/qirzSYi0Pz7dTysuG14L8r9yy4YgQtFf2wEw2YAbH4U3A1yhHbgAtfrVx3yZemF
	A+NwoilPkpfs3N9V7yHICEncO
X-Received: by 2002:a05:600c:5397:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bc9068fde4mr24910885e9.19.1797156285892;
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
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
Subject: [RFC PATCH 19/22] arm64: defconfig: enable the Amlogic T7 display driver
Date: Sun, 13 Dec 2026 10:04:18 +0000
Message-ID: <20261213100421.907799-20-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_100448_338889_02B65F92 
X-CRM114-Status: GOOD (  10.34  )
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

Build the T7 VPU and HDMI TX driver and its HDMI TX PHY driver as
modules, for the HDMI output of the Khadas VIM4.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2b815cdf0b63..ab5d84911fd3 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1027,6 +1027,7 @@ CONFIG_DRM_MEDIATEK_DP=m
 CONFIG_DRM_MEDIATEK_HDMI=m
 CONFIG_DRM_MEDIATEK_HDMI_V2=m
 CONFIG_DRM_MESON=m
+CONFIG_DRM_MESON_T7=m
 CONFIG_DRM_MSM=m
 CONFIG_DRM_MXSFB=m
 CONFIG_DRM_IMX_LCDIF=m
@@ -1654,6 +1655,7 @@ CONFIG_PHY_NXP_PTN3222=m
 CONFIG_PHY_SNPS_EUSB2=m
 CONFIG_PHY_XGENE=y
 CONFIG_PHY_SUN4I_USB=y
+CONFIG_PHY_MESON_T7_HDMI_TX=m
 CONFIG_PHY_CADENCE_TORRENT=m
 CONFIG_PHY_CADENCE_DPHY=m
 CONFIG_PHY_CADENCE_DPHY_RX=m
-- 
2.56.1


