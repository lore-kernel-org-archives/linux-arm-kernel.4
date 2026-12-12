Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766FA606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=20nKHo51;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4qSlFoN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OYznSgND0Fb/j5kKb+XylvTnPbU8BE7KjJHiqIv6e98=; b=20nKHo51SJk244oGtRTwkxyqzO
	snDxZ/wZICvGqbfglZkdUIfA8SwIt86urudqzBjMlTuJE245U8EYDYAIWpqQYBF4LMdVROAF7VZ9F
	GKQ0Ma1XzBBaDSrnCqbNSvoS5MNW/dHZkzo/ozH2bzIkeEPrU6YqX0CQZlk2vLsotdd+sWFafHo0F
	W5xaWyIDwX4C74FjZk91qn2Iw20x6q2bRVG5bsY6jl2rtQGoiZOsGEQbk7nD0xLUBRPAaATi/GJE5
	c4shreoTXLsXRxtSNM0GRv14vHGJ68Fi4HwPgcnYMjkQLv3YOq6ZAUJtka0sJZponokWbB1C04KSt
	CdcRznqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKhM-00000002tsL-1NJ2;
	Sat, 12 Dec 2026 10:51:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKhK-00000002tsE-1LzW
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:51:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B76A34508A;
	Sat, 12 Dec 2026 10:51:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ADE81F00936;
	Sat, 12 Dec 2026 10:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072685;
	bh=OYznSgND0Fb/j5kKb+XylvTnPbU8BE7KjJHiqIv6e98=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B4qSlFoNw4MxjUQBWvGFikTuXtKrZeYq5/m6VyyazlGkcqVVoBlBCpsqcQr8L90AK
	 v1qUN3IhWQhB18kolMZIyJ3Bzb9x70cBJ6VYp5LOzmm+NodgF1SMD7tzoppQUD5EUe
	 k50iJsxZmFC10Z6k3C242vEFRhwwxHeiAlDUxIJ27QPHg/TwuMiBJO5CPGjzFRXTKs
	 aJpoohfIvEVl+ckkmYKlplf13J6xz/z1IiAJ9tLXswz+ERNYYAavllsPOts/s/DrzU
	 i9lt8YIWm5qlsbkHW07nCBFEO5LFQVi8UnrQq7yl5YpDnt/QM6qGgC/y1dcer4mqRe
	 fR0HhXoD6dl9Q==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id E752E3774FCA; Sat, 12 Dec 2026 10:50:59 +0000 (GMT)
Date: Sat, 12 Dec 2026 10:50:59 +0000
From: Mark Brown <broonie@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: imx-pcm-rpmsg: fix workqueue use-after-free on
 unbind
Message-ID: <ac5ee74d-e74c-41ee-813e-241d1ae722c4@sirena.org.uk>
References: <20261212092952.2753714-1-haojiang@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Cn6+tNbpGf61VTHW"
Content-Disposition: inline
In-Reply-To: <20261212092952.2753714-1-haojiang@stu.pku.edu.cn>
X-Cookie: snafu = Situation Normal All F%$*ed up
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Cn6+tNbpGf61VTHW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 12, 2026 at 05:29:52PM +0800, Hao Jiang wrote:
> imx_rpmsg_pcm_remove() destroys the workqueue that probe() allocated while
> the ASoC component registered by devm_snd_soc_register_component() is still
> registered.  The component is only unregistered by devres after remove()
> returns, and that unregistration leads to snd_soc_unbind_card() and then

This doesn't apply against current code, please check and resend.

--Cn6+tNbpGf61VTHW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax0nEwAKCRAv73Ows9A4
iTiEAQDy2YgOXRpc7x8BzVFZBuZ198BwB1kXHCOW/Z+pITnAtwEA4yD7uzyQ5e4l
gTecTfDnhwohOtmYyYh8BnMn8TtRvAM=
=xhh3
-----END PGP SIGNATURE-----

--Cn6+tNbpGf61VTHW--

