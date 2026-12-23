Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19C4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 14:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rnKG7PZs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9BABFBc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sJ014y4hrzmd1e22EhOe+BxP1/EkGt6G1cKRdhuEvLc=; b=rnKG7PZsVjcXQalkjsQ7I6XfCL
	uAxS5ebCM0Br65ZWSG9EeRyMaHSz9K5NR+vCXHsGor5KrSG3d0yZKn1ix8oPJVMyQxXUASs9rEuQo
	orkZb+sgSecb4OD7rpJW8J6lzB911IVy1wM3gCqMNPeTD1VA1JmtrssBwgeL5KucoFmaaLdY3EbMR
	8MAvf/DtAcMEJ9C1rnuxgHUEnKz0XknZwlZN/ZtSa7VNs26sYOP9XTuwl8+vBVEhEci9YiRiB2jJv
	4R1h1qb5wy13dno2u2fYSgmLD9qspx3CcZwrCd5/lnk1rYtEcmlOdEw7o7yDCZ5Rv+mG4UPm3llQZ
	mSonnulg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN7f-0000000DbjO-4AjU;
	Wed, 23 Dec 2026 14:15:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN7f-0000000Dbif-14Wa;
	Wed, 23 Dec 2026 14:15:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC91D44092;
	Wed, 23 Dec 2026 14:15:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88C261F000D9;
	Wed, 23 Dec 2026 14:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035318;
	bh=sJ014y4hrzmd1e22EhOe+BxP1/EkGt6G1cKRdhuEvLc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W9BABFBcncuIA2XEdohEnc+p/Twky13WhA+FInHPdhINeXkm8L9tOrFk3GHrP8uVA
	 S9Avf4rOioF1kHS7xYUDqs+BulQ1dvcvuN/W7KXxcC28oHnRzQeoljQlRjtU4iTo2S
	 2wwHsR1MtV4BOxuG4MMzNdBXsMpTzpcFt3O7k+je3w7sYhBZG0GGtRWQ4sfmSwhDvl
	 cjUjpyK+zxOTjZ7J9icEHUsGZZxQUvwxwMc/zTuXRIs6a+ay92+p8Uy3XgmF3P2n2e
	 Jmg7VFQW8PyrQUsdgIFkh9JLo+ywyYgmhsgve0BVCwOGmqACJyk/+h8uMvz4UfLKab
	 MhMP1wyy/4k6A==
Date: Wed, 23 Dec 2026 19:45:11 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, heiko@sntech.de, 
	linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: rockchip: inno-hdmi: select REGMAP_MMIO
Message-ID: <ayvXX4UYhk4kosx3@debian>
References: <20261130131307.80770-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130131307.80770-1-hppiscas@163.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:13:07PM +0800, Pengpeng Hou wrote:
> phy-rockchip-inno-hdmi.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but PHY_ROCKCHIP_INNO_HDMI does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 53706a116863 ("phy: add Rockchip Innosilicon hdmi phy")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

