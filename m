Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99EE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 14:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=do7Ib/Qc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeLlOK+d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b86PA423j9sojL0HGzxaJdjXoVA02/f4Un5q7iQrPkM=; b=do7Ib/QcD/gBtMYUUPY5JVncos
	THtN12M969pWgGSi990Dkm21X9KpMOwJa5rMRbX2mVvOEmpZsSR0XHC2lmpyU5+htPhHsCdOk6Bun
	40yIzvUyy0F5cg8Wo2FZOR6K3m811bmvsGgLZvm/eJSqYj0PI8Rh4ac2y1BLc4cmQ2kTu3FxB4Ngq
	xzwUDYyFGnZjFxTV///cKBftmxIzqMxxsBD7XhCeipU8YlbpQrBkzrSl/yHxRH5PUpsLkTKcu78uQ
	AEUr0DZZo+ii2WtENNFH79RrBTIeeOONQ0XFLHGodcJPS0XTKSigC5p+v9wwszewsJqyVQdwLg9Lq
	X6MdZq5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHW6-00000000DJU-3Dcs;
	Thu, 31 Dec 2026 14:52:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHW4-00000000DI6-3O24;
	Thu, 31 Dec 2026 14:52:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 80EA44408F;
	Thu, 31 Dec 2026 14:52:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728752;
	b=GW4fX//nd/6h7RGyasywnXz804467HewTr15t+X5BJUD+g5N190b0bukb38SU8F2sOUj
	 CwTsIP7ro+7FGzeQP3Tmdta0Z+cusjynlqvMVBY6/iNZxUSKo84FR+62bYhx7XWY5I2iq
	 jEEhx+eCvLfvTTmn55HCwQbsF1739bLLVP5IpEefc7B6RBofxkoIv2wFecUAyC3hVCxvS
	 tvDImD2mfTQGjNDwWOW3svjGJoBM2bR2CzC270iyrZNFMfiGz25W+7wrv5B8ruE8t7r4f
	 8nhj2/mB5l1Mu6rUZfdLZjIqAoc1c6wsWSuuyWf3oKUT7epRi/DIyrsUsuoYvYD/lgA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728752;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b86PA423j9sojL0HGzxaJdjXoVA02/f4Un5q7iQrPkM=;
	b=Hp1O+IwigAuDKuhpaLgcw0H57PkLNyfLjeOgYCIiqvPDvufyH9+0Yzt8YLdpSGiH+GWV
	 CQUqNI3YGxU3WtRKnATc6XcpexkGjd38EjksPGo7en0T8LXJbBaeryokY5kOstf0cK6Kw
	 7vJD8hnXoRCqDuJMK7ON0R0vqygl8JaytAzY5vZkFWRwqRQOF4du3eu0t3ZrdQ4yU+Vt5
	 vtp3NInLoqMAul+RhG2vwNci5PDXvh4BXOTALWD13xrs3JJv+/iJc31ZumaJdow4Az48p
	 lGhH5G0+AuiiPRIfBkjhMY7u38ixj/7YCysmCPz+z3ojyRgh+GLY7ol+1xWnGqoZs9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E6D491F000E4;
	Thu, 31 Dec 2026 14:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728752;
	bh=b86PA423j9sojL0HGzxaJdjXoVA02/f4Un5q7iQrPkM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GeLlOK+dDWYkztXxJ98aNvkuKWwRkjT+SkSmlzSJhNbFBbygsEuNX/JjxqRbTOlca
	 ge7vdI4OlQYQZIlwGe/dGAdU8zkB5AYo54tr5rZMpxMUqq2X0k7KkCjefy55mkSjoX
	 nUAaVfUIhUW60LYL1DXIpad7D8Po/ZzZeU2Ebo/2STpRbW8af+zOctpu4guEpciQgd
	 uLerj5rdbOaxOmDOYF6L2PDdRuywkiOUqfLyw9UeLbAexLBSrMqOJ68725j1sevXup
	 /NFjGgcS3gI+/E2Cx3vjgclLF9Er+A6YWTPRfvpETIX1uZKzxLEjoRef6Z2HsvtF/u
	 2JA5utGdAwqfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 751D458EFC;
	Thu, 31 Dec 2026 14:52:31 +0000 (UTC)
From: Soheyb Boulaa via B4 Relay <devnull+commits.soheyb.dev@kernel.org>
Date: Thu, 31 Dec 2026 15:52:28 +0100
Subject: [PATCH v4 3/3] phy: exynos5-usbdrd: fix HS phy init count
 imbalance on Exynos2200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-phy-exynos2200-init-v4-3-c70b649173f1@soheyb.dev>
References: <20261231-phy-exynos2200-init-v4-0-c70b649173f1@soheyb.dev>
In-Reply-To: <20261231-phy-exynos2200-init-v4-0-c70b649173f1@soheyb.dev>
To: Vinod Koul <vkoul@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Ivaylo Ivanov <ivo.ivanov.ivanov1@gmail.com>, linux-phy@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Soheyb Boulaa <commits@soheyb.dev>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1981; i=commits@soheyb.dev;
 h=from:subject:message-id;
 bh=lS7tTMA5l+vG+0gQK3b6JTvdepX/8T23OyByA3H87ko=;
 b=owGbwMvMwCVm2Sc2W/aqVjjjabUkhmyzHN1QmbYHkRuXrkrZO1Us5g3D2SsfZRgUivW2lRcsv
 r7s397NHaUsDGJcDLJiiiyqnYfkl7WxTmkKaZGBmcPKBDKEgYtTAC6ykOGvbClT/3Ru0cVTdrYW
 /9TdHnUtvm0vx+6tjQxP+nZKrXpnzvA/+FfF5BhJjomdiV+ur5q0zn33s2+7NB6euaZfcmOJh4o
 LAwA=
X-Developer-Key: i=commits@soheyb.dev; a=openpgp;
 fpr=2589C21FA68605948254841C398E169B1DD52A57
X-Endpoint-Received: by B4 Relay for commits@soheyb.dev/default with
 auth_id=2064
X-Original-From: Soheyb Boulaa <commits@soheyb.dev>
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
Reply-To: commits@soheyb.dev
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Soheyb Boulaa <commits@soheyb.dev>

exynos2200_usbdrd_utmi_init() calls phy_init() on the high-speed phy,
but exynos2200_usbdrd_phy_exit() never calls phy_exit() on it. The init
count of the high-speed phy therefore never drops back to zero: after
the first init, every later phy_init() of it returns early, and its
clocks and supplies stay enabled across an exit of the UTMI phy.

When the high-speed phy loses power while the controller is suspended,
it is thus not set up again on resume, and the DWC3 core soft reset
times out:

  dwc3 11210000.usb: DWC3 controller soft reset failed

Exit the high-speed phy when the UTMI phy exits, last, once the rest of
the exit has succeeded: the phy core counts a failed exit as no exit,
so the high-speed phy has to stay initialized along with the UTMI phy.

Fixes: cc52a697f87e ("phy: exynos5-usbdrd: support Exynos USBDRD 3.2 4nm controller")
Cc: stable@vger.kernel.org
Signed-off-by: Soheyb Boulaa <commits@soheyb.dev>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index 2efe21811..92afba85f 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -1511,8 +1511,15 @@ static int exynos2200_usbdrd_phy_exit(struct phy *phy)
 	clk_bulk_disable_unprepare(phy_drd->drv_data->n_clks, phy_drd->clks);
 
 	exynos5_usbdrd_phy_isol(inst, true);
-	return regulator_bulk_disable(phy_drd->drv_data->n_regulators,
-				      phy_drd->regulators);
+	ret = regulator_bulk_disable(phy_drd->drv_data->n_regulators,
+				     phy_drd->regulators);
+	if (ret)
+		return ret;
+
+	if (inst->phy_cfg->id == EXYNOS5_DRDPHY_UTMI)
+		return phy_exit(phy_drd->hs_phy);
+
+	return 0;
 }
 
 static const struct phy_ops exynos2200_usbdrd_phy_ops = {

-- 
2.56.1



