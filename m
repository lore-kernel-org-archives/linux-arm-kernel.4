Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F66F606A6A8
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZfXVLFNn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=ptXTfShG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=; b=ZfXVLFNnpTE0tf
	vCesEKfuh66tYQXABpGCZx3A0bbbJBF2G2reNfM94bc8ZZJ9b+4tydKAfb171+AzFofKfSLTvh32v
	VZ++IXIizc5juS5AN7WxkzMOutsrPr7xMSJoJtw+/G7rM4NcmSo48fZiUByLb4AdHDs8kNjlsdMmP
	AxeaPs02ECyifV8s4PTwP1EZ0hF+w2EdcZd7PqKY+ewLNvFuS/bJf50XrAM+zla/SyBSVAI204pmk
	H3cvWjqX9RyJcHZIRqpBwzA6hy3JYUFYAgJTLOOfW+UKsqjiHD1lsF8wCKtO/A6C0cNjEVErkxoFq
	rGHLr6j7kkp/J8dGNJ1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgT7-00000004Xou-1SZ8;
	Sun, 13 Dec 2026 10:06:13 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRs-00000004VsD-3LHw
	for linux-arm-kernel@bombadil.infradead.org;
	Sun, 13 Dec 2026 10:04:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=; b=ptXTfShGf6AZt3Y0PyUthUR3HZ
	2Qfs8V8hA+7APSI974A1s0NAX7R/OM3VLTAJHsZgnMBw1GsKfIrCGrIkf77YSWMov3qon4pVUfwu7
	21aoBduUCTfmggE2b5zGtfYjRxdxLK3p0ijLjHt/svtcZPxZ9IeIa00qBRksuIODTkqexKY4Ii7eq
	NFHklHJ27Kesy9IyAIO9dfsf22XXcOdDsOLe52nQ0EBBIRGpxvJZ9nlyN1Nkf2FuT6rvsyyuhstHu
	zQojaYhl2AinGtn6HH/jZU0uutP/UZXAnvvgZNihskomM42oKifSKXSASjNdyUBzSP86Sgpz00igt
	k35xBI6Q==;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRm-00000001VQH-1hzX
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:53 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so3507015e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156289; x=1797761089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=;
        b=hI+OsEbYEHm3BJAkSyKWfVlrtW9lDq8FxS0sMS75fRKfpgCHEjL8uW6b5Gncob+Nwr
         1/cUGFFn+XaCopItggQMi9JTl/Kgs68R3IS/JR3aBPxVYrN7Ukgx+Ve0U3iLVWJpbnVx
         tOKd7mJCnFIhmKmU4ax3YNn1Ia7cY+A8xSLMtSwVzYZwu8YQKznBWXviNbVITBmUZNsI
         cd7Qm+R+aUr8KcViXzL5+35KI+ruURTKtPp0/0YXB2JRVC4JFYZeIL4tIB+to8AnAuxU
         P92bZ9v5EmtHgIL33XOUvaaHENJRAkT218H1SudPU5DzR6JDYJ7RmpdZy9m1mmc3JdX/
         Cbnw==
X-Forwarded-Encrypted: i=1; AL+hErEiEeIOh1UW3oVSQWD0p6Nip3AavRRHR776nxkG7mtNKcw2XFnb6mQZliWXN1lL7mDHi/vBCx2FnknYoCar2bgP@lists.infradead.org
X-Gm-Message-State: APuU4Z+tplYpAdO6zljC91TB0QzyBBYv4is8ooSmQatJtsYN97X2ALmE
	O1tJlBQt4jxZsDTy3fGwZA3N6fkbgTp5p2+PIoIwNZZlYPltI5Kly0LU
X-Gm-Gg: AZFdTZe90P6IJqHA/8jmWTF7X9SkH+AJ4G3K7EQjVZAS+aBpE9vWU/5zukqXRGZmntN
	TkZGa4VJrmq14lWjf28iuzMCUzya75plM1rAIG+lLjF0U9k316OMfr1+Fxzw5IRze35GFs6slO0
	gDOmEED+ybnKxbQwZ0Lj+AMvbmlrOaVD/+cfGnwJ03JgHsUGm8HNnY+NS3fEEH+ZvwobwrUNP95
	klfgNaI/N0b0Xpz+gTKp0cf9IvxfZZozlfW63Jkt/3BtPQewceKw2BOg8xMzb3nTvQHhig+4Qvb
	6Gd+NsPN1lgnpkXXaAX2+Gn3Iyq1wU2vSx/R/0FNBf97J8E+69S9IylwqZHUQR5RWvEftI7fFuc
	oFiDMtoSm33jRH0EytbhIllukc7kWMnQ3ZWIu8Hsn+nnvN2R6995zYB55BbXZzBKYXrk4vgUaUv
	BjuKMyUr+IKMaiMK5+lJNKgVuSNNO99J5w+y7RiWOSOHT93HwdwK/0VOmTDE1gBjJKhqcjsOSQ5
	f/1ILAB/nTXkCYBA+Pe9AVP0q5pf5Jf8tL0AqVcmkAP+wKlooPuxPVv1bhXmb4C0pi1cqWVwwSh
	tpvC0CXOUqe6gv8S4+SRWuJ+sZmuerfcsMKP/q5lWsg1J7FFMTioRqHsvW+EclMkMPpBIfzrSjB
	BOqRKsOiAoI8lH2dAyeQk6l3SgdVW74Pzi8dZI0D7YUXb+g==
X-Received: by 2002:a05:600c:470d:b0:4bc:2b82:cf2c with SMTP id 5b1f17b1804b1-4bc368c8ddcmr55293805e9.28.1797156289052;
        Sun, 13 Dec 2026 02:04:49 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:48 -0800 (PST)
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
Subject: [RFC PATCH 22/22] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Sun, 13 Dec 2026 10:04:21 +0000
Message-ID: <20261213100421.907799-23-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_100450_538037_4D07DE32 
X-CRM114-Status: UNSURE (   9.20  )
X-CRM114-Notice: Please train this message.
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

Enable the Mali GPU and give it its supply.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 7409f3b51d89..f69a3158c4d6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -299,6 +299,11 @@ map {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &gpu_thermal {
 	trips {
 		gpu_active: gpu-active {
-- 
2.56.1


