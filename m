Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4AA8606A687
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 14:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y37RLW0l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7FCRObq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2G601btQsXPBkq3PRy2MfLVfqN46vF268GFfP+/v1ag=; b=Y37RLW0lRqOESAdDPb568Q8t0M
	Fss8hqs2B6Z58A8cm4ImwV3YV3ktBW9VKL1pCA5XZMYggtoRTulBCMheTupivnsEigUOSWrmbxIB+
	XDUUup/8plHNQJVMFMd5ar0Sg/JSTnAQz4u8oybACAWZbAxEVwyn7ICiG/M7NElywLpU7wZNj2Ei2
	cVtA9/kaIcDgIwE/GjjSL3oF5pRtZhwuYEvvFA/UQ24luGIjVGjp1Vhqkm1LsFInMIWWwaLY0NHav
	iI8P6lXG8fdV9Dp10Xn3wxT5WvT2lrhkGwliIR321dx3I7N/1P5MeYVcnYROhxd9aTrcN3ETOsc7k
	znz2pwzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHW6-00000000DJ1-284K;
	Thu, 31 Dec 2026 14:52:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHW4-00000000DI2-2hmf;
	Thu, 31 Dec 2026 14:52:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 079AA4405C;
	Thu, 31 Dec 2026 14:52:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728751;
	b=lu82KOTX0N/7ThDO5lhE+JEbiyU6a3h/guccoBkMe9L3CFSCn7+0v6D0i4QRs95Ky2MK
	 axDKSKufiqHxNKyWlTQKLGFP/rAeE8dHrrKhUYyTNd0nykB6VlAqFe4QRqIcr7/KcSEy2
	 f1Fqd4CL1/WFqLtg713NSASNyEoYRVHrtD7C5hRN/BOcNaOk9xs+H7tMtJpTnFqTy8SY2
	 2SExw3sN5bsu2bIFj7GKLEOdIuHEuutqSmrOgmVPUS/wXJ3TJ5Als4zxknh87U+KFl1GQ
	 Wx3BnjvGb5H9oUT5SQEF/XC172yqLphKgkLzzZ7GEbGswP7RwxNKw8BgRsChjuHPOEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728751;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2G601btQsXPBkq3PRy2MfLVfqN46vF268GFfP+/v1ag=;
	b=qEGrdH40+e8FWvCXy4QjhfHDFeFMfUAMx/TDpWOoJKJGcmF9ITeMe58hiMw2MVlnff8p
	 KpTDcS9dHP5e0llYLYOTynl9q6sFh/b9XSXBL3trZpsd3WY2Y0hupUegLJTOXjwokp8YM
	 42uNKWRkJ3p4mHa+vunGWwiDuTXXnbYeKP+DIVC6X0KUwqAQV1wF4LDbxeAInlN0XW6sF
	 ptt/ad4bU/XQow6QdiVHEsHh38QSUdTI63uIwJ9mCcdxoKWvPN7xOeVi+k1xAR6fKvx8G
	 WlT9vrmu32sJyl1aWRbgAABdSH3BHwMeKrMg/qfoUY9GobSuG9mp+0qzNdAfPxYZMRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65DDD1F000DD;
	Thu, 31 Dec 2026 14:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728751;
	bh=2G601btQsXPBkq3PRy2MfLVfqN46vF268GFfP+/v1ag=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C7FCRObqRunB4HVe6qbQhULZ7FQHmqy2w6WDOtzPs7/Ezv211df4Ijt0LyvLOWLhi
	 5ZtqVdx+tNDKsz0QVsoatBbVHCaGj9m/mMCW/PbeD/qa2rJzTW5IG1cV4MR0HNjfIt
	 DQOok+XwFNRnW3TSfvOA8RMUOtdLeizTclXi9uh2QAChVfnOWX6tLgvd3tqZYDmOyK
	 A7ehnieBgwzhiufF+JPTKL3xBfHF4KAkuF5Kyn9DeFioNmqmpOmHKK5uQOJB5f8aJm
	 7lIYUhFzTGtFftW376cOY9ce5KvWYWH0f4eotoRf/bMUk3yRY6Yzs+P1L71NL5/CAh
	 gr7NBaNBA7gMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E690D58EF4;
	Thu, 31 Dec 2026 14:52:30 +0000 (UTC)
From: Soheyb Boulaa via B4 Relay <devnull+commits.soheyb.dev@kernel.org>
Date: Thu, 31 Dec 2026 15:52:26 +0100
Subject: [PATCH v4 1/3] phy: exynos5-usbdrd: power the Exynos2200 phy down
 when its init fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-phy-exynos2200-init-v4-1-c70b649173f1@soheyb.dev>
References: <20261231-phy-exynos2200-init-v4-0-c70b649173f1@soheyb.dev>
In-Reply-To: <20261231-phy-exynos2200-init-v4-0-c70b649173f1@soheyb.dev>
To: Vinod Koul <vkoul@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Ivaylo Ivanov <ivo.ivanov.ivanov1@gmail.com>, linux-phy@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Soheyb Boulaa <commits@soheyb.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1722; i=commits@soheyb.dev;
 h=from:subject:message-id;
 bh=yGgkf71zllybfI4+l77/8vqLCaZo8MbP283Oi2KJq+Y=;
 b=owGbwMvMwCVm2Sc2W/aqVjjjabUkhmyzHN2qpftzClezH9Y6bF4oeGuWwK1Pd0/NeMW7Ynamb
 VGo6MyWjlIWBjEuBlkxRRbVzkPyy9pYpzSFtMjAzGFlAhnCwMUpABMpNGT4n8R47KzlAvM25vxj
 xRN6Ts+dbbmlw+VwdKPF/x2n/s6wNWT4Z61+uHulm1mRcGmDl7eYk6jp9Z4v52Yk6R0z4S1/Kn+
 fGQA=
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

exynos2200_usbdrd_phy_init() enables the regulators of the UTMI phy and
takes the phy out of isolation in the PMU before it enables the clocks.
When clk_bulk_prepare_enable() fails, it returns without undoing
either. The phy core does not count a failed init, so no exit undoes
them later: the phy stays out of isolation, and its supplies stay
enabled, until an init and an exit succeed.

Isolate the phy again and disable the UTMI regulators when the clocks
fail to enable.

Fixes: cc52a697f87e ("phy: exynos5-usbdrd: support Exynos USBDRD 3.2 4nm controller")
Signed-off-by: Soheyb Boulaa <commits@soheyb.dev>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index 2186b745d..647bf3fe1 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -1463,7 +1463,7 @@ static int exynos2200_usbdrd_phy_init(struct phy *phy)
 
 	ret = clk_bulk_prepare_enable(phy_drd->drv_data->n_clks, phy_drd->clks);
 	if (ret)
-		return ret;
+		goto power_down;
 
 	/* Set up the link controller */
 	exynos2200_usbdrd_link_init(phy_drd);
@@ -1477,6 +1477,14 @@ static int exynos2200_usbdrd_phy_init(struct phy *phy)
 	clk_bulk_disable_unprepare(phy_drd->drv_data->n_clks, phy_drd->clks);
 
 	return ret;
+
+power_down:
+	exynos5_usbdrd_phy_isol(inst, true);
+	if (inst->phy_cfg->id == EXYNOS5_DRDPHY_UTMI)
+		regulator_bulk_disable(phy_drd->drv_data->n_regulators,
+				       phy_drd->regulators);
+
+	return ret;
 }
 
 static int exynos2200_usbdrd_phy_exit(struct phy *phy)

-- 
2.56.1



