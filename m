Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F61606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2NZ9+a8c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9FRwb3e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MqbLvGjSKTSSjPHXW4iW6pK3Fb33BfGnjUt9cFqQ8Qo=; b=2NZ9+a8c3BXcLHcKCofzBPPqwF
	r2IA1ZhElQWtsU7F7Myd/Uzo/sy6jOxOxB877tk+zkI5dbVSbrHAoDZu1SiNDMSqmtYtlMc372JqD
	P/lhhcw0HftEEU8UHrEZk8nAE/MCRrqxQ9SRGkym/Bf/kiYF0Bm8SD3F+1viF6UekKnav1qxadZz1
	lT9YcfkUgVAAEVg5/HJRCGALihFmV4KPjY6J4GzXFsYGG1HRA0ZMhp+pRffWY1iQY/JagzQMW6kH/
	ivzK81jceBx+soi9ln6ptqpdep3s84CRFPW2TGzl+qyeB0PR15h2gxN2lcddVYkaW1VQ4LNRSP2wu
	793eUmsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNlt-00000008DhV-2eBH;
	Tue, 01 Dec 2026 13:19:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNlr-00000008DfP-1HAv;
	Tue, 01 Dec 2026 13:19:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 13F72403C2;
	Tue,  1 Dec 2026 13:19:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796131186;
	b=lo1BK1y1ZevOt4ASZDtthpX2INpYii4vpawTcg1r/iYyPWengCAhy+ibkZHMdIDH/Yz9
	 oydpL7frl+Kq8VmoKYQtgtcuLcbdqNd9x8TvNJc0vbD72v+FigSc9SjtCn1qeamoGfk43
	 lKPSYAXNGqYPw/w0qTgDHwkoQNvMK3ZSHXyL1JiOLXFVXJFhZ6YeaGHTvUAaN5aBzzr2y
	 iLoQpdhOeIu69QGL+aRcep+gyP7D6ohmw2eOW/AYfxQyeWnTSmdaV13DMQAONO19V/vur
	 T0mBrDQieEFnjCWNh1kq4xjyqH8g14xUJUms3FQGSgIdKSCFJIyzvzDd03BB66+QlRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796131186;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=MqbLvGjSKTSSjPHXW4iW6pK3Fb33BfGnjUt9cFqQ8Qo=;
	b=pI8W3qJc5Gllhl33Gs7PxAzWEt0gF9hi2ZAfFEhCP7+tUx4sSF7hOq3BXlai+PL8vhOZ
	 9+pYEfCGWLump79EY46KhwwAyQ0kohKhDBKtfJlLy1R102SYAhLNyQ+86oRD9oMaIyrp7
	 H4DZCmNsxySsgK/P4mTf3c5NmPUVfAfjqf8hpMoi1C7wWbC/b8s507A93qwRMbnw9MabS
	 2HIjjpWlwStRYxG/GvHRFhaEjK73irqBTdx2p2XA9itRM7S1lJJcWuUhToms02ypte8je
	 vh4LZ2txCU/gQP4qyGa97StlbkoyiYf9PUhdXH/6cjSsQfLXv8Pyv3FRvhytCiLs4RA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B4871F00919;
	Tue,  1 Dec 2026 13:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131186;
	bh=MqbLvGjSKTSSjPHXW4iW6pK3Fb33BfGnjUt9cFqQ8Qo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=c9FRwb3e6HekSJywmUv7VgXAwE3HIb1ELyoHC85ALolY1GToOvsjsP+izyhWfEQj7
	 68mAG8+cTnxJSxcivWrA4EwGoEYZou1zqefvh2dyGdM2Lz6g+vOJxXxDjbfpLnyfb6
	 jOsN/USdINl22zBBgn0NHsVFF4SFjVhKiRshLPhgEh6B+awjQXRJ5D3/D80TNeAPVe
	 Oa7dOHgEwljNvZQMngRDFVBNWcih0WHTGY+2s5GRSsCzihcZUG1195P6EKhBel8dmq
	 7B/sz7oFh+wH0kXms3HTYvzGOw7B6JgwPVc9Dj4yrk/6ssAor45Y0Op4bnwGsOKtHM
	 FacfZNIwqIlEg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B0B24EDCE;
	Tue,  1 Dec 2026 13:19:36 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Subject: [PATCH 0/2] arm64: dts: rockchip: Add Seeed Studio reComputer
 RK3576 Dev Kit
Date: Tue, 01 Dec 2026 14:18:53 +0100
Message-Id: <20261201-rk3576-recomputer-devkit-v1-0-afd8fb9d7d4d@pardini.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAD3JDmsC/yXMwQqDMAyA4VeRnBcwlXbgq4wdZky3KFNJqwjiu
 6/bjt/h/w9IYioJ2uoAk02TzlMBXSrg12N6CmpfDK52gcg1aGPjrwFNeH4vaxbDXrZRMwYfIkf
 uqPYEJV9Mou6/9e3+d1q7QTh/f3CeH8whbCt8AAAA
X-Change-ID: 20261123-rk3576-recomputer-devkit-656fcfcb1051
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Zhangqun Ming <north_sea@qq.com>, Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2369;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=zUWG5HF3/wqivUFE19YlFwjxcBIOElSfyCp5ovoVRXg=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrDslmFsYiOWJKD3gEQBhGu+/48Kvi7/cukzFHA
 SP+96udu+SJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaw7JZgAKCRA7Xj/jnsft
 6bDWB/92gwf5NnUlRRcRsoWd45ZJr9fUgJa/cslw/ZaDItSeKLidKEKuW6tEIUBnM62W3Gs011C
 v+R2NXD2XNA41BVcDimKsdGo7Ne20TFPEchlDGSA1SWkA1WbeO9LWQBBBbSsBIax1Fdbk4u8wFb
 QPlWdGjoEqSO9DXxa2UIi+MCSDiu6Kje+byz/3Ept+uK/vSl7vuFkB9Gna8NAEaK9qUDhtA5Dwc
 v2vc1cJDzaY63/SJMLSKJMslCaBBst7dNU5nfItfY++3yz3dLrqEclvvNGmLC3UZmw3fEy5F7ha
 rUp2RqY7BEMrt+0aA3bajMIiWT7DmnhxwdZmT2aqpnMxlIWv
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Ricardo Pardini (2):
      dt-bindings: arm: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit
      arm64: dts: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit

 .../devicetree/bindings/arm/rockchip.yaml          |    5 +
 arch/arm64/boot/dts/rockchip/Makefile              |    1 +
 .../boot/dts/rockchip/rk3576-recomputer-devkit.dts | 1180 ++++++++++++++++++++
 3 files changed, 1186 insertions(+)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261123-rk3576-recomputer-devkit-656fcfcb1051

Best regards,
--  
Ricardo Pardini <ricardo@pardini.net>



