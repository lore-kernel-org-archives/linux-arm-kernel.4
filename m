Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763FC606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RPzsdJxi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=HhyHx9mh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J2Xeyy1i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=; b=RPzsdJxi6KL7WD
	wQAo0kRrP3ldcYH6tsPud27LZ8CLWkJ/RihyxY1CThPIaAJHlY99tM5e+qpqek/PWLjfpne1DPLpB
	W4QAw4SolHKUIm7MXiHtGBGiP6GkLAVrvAFcmW5BxqFj+hJCE7VzA+JXFIsFTrKnuJbvPTFB665m/
	U9x51bOQT1rIWMm7ucy6OxFHORqdIKLj8x8hfjx0Ab7wHLPiPlQ/gkQ+QL/liuFw8Rzd2K8hp2hOE
	jrJ+lSgkyMJm3qE5ZfN9Ih7QaCtbJ1axLFjUpUjuewGFRcsyIsB+QWz9p4iYbPFUPX9VkvNjiynWR
	XNpBQ7NzhpEbLNsCdh8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc2I-00000007uQJ-3tsE;
	Mon, 21 Dec 2026 11:58:38 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc15-00000007tF7-0pJx
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 21 Dec 2026 11:57:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=; b=HhyHx9mhEoYGwEB+LH3yNZjfoI
	P0Vv0DKqOCX6X6cAjvE0I2iP8GkdjKBoxel4h7KN8E4jOCdAZD9a6a6qVhasZKSmVjbVfAjAsQa7x
	YFnk96od8OPubUIi5z4CjnaA5LRLVkKHAQacTlgCRfUAO//G409vaWI0+D5zBIHBavAPNLMsZv717
	w0S4iWarelyXDDSIQTCvTKKIiMKE+YKHYbgr4tVd78Bt+g+iai29/pabO6kOpOAHZi/TXEqpimGgh
	gmI9JS3n0epprNTTXT5kF0IEUaf/YxCu2bYpXSWkJei5JAqoPI0uR0KI/bvQTP+YEYrPQMNmCfE+Z
	PmIMtgTw==;
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc12-0000000AQ9A-0yvq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:21 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-49d05d51553so26957315e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854238; x=1798459038; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=J2Xeyy1iAKZ4jb7acnglff0ruDb4+NKeKRa4R473t6N0NMLN9/hgD/+G6+zvyLNYgq
         DrdDT9+Hir21kcjS0NqSLuDkbbZrz0qaUDCL7TueUVVBheMrGcEqoII8u8PDzt6iVMcs
         ru8Y4UUCo+EcCKn3H5BUlpXZPO1wJqLIO2D4QrWKBb9vnfQj6NfHri1y1CYlyFX1HbP6
         qkl0jGbNwUyqXIlTYQoBI6G7q+N/7uNG/BUmtxXgTSyN927ohpBXm6AjjyvJGzJISiD0
         L6uKKnvCZ+V/EsCMhCYclFJzdJk/AT3wPNtIjoM5RyoeJFwp7g/IBo9N8yRU9LLk/QgZ
         74DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854238; x=1798459038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=ebdUkLOyrV2oVYwINxiEaswU008RhcMgq8t44GaboJGZ+tFu2KAcucInNuhjkaUpyI
         EgmyoTu6CVkZdmmFzgkU1kUvUGbCMhGJiCYz1ap+ES9/DCcKBXHHIZrIahFPxQ+cK5J7
         VAJoLnkOvltM1C4IcRkHtSqL0rvYAu4MZLZG6MsmxlCSccGR7SrLZwh61y6rsv72tMc5
         sKd2LJPCw+iFFG8SNeCavG7fcx7G4WhRfhiawYDw/G30FBtnZkLMfNcFdVTXjPpBMxEd
         i1o7ZGgoj/fVx6QXmVBpbbZ0yxdlYR7AZVgkhCqDoB+3iPQrx7YPs6moX9ZlSm3BdycN
         q/7w==
X-Forwarded-Encrypted: i=1; AL+hErHjzfepVgeaIpKvvu6uyepj7tpQuvGaR8EdIH+dKc45Ssl7g/jvpPpY682iTOefhtf/mNuMey2GNtJzLfN9I/a0@lists.infradead.org
X-Gm-Message-State: AB4q+uHZyH/3mma0wt8R/vAsUwsOGcTkGU2wSuaYV7tsiWf6APP58wog
	52V331JLxliWHIeZ/ELDHp2RAuNnUAhJMPlT9b88lPxofhptAGPZpzwI
X-Gm-Gg: AZFdTZcneW9Pr4ZPGG5sFmE3szLJVOrDhVowdb9DEmkklfukjIQHNRRHysHFci2NEqp
	LBc+zMy0pPZO+glymyZ4a8cOUNx6D+fgNRXqicv/JaHLyjIrNyMg30ZwkiY8WjlAOZZRHrQZqtJ
	pxKELSJCoH6Ps1XfOs20A1Our85zDMgmiQzgRRDhF8/F10slERX6iqEiC9EM4GISvUb7Q4L8dn2
	Ag43pnIHDDWgGRopCBcG9Z2Wes6FACwM70surISn3Ii0m9VARdvcPqnpARhcwiY2ESVBTRb10sy
	/rGb20upne0CelbJ4OHAuCaDepj4UEoWGZ6DgyHYtZlET43f3SjYMYlH6YUCDfMYflx08FWWTIf
	VZK4eo0OXqYwEHbVvx4ZzJvPiM7b+YRpROF4bbqXSlGQnG1mkxjAIz0TSJI01lYwoyQCJeo0LhD
	MiAg7GhEsY6AnAXn8PZKU8fEth8SkCrOnGLQnc3aG+Wb0urJWpYS9BAVqmtbRQx+beGeR+Noixn
	F5+jKPkTlnkBiNgyaQeQ147/Bo1XKHRCGdrBHHzdbcGEqd2mU/BGe8sbt/wXmWD0BzEyZdeBhYr
	IcN4WUVqcM8AtdW5uTYO/yRowioUlzW1H04Tf+YMu+i9t+QG80XEkFF0SVEIOBj2QuORxQaFxhV
	gpMIFKwIlv1xigE7hcoWUIsIQya74+ojHzP7NqNchmw==
X-Received: by 2002:a05:600c:8b66:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdb2533710mr111113035e9.7.1797854238419;
        Mon, 21 Dec 2026 03:57:18 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:18 -0800 (PST)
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
Subject: [PATCH v11 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Mon, 21 Dec 2026 12:57:12 +0100
Message-Id: <20261221115714.99826-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_115720_400858_BD99B9BD 
X-CRM114-Status: GOOD (  14.47  )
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


