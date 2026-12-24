Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0DF606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 16:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D8UUygtc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUw9uFkj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iYjirhDFK+6gG2ZhB8RitokkUqqmzbm2RZ53PPUJh1g=; b=D8UUygtcVLDl597Dkzzapu9PCQ
	R1Bk6UQ9dncL4dnK8ggrU6njlsx6ledcd/8jZ+RmVlo4cJfrrWYWBkFcdREXudPORq7zzh5U1az0d
	RuBGSYwN81Lk91hDXUYBOuJdivGvzI9Yl4B9rkKUS/m6VhKvifOYF/LaxPFE7tffyjSHmFabWCMLW
	3IxQpKr+IC7cjJsjw8lUDXloT5Y5VOr6g3VAWejoKgmaICDXARjL4iA8jc9KbD9VooY3tyjIULQeb
	M4HGP7OxIK5K2ppev9sa77lfCfSkZyvYZru6iV9B1Lk87mdGj3x1+0PkadCvlIFEYa2EHs58iAMPC
	WHe+a7sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglXi-0000000FSRd-2HNs;
	Thu, 24 Dec 2026 16:19:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglXa-0000000FSJT-0uym;
	Thu, 24 Dec 2026 16:19:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6F16C446A6;
	Thu, 24 Dec 2026 16:19:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798129181;
	b=hTCo+sL7C4B/gMxPUGFn9EHZByS0K70wGSTZEk9FLiu/wp65V/XE05afrBPTZc1FKdB1
	 WumSK+X08+lipLQPsz3//zLFHaoGp8lzg7Y/KW7RKpEnGBU9uKWXcZ5C5Fvk7iqj+Z2Zd
	 jZPPcTEu1JJsvKe/CI1s0TK2zUp9roWv2A4UPXdceT529fkiATOEJ9lgqs+SzZrXsLd2S
	 qm558EpNTpv+gtjscx08zPV0nspWCml/gv6YjpjgoJ+TJJRn89uIB2/PyhS0kd9da4IMm
	 FDPR8JPZKGJr933UJecpo3Y0HAkk/+u15KnTTNmUwfXRE7x0AGGwboNm5WGj3jUyRkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798129181;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iYjirhDFK+6gG2ZhB8RitokkUqqmzbm2RZ53PPUJh1g=;
	b=gSOCTBEOGPRaEaEmr2BV6rlVOuUOT8pawJyOoJGUQ0DRjibyAfcE1ZbY3wwtH4yVVWCc
	 NIeI5DvUfI580S+aPDinjfWCpW35/MGMBs9+AEBTRSVnL4RgMNHksIyBH9djVl0iZY4Md
	 Mwc/bypB5XvKoFMowyFjED6v38Y1+r7RQFjdtCr5Jsu4n0H64dzE56iveqHJA3SCCH+9S
	 sJfht+03VxDqdZzmtMPFcNEfIpHnJtEHdHxa6KVOjb+fyN4uvtjgl2Stt6GndWrysnxym
	 JBFO2NavlylQ5+dS+VVvXaFPA7ElxnKbpMkS9GKWCZJeYP4MvPLz2/hROnlQzW1GrqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D39241F000DA;
	Thu, 24 Dec 2026 16:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129181;
	bh=iYjirhDFK+6gG2ZhB8RitokkUqqmzbm2RZ53PPUJh1g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GUw9uFkjuD7sDc5gmNSTKeBcJFRuxCTyKhBTtymlgV+misgS/9qx6O+LjjDfMpqut
	 B1MmSLB40edFyhVmCiiymMosmKfKLqr5LW1gvXIN98gs7JEDGTBnAq8oBuIni+9szr
	 TpaacE4HypjQacb9cBMR8noFd02+AzD8zDuOH/8AGTfSN+Ayc+yaElCwmrYRWmCIlz
	 eNLzzrXDeEkFj6ODGfGDaD96K8UH09z6oYCJPkLsuDpTWMWS8aDu0G3VBVcpkNqfIM
	 GwGcD9pQ3gefvvyoF+Vp1c6MlSUhjVIrYisLmjKaK9JMxZ6VzCGC5Cqg3rUHFeTCZH
	 2MwOlQFk+yvWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67AAC57609;
	Thu, 24 Dec 2026 16:19:40 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 00:19:38 +0800
Subject: [PATCH v2 1/5] arm64: dts: rockchip: Mark RK806 as
 system-power-controller on Cool Pi CM5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-b4-coolpi-genbook-dts-v2-1-ecb1fac4b5aa@vip.qq.com>
References: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
In-Reply-To: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798129179; l=1057;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=vH8a+Xbju4GW9A57X/aZ+0DfLAnQ3fi/AegZyH1XOyo=;
 b=jYl8/++/W0NiUgLOI5ncZ5AnYLVowEG1gfg8s2yPFIzcynma4HLtCk87C5R0hcW/uQpidEwh/
 4tIEPgZDmgnBNK5PWKTCFFV97fWu3YnAMNZMN672YiRWNWb9ViYvCKb
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: Pnut@vip.qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruiqi Liu <Pnut@vip.qq.com>

Add the missing system-power-controller property to the RK806 PMIC
node on the Cool Pi CM5 SoM.

Without this property, drivers/mfd/rk8xx-core.c does not register the
rk808_power_off handler (RK806_SYS_CFG3 DEV_OFF), causing software
poweroff on Cool Pi CM5 boards to fall back to PSCI and reboot instead
of powering off.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
index 48aeb222c..1791de390 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
@@ -352,6 +352,7 @@ pmic@0 {
 		pinctrl-0 = <&pmic_pins>, <&rk806_dvs1_null>,
 			    <&rk806_dvs2_null>, <&rk806_dvs3_null>;
 		spi-max-frequency = <1000000>;
+		system-power-controller;
 		vcc1-supply = <&vcc5v0_sys>;
 		vcc2-supply = <&vcc5v0_sys>;
 		vcc3-supply = <&vcc5v0_sys>;

-- 
Git-157)



