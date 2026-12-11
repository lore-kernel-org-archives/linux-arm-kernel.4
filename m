Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3E7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t6UQStI6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z39fiESd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1c4oXmTascYUjQo5iUiBi3YWbz52GP6CAFdaxWf0KnM=; b=t6UQStI6tFF/lmqxRSawPsFUsI
	7r2TAyEy7nNaMpIRCnwjkpq9GLA1ciVfKoI1MNCMITjt2jD2Dj4e4P32QQ1RgpELAmlOwxwryvKtZ
	aegCg+B+MpUhiJ/TLtZQ/MU6GzLd/DFNMARLDl+NAx7HFq2X3KyO9nVqAfhBatGOWhcuSjky5rIWS
	6K5QEIA5CVrP/CAp2HwvNdfx+J2S+5zseUE8ioppUs0iv13EC5NzCLNbC0TJicLyu85v39tCGwYnI
	Swer73GzrOu145XzfAvwn3yb8ODxRmwIHDZzPRCoz4W0dXVt8hWWvWo3uoLJzdbfkUrVbx0TRCL09
	W/IHF6Rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc59D-00000001bvt-1vNv;
	Fri, 11 Dec 2026 18:15:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58z-00000001bgU-38Qj;
	Fri, 11 Dec 2026 18:14:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D117261F39;
	Fri, 11 Dec 2026 18:14:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797012896;
	b=UFspzYAsD3WI25uOkVjZRkJLKKzZ0FI5GwC8QDiDhjeaZClKSYIdD+Jb02GtRo3E6lW/
	 Jq/e5gndU4wXA5nbDaLKp4TB3I3DH61s1XBlnXuquB0TXMgLfuRcGudUZkd1dVDrv1snL
	 okcfQSPiLeQbElsscvOGtHIPuhI0+6kbpVXY/ELc9hO2kgjbMjxoeRjSO5Heb6degza8N
	 wH8a/v+39WoAFq3dQCZFCpYm40zMtB2bUZED3JfTifW/Ck5vf0ujCk2l5PHEesyK/Z+gj
	 MLXtFZ4doUV0Sy47kGLltKS52Zinh/qm9+FyeBJQF6sgjJNsPaQwqurSx5KiLNC/0dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797012896;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1c4oXmTascYUjQo5iUiBi3YWbz52GP6CAFdaxWf0KnM=;
	b=20iGkCizSD6SCOD5iIbaWeDu+X30QSLMzqlXwroLNSi3GEZTH1+ktRqb83Ue6nA2aMgD
	 jIE9t4JHM2XAgkJqNFQtwea/fwNlOiq27tpksOYfy3tmcqfFn10aGb0355FsDsSOjljp7
	 H8yR/qGqwww5JqXFJYmAUirvbn3a0B4F+fFg8CzzomRvSH9KfSTtUbT8B5MfgYVi38cXL
	 BwqmwBTv+xIoQQ4PaFVfHoCMZ7j115BKEmlFyVJf18NEnfKyvI+wMpVQqxmgaCvUO+qGP
	 wZTs5DyqlSpa3fTbltwmX8lOZhSrNqcGvIsk5tm7MvHjKOd2N0oCWZ6Qgk7mQzbe0TA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF3E31F01563;
	Fri, 11 Dec 2026 18:14:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012896;
	bh=1c4oXmTascYUjQo5iUiBi3YWbz52GP6CAFdaxWf0KnM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z39fiESdl4wxCkA/kF0In3tgTPzsEGSXMGnbFHr8cJOgozmvvqq61pRiSSkK5nGb9
	 A1bkCk0rH+n1sziZZ2sO37oGNcfv/w54ZCqRPE7YxhpnwhRPWblYEVR/qTyAfJbNUq
	 DwNx/JlR0EtBXQvXv8H18J33kGsEsoxjkClBTRYHEeh5SPJ+VtQ4S29RKSndF9dej8
	 3RDBuq51t6jmTCtfcAK2KKLSuAn6Aradi+PN+Uw+YbyXRPp4rEUtPfuKMIBIgP+ORU
	 QAFgq11BjLvtDi6cIr28Fk4rM+kB6buRqghvtepj17F6hq2bsuCNfeOp5dPkopPTDq
	 2urrqmiB7LCxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7654052993;
	Fri, 11 Dec 2026 18:14:55 +0000 (UTC)
From: Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 10:14:49 -0800
Subject: [PATCH 1/2] arm64: dts: broadcom: bcm2712: rpi-5: Add wifi0 alias
 and local-mac-address
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-rpi5-wifi-bt-address-v1-1-63c92e781bb8@gmail.com>
References: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com>
In-Reply-To: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com>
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
 linux-kernel@vger.kernel.org, Will Martindale <wmartindale@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797012894; l=2128;
 i=wmartindale@gmail.com; s=20261211; h=from:subject:message-id;
 bh=W1FMSVD5iP1ekM7NSr+dYMwUOXPfqkIu//uimgUc5wM=;
 b=PDgscJK9qZeiRQNx5jqa05V4BgVMEqVgy9wpXr28fzGXi+D6xRiiDp9d9OVjXe4IPma55tHxx
 7oeerSujZYiCzl3KktlRdgeTnV/9aLgFqyZFzGCnjencfvM6ikHXwjp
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Will Martindale <wmartindale@gmail.com>

The Raspberry Pi bootloader passes the board's Wi-Fi address to the
kernel in the local-mac-address property of the node that the wifi0
alias points to, as it does for ethernet0. It fills in a property that
is already there and does not create one. The Raspberry Pi 5 device
tree has neither the alias nor the property, so no address is passed.

brcmfmac then falls back to the macaddr= line of the NVRAM file that
linux-firmware provides for this board
(brcmfmac43455-sdio.raspberrypi,4-model-b.txt), and every Raspberry
Pi 5 comes up with the same Wi-Fi address, b8:27:eb:74:f2:6c.

Add the alias, and an all-zero local-mac-address for the bootloader to
fill in, as rp1-common.dtsi already has for the Ethernet controller.
The interface then comes up with the board's own address. An all-zero
address is ignored, so nothing changes when the property is left as it
is.

The all-zero property was part of the first posting of this node [1]
and was dropped when a review comment asked to. It turns out to be
needed: with the alias alone, the bootloader (2025-05-08) adds no
address and the interface keeps b8:27:eb:74:f2:6c. The Raspberry Pi
kernel tree (rpi-6.12.y) has both the alias and the property.

Link: https://lore.kernel.org/all/20240731062814.215833-7-iivanov@suse.de/ [1]
Fixes: 55ec7b1b9726 ("arm64: dts: broadcom: bcm2712: Add second SDHCI controller node")
Signed-off-by: Will Martindale <wmartindale@gmail.com>
---
 arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
index d81498fd5..14cbdaa89 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
@@ -12,6 +12,7 @@ / {
 
 	aliases {
 		serial10 = &uart10;
+		wifi0 = &wifi;
 	};
 
 	chosen: chosen {
@@ -225,6 +226,7 @@ &sdio2 {
 	wifi: wifi@1 {
 		reg = <1>;
 		compatible = "brcm,bcm4329-fmac";
+		local-mac-address = [00 00 00 00 00 00];
 	};
 };
 

-- 
2.56.1



