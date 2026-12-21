Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673D6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eHA25YbA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=gdqo4ikH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHtZB+vT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=; b=eHA25YbAhOt7WY
	hkE3ieZ7nM/HrOoq7/e7Nbf7kx22fSSr2cauJYNYP8NeZLtVp3HEB6JMlRRvra+4gmmO+m9U+KW9v
	s8AGzL3hopJtUbxqn9LLvdF593d/Ge+cU6x09vnY0QhSmb9ACjYo4xERnFsut9dsmlTD4YydTQvJ6
	gRRdGEMqNyYV6NkYqBK5edSrJRMxkwYPn34vG30YnTgJCx1fLrCLminInWItI7fp6zpTm5rg7glXh
	h5XBrpjNE1P+iv4/Thp6l5eC2QRWGVbOs+Cp7nW7qosTWaOdex9YscBcYFpicKLVdcqp3LPo/ICup
	/W17Fkmw/4vfFi3euPcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZVw-00000007ZiS-3OSa;
	Mon, 21 Dec 2026 09:17:04 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUt-00000007Yl6-0H3L
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 21 Dec 2026 09:15:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=; b=gdqo4ikHTjmBcLLAIHo9BDFVwk
	uvkPJvZNBeB3mHamzX/U43AWWqzALTytW51moIH8GudWHDU5dGC8fWu7Ss00zO3oQUoNsj9UHjNyS
	eoF+NUftS93ZJUdlq0btft+96gDSu7iTLHaVqDGHiVcW1ys1LjeQet31FjH0WRk8cBkOuYUKhQtuX
	mKhT5G9IjCpQ9fY8R+oEkMhqvwoBy2dAkuI0FGEBRKM5c9TKjhyYkENR31bBxK4b7CCo/wwPw48AM
	eV7gLVgxZ9+wiufVbRYqJb6YdLCJ9fG4NIbKa7XHwWkNUA3yOnolxwJBY6kntZvTa/WWFeaDSHzs4
	qC5tVSxQ==;
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUp-0000000AJkS-0AFH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:57 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4ef23c94113so942715f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 01:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844553; x=1798449353; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=BHtZB+vTJXEidBcYaPeR51emoPeUwAR4ev1YqHgsbqfizvG3iSBI2xgNGLuHCxtcsw
         NLm0tFj7OQUEoFY7M0kvwm0nBRUirTm6xIRbI+y0EiUvlTaoQXlElruprrAXCOrLaMF5
         7w8lP8QRe9RSM+Cby/zHoNbB6sycEvArOwB3yrHR8txjPlknpI2E7tJ/ZJEpkQ6Q8Uph
         ZoTyOOsX335aQcwq9v1iP23D42gjMBw1qnfeI41dDYxxJryBtBI2dWc5h0RJXBDavdYM
         jaQVBMLFGew3AhHh/aDmTIyufQEQmGHkdADIpQvL7Jnfw9KdXL2FCP4fWT5X40xRrh62
         8NLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844553; x=1798449353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=UApGypFshlG4CjldGM3Xbp/VDg1hjbgjU5EvP4fjTO7xAXusMtRGbE/59iNsMVs6fj
         a7g85Zo2FrLJwyyVmZes84AeFnEL1ChBbYYey3l7cEfAAqzrE/go4NYc3ollqp9Iq0NM
         LAMQZUOBmsz5HBvmcn78v5EtFIF5DXmoNIS+VeXacB275TuwumVf7mOdCZdYHR7Egk8Y
         pGOogXNb2S6xhrmvj1BVbkQSsIFSjC6G4CIF9lYZuEjOL2k7bGP0kfLDJHt8MFgpQ0Qd
         Xn0ytZO3ig6J4pNquNwxk/NePzh5caIRVsiyBLdcKSpeCXNPR4M40jBaJ1rNcqPQXoZb
         rnYA==
X-Forwarded-Encrypted: i=1; AL+hErGwsgmd4mIck472FSrlTFsehFdy0wr+tB/OEXDSdFJOoMEyxzkhjUV0ZmcYVAk3ThRCRZzoh1Id4uaC87vrAq9V@lists.infradead.org
X-Gm-Message-State: AB4q+uFlxO7hlVE3SoPTbOgZ0Q3bd8UAALkj3CKGChV2S3vQfVzU4OxO
	rA5a8nqaUmjewNDRmiCvhkG/IujJF4DvdtQ7LaBXLd2917IgBKYJC8IU4F3BAxiD
X-Gm-Gg: AZFdTZcwQmA6x2AqbqLIDit/jBgGOe/AAL2heZ4JZpncqU8A+RRoFdLGh48u4kt//fL
	ni0BpXAgpU1iKOaw3RhyRAAsfAuxq0YNJr2Cn1kLjayscJAUX6Q4d2sodeP1uV/U9d5q5xidLLX
	GgMP4CeOc8+nw+aXtoEPkQq5oek9VTBObtTcXRZWTLH9oQb54wCiKY2pFImlQjzPd+yZMfFGm/Q
	dQxMVpGdF6gG008R9nKcgB2K1n7HJZNfXkQKtznUc1XFl7IvoH1hvwY9wqQwXVXbHs1aBeRM6Ib
	aN41JzzitI9WGlOdBf9Z2qCHE+bj8JU7CtV4y7dmeAc7e0QZpVVsFR6ZVDEuKy12PCsIPQpqspa
	NZ+LEYfcRDYIBqxZBabsNSPKNV6IvTLyWD+k0gIHM6KVY8X2zeHH4MhbtEo7idbzwu5z2dr0qXx
	Xm0RyhMn3vkVCHgthNDo5oJ+nbaG+ZmGeyeBH7p4xyORPwvWVIIn74dI99HwxxgMjJYsgQCguSu
	Lno+Rtvu3nWPBKTPR5masoHVXfHRTB0SSHMXWpsIuWYv4PiQvhSnpf1wFIwcJuQ1Ug8U+XR1Cfm
	KtvZFilTjcuAFI2ac3GOYhjp91956+dZJfFBGuiyei1k7UiSqORZcceYqIrPV/moJz7eaPppaPa
	OsuZtfe+xconnmvhRvkKPU1fB2sDvfgLsev66vsX+hA==
X-Received: by 2002:a05:6000:420f:b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4ee53180e98mr15032258f8f.21.1797844552843;
        Mon, 21 Dec 2026 01:15:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:52 -0800 (PST)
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
Subject: [PATCH v10 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Mon, 21 Dec 2026 10:15:47 +0100
Message-Id: <20261221091549.17221-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091555_384286_1CACB91F 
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


