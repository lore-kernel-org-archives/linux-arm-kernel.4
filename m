Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC7A606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U5Id1SQv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeBhf5iu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ricCKETKZUNrrPSUJrFxpe3233ljk04vSyyoEoAHM70=; b=U5Id1SQvZJuGDPqkhr2ct2/JIe
	bMnrBX5xHYTENFiOGtvRqsNYoZ9d7CC5yU5bYKCzsvrFVJ2Tjqy8HqJrLA7dcu8RKnb4c4Fwb5BL5
	Y+fl9sDc3nmaHevYaJQj0s4rgb5LoFHIQjFwWspnMgIamEttydD0/F+X15O0C4/6ZngwdoArXzmk4
	UQSPkdKJCNZki9Q2DcM6JniCQmvnwvWqFYFe4ra7qHW2sHCPDGxlbvtKTZmVrcUO7dfdD9vN/MYCq
	WFB99MsC2UB21++pWGpjxnTiC+3/1ePN0DC5cO3puzcqextvU5Z66BVRFPJkNO3G1O0slz7S5UGJN
	c+t1e8LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2jm-0000000Dw1O-3fzk;
	Thu, 03 Dec 2026 09:04:22 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2jj-0000000Dvzu-3arN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:04:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 437CC40198;
	Thu,  3 Dec 2026 09:04:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796288659;
	b=DmrWjzf/SKwbGf6ZU4vFI+4UM/dTZDr572b2w1VFrAlYWY8KO5myso/iEBsWk8NncicT
	 LkKuS2o83En/CWR9gkxnzUfjFeJuOAniixp62P/zDEFGpya39mOQ0Y8tedkOtz5fCvwX7
	 /JFvE+9WotZIjtGa2Q0lLYm7SKlitgoFfs9TTZ2x4hTj7HJxlX5hFAGr8uMgWiZt3HH3+
	 +F6+MTEvFm463pITnO/a9g6sJhlvsLfyZ3xuvS5f3D0T4MP0cDWY3CAS+zWlgx5rE0YDn
	 +3Nw5Q66A2OGMGdp7mFuqxpDRiCwbDRYiZtEtEUCXBYMJg6h78GjSyqpKs2JgBZKn1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796288659;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ricCKETKZUNrrPSUJrFxpe3233ljk04vSyyoEoAHM70=;
	b=NC0CQfNBOxtcAr9yykBpOkY2J8W6qvLF5Ikf7DvM9YjbT1XwK/i75024OISNN1uwwU78
	 VMAuHH7VoP613wAeD9KGOjvpLI1UKlK385eD+z+NmWADClhnRoIKzxSphCePKsNzCC4Sk
	 /tNkaToLg6tRrvwzml4CYs+VHHkcVgsvWMWGFjzAUXBNb+KtuSQWuw46QQkw5A9XFa/wZ
	 quTOPxKeLWK455y65hr4q9GcImNLLSGo+xoGiX7Sh2r1gmKuwo1ZVr09MK9uXNgeIGdat
	 pCYpKOz4TcV1CZvZvi7tSDV0OLYUedFDdf6bAF4IoTVSVJTs1tGPTd5exd3m10E3lMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 612841F00896;
	Thu,  3 Dec 2026 09:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796288659;
	bh=ricCKETKZUNrrPSUJrFxpe3233ljk04vSyyoEoAHM70=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NeBhf5iugh+ex9pZamX0YDfBo/Qs1u3GPJuWfUXDVqO5m4zrhgw7zZ0dshayVWM4m
	 E1/uCi9dvU93t/MWKKOCaaNYvH6pLpwhlFy+pQBWf6BzfCAa2AiP5xm4bzrnlDe10I
	 IElUj+pq2AtCeUE1IBrlMNESImw50KUmfbDb1XJIV/0JB49HiNlztw+tRcq13GaN3s
	 kFhiodJFrxwTqNiY1CB+XZu/3Pc3Dq02jjkbxSTVIrnKyZ+dtVHWtbpHDtWhs8xyqZ
	 E6X62inQjM4RsL/6YyYYWNRkAVWQTf8H/T2IqlXkgFGYWEx6Bm1XW4iF2i2NawQOQ/
	 hxggknPtSNBeg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF2B44F89B;
	Thu,  3 Dec 2026 09:04:16 +0000 (UTC)
From: Ivan Pfarher via B4 Relay <devnull+ipfarher.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 10:04:16 +0100
Subject: [PATCH v2 2/4] ARM: dts: allwinner: orangepi-zero-plus2: Fix USB
 peripheral mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-orangepi-zero-plus2-fixes-v2-2-286df6b782f4@gmail.com>
References: <20261203-orangepi-zero-plus2-fixes-v2-0-286df6b782f4@gmail.com>
In-Reply-To: <20261203-orangepi-zero-plus2-fixes-v2-0-286df6b782f4@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Ivan Pfarher <ipfarher@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288655; l=1751;
 i=ipfarher@gmail.com; s=20261120; h=from:subject:message-id;
 bh=HS1PLINsjNp6sL9dAd3QAllTVgUUpIMuzkp+M5RZxj8=;
 b=kajVvhIjP3zUUAs6zwrEatJ6Ft5rEVmRIQ4Deh29ggPzL8zNMMvnrKJZxwhE79hfHenlRQ/UZ
 ML5V3ozqq3BCM0SeAtsZVhHEhiG0Y5OlouMjOrpaliHPjhWd9hnAQEL
X-Developer-Key: i=ipfarher@gmail.com; a=ed25519;
 pk=3DMYyz/xl+KRAx2TNGJpheG+5QUm7lqHhKXFqVu2TmY=
X-Endpoint-Received: by B4 Relay for ipfarher@gmail.com/20261120 with
 auth_id=1582
X-Original-From: Ivan Pfarher <ipfarher@gmail.com>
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
Reply-To: ipfarher@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ivan Pfarher <ipfarher@gmail.com>

The micro USB port is set to dr_mode = "peripheral" because it cannot
supply VBUS, but EHCI0/OHCI0, which share USB PHY 0 with the MUSB
controller, are enabled too. When they register, the USB core asks the
shared PHY for host mode and phy-sun4i-usb switches PHY 0 to host, so a
gadget never shows up on the host.

This is the same problem as on the H5 version of the board, which is
the same hardware with a different SoC. The port cannot work as a host
anyway, so drop EHCI0 and OHCI0.

Not tested on the H3 variant. The same change was tested on the H5
variant of the board (Linux 6.6.160), where g_cdc then enumerates on
the PC. Build-tested only against current mainline.

This problem was investigated, and the patch drafted, in an interactive
session with an AI coding assistant (Claude by Anthropic). The submitter
reviewed the change and ran the tests described above.

Fixes: 43aad09c7928 ("ARM: dts: orange-pi-zero-plus2: enable USB OTG port")
Signed-off-by: Ivan Pfarher <ipfarher@gmail.com>
---
 arch/arm/boot/dts/allwinner/sun8i-h3-orangepi-zero-plus2.dts | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/arch/arm/boot/dts/allwinner/sun8i-h3-orangepi-zero-plus2.dts b/arch/arm/boot/dts/allwinner/sun8i-h3-orangepi-zero-plus2.dts
index 852723e94..0ca7d8a9d 100644
--- a/arch/arm/boot/dts/allwinner/sun8i-h3-orangepi-zero-plus2.dts
+++ b/arch/arm/boot/dts/allwinner/sun8i-h3-orangepi-zero-plus2.dts
@@ -120,10 +120,6 @@
 	status = "okay";
 };
 
-&ehci0 {
-	status = "okay";
-};
-
 &hdmi {
 	status = "okay";
 };
@@ -168,10 +164,6 @@
 	status = "okay";
 };
 
-&ohci0 {
-	status = "okay";
-};
-
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pa_pins>;

-- 
2.43.0



