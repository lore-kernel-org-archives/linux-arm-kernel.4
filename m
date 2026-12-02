Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEF1606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z0eRUfJk;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zbg7NoCT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c0NiT9onkTe8BLVg9leL6IzuAwnQLs6utQ+e8ZOqQEk=; b=Z0eRUfJkBlNFoixgWgjdqG9a/k
	sBXykIFBfdvrXDOfqFPrTfQJLrf2c4fqTvrA/2RcpNiwgNdH/b2dXk5HPDTdJLtprIEYzNKMS7KdI
	4WxR2Y6JgDpBFKPWzabuXNqUftVYyuW+U5tcSLRlb7LcMLNlWg2hJX8LOQEfx+RPT40APzQZ6a+l3
	qejPsQxHoqFnW3vXybrOae1i9Snb296xq+GC78ey/rxWJqB2NJ0zkl4m/M7peOCYFtXqhzqfQNFcd
	7nEJKneze7FDgUXGG/DofqOqlwguqw8Ii0ectp6a/QOtpC37op84UY6Ro9gYJnO1j7m9YD3UxFlGJ
	+jq8ivgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsLT-0000000CtXv-18He;
	Wed, 02 Dec 2026 21:58:35 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsLQ-0000000CtW0-3I3i
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:58:34 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1400A1A18F6;
	Wed,  2 Dec 2026 21:58:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C92B96075F;
	Wed,  2 Dec 2026 21:58:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BC0CB11EA1DF7;
	Wed, 02 Dec 2026 22:58:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248705; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=c0NiT9onkTe8BLVg9leL6IzuAwnQLs6utQ+e8ZOqQEk=;
	b=Zbg7NoCT0VOE1PHWjaGtxd7Dctv/CIWsVv2ftRzYQefDrsDFJCvVVdCaaxp2NqNb/KGvqR
	tVXXzKNYRTECvPQjclGXMDjd0mUTwtzF0+2Ue6L3qjWZd8OoLr0nrz+xzcfapJUpXArlFV
	HLthmKGgaMkY4JtnjjmvrStczfMlNZz49kC/QwUQ4zHfKjqr5q1gX83T4JilDYrRKcX1KA
	vqk8sOw2xzuVM/CPeIe+7jVWxvpv4ojcLmfU4V/wfDyceBGzodvqmVeNoBkWmfPycpp5FQ
	b6GQSkgLBfzmS4thzUgJGubfau6QDf4sOX4JgidM9qoiK7BIWzkBXI2IBjtz6g==
Date: Wed, 2 Dec 2026 22:58:21 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Junyi Zhao <junyi.zhao@amlogic.com>
Cc: linux-i3c@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev,
	linux-hardening@vger.kernel.org, xianwei.zhao@amlogic.com,
	Kelvin.Zhang@amlogic.com,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/2] Add Amlogic A9 I3C support
Message-ID: <179624868258.684967.7710688403578141754.b4-ty@b4>
References: <20261119-a9_i3c-v5-0-6ec51f8fb59d@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119-a9_i3c-v5-0-6ec51f8fb59d@amlogic.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_135832_956341_FDC38C20 
X-CRM114-Status: UNSURE (   8.74  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 19 Nov 2026 12:22:45 +0800, Junyi Zhao wrote:
> Amlogic A9 SoCs integrate the Silvaco I3C IP, but their peripheral
> clock setup differs from the original implementation: the EE-domain
> controller (amlogic,a9-i3c) takes two clocks, "pclk" and "fast_clk",
> while the AO-domain controller (amlogic,a9-ao-i3c) exposes only
> "pclk" and derives its bus clock from an internal divider inside the
> controller's own register region.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: i3c: silvaco,i3c-master: Add Amlogic A9 support
      https://git.kernel.org/i3c/c/184d81af48ee
[2/2] i3c: master: svc: Add amlogic a9 support
      https://git.kernel.org/i3c/c/35ea0f2c13bf

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

