Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777D1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J1g+LivE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bO+DsZFJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jUBtOc4V+KlY6oryoAA4SRB4u7N/rpnb+2azAILqlzU=; b=J1g+LivEcayR4S72atsgRq2r32
	iWnIhksYjNH5R749OtjE2m/1xv3qvdoS966DtLnKazcjn4BWh92VRJkbmc0AG23Y9HLkSBX+FJChY
	K8GeBg3kmLvIIRPcIZ2qaLJ1zEVNHa5L8D5aLjt+kFTiwLAhTBUR/kalIl+DdUueVlmq5WIuDPrnl
	trJ6fNPr5aAGskAZOsGa8/XpoiW9kMtS/ve4xtAjblEfkDwl8BsibakmYfO/IMTa6B0CSUhbqE+lZ
	EKMe6Wo6M/O8q7651H9SNwjTI9RIi7pWMwzMloNjAu8vcEBsYIFZiTSX+rObS1lxnBJ6y5Rb02UGt
	KeXQoexQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdli1-0000000DDiJ-1L3i;
	Wed, 16 Dec 2026 09:54:05 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhj-0000000DDN6-3LWE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:51 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so17683965e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414826; x=1798019626; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jUBtOc4V+KlY6oryoAA4SRB4u7N/rpnb+2azAILqlzU=;
        b=bO+DsZFJJc0opd0sgyjMnyc2Ff9bklHtlCNP1xhIxGOrC1PT3//ACyW21EE2oRUpfE
         tfz1ORmKYiFzXxNKscG9MCsoDnwYjMZ+vm98q8SYLrqj7rhamRQuEH+LyTYXwgwxLZhI
         sx6AEMrMfIzbnqiu675z+iewasI6CJ2P1X1riqKU+wnJfgv9TA/HLZcnpIjT/PYQf/lJ
         aLlX8MTXMznXSKroDYE5v5A/kjIZty+btJdfMRmuP/nn+2uA80SzNfQ+ylEiBZncuHDr
         dggRmAxBCG+P1nkq5cD2hByUe/BnX3VY6noRNNs6KsGfCYRYBQaHNZD3wRhxG8kRtR5R
         NeMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414826; x=1798019626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jUBtOc4V+KlY6oryoAA4SRB4u7N/rpnb+2azAILqlzU=;
        b=JbtkqP0rls4mx9J9nHOMGK7IGzwIzKv5EOpkMU0QFc745LwCPevfO78STnPVfVAoz3
         892CkPWM7n6C4El5EvUCzPa0Gm+lOLikNDKviDTG9bG3fIcIXMlYz/FKRfw5+TRMYgWd
         /17aM9gfoPNTowvuwyOPWzn1K2J4WftdLTSHACWV6zSOUFDS2T1rRO5iWBF1xpE6ROaM
         yjgkevsq/kMrxuHjSq5SRArEbS3KEyRa4gwiQqCuTQceBFxQrBy0xH3NFNCOpzganw2i
         MI4SMtjQnnY3SECEZ+Q/G8jqeLZGvORLHfxqHBuwN5ueCFhoRdMiIKbXiupCiB9z6cZ/
         09EQ==
X-Forwarded-Encrypted: i=1; AL+hErH5P1Bu6clO8EoB3RcgrSPkJc79TYiFGJTmvqE2kMz4pGAvuV3x3QyvZL4gA1R6hF4lUFFv7HMAGwMy8O7N0wru@lists.infradead.org
X-Gm-Message-State: AB4q+uHRwD+MKUvIx7dDz5d5WaGzYoS0F93+DcZULIZDXoCWNoiaP5dA
	5US4QLZAoPtdnHLy1VCCWXEHYZ7YyZX26Jcewlrvt2Bsxss4srr9g+qf
X-Gm-Gg: AZFdTZfakU41h9yRVmS0XXuj69GqHU4gRqIIq/fMtya4kIAznaf/XApis5qnA0EPNLQ
	K/B1w/k3xc5FTCwHjWVoYi3J1hopYmr2k3oZkM1YgvGBkWfckaBhoGlTXKvH/tdHh0dmkSngT8n
	zzyFo3vqz19vlpo8k+2CXHP3HDGjcXMqbWP+5BpFtzhhkQuYqILzX0jDagZ4feazvlLkBDQ1325
	7jdVnU7aXkI/WcBuglLaDmzMs0DoxQBXd/e4Z8uR5OtZUduc+KDle56efMWsgeWO8r6mkuY2lNZ
	a8wfsDo+N35KDI0tPQqcp9KksZnuImLMB+pS9pisQNgz9eXzB9C/e6CblP2fCVC5BlOOFRz/X2l
	EQNs4WlKuNh5r5RGVY6N2nPq96O+8MDCsrSrvHPaNnQPKnUL6tQ7A/iDekIsIlGZqN5lUcouqCk
	sX3gMkhrvfH2/iShf6vsdXZlrL9bPcTbAaPyx1RN+uuCHFMiHRidFLp3UJJuJVu/UKxeorG981W
	09CELppdEzRF1VUFbxml+TGi8tNCu3clUVmyPIQjGl265m9GXNpWNLnzjRgbGHqJBHC2sOEHj+p
	xDizM2DQEfm5JNQq3vfLyrXdU1AYRstxMa5hKC5UyqAPp6/qr8LkZqT9n4mnsla+bWux21gzaan
	Vro+CE5U62xq5DG+xJUj+
X-Received: by 2002:a05:600c:4fc1:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd93a12160mr28717065e9.9.1797414825956;
        Wed, 16 Dec 2026 01:53:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:45 -0800 (PST)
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
Subject: [PATCH 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Wed, 16 Dec 2026 10:53:33 +0100
Message-Id: <20261216095343.2504526-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015347_889017_23A125D9 
X-CRM114-Status: GOOD (  13.03  )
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

vdd_npu is also marked regulator-boot-on and its minimum raised from
500 mV to 825 mV, the NPU's operating floor: the bootloader can
leave the rail at the 500 mV default, and PD_NPU must be able to power
the domain up from that state. regulator-enable-ramp-delay is an enable
time in microseconds, unlike regulator-ramp-delay which is a slew rate
in uV/us, so set it to 500 us (the RK809 enable ramp time) instead of
copying the 6001 uV/us slew rate, which would add ~6 ms of synchronous
latency on every PD_NPU power-on.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.
Keep the new phandle overrides in alphabetical order.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..fa745facb 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -383,10 +383,12 @@ regulator-state-mem {
 
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
+				regulator-boot-on;
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
+				regulator-enable-ramp-delay = <500>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -620,6 +622,10 @@ &pcie3x2 {
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
 &pinctrl {
 	bluetooth {
 		bt_reg_on_h: bt-reg-on-h {
@@ -721,6 +727,15 @@ &pwm8 {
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


