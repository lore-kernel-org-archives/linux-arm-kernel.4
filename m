Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 961CF606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B67UVR8H;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXWaksKn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OJ6cF8s25wexdSjktVxBxypttvZ3jfiRYD9RaSVe2fU=; b=B67UVR8HcBrTLGFus62SQSPSsV
	coUe601GOS6JSNZnjgBGPL8vBLIvDB4mm4/Pw446cP0OhWXr3Rl6Nlj3qXJdtaGT8PxLbWs9T4AvH
	Pz8I9aymR6QLHpGsfTRRV4k7sLRsxfISQvjrzHmWp9ynNJ1L2nQq/ph2n65r1qmV76epouEvZDF12
	oQZXXFq79avCvjSnMKQXH12gM4knZtwazryZYQZRLGadIa9+Q6z7m2NV+jukZCQvXRqzYgLm9xRA8
	/PVKmFcYhDIWgEqS16cIEZ8f4p93mPVswgzYari5UlOWMDxQdYD5aczY64pp3gA9nXiPyB0vVYc4O
	Fws2hg3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYZN-00000007RfQ-2lC9;
	Mon, 21 Dec 2026 08:16:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYZN-00000007RfC-0N33;
	Mon, 21 Dec 2026 08:16:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9FBC0400CF;
	Mon, 21 Dec 2026 08:16:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA2671F000D9;
	Mon, 21 Dec 2026 08:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840992;
	bh=OJ6cF8s25wexdSjktVxBxypttvZ3jfiRYD9RaSVe2fU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MXWaksKnpktf/dBsWR0fc9NTE9Gv54ZmjVeau6oks3T9pyc+a9nw+YUe3xbeb5bXb
	 I1NiTd3phUty75/50tFHTYsDkHycOk6F9CiVH5l0dSQ5HVV+Ql0Ukal1pCZJCKokQW
	 k+MLaUQE5qR89HO26mW6Z8pIvUZor4QKhuvH/T7fojzGS9L/qBUSexo3RJShXuugRS
	 ZF0q/rp8uIGPHYkdG0q8kYFYfUZRgxXlV+y71jzE8F6Z/xuhotdo+j4OM7/7PtYUcO
	 uon2PiVqb2JV/hqIs7JhNGhZXU07388IGwwVSu+2J9rh+bbgNS/x0n9gwgrNAHWIuY
	 EuMvBuPtMq5XQ==
Date: Mon, 21 Dec 2026 09:16:29 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org, devicetree@vger.kernel.org, 
	neil.armstrong@linaro.org, linux-arm-kernel@lists.infradead.org, 
	linux-phy@lists.infradead.org, m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v3 2/2] phy: samsung-usb2: Add Exynos7420 HSIC support
Message-ID: <20261221-didactic-naughty-bettong-89c3b4@quoll>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-2-e13d378aa7ba@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-2-e13d378aa7ba@gmail.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 12:35:12AM +0000, Jiang Tianyou wrote:
>  static int samsung_usb2_phy_power_on(struct phy *phy)
>  {
>  	struct samsung_usb2_phy_instance *inst = phy_get_drvdata(phy);
> @@ -36,10 +68,14 @@ static int samsung_usb2_phy_power_on(struct phy *phy)
>  	ret = clk_prepare_enable(drv->ref_clk);
>  	if (ret)
>  		goto err_instance_clk;
> +	ret = samsung_usb2_phy_enable_clks(drv);
> +	if (ret)
> +		goto err_extra_clks;
> +
>  	if (inst->cfg->power_on) {
> -		spin_lock(&drv->lock);
> +		mutex_lock(&drv->lock);

You are doing here way more than new hardware support.

Best regards,
Krzysztof


