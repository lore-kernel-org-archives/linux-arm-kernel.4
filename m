Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40029606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 14:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k4FsITdB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+Ad3Yno
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AlpGi9OU5nMjIF7AsSF8Fv6qubPxVu/1MYtljJ6coOY=; b=k4FsITdBOQ0GQ9a1nvSEMZkPaT
	+bwiAf0RKo0nJROAVQ1oDAjG1S+ZYZj25jjOqk8MXCgmkC2oalymwO9s3CJWW5kwoNOKNyM5zVPAr
	AV3sx1w4+c/k23sH1iABh4qSQh3T1+YKSXP/vo9lbkNDfGC+9HlFhYjKcWVwINGFps5EXH28t4tuM
	0JRXN1qh7HYSa7u+y7HqGzPYGr6lo5sZrIY0fhY69Z3YL+iFlhYYmb7OB7qawEpHDVr8E0eGtaxB+
	z9/gqWVyzpZqzJfwUFBakDUXCze9atGCE0aJ9CR6FUongxzrsBbL8c2dRTkNir5pDxOz9GZl7ET0L
	CwHCjSYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN3m-0000000DazD-1WMF;
	Wed, 23 Dec 2026 14:11:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN3l-0000000Daz0-35RB;
	Wed, 23 Dec 2026 14:11:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C70E661ED2;
	Wed, 23 Dec 2026 14:11:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 120AF1F000D9;
	Wed, 23 Dec 2026 14:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035076;
	bh=AlpGi9OU5nMjIF7AsSF8Fv6qubPxVu/1MYtljJ6coOY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k+Ad3YnoOwpv9hhzk9a0AGYLjfDkULWioht2DopbrTQXgOdJk61aUGNEJq7Oo/O6i
	 H9MNn2Hdat+tymvMUNDnS14mCwx5GC1Bceh0HVSHU3vAaTDLMVmaxDWzmhAOv7U1CR
	 JQB/3/j18Kj3aaEWjVzTblwifMjeoCR5YKvCLhsM7X/sS621OC6C+jEJSFm9BkI2Ol
	 rlnsYjTNUCVW+OOGaKxBe4J1P9Wp4jGg5nAOFi7ce4zkEsz0f7uGQT0lDn8X62cPWl
	 QZBO11d7ZUO6K50RW6jjWjMWAX+jxm7UPouXrWPkWSM/9llZa+cSOsKLKaME3oQCNP
	 +CkajeLmGZF7g==
Date: Wed, 23 Dec 2026 19:41:08 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, heiko@sntech.de, 
	linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Michael Riesch <michael.riesch@collabora.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2] phy: rockchip: samsung-dcphy: select REGMAP_MMIO
Message-ID: <ayvWWuMMGWCVUG5W@debian>
References: <20261203032911.55819-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203032911.55819-1-hppiscas@163.com>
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

On Thu, Dec 03, 2026 at 11:29:11AM +0800, Pengpeng Hou wrote:
> The DCPHY driver calls devm_regmap_init_mmio() but its Kconfig entry
> does not select the MMIO regmap backend. Select REGMAP_MMIO so that the
> backend is available whenever the driver is enabled.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: b2a1a2ae7818 ("phy: rockchip: Add Samsung MIPI D-/C-PHY driver")
> Cc: stable@vger.kernel.org
> Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

