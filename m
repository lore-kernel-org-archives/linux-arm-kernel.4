Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FF9606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wyxZ8eqB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrg5VPKF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=; b=wyxZ8eqBWeDLoz
	bPmVLHlkbzIKQuXM0RTWltvogIlhxxJezIkdfyDU/POb8C84Cg2vodVciAuXy4kNGUTDgi5r/nMcb
	xJJO23EE6LkUF9iOnaB0LnP9AVSMh+Hl2m6CQ3xvUnUzrLkF8P+ai8v7bWPs3yGtpt7SU4TSHPG9P
	sEFMGec9rUmtmG+J5gwQLpBxj4XCjiMHTWDwczPZrgWQ61HvuYx1Ef72kEVoltNAxS3q/6CI+8OiO
	9zLZqRn29g1kXEpwzXygLgbRN6y4+yMqsHri7ASLteBYY2b7f+stCbhJ8RM2itaGgJQqyuCS+Wrwj
	SbLmrPE/0A5ZLy2C9Kow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0B1-0000000AnKE-3af6;
	Tue, 22 Dec 2026 13:45:15 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Aa-0000000AmgJ-1zk7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:49 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso134316f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947086; x=1798551886; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=xrg5VPKFsUSzgNjfPtxFExMhM88ex4MyrK9aLW587Pr4XKHH8ZMPkTw9BDxSUbqGil
         CaPfZXusLTcZCv1pvImC/2rRwaVbQdf7eOrbmDtZ65GFLR9GnQNKrAmCg8Xi8SUsypq1
         kiHSjSArBklJmkIgDklcUY2BWkkB0gGGyntDy5GzzpxNUO3fqE94xCCe5Edgg2EOoExN
         Bc5xGgMkQzeg9Fcuf9zf0exGRms+ANNKgr4ILrf/QipO4hx3KPOa+/jHw0P2W7RB3IO0
         EMD2pK68ADVxMA6pp2Qum+vA32i7XkZvRa5ENicc64e6SbwXGeyT1+T2ZQNOcDJfcRxJ
         zTjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947086; x=1798551886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=0xvKc1nMyRHjmaMhwh2RDaldM7+x1n5Y3aCUzfp6w6MGQnPqGaEG3v2BA3iGnEmOjA
         SU76FWzWJrQJv/AuXU1hrGBGLBgbhHXUcZhu1pMqzVwWgM+BkXwwsIC/16R62MefF3GE
         4PovG4/S5JxV+W//vcs9gYHAB4rlKNZctGjR2CqHx++N2MEbY/5hJSV4qSf1baeR2W/d
         njYOzluxMlV5pAyvMPrYBao8Xdf1vDhcIX/YtBZjNN6rCNhx+XsoaMWO8CBd44TDGRvt
         RiJhL/HedjPL4nOPoN0V0Fz6H1N900AzZU2vIfIfsckImqM4xKrOJLPtbew9uGOoEOPi
         e3Gw==
X-Forwarded-Encrypted: i=1; AL+hErGF131Qxlc5OMJvsE1o7kpQ3eUt8rsJuaMHGCm3Rq9leUBS1VohKzHBaoEryDnwULWPek3a44Lb6ZCw/NzBsTM6@lists.infradead.org
X-Gm-Message-State: AB4q+uHmXu6U+eHhlfSzXktu/Xw6ZtHXYiZMKBNcCF6Hv04JjhF4XQZp
	2+ATo7Lb4nGtwDopTOOZfQNcxFb8X3TGjkCimS35bysKAQBoJTPyviz1
X-Gm-Gg: AZFdTZd6ilg0Rf1MBJvZKCew+UkF9UstlVS7fzhNHUXLB5R2o+1qPXP/vYW/HVBXE4W
	NOnHcuTdYoy3EwzSAvtfCp1wbagSBurlhCQwSdt/hGKqaDOdo8G9DhYLSPSBIayIsr9xuFBm/62
	ZBKaOucgGqc+nyHohW5D8Dk4mBYxurxLhwsIoFZtllDp2Um6YcvAIxQHJ9Cj2F65s6cHllRcI8X
	zv85+zLu2f+o/hx3f/8I/cSKLJrdMAJLzuuWdiwZ4ceAuPGs4wf5aG8lZdOkuUrjI5rZs5T065V
	lN0HJuqFVldnXW42zqr70B+j2HvclBRRjyNgrMo9HV4s6WtamhBrllkEFMRF8thuRR/IgH/6zG1
	Na+cZJb+fwxfTIdkadhpf1Us5Wf+NYLIbdAwQ7+RDnYPy+ni56MPRCGjO98gChVIYco91TN/EED
	+SH4igQ1gVkeExUlkuDumDXaXw58E6azrIvIA6WnsKqj4uBmsbfuF6DE/V6d8BvbMDBjriLg4CV
	gJSNBu5QE3X61VIEndDC059LQia/fBoPvE9l8Syvm0iirNIS5mivWzqefmsshU2EE4C7darORxk
	Kit3y33SP0/VSg8sMEEbUIbMPk8P3DnmyailL24JZzpycFPAa3V1rBoLSTwmvsZQYN4mXTYYHdV
	J8ts7AzXjrHAEEbYkbjKIajQce40GB4yIKtwPrRIsgw==
X-Received: by 2002:a05:6000:29da:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4effbcc91b6mr3009608f8f.18.1797947086376;
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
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
Subject: [PATCH v13 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Tue, 22 Dec 2026 14:44:41 +0100
Message-Id: <20261222134443.120120-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054448_533069_C26E1769 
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


