Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E3D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 23:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eUTZbwW+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnuvftPT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d9BUetVTXBZdl6Fyl3ezXcCPYbG/6TW/oyPZa7W4qeE=; b=eUTZbwW+GtYvgKGUOHX349MS5T
	G+DB88/EXLiZxqjRLEX7Xr5tBHxvJkUadLY5y12t4CYO5e2xayRkTUkPYzTG8l5E/8froGrzV8FaC
	UC7060gXBFLaR6N1xTfVKKUlH125+v1+ztXQw3ILbCi1HeG5fnlEMQoUbN/hGWec/RKPTqxYXWn2j
	tIFmLGxsNqA/gHDQZcmNKBhUVTnuXYnBiwp8Avnf/VK1H/onOWeQFX/406vSM9iX+i8AbmrhKUDD8
	mB/tZtCaWS3mNLv8QTsk7DuCA9DfVkp10TqwMqOa2+En0jg7Z+vFl79WCxUg9tkrN/tLfDEaAXiBD
	gyy0hhDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgW58-0000000EDKS-0p8K;
	Wed, 23 Dec 2026 23:49:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgW56-0000000EDJu-2spP;
	Wed, 23 Dec 2026 23:49:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 69F986129A;
	Wed, 23 Dec 2026 23:49:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798069755;
	b=puVIf5WS6qEyyvW6xR5TnNLnNtG1yvgQyGe/8psNuKiwb+e7GF1EUWybxWXLEcZwEgCH
	 oNOuKidMf7iZOk2WSk2s42GABAjIMuz6jIWNyXsh+6bEI6oKlGT7e0NIVt73JwUSrdNx5
	 l/JL4m3dh01FkuB9CPypljRoEEzk/t0F+YoyamvCKYlGh+CH7NztY8OzTse7TgE9BjHk3
	 KOGdHJBc5avPrIq5GBFmtnwU01/B23itcf/DI0KMO+O+pImx8BIfzwl24C0mgiv3cPtpO
	 udrgzh0MnU7UNtXHxuVB6dIdGZnwvUtNagw+qVLMt1SflFRLJFAbmEPdqPsqUaQ8myA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069755;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d9BUetVTXBZdl6Fyl3ezXcCPYbG/6TW/oyPZa7W4qeE=;
	b=d3zt3V7gOs37w2OzDH6/hCZv/HLb+53LbjomasPVOmRFTHRjIlCrWvSDeyXWJZlYSNmZ
	 uZ+K39oOGeseAPyNIIYgYXcHGQ/6XauWjrt0JhekvSbNiUGTO/amP2usxgFf18fKy5vrf
	 c/QTyNQaRjKq7TiUk2YpRonBG7jO0kGXjGdhFd5T9YiM3v9FBSzIp4prOhLDGBRN2lunT
	 IwGTknWzmEJMB18PHqh2EYOa04atewQfQlWS9mOkFgfvP19Ql0RguLHhjlbRnzxL1Kf+h
	 awipSW9tVjpIKbpALdzPBUxsHRC79dUFWwfq5D0Yjt6nsEMUlHMn45qQkUBu7Y8xHWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2338D1F000DA;
	Wed, 23 Dec 2026 23:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798069755;
	bh=d9BUetVTXBZdl6Fyl3ezXcCPYbG/6TW/oyPZa7W4qeE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fnuvftPTXg7ErBskdBD8+huWTtAocS+ZthDloNlVdq4XnRfXtZTHOSyy1TcLiDqdX
	 SYJOHKTC3iXSq3uV1xxgzlouAz6hVc+pcKzfkF1Xsaoua3Tra6XFlsUPLOzRbqMiMH
	 mIagtIsLPcfDyIHKwe202j049NGhoKsoRe/sfApL/kWX2qSL/KXjHbDZFEMgbJUwgd
	 4cfP87xsTa6woEjsHklXuU2Z4stuPctS7Jt9NAMISzpGiWa+qq4/0g/UpmrageH+eS
	 TTBLEm/N11mMHgpEBeVRK0+Rgwvs5+qicC4K4adDSFOXhIE7hlyzWNxUr3fhuyf8cY
	 Br7UR2c5mpDwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A6E6D57231;
	Wed, 23 Dec 2026 23:49:13 +0000 (UTC)
From: Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 15:49:06 -0800
Subject: [PATCH v2 1/2] arm64: dts: broadcom: bcm2712: rpi-5: Make Wifi MAC
 address unique
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-rpi5-wifi-bt-address-v2-1-59039f70c480@gmail.com>
References: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com>
In-Reply-To: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, Stefan Wahren <wahrenst@gmx.net>, 
 "Ivan T. Ivanov" <iivanov@suse.de>, 
 Andrea della Porta <andrea.porta@suse.com>, 
 Stanimir Varbanov <svarbanov@suse.de>, 
 Peter Robinson <pbrobinson@gmail.com>, Phil Elwell <phil@raspberrypi.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-kernel@vger.kernel.org, Luciano Nery <luciano@lucianonery.dev>, 
 Simon Mikuda <simon.mikuda@streamunlimited.com>, 
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, 
 linux-bluetooth@vger.kernel.org, Will Martindale <wmartindale@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798069753; l=1390;
 i=wmartindale@gmail.com; s=20261211; h=from:subject:message-id;
 bh=003wAhi1K5Pazhsba+NBP/lQvzdQ8DzluwS6J5wwZHA=;
 b=bNEdFVTmZB/R0ZF9r8gtPjLyVA3KZKYX0j973QfMzfH4ytXFyHab7+JjyTslwK/KeoNuXud73
 0SERB5a30oMDNmHw3rZ/ciAkRObsYUgKwiL86n8FMCE494F3KrmEm5e
X-Developer-Key: i=wmartindale@gmail.com; a=ed25519;
 pk=9AYVTFwIAYubaIQFzHClG/JF10FmJwR8KY7CJ9qkaFs=
X-Endpoint-Received: by B4 Relay for wmartindale@gmail.com/20261211 with
 auth_id=1846
X-Original-From: Will Martindale <wmartindale@gmail.com>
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
Reply-To: wmartindale@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Will Martindale <wmartindale@gmail.com>

Every Raspberry Pi 5 comes up with the same Wi-Fi MAC address,
b8:27:eb:74:f2:6c, from the NVRAM file in linux-firmware.

The bootloader passes the board's own address in local-mac-address,
but only fills in a property that is already there, in the node that
the wifi0 alias points to. The property was in the first posting of
this node [1] and was dropped in review.

Link: https://lore.kernel.org/all/20240731062814.215833-7-iivanov@suse.de/ [1]
Fixes: 55ec7b1b9726 ("arm64: dts: broadcom: bcm2712: Add second SDHCI controller node")
Tested-by: Luciano Nery <luciano@lucianonery.dev>
Signed-off-by: Will Martindale <wmartindale@gmail.com>
---
 arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
index d81498fd5..6c5bd1016 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
@@ -12,6 +12,7 @@ / {
 
 	aliases {
 		serial10 = &uart10;
+		wifi0 = &wifi;
 	};
 
 	chosen: chosen {
@@ -225,6 +226,8 @@ &sdio2 {
 	wifi: wifi@1 {
 		reg = <1>;
 		compatible = "brcm,bcm4329-fmac";
+		/* MAC address will be overwritten by the bootloader */
+		local-mac-address = [00 00 00 00 00 00];
 	};
 };
 

-- 
2.56.1



