Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AA0606A696
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LmjdxNiI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=paqc3/lO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0OzoEHu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=; b=LmjdxNiI/GsCQ6
	xO0d84zIx1JQ0A5Ps56SnaFFjrvZIK6WrgVQWr5UUmj7/T4+XjNFWWmG9En1GCYDg+M6qpdQT8zG/
	KfpjEVyh+i5R1K6tKzWoHt/UJKLQxLoWoWsXw4DaMaxhPXdyEttTNPoPN2P6BvoGrjnSbMB3sCahl
	y4TCVij+EcyfvX+rRePB23kGCeDshBjAynX/3jXrjcN+nlMTEMlXIZttKstSvpKlkM+ugS6P70V4M
	kOlLKPyia2tdAVM8InxkcQ+E1mq75hn51ffdrNcbtOFW+dlCm8aArmNIM0iXqSa8bcqMkTThMQbTA
	q496J8a7zPBNmluAKS7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzC9-0000000FNif-3Me6;
	Thu, 17 Dec 2026 00:18:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBp-0000000FNOG-0IoO
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 17 Dec 2026 00:17:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=; b=paqc3/lOulJl7WYT/ieBbJmE0l
	nYVJOndUeBPMs4KES1cK4Zy8g+KLnVW0f3PaZSjlKE0jJFhSOlY+hFZD0brRAdre/9Evh0GGbk/uv
	UW+1DCFNzn/pdoiInYbwkjqlN3XsXVCO98Leis6m2QNS22/CGT2wNpj7rVtFoqnxgn7YH3by4mk/z
	DEwmpcFITIQAvHhvRpSWHltPM/hlYH7hToniW/MDdaXS0a+saKvgfV8IDMgkw1uDxjz0BMYmpFb9E
	MELbyv2XQq71tfkp+PFglTrHCp/xyIGGErxlaMo6me2jglLvS//aZ5oFO27zbJ+3iL10aF5arVmMh
	k0Xqg+8Q==;
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBm-000000078KS-0Cfp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:43 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso70419f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 16:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466660; x=1798071460; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=p0OzoEHuh38PaOY1osOJKvj4B2xwr7vUkAxVflf29IhIY3rowG9QfM9BR6NOy85RaE
         jgdPEeinKuDiJoTHujcXBOgIEI/dx/FwksDrWLglcYjBHbfNz27d28v1GxuHcW1KNHvn
         Rjwqoa7frSzLxg3njMwgWojBZm+SPI6eTlFisek+AOqSsrIbNs6RWw6pG2dix2POlNeM
         tEWOELw6lFdvu1G+l7B2fG0gyBiUq8s+g0p5uFXF4u6gLIP5GX3uuHHPqihMyUqP/GqG
         ka2tmVwI85eoqIRWrulM+1Ha/IrZhj78VXTOJHt0fnQ0MDmanDU+VMgMJ2nynJFZv1+Q
         lmbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466660; x=1798071460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=F+cVWg3vpyTKwsopcS+ytzOr6CAk4Or1TQ7D/+lvEvRVohCgO1GOgUm0jz/Gy04Znp
         Y3MHoXDMX8Nn8SZD0eb/ZxUsPnJf8AdZve/iohg0xzAVKvhVMOY9Yx334ywsRYLs0f5d
         lEt5tbuKUVLnWvdkeVFLbXG1gkcweq9sScxnSEq5vDC6gOO8jrFvLANzu8N08uWwOTU/
         3j6Pafibnuh1KCjpR9ekoYICp3IVReLl3JDjiF7eYeENrA0WGlRpLlZ0ADUt8hHkX4Fb
         t+pHmlqmodhv8Js5AcpkHvuUO+ZjxnutlPNG8KP00gpWE+eDdOZCbKXUhG3mbgM4vS9k
         Prpg==
X-Forwarded-Encrypted: i=1; AL+hErGhJblpRfI6o/GKmdlLqkoQUBi/YvJRqgdCqZq0rbkJG3b60I8C4pOL78u/0x2colr3YyQOsk6ZWFculX//gk02@lists.infradead.org
X-Gm-Message-State: AB4q+uEKIagk5xKMQ5OGjDgYvmyRaF0JxPU42VDlRaqgRNbCsXbdFCxm
	B/fOnS6keg0rhk7yV3KivfHLDbrUmbJrCz+aPJIS3MyYG64cLnuFYYwR
X-Gm-Gg: AZFdTZdB6KzrXVak7jaU9E/NO/y5pebOy6nB5gh8FuM54F/NyIPEkL5KWdf0C35QCkK
	5IQnRFd8RCIhI0Z+8LQGXNFzaZpXKVIo8MEg6At20rrFS80y0sby6Bipm5uK+a/xFPWhnO/DTtW
	Fs+hdnk0Vg9bwSKlZokYDSDvPZugTPuxuQ8H3fa7d7u4mWHUMHWs7oGM0s5S+NOPWsHzwOdgry4
	xMjVCDvEGMnVmU7u/bnipUalXCUyV3+odyk5VvmMq33+/FSNTD0caONqNc2DcV9sWrlSjNNIbS0
	bWJ8P1lr6M64Kj0R0R+UFDAVkEMYjVEZOg7I6zCzEno8rNMHCtMSLkdhs08FqRDnJnI1SWJkNjj
	WFFyZNa6eoTKd0qRbRuv8Miab2KXkBDxyHykexu7RXsAi77vvjd6ReNOAwZX/WzUeQEpYj6bkTZ
	gpZBSUswdbmSt2m2h9Mmqnk1toGdsrFqJviaJdp6IaaihE4YdWO6bDUnmruj/ppfV/jJaTPlJCO
	ZLfkKXgMR5txfr2BJph14SeLySz1xPJKPnWzgms5Z+qFvvnYPKDT/Pa/VM6fgfKUOc6DDTfM9pK
	QIfDpCo+/eO6lHRi7CA/22NThjEKec7i1LebsjXl8D7R+WYEeprTYgGs5lbBQIIES5proZAmbZ2
	r+GIamsWUY3htgU5Ce2clUFF4
X-Received: by 2002:a05:6000:29cd:b0:4e8:ce77:9a6f with SMTP id ffacd0b85a97d-4ec1d891d4dmr149606f8f.14.1797466660282;
        Wed, 16 Dec 2026 16:17:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:39 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Thu, 17 Dec 2026 01:17:25 +0100
Message-Id: <20261217001735.3242899-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_001742_303173_1A53041D 
X-CRM114-Status: GOOD (  13.85  )
X-Spam-Score: 0.1 (/)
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


