Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800D5606A688
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eXLjbMJO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HlqN1Q16
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hoCZECPIuMrtVwu04y9xmWUBJzcSTOeZSnesgqWH+30=; b=eXLjbMJOayDeBf
	PQ9e1ogt5J2CCgHKnxIGLEpKCZ6RlRlzBNMlnICY7ZVayXc4QKuPZJ76zHl53cVR6oaR65ZswMcC1
	kepevXKEoiGrQ87uxLRjvtqDeTkPLEOLieuGBKwlgNaZeYeh2Z5YniC6ZRjOkzIleQ+zu17PUJuke
	uKordormOerounfYwM7WrnL4Zrg1KQp/jbpAjLt5/YdPyk95ZkGhGrh+jd0HEQZYaJyw5zfaZIF/Y
	stWoegs0tf7aXc6t5UWXRmYWNtIUDNrK8paW5UhZCVs3mcxRV8cVVnLj1iRXS6xyOGAhnGNOkmXD7
	o77mrt+Shkska+pCTeRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7E-0000000Cu50-39Uj;
	Wed, 16 Dec 2026 08:12:00 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk73-0000000Ctq8-2FiH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:50 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-490d59c3edaso1036354f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408708; x=1798013508; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoCZECPIuMrtVwu04y9xmWUBJzcSTOeZSnesgqWH+30=;
        b=HlqN1Q163RZnA+0CP7c2w6gylsH3XV8OruSeCNz7nPucMYAKaWPCo9OrFMbw8DOzvS
         UD+5X6qXcLq9ubcBS8xFsfXE+pvcMXD44Gk110fRGBTQPIktrZqJPhGfxNpkj8LEO8eV
         8nHrahMSHfJpaUNyPdwxCW0hpUNBwvJ16ZQJKL9guUQNURQPyaMzHPQGMF1V7XmFWtNg
         XnvVjaVREIoh1NKQd1wDyYcl8PEkfvRhgSn6jf/M6xfN57goxDE5z4+3H4uxPn93cJIr
         9L3lpYdwUGgbB0iT0hoSx5xJdtEs2rxgmBwPlYVE23gMTKpi5ad1YF9uoC5e9uxQCGYd
         qQTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408708; x=1798013508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoCZECPIuMrtVwu04y9xmWUBJzcSTOeZSnesgqWH+30=;
        b=rd3ZoO7II42csTspBLWG1hpDilyTlGkUqgSP4PewrAHW+uuq17kvJmEeyLivX/sjZs
         Hk1pKQjZoiaPuy6NjC6JlNnNUFGAk4DH/SbWsVAJyUWIH1Dnx+0TjfCligAUtZpVCSV9
         GcD5xaQFanDjr8byAWbcFwJEJUW6iVaFNA1u7nkqjMifCMQn70qOu+r/dpKgo77WchJi
         s8v5CzrErYTVnAurzw9WxkA1w7WihohkJH/7fKHn3xe7qOFpLGH2dbQOfQ13ziLSM8JA
         WQ0UZ1khXSkZCat9yGiFFIN1PfCWfGB5i0ihU+MFLP8MRu2NkEG9HZeSScGFnF8nU4oC
         YOSQ==
X-Forwarded-Encrypted: i=1; AL+hErFgI4R2TOYEzraYTDcLTgoFnmRqvZ8uUcVMrZIBBe7fFs7uXd/up4jt63BPfVfjMruFisVp7Yw6QyugL0l3QKb/@lists.infradead.org
X-Gm-Message-State: AB4q+uH1pCzsJOfCZHA4ZVV96EoK+o7Dwek0Sqse+Mzp6A95rJcxluP3
	HMxDjEsMrMHHrqLQS67Yntv66xc/rM1dn3y+SWgXE5pIYXjz4aKoAiYc
X-Gm-Gg: AZFdTZdiWapXV+JisTW/gLC3+JRHSB1+tsLYHW3WVtP1q4KL0XVtQUfnxJNM+KRx9mH
	llZv5iH5WVqO4PvA5NaFHN7cVA+QTAN/OMe2Qv93wmLcjkHJl1F0r/ZSKMTpNdFDKrpP0KqUVfh
	BksH57oHzoi+2BToqDo6wpuA1x/I9bfp9dFRZy58n82MGcrjMDqS8g4xj2z9aq5umn2ebH5Q0pU
	izCoPHRLPnyu92cBbvCxByklTAPQFIybA6UxkS+CaAZgQr0FYzO1W4V1rj9aw8gl0EKJnRhpRD3
	FAf4zYdZMcUuoAKKZWFi6nEcLFL2rcIv3LXVyHPoB3+K/DirvdBmw+CKvV2gfWgfZQdEwMADlio
	17YXStMuUCzbNOX6giLJ48ZnIFHHk408bnuNcDsSytLIEnt8eAr1v0YaCYwInTZw/a7Wra+iizv
	qdfyGtus6rELMMqSi13D4XshFk29ESGEYqWrfST5m4iJV20gKX+ALY02sHtixTlWXwvz237OxD1
	VVGh9wPH1cHKWB5K9iy8T0N5u4FZsurTO/yo7i7pvfKwEEhmiY4A85SqGDLJ7PpbG/TUVgxaQlA
	tqgtbMrJqZJ7uN3ExZeMPeDG811vqdB+MemiqILYp9PX43+i96/nzJvjRJsvNeswVKYAasjzBIO
	c+Vqa3V+RDMlgmdvRRELm
X-Received: by 2002:a05:6000:2310:b0:4e1:419c:c1c0 with SMTP id ffacd0b85a97d-4ea83b8465dmr2479194f8f.22.1797408707819;
        Wed, 16 Dec 2026 00:11:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:47 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Wed, 16 Dec 2026 09:11:33 +0100
Message-Id: <20261216081143.2332759-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001149_637546_42C8E922 
X-CRM114-Status: GOOD (  12.41  )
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

From: Midgy BALON <midgy971@gmail.com>

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the device tree's assigned-clocks.

vdd_npu is also marked regulator-boot-on and its minimum raised from
500 mV to 825 mV, the NPU's operating floor: the bootloader can
leave the rail at the 500 mV default, and PD_NPU must be able to power
the domain up from that state. regulator-enable-ramp-delay is set to
match regulator-ramp-delay now that the domain power-cycles the rail
dynamically.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..281d2c08d 100644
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
+				regulator-enable-ramp-delay = <6001>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -852,3 +854,17 @@ vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
 		remote-endpoint = <&hdmi_in_vp0>;
 	};
 };
+
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
-- 
2.39.5


