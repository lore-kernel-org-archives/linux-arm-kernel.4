Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAF9606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 23:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1v0x/hGi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5OfobYG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=; b=1v0x/hGibnV0Db
	p2XCq2p2SgiTeYpktPTTT6XXiVCQSjovBW1oyfVfVGGqFGbw2HhkQUpNYghcUKBpszWvaXf5KcqeY
	odr/bH5ITPrdfEOj2Ib4xOEqSCEbVZyWBLlX6YWwF0Tu6IB7YwSU+ijrpKk2cRqt2KSlMaQecgLOQ
	9AuR9eRW8pQqRumYBLPHbCCxBnJE6c5cSDvJ30CyEJXoAdgBG9+bXFNV9aL2cyxxF/nA1A7S4NQaK
	88maDEoE1SYlxLlFBt7EGqUEAr3CrolOOA8RaTb1xcQbkscB38c3rO461PcXF0C0mKQZFnh78RUVH
	1uBkWrOG1EDd4HdZSt9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ6A-00000006skp-40ky;
	Sun, 20 Dec 2026 23:13:50 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5Z-00000006sMQ-2cQy
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:15 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso280071f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 15:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808392; x=1798413192; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=t5OfobYGsmMVZVA+pkRLLQXIQnwhJhi4y+nzUSBBhAea1sGK8gRgoD+isQhmrqFpbp
         QVs0I0TfrrhA9MUf/EWr0sLcTO9ZuqDq+jltBVKXo8mfAkjkVWejrbNjz1dJZL7awxrx
         kqFdSCKhrSGmogpvkc2zi7DerMDPKQwpEnct2CmwRC+kHxpMXseYxmtJbegkGd2idi7x
         rJDLAK2DNSdMeD5Gcljcfo9PUfm06vauY8g+Mf/iqo/j2K9CWow1yVucOFs52oawcg4t
         AGvigtlGGiIq0fjQ8H6Qcp5P7kBAT+UzSCpFrP66E92vVlu7sOA3IIpZh6fwrHBXPo78
         2Byg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808392; x=1798413192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=uuAQ4LebUgFO8l0TUWVQkcxMwReiYuUpkIoHQ3OO0eXW6KjsyJKO0psBRztjuHsbAa
         UrC4tPeoYssroDgyiGZQdDTxz43CyXUAihKD5uC7facmrClxigciBaOrFLaRqKiLp8kG
         Ydbkmkb53wyQl0wAuNWObfM8keSWA79MpHSb0WRyHDvI/G0OygMjecTMPRKrAKiG/owf
         sG4OZdizW5+/C3aqX7GRpvwwfUZAK7FMLYRbdBIKVOfFei4z/Hm3M7Kc4tQd4PDXX2KB
         vQKPYI5RVyzjevUj7HqCY1BSSvQW0grxWYqT1WcZphfVPaA1U+TUP/ftvWOJyWmItNco
         Trig==
X-Forwarded-Encrypted: i=1; AL+hErGknPfccqqhwLsVrAle/Wfic435tBXxJLL6IkeY+hm0tA5DNM60ylo0OEhu41Mw8qxJLXPqQ4/rweFVedYWWMJx@lists.infradead.org
X-Gm-Message-State: AB4q+uEGT+plc1ZOjB+Lcq4cc0eG3lyDHGB9q3/F+6oXJPI1igG8epPd
	7k/8cdlvjQUhfk0DnZE+Ag3kONZxCDeyCSKI0HozWzIwCAgKX8JCIxOI
X-Gm-Gg: AZFdTZeuVjZzhm8caje24NQtPJA/xpSfgekerNhA8lHhes2Y2THN9f2ESbJKBQGOUZV
	ecnu8MbY1aD1sIJRkfqUMIImgJ3cRHm4WHYZbqy9L+vLltzKnAqmxqZj+32efW4vNQU4oT3JPyp
	WppYZL9gWzJ/UrHLBm0MaLHSBvl34Bg3y2AE8xd13KB9yL2rq6glK+kdq3KZIt0WlQuLgjK2gGS
	wVWES1zyO5LROux/ZxwKDzNOYl0J7GvEfluvCJQmxMjXFm9MftaVFp/5QZSNqdi1SR8YIOPK/3d
	8/rmtbDrh8PhLkzeC37Wom/xIzIecB06f7kJeiU9GGY7obuG0bWYzTsHoDzZFFbSy4Gc+UydXv9
	fHwtGZEYz9ch7HZ06boZQ22xwhvwXjvwaJNkIFX1Hcf8wNA2GjoUfepSBp9bYervHipqUOKvb8a
	fvSs4E23y8T1AHuY3KnjPRATmYLI7+RT59AwP2SmSfWZsMjVtOMInqByPMtNtcQx6UOdnYO/uAT
	LT4jaCX4JtTWOQd6gwTUSeVbwHCWEBn9try57R8LY5aP8ihYlq2jUQFsQCs29bt+knL+Yny0J/D
	R+8Fj5j1R6jSNS9+AiD8DQ2nrsYF31ygdeAgpwmoZIEYkK1AEQzfzmht2B5BLaUHXyTATzE/FIb
	SM3HOP4eC5EH5zj2XEJrAjGn6
X-Received: by 2002:a05:6000:2c04:b0:4ef:db55:68cb with SMTP id ffacd0b85a97d-4efdb556a2dmr1460498f8f.29.1797808391974;
        Sun, 20 Dec 2026 15:13:11 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:11 -0800 (PST)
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
Subject: [PATCH v9 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Mon, 21 Dec 2026 00:12:58 +0100
Message-Id: <20261220231308.40951-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151313_735083_0B6692E1 
X-CRM114-Status: GOOD (  13.09  )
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


