Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039F6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 07:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zeqq87lx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKskrE3q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SFc05MqFFS0hNajyU6mDDUqpKEqQSeWOFYaha29NM8Y=; b=zeqq87lxzv7gzd7ylHNGbSMkfu
	5UswRM9HWljZZu/PaakXA7ee3Z7puEAd1dOrv9c248DncN6Aiyhu6MJjm0/oTiOuNqvTn9mX9ukHC
	UXavXrkfZxR5GE7eNGJfLrXTvhmABFePH39K4vQ6QTJR80hWotXZNKcGsjPv6m32ClFlRL2wEvi7U
	C1L8KEC59oqB6xRW9cp+M+9KCJXd/ATA31rOd4l9VVKWojsV7BwDoPpwOZCyYZopKuRZ4t+6bGVEr
	J8gANFqbvtx3DUR+maLioTjQGVLE90fGZvEHnwjDXLYjONK9dS9DvcsDpwPeEUE/ccqUs1BmTeGIL
	eRz9/4ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdHs-0000000EcAu-2m0x;
	Thu, 24 Dec 2026 07:30:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdHr-0000000EcAh-1kcH;
	Thu, 24 Dec 2026 07:30:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C800D4097E;
	Thu, 24 Dec 2026 07:30:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F51E1F000D9;
	Thu, 24 Dec 2026 07:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798097454;
	bh=SFc05MqFFS0hNajyU6mDDUqpKEqQSeWOFYaha29NM8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IKskrE3qMM2cY2pQjiJg7AIhK16I59ZSHR/6PaBTnx2il6er6VumqZnZhQa5O/TCT
	 ylFiMf0mZs0D4W6xpqlOA0JIpNjK8N+T7vYGLGP+sX8btVV4asG8Zp566SzP0SXABv
	 LSE3HJ8pMJl+QelYAxmlc70at+XyqZXkfUb67YH4s3R4UbWcHSC9A3CT5XIVSUQsds
	 X6qEiCzfFh4oLfBcYNmgfYSlyAhKnWGQI59Ly/88fVJiYP5lNI+uV7Dau4m5gDdk5n
	 cDCz3u1PXp1tFf+47KoCVfeic8Bv29NQ5dBwc0Iwp6WtHMDq6fXuIn99OKLcMgvykO
	 u1s2MITbMPVfA==
Date: Thu, 24 Dec 2026 13:00:44 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: =?utf-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
Message-ID: <ayzJz1ROTuDeNhDG@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>
 <ayv7V6zJ4fMbToWq@debian>
 <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 11:45:25AM +0800, 楊智成 wrote:
> Hi Mani,
> 
> On Wed, Dec 23, 2026 at 10:18:52PM +0530, Manivannan Sadhasivam wrote:
> > > + bool legacy_mismatch;
> >
> > How about 'type_mismatch' or something more descriptive?
> 
> The design comes from the v5 discussion [1]: phy-type defaults to D-PHY
> so that the existing DTS do not need any change.
> 
> This is also what leads to the mismatch case: a new DTS that uses the
> PHY_TYPE_CPHY cell without setting phy-type.
> 
> I would prefer to keep "legacy" in the name, so that anyone reading
> only the driver can tell the mismatch comes from mixing the old and
> new forms, and switch to the new form by setting phy-type and the
> direction.
> 
> How about legacy_type_mismatch? It keeps both meanings: the mismatch
> comes from the old cell, and it is a type mismatch.
> 

'legacy' doesn't give context about 'legacy DT'. So use 'legacy_dt_phy_type'
maybe?

- Mani

-- 
மணிவண்ணன் சதாசிவம்

