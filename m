Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73C7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kE9Dr4tQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+iCwXgh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:From:
	To:Cc:Subject:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2+ltXq6A2C/4pd/na/MM9ANbScEm+AgcGmZ2UEyGH4s=; b=kE9Dr4tQUGLPT2
	+ocrnedUe/Ad7UWnOBviEKAa8UPgL2eZrMyl0WEBao1drNToZ7rNXBLIYZR0ePwey6tbibT6zYEJn
	sgD0VacEx9oXRy9023rTffUfwbFXiOlurDCbotdJwWliUUg6jNzN/O53oGuHEcnGmoTTpbjafmety
	4Ts+mXlR97Jnlof8Vl80iMMnIt4kE9/V16mlQcrc7KLmx07catVA6d/3gfjd6GNljpG8XYqgWTaFM
	/+zAbbAAuwovl5qboh/7BeimT6s0IaU+AEpj960WXqOOIYN55WQzpA9s01YEdyEBNphQHry6w6SIW
	b8Q+lkTXEAqrNPYTdApA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Mu-0000000AtUT-3Dw6;
	Tue, 22 Dec 2026 15:01:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Mt-0000000AtU9-1xR8;
	Tue, 22 Dec 2026 15:01:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E66D04065D;
	Tue, 22 Dec 2026 15:01:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD5D71F000D9;
	Tue, 22 Dec 2026 15:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797951694;
	bh=2+ltXq6A2C/4pd/na/MM9ANbScEm+AgcGmZ2UEyGH4s=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=G+iCwXghMTufGRfs0S8wtuPUt3RHvzWn5G+s45WHpcAW33dUd/UM6R2bjqv5P44D3
	 L2klP8oKJ8C26r03XCUliSD05wB0kkXp0BObs8ao1CLAZ+OIX6UWSWArk/UKKx4bVL
	 ktpiPx9sqzyA6D4xb1SzVmN8oP97DHHDsFViZJuE/7UwU7pBloZfqHro30Xa4Hk/cx
	 vDemSAg3G23s+9CHEuQGXvqVCRDqOz2Iq2d/eOUdiSemvjaMle1KH2z+ost31WSUJX
	 MaxYeAnIyXkN9814ntRLTBrgOkhlmr1c1BfrTTNX2Zpli98retSuS7+YqYxbvwvBWU
	 chH1sQmorCdwA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:01:27 +0100
Message-Id: <DNRCOINO3PEC.3J7Y36N0X3RIQ@kernel.org>
Subject: Re: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
Cc: "Ulf Hansson" <ulfh@kernel.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Georgi Djakov" <djakov@kernel.org>, "Stephen Boyd"
 <sboyd@kernel.org>, "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Russell
 King" <linux@armlinux.org.uk>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Johan Hovold" <johan@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>,
 "Frank Li" <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>,
 "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam"
 <festevam@gmail.com>, "Matthias Brugger" <matthias.bgg@gmail.com>,
 "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Sylwester Nawrocki" <s.nawrocki@samsung.com>,
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, "Krzysztof
 Kozlowski" <krzk@kernel.org>, "Peter Griffin" <peter.griffin@linaro.org>,
 "Alim Akhtar" <alim.akhtar@samsung.com>, "Hans de Goede"
 <johannes.goede@oss.qualcomm.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Saravana Kannan" <saravanak@kernel.org>, <linux-pm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <driver-core@lists.linux.dev>, <linux-arm-msm@vger.kernel.org>,
 <imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
 <linux-mediatek@lists.infradead.org>, <linux-samsung-soc@vger.kernel.org>
To: "Brian Masney" <bmasney@redhat.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 2:49 AM CET, Brian Masney wrote:
> +void genpd_sync_state(struct device *dev)
>  {
>  	return of_genpd_sync_state(dev->of_node);
>  }
> +EXPORT_SYMBOL_GPL(genpd_sync_state);

Same here, do we really need to export it?

