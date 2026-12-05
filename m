Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE154606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XUNrWVXn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExSCNYXc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qSnPcivtjCQ4SbohJOhkrTIaLNFm/1kcoo92ogJmopc=; b=XUNrWVXn+VAt68NBW/IOJsFekb
	YnC3Yy5oeimKYhKargD/2g0Flp3/qmpN+MvDfSEoQqKRgWvmM2e2dJI8s53+6npyLF/5EL8gvaPdp
	3uniK680T/oFbw3Cqvww84wHQavoUnj+yaKWkvcYaRuMsaVBduyUwBe7+UihPoMdHNI2kU1SMdvIv
	aKXvRUt+B+9mk94AdxBjtbwWiq9HR+8pgjgDFqli88bDZcrxGnRuDHx7TlaNwdBwFy34IpeAMe0dp
	yZgfTP/DA10ng3L9GxjLCV2d0YXzDinF3651PYsZ28UxkOccOqK8uBbvBvN18UQrbD3tH+I4zrHjv
	XZtFC9vA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtoe-00000002jri-1BEf;
	Sat, 05 Dec 2026 17:44:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtod-00000002jrF-2HAz;
	Sat, 05 Dec 2026 17:44:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CED68414B3;
	Sat,  5 Dec 2026 17:44:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796492694;
	b=uw5bf7AmkPWiNzn/zRVE5QJXvlojCiwnWCHtcNbT6XzxxgcwOiZ/YlK3HWCQXJQOMZOd
	 HTBwvCEr6xdkSfjMxjFp3oLG6c1YyUQMy1bTQhKcbLHVhgC4ZrCulErQljxECqJeki6oF
	 ttPBHNmn6iUUMjnJn6mG0V0fqDL6l7jpi+Oh2F9Rv1SAGNJlrAha6Sv64pEaWWg5scmmH
	 pz/bR6vToks22ZYKofecy9QkLlpnSuyf2L38KXFK2/6/iEa1cw8HxlUG7J+sCcstTlNWN
	 1ANRDxa/LTalB2PiKt0Wv4jUmZ24BAdcbIu/9gvX6OZjsjsoZ/h4DJP2KhHCC+YFDoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796492694;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qSnPcivtjCQ4SbohJOhkrTIaLNFm/1kcoo92ogJmopc=;
	b=Wc3dZD84a5cG2r45OVvmwCYZAD75k0Qga9bfxVcKsrwy4Eh+cIjP2jK8Ewl9+nuKxDxx
	 niRna5CQq1/At/zJoEDQhPufTXwpKisVHpnJga/dkymw3rCatB+QslaTRkuzR6J0bgyYV
	 AtvJ0GTwnVgRxD0Sgvc6q8RI3ZK2zbi4jR735aGaxvpf6E5k/X82jScxWxyC5Ozf8lcSB
	 wSV+QyGpW11aNR+oqt78wnpXfhc5iYICVAX5++JVyM0IbKZJU09NAmLLb+0yAgnZVPb26
	 BzNO5/J7ST2JgqFSl5FTQUzmfniBsVZye1M7epTSZP+vnk4zq16fAT1Z9MRCia4QabA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 05F661F00A07;
	Sat,  5 Dec 2026 17:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492694;
	bh=qSnPcivtjCQ4SbohJOhkrTIaLNFm/1kcoo92ogJmopc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ExSCNYXcOIA/lRxQTFvdOR2hHZ+9i8ygiYg5Z2dnPTD+K7RDid3Q4lvOfYyooVkJu
	 VjIMfJlX21TtujFLAll8wAEgdcbqyB4P6YW57AtfVrTWTb0PpZQtnJXTeC+EvC2Vmq
	 0sBONJ92qGRmjwpYMDQ5gw3gamefqCL7A33NeLNQToWc7xqVxaxCmKwDB+tlGPAPdF
	 iXs932wcSj3g1TW+YUPascISjFmYOWed/QehQTKFhsIdPPOKd3YVfiBhYsYbmfnazi
	 BdY1U6AE09Ta1kpN+am5US4TJ/A8ti8TwE+euNe+6So51mNG0QDwr7aNOmvNfLxNp+
	 6aaIOxsRJFKgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 58F7A503F8;
	Sat,  5 Dec 2026 17:44:53 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Subject: [PATCH v3 0/2] arm64: dts: rockchip: Add Seeed Studio reComputer
 RK3576 Dev Kit
Date: Sat, 05 Dec 2026 18:44:39 +0100
Message-Id: <20261205-rk3576-recomputer-devkit-v3-0-eafd1788c36c@pardini.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIdNFGsC/32NQQ6CMBBFr0K6tqYtUNSV9zAuoJ3KSATSlkZDu
 LstbHShyWxe8ue9mTiwCI6csplYCOhw6CPku4yotu5vQFFHJoIJybnIqe3yspLUghoe4+TBUg2
 hQ09lKY0yquGs5CS+jxYMPlf15bqxm5o7KJ98adGi84N9re3A027LCMZ/ZwKnjNZGH0xz1JUu9
 HmsrcYe9z14kkJBfKqKPyoRVboo4h0VZwy+VcuyvAFXbmpDHwEAAA==
X-Change-ID: 20261123-rk3576-recomputer-devkit-656fcfcb1051
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Zhangqun Ming <north_sea@qq.com>, Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3153;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=RTIX27sav1QJ1MMb1oiBiuacgJho6+Ut00jAegNILnk=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrFE2TYfBzW5q8rSzc1JjMyLkyRHOf5yLCTI1HY
 +/OqTe43RCJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxRNkwAKCRA7Xj/jnsft
 6TtsB/0dL74GBSLngcnWuXqBnHtzWCtH4jQWIMHJ5Lge4X+8nyKkyujSubeu/k/KivKSN8pnMVc
 ByNIZ2sINuT0tuXUJx0SDjeBsIf08mIPhEPcfckQCN3QByw+eKmDG+TVbKBEvKLwMutrJMHvIUj
 8u3XxoqQ0wQ0VHi7k8sLvdgm+2l0RL20Ye1PJAE9Jy/ZnS1DQNAX01KZjjKOFi8M7v32l5WZUtU
 DdecyXOfsSj4UF+6xBtXmZwHBslKTMsLFg+GXOYKMThUJ8pbQIdIfkWxQ4eM+6srgDovu8Xv4db
 pgcgxEMWIzglXAmYM3Uz2WeJOUTSoP3RozUk71N4XVQl5hZP
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: ricardo@pardini.net
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Seeed Studio reComputer RK3576 Dev Kit is a single board computer
built around the Rockchip RK3576.

The DT follows Seeed's public schematic [1].

The USB-C CC controller is an Awinic AW35615, a FUSB302-compatible part,
described as fcs,fusb302 (as in the vendor DT). The port is source only.
The USB-C port uses the same graph as the RK3576 EVB1: usbdp_phy with
mode-switch/orientation-switch, DP0 on VP1. DP alt mode was tested with
an Apple USB-C to HDMI adapter in both orientations, including hot
flips, with USB 3.0 on the adapter at the same time, and together with
HDMI. That needs Sebastian's pending dwc3 glue [2], usbdp part3 [3] and
dw-dp [4] series.

scripts/dtc/dt-check-style --mode=strict reports only the usual Rockchip
exceptions.

Tested on the board: boot from NVMe through U-Boot in SPI NOR, both
Gigabit Ethernet ports, HDMI with audio, USB 3.0 and USB 2.0 Type-A,
USB 3.0 on the Type-C port in both orientations, DP alt mode as above,
microSD, headphone audio with jack detection, RTC, EEPROM, keys, LEDs,
GPU (Panfrost) and the 40-pin header I2C.

The series is based on linux-next (next-20261130) for pd_gpu.

Cleanups, ordering and naming were done with Claude's help, based on
review feedback on recent series.

[1] https://files.seeedstudio.com/wiki/reComputer_RK/Documents/recomputer_rk3576/RECOMPUTER%20RK3576_V1.0_SCH_2026.pdf
[2] https://lore.kernel.org/all/20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com/
[3] https://lore.kernel.org/all/20261119-b4-rockchip-usbdp-cleanup-part3-v18-0-fb325e336494@collabora.com/
[4] https://lore.kernel.org/all/20261114-synopsys-dw-dp-improvements-v12-0-d42d3dc5bdd4@collabora.com/

Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
Changes in v3:
- Drop the &tsadc override, rk3576.dtsi already enables it (Sashiko)
- Rename the es8311-sound node to the generic "sound" (Sashiko)
- Set PDO_FIXED_DATA_SWAP in the USB-C source PDO, since the port is
  dual data-role (Sashiko)
- ES8311: drop the fixed 12.288 MHz MCLK (system-clock-frequency and
  assigned-clock-rates), so the card is no longer locked to 48 kHz;
  tested 22.05/44.1/48/96 kHz on hw: (Sashiko)
- Link to v2: https://patch.msgid.link/20261204-rk3576-recomputer-devkit-v2-0-d44d449c100e@pardini.net

Changes in v2:
- sdmmc: add cd-gpios for card detect, so hot-plug works while the
  controller is runtime suspended (Shawn Lin)
- Link to v1: https://patch.msgid.link/20261201-rk3576-recomputer-devkit-v1-0-afd8fb9d7d4d@pardini.net

---
Ricardo Pardini (2):
      dt-bindings: arm: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit
      arm64: dts: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit

 .../devicetree/bindings/arm/rockchip.yaml          |    5 +
 arch/arm64/boot/dts/rockchip/Makefile              |    1 +
 .../boot/dts/rockchip/rk3576-recomputer-devkit.dts | 1175 ++++++++++++++++++++
 3 files changed, 1181 insertions(+)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261123-rk3576-recomputer-devkit-656fcfcb1051

Best regards,
--  
Ricardo Pardini <ricardo@pardini.net>



