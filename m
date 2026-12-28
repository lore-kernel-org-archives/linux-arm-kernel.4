Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C27606A684
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sKqlvLm6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCPIahLl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Yp1v1dlLWbb0YqC9pg8WPVI1xZVnbZUVHfKZBni6mu4=; b=sKqlvLm6tcrrsw4iHrC1d8BgLC
	Y7PZNYN3mCL12LcBf6v0PAbipmtf6wDG85aTKER9Nz7FOLkNK6E/+QDl94MhMGyvlFoKX1owmMm3f
	FF98XKYVY64pRPgeWXcdpD9u/JMrizmlAeDCl/EZzXMhyMQtOF3vFYPzld34iVjLnIXRfiP8J7kRW
	HGFUMndmowaxIT9eTkr1bezFNoh8GZ4hT3zaBIdPY0KM8cZ9rNCuUvlmDO/ONFklBY5kVUiEYxIPb
	S3s6Yvaj1wq42UcXhzleyBlX9JEIvOAtkbJfVh+8Fyg0N9iXwOwsH+SR48aQDgpXvsdc+YkbWNwh6
	Zt31JJng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC7p-00000002TwC-3CNl;
	Mon, 28 Dec 2026 14:55:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC7o-00000002Tv6-1pO3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 14:55:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E50A843403;
	Mon, 28 Dec 2026 14:54:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733C91F000D9;
	Mon, 28 Dec 2026 14:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469699;
	bh=Yp1v1dlLWbb0YqC9pg8WPVI1xZVnbZUVHfKZBni6mu4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NCPIahLl6D3qX5JePFtWOelL2m6YTO/+H0mJT19iQQoUX7lDVjiBxu5iw/dn80rqC
	 xUzvkhZYnZxszpo4KQW7qhLIUKPmzFD4U01Jp9IeaG13HDG0DxoqLhP1AiWs10q245
	 dBdZrPJdq8CpK0MFjGeF1yNoHidJCUruNPoUafPY/Bt2Np4bIRs1pDFuFiZT18rvmt
	 0t1UVJmJIpvDw7g1XXUqRvTBVI/MuaGzbT1QjG2emwqn+ivggErkWCgxsNiPZO2oG0
	 qGunR7gSApHwUKCyyF08DMLH2hinHQ1aij2HBO1rTJPTqT2SV/6nCxnlSuqV40/twy
	 ljKzgUw2vYBLA==
Date: Mon, 28 Dec 2026 08:54:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-arm-kernel@lists.infradead.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Anand Gore <anand.gore@broadcom.com>,
	Brian Masney <bmasney+clk@redhat.com>, mfd@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-doc@vger.kernel.org,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-pm@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ulf Hansson <ulfh@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	William Zhang <william.zhang@broadcom.com>,
	Lee Jones <lee@kernel.org>, Kursad Oney <kursad.oney@broadcom.com>,
	linux-kernel@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
	Stephen Boyd <sboyd@kernel.org>, linux-hwmon@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
Message-ID: <179846969765.4174581.2031752270984989668.robh@kernel.org>
References: <20261224073316.285601-1-hjf3108@gmail.com>
 <20261224073316.285601-2-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224073316.285601-2-hjf3108@gmail.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 24 Dec 2026 15:32:53 +0800, Ho Jie Feng wrote:
> The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.
> 
> Add its compatibles, and BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++++++++++-----
>  MAINTAINERS                                   |  3 ++
>  include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 +++++
>  include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 +++++
>  include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 +++++
>  5 files changed, 53 insertions(+), 9 deletions(-)
>  create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
>  create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
>  create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


