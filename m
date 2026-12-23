Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9E6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 16:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aWSxELWC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgxescIK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u2VehmI78DNYQyIh4SZAqPZQwI6DqBpUilW+OwzNhMc=; b=aWSxELWC59qEcCvON9LFN6ot9f
	fxsEwtEO09wzmltkIRvla7AniqlVuvlBTmGL5WnoL9OwO6z29Eq061gamyz/RxwQnU4osxEeTbWLV
	dr75/v4RaZSWDMY92pMnJqm3rcTBkE9Xg3sH+nNccxT8tLOdSGjA92WoJPlwoHl4Oax0rVyc2P2Yp
	3gmNbivfotDaObSwimujh1/jWR6gqA00I+z/FxxdH+EGZt5BzB8oaWTrjSfOetxZy7YD0QP85XgIT
	h/HvvVyyzI+cyk/IwOXzdioRjUWV7d5xt9FxHUQMUB+Gjwxdxo0PbmH0A4+mJIb63XtV/A/vQkWNp
	2kY+88dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPLW-0000000Dpaz-1LxT;
	Wed, 23 Dec 2026 16:37:46 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPL6-0000000DpTb-0wzD;
	Wed, 23 Dec 2026 16:37:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8EDE9612AD;
	Wed, 23 Dec 2026 16:37:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0211F000DB;
	Wed, 23 Dec 2026 16:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043839;
	bh=u2VehmI78DNYQyIh4SZAqPZQwI6DqBpUilW+OwzNhMc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FgxescIKtaV9kHcpcBeH97AEFttKuCYOTj+dc6ewP4TDZwURS7KTN5yTCZn/kZox+
	 NNA+RkZfecEtX+FFQuyDDfYNSfwcFp88SkOx2OW+TcU8kiqjutvKIcg1tk+LtVvwoO
	 c8iDWjNu24nioJEPu3pWKPqd45S2wqsC43EuSLZn9/MtMFqx8UxPUDPo+R1euzDhlf
	 crNCCzihsLCSAf1AMTlK1AaIbnX1SNwKWX1/PXj4BKh6px5O0zrBC0wj7Nnw9AEgA9
	 L7Lx1mzkPYYbWYwkOa0ZqfW/lYkFlXE4VtvaVXNPcsW1t0C8rQthdwCbxS+JE5B4Vf
	 Kgy+rRHyz2utw==
Date: Wed, 23 Dec 2026 22:07:09 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jason Yang <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 06/10] phy: rockchip-samsung-dcphy: Explicitly request
 exclusive reset controls
Message-ID: <ayv4pzEear0r5y7f@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-6-fad1cfe7f536@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-dcphy-rx-v1-v9-6-fad1cfe7f536@gmail.com>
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

On Fri, Dec 04, 2026 at 11:18:56AM +0800, Jason Yang wrote:
> Since the reset controls obtained in the DC-PHY driver are exclusively
> used by the DC-PHY, use exclusive reset control request API calls.
> 
> No functional change intended.
> 
> Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
> Signed-off-by: Jason Yang <jason98166@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

