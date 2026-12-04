Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07086606A682
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0U0V5ULv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TL/WDH2c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Wjqr+ACGIKnNrt7JK2R82kXhfiS48llWTOlULrNs0Ts=; b=0U0V5ULvGNXV8U
	2+dF3U9g1L1x/dwVj4zBRMswn32LIBw3brY5pCmxb5YDuj2pBhhbtJHDXlF3VLLWbcIVHzewjE7uQ
	6rPIlCCAcu6QCzSuufZ+8MDMq4o7iGWmhe1Z20f11+QsRJOIwYTFNCyjtXz/7RGAyvSQYOSIY9ar5
	itCBEiaHfyDvIJu4ZQLYTBDOlEK13Csg5EWBHkd9DAo0YpK66dTRx0e+U+R83nbuqaTm43kY4HXkM
	eXm/AZb7+B/pzvhaVL5Hk5MjBJnS55fb65Y9flc0ikoC9UHQ3b2unyd3XE2wPb5Mes1OkmEgKAG2X
	VO7twTE7YdIO2URxgu3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWX9-00000000z1r-0rtR;
	Fri, 04 Dec 2026 16:53:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWWh-00000000z0J-0hMV;
	Fri, 04 Dec 2026 16:53:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D584941365;
	Fri,  4 Dec 2026 16:52:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD99C1F000C2;
	Fri,  4 Dec 2026 16:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403169;
	bh=Wjqr+ACGIKnNrt7JK2R82kXhfiS48llWTOlULrNs0Ts=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TL/WDH2c5BmKUQv5rjV31XNM8dVcLyEOCu9oeZkjCt3yyVKtSgRDhLeRkkIbqVEoM
	 bUwwErTRP8WqtiiGhY/dHPZ1wMaN28jlfKRqMOKe6pSBA1nVeJemDH6kTryyV/Ti6Q
	 VVPEHyGykufh9E94/0fP0jIe8V/VozH1IKepFmu4klNt6lnJTGTIG0TCTjxQES1cFB
	 KrpIabF5rdVlbnU15p+46741h7A9lJFOpMLF9qLsQArLAFWns6w+q2c60IWT0CnP1z
	 atg0o4LfEZDWcAVPABkV9sXe+Y0eZ4IH3PhiJ1jEHaVKMwaGCPEFj0drFscQZDOHJ6
	 WjhzP/DoM1qCQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 6/6] ASoC: tegra: tegra210_ahub: Depopulate child
 devices on remove
From: Mark Brown <broonie@kernel.org>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Sameer Pujar <spujar@nvidia.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-tegra@vger.kernel.org, Wentao Liang <vulab@iscas.ac.cn>
In-Reply-To: <20261201-s2p-asoc-misc-v1-6-eda774714731@mbzuai.ac.ae>
References: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
 <20261201-s2p-asoc-misc-v1-6-eda774714731@mbzuai.ac.ae>
Date: Fri, 04 Dec 2026 16:52:43 +0000
Message-Id: <179640316316.164407.4195422119922229294.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=484; i=broonie@kernel.org;
 h=from:subject:message-id; bh=iqCdmG5DRizktkrrpOYMT4PVKEtrBMsKtXtFFQ6sQpA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKF3t/pEOFydnl0XC9ku0yTgcrxl/sKWzI5Pe84OjhNn
 jazXWl3RykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACay6ysjw7SGKSrGm43yNfJy
 bxumvtGoXM5ydnJQOUP1u3dPovNWz2b4n3nNP3610NXCEL2bL6VKPEumNUu9/qn2Uzdx73Z2g7l
 7OQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> tegra_ahub_probe() creates the AHUB child devices with
> of_platform_populate(), but tegra_ahub_remove() only disables runtime
> PM. The children stay registered and bound to their drivers after the
> AHUB driver is unbound. They also keep using the AHUB as their parent
> while its runtime PM is disabled, and a later probe of the AHUB does
> not create them again.

This doesn't apply against current code, please check and resend.

-- 
Mark Brown <broonie@kernel.org>

