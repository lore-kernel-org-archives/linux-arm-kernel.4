Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DC0606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qWnIfMH3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfuwxxPF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=; b=qWnIfMH3Tt2bzM
	IK0cKnhiicd5xKvafdr8RJoA4zPCb4SHwJVj4n0tEeBaoPVqTrnpCo3jCvp9P4VEsL10POOwyJ2aw
	pTjvIVsZCpsUxP4DQuvRRueTPp6hznQr8QpNXT+doOGDC/ZiTWkZ+UMJNjI/NWjwyEzxLQzioIfVz
	d2mBT8P8s80N+H4pYKF+/Q7SuuLP1o7C1bF0bjY7LHJMjaIX5vcABq2bZM2lzqsljPQ7Z6Maq024D
	3/Tsiq4BJ+azX9rqtuh1ZYJCGFD/q+TFHhwJHZhc+PFLlZhT647re/9yJIoh9qHxpxqQos+71n8+f
	AVdYrCepsSEFqdFWh4Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4S-0000000Ae1w-0Dq9;
	Tue, 22 Dec 2026 12:34:24 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz43-0000000AdQr-0lQc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:34:00 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so6900305e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942837; x=1798547637; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=cfuwxxPFJeS1PLwKaAJ6aspP9fmaOnghOINLz2Iud8zyuyllOb1vXm6BYbwHMidtsm
         ccnVByZhlaglRn7V146hbOqE/AZn9fLnptll7mKd1XlNuRjF8aoFm7V4KToRuCJqfpZA
         X3tiNop70DdErXRI+eOFa8jxq3ejuNKtWZ6iw3pxlufPJe6wp7qy9BKZW8YvPL8S3g+i
         TIMEZTvmJgyF3x5F5XqM66ObfErE4sx2jU3YCIYTSBCDKHKuOdLiSU8a3WVWCj/IWTR0
         Hsrj5ax/8OOonGJWZRE/DdMOat8BxMwEF/0O3ilOK+x8MANqifIIv4Htzbj8EJQ+Ujhd
         SitQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942837; x=1798547637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=DVqv+OYbnDGRtNqVx4cm1cERppEX+cOvYgQ4t3J9aitRpPURaQgdu/uaizA0HKeO4Z
         1BE5PTYRmCaOKf5FvNkL536N8tgcuLAJ8RmxE35SGzg5VLqHyqpbu2q8Thl2fiOsmOrR
         6N1Ru3eag9skEeyPdtXi5eOQpfgAFEEbWdkDOAfI9Kb802E7U3krM1NWSVtF7v4t0MZC
         yeJrxdkr4kSAuMZnN60ZkfuKyTT/Cicb3iygbDc7Xs9gv/om1Z0gtIFS5Gf0mtxwSR/d
         gpyIKvZe6IPLFoDAnfmTVjlen0ar3LIRfRu+R4axnGnk1XF7uDCAEYIU5mVH8RAW9yC5
         0dHg==
X-Forwarded-Encrypted: i=1; AL+hErGx16TVrtjv3KyTWyxp0MZcSzGsaPami907f7pCG3fH/DmAJG9QPhQ/NZHJCXEPn1+6dEwNmvaYvZDLuKpqdAzN@lists.infradead.org
X-Gm-Message-State: AB4q+uHf7gw0coflsFSzrh7OVxHMgVUta7TybM8yjODi7DH601l3MlgM
	FUbj1G9kTfSjRC88k4WFv0QdSsmEEqEfKPBbs9VwkOZGeKL3iz8Fzi/I
X-Gm-Gg: AZFdTZeAWLwvT9FzhDPqBCk4tzzGlOquBei/vBjfPafge/OxbLZqzkkVDV1VX7I3gtq
	xNKlw/T9izkK+eC5AqPewwyjkEMWRHJ4g/lODy6j1njbSNu6ohJy9hB5r23UnY1jXf+8GrNRJpD
	iuYZPLBp73lrFV/A8KunTFTdLnll6rc1cmWgeuOpCEqGeJzSU0KKZVHqTuKNBgvS0yQu1vlnRRC
	cS8GmrD60PiT3EqVnxuqjYVtLOMxzMsaxjtnp5ZjrCbQihHWz4NcYRoU/mIEEZMKNiR3AO1WFvL
	FejFi7M/nJWMnD2fZJdHL2V8RxO3a4ere+1GPFvAwsoMv34Lx0FzwEhdZr9VHWAVJ6xj5vMjsth
	RTOsNOSzW7rFc9mVyBbNUgM2djcbWHeRvR/iU+7hsvIs5a6G7XeYn0N/r72rT2sVbjzna/tj0Td
	zpOXgezDcT+9iYJ/8i99vm08elLfu7lrr5B8ZbRtv8ch8xrQhxQuxg/4NJ3amCPBjy6JORJDt3v
	tmWmbnGg71HAP81o2YYa0D5wWjFR6ZgE4RB6ssu8C8Sw1F3C/9HME93lsUGxUR4IAFcp1oDAZ97
	0RHK0KgTFDmFuUG6EzU+7NVK4WqoFVOkMR8Ks3vwwxGtu8rPySlfkg+7EFwX25Rb7Ch2sq5IUDO
	THgrl5CCUB0iFoSKiV5W0
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr30428095e9.30.1797942837207;
        Tue, 22 Dec 2026 04:33:57 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:56 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Tue, 22 Dec 2026 13:33:52 +0100
Message-Id: <20261222123354.89289-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043359_565275_9E50824C 
X-CRM114-Status: GOOD (  13.93  )
X-Spam-Score: -1.9 (-)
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

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the device tree's assigned-clocks.

vdd_npu's minimum is raised from 500 mV to 825 mV, the NPU's operating
floor: the bootloader can leave the rail at the 500 mV default, and
PD_NPU must be able to power the domain up from that state.  No
regulator-boot-on is needed: the RK809 supports state readback, and the
domain powers the rail via domain-supply when it powers up.
regulator-enable-ramp-delay is an enable time in microseconds, unlike
regulator-ramp-delay which is a slew rate in uV/us, so set it to 500 us
(the RK809 enable ramp time) instead of copying the 6001 uV/us slew
rate, which would add ~6 ms of synchronous latency on every PD_NPU
power-on.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.
Keep the new phandle overrides in alphabetical order.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..bb3ca4cb6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -384,9 +384,10 @@ regulator-state-mem {
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
+				regulator-enable-ramp-delay = <500>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -620,6 +621,10 @@ &pcie3x2 {
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
 &pinctrl {
 	bluetooth {
 		bt_reg_on_h: bt-reg-on-h {
@@ -721,6 +726,15 @@ &pwm8 {
 	status = "okay";
 };
 
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
 &saradc {
 	vref-supply = <&vcca_1v8>;
 	status = "okay";
-- 
2.39.5


