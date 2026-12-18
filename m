Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC0D606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 01:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kRwSlqpv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNqrprEX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gera0Gi0ZXWDeHPvfuGWXuV7TjnIP72A3DF6qEqw+FA=; b=kRwSlqpvL2Khc+PfatVTCdMbEz
	OkQnVA+0g+5WVddV/JVK952ZGfKWUgLr+t6OGiycJcO6zZzgWSVJtljq4ecnopyTnTdYb4pM+BtcM
	2vSkTw0t4bct3u6mZg8hVBFUsK+j51UQ5JEuXaqpFBoqj3Qi1B870OWLr0DbJi0lIHC1ysMKBuv9s
	Xzrby2uOnlsUr9ayd9/TsN3T6W80E4VElwVEHLxWMndp8dO+SZkvm6cIgV/aZDJOmptbYXt0npQTc
	BCI7Y+8YReNsh4QU4+gSEjDgiNIeSsIpG6gVPd+fno8ekC47WLQA7gu1Hz4EYKPARNHvGMc+1V4pW
	tbDCCJFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMfv-00000000wB2-1Z2j;
	Fri, 18 Dec 2026 01:22:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMft-00000000wAB-15tV;
	Fri, 18 Dec 2026 01:22:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6536C60A50;
	Fri, 18 Dec 2026 01:22:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797556940;
	b=zZiZicKt+ZPpqnBdJ073ubZL4af6/y1rSgruuIKPN7v4GIxhUsSoST09i3qyvYSlvqC1
	 s4YqovebHDvOvaU251kY4B7UwKdAX1l8HylETay85gZ+zkyhK5+aJ8Z++I7yDJ5e/gNXF
	 BDj+dPwXD88CLrjVJIjgx/leRXd3xaVvV1Aji6X1pk2lfqZlHONVpSN2sjSQMyIDAMlwA
	 OJCbWQCq9Fkgrfyvq4X4Zg2OnWllNqzXYlDOyfJq3xuhJIWgZ4H10iH7Ecvc4LsDiMN4g
	 RjJZpQMproItv80zP6SWpMKq/NVZnL4JygnyAcICFYbefdSVltjXyArRc704DpBA0NQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797556940;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=gera0Gi0ZXWDeHPvfuGWXuV7TjnIP72A3DF6qEqw+FA=;
	b=lWTEPRpbVWhdKIlodIHqrWcch62kLhXPneGKet4c8P15AXRd/n0If8cL4MM+Dd78dZ0V
	 TkcnGPWPZh5iWzD83fa90CCLfVtL6m9LlhqtKIK62QrMB1VHFcBEcv6X+86krFt3NzFvh
	 bPYne0Nr4XUmCE0SqumVD9B92eq44n5wRaw1tsyKbo9FevVSGusjH2rZTekgsXrxq8vc9
	 /mumoVNus3fKYk+62grdk2LfiSIPRePWDT2pKxfh6YddcsjSw+bUuD1uulLun4tn10Cg2
	 vkwlmQU2g/ZVWIMmuaJw9Zj5CvygquPGJvqqbdc5iVKuUFAU2yBPXizDGZnSmrJG7gA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D0B71F000D9;
	Fri, 18 Dec 2026 01:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556940;
	bh=gera0Gi0ZXWDeHPvfuGWXuV7TjnIP72A3DF6qEqw+FA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=CNqrprEXHizVTrSfoHATzPhVcMxmm1ifdtxWFc7mfM6u+cH8thzO7CkoB1Z1OaNHc
	 BOGC2DkPn6NH9gFLfM0fdFbPjqUus3NfTUTxD79PQCbfMNGdwSDiox8lpDf/8aPbgz
	 P/NNSIobaBvDLPWqu+FJ2vKOeXzu7YdrBQtl+IgLagvdkHNrXanz92gVwLoxn+lTMv
	 IqCfaP2KanLVfUh+ND+XnKvtRgsTi8JOMmI7de2+FeIsbx52Quju+BrDLRnfLSp1i9
	 r/eoTVznOqGD/CUXU4/EJgrhcbiBuX9yOGESF0aV7fJRSJZYQ3gHxUuDx7RhVebqCC
	 xKu4ynqVbqePQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D30C84225D;
	Fri, 18 Dec 2026 01:22:18 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Subject: [PATCH RESEND v2 0/2] Pinephone Pro Connectivity: Adding Modem,
 Bluetooth, and Wi-Fi
Date: Thu, 17 Dec 2026 17:22:17 -0800
Message-Id: <20261217-ppp_connectivity-v2-0-4bcfd79647b2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Lee Jones <lee@kernel.org>, Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Rudraksha Gupta <guptarud@gmail.com>, linux-clk@vger.kernel.org, 
 mfd@lists.linux.dev, Martijn Braam <martijn@brixit.nl>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797556938; l=3287;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=h9X3ULjORDLfLlKL+ltfKF+Oxc6H+gGKqu4sX13fgSA=;
 b=KQ6bUacCqRyL7NbVN0LNbRKJui5/HS0RGRopJG37yrAN3Ov/qE9GvcbA1Guaxxhc2B2g1qImo
 VmPloMbDJyMAJkq19AeqCoG2i31GttzGkyeVM/ieFItVoHCHw1VAu0N
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: guptarud@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-25.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Continuing the work on upstreaming Pinephone Pro functionality,
this patch series gets the connectivity side of the Pinephone Pro
mainlined. Here are the following sources:

- https://codeberg.org/megi/linux
- https://gitlab.com/pine64-org/linux/-/commit/f9f847c6fd1

All credits to the following folks:
- Martijn Braam: original author for the Pinephone Pro bringup
- Kamil Trzcinski: original author for the Pinephone Pro bringup. No
  longer credited as I can't seem to contact this person
- Ondrej Jirman: maintains https://codeberg.org/megi/linux
- Dang Huynh: for the modem patch above

As far as I can tell, I've credited everyone that I know about, but
may be missing some because of how long its been since the original
implementation till now has been.

I've also included a short guide on how to test these patches. This
generally follows this page:
https://wiki.postmarketos.org/wiki/PINE64_PinePhone_Pro_(pine64-pinephonepro)

To test, please follow the following steps:
    https://wiki.postmarketos.org/wiki/PINE64_PinePhone_Pro_(pine64-pinephonepro)#External_storage_(microSD_card)

To build your own image, you will need to do something like this:
pmbootstrap init    # I typically choose Phosh. Defaults should work
wget https://gitlab.postmarketos.org/postmarketOS/pmaports/-/raw/main/device/community/linux-pine64-pinephonepro/config-pine64-pinephonepro.aarch64 -O arch/arm64/configs/orangepi_defconfig
make LLVM=1 CC="ccache clang" O=.output ARCH=arm64 -j $(nproc) W=1 orangepi_defconfig all
pmbootstrap build --envkernel linux-pine64-pinephonepro
pmbootstrap build --force device-pine64-pinephonepro
pmbootstrap install --sdcard=/dev/sdX    # Change /dev/sdX appropriately
pmbootstrap -y zap -a    # Cleanup everything

Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
Changes in v2:
- dropped removing the interrupt GPIO for Wifi as that is now merged into mainline
- reworked clkout2
- dropped all the signed-off-by's. credited in cover letter
- Link to v1: https://lore.kernel.org/r/20260112-ppp_connectivity-v1-0-284d6e83b212@gmail.com

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Heiko Stuebner <heiko@sntech.de>
To: Michael Turquette <mturquette@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>
To: Brian Masney <bmasney@redhat.com>
To: Lee Jones <lee@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-clk@vger.kernel.org
Cc: mfd@lists.linux.dev

---
Martijn Braam (2):
      arm64: dts: rockchip: Enable the EG25-G modem on the Pinephone Pro
      clk: rk808: Select the clock function of CLK32KOUT2 on the RK818

 .../boot/dts/rockchip/rk3399-pinephone-pro.dts     | 69 ++++++++++++++++++++++
 drivers/clk/clk-rk808.c                            | 46 ++++++++++++++-
 include/linux/mfd/rk808.h                          |  1 +
 3 files changed, 115 insertions(+), 1 deletion(-)
---
base-commit: 237a1c39e8dfd3e1c6f1f023eea37a48ec04cc63
change-id: 20260112-ppp_connectivity-5edddd7b4904

Best regards,
--
Rudraksha Gupta <guptarud@gmail.com>
-- 
Rudraksha Gupta <guptarud@gmail.com>



