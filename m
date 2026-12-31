Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C219606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 10:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UZMGipuG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lg9GpoT4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CrwIHZT9yfdVmmfUtceYkDa5zfBVZlEnlN3vAhsx7vA=; b=UZMGipuG1tJH6YbpZWxL7y3+mf
	natqWK7e/lMYD/ysm65rI2cLNbgis5gT5Uzt+DjDH/dKYKFFWbY8w8+eRdYJ69EohQO5zePZW9LZK
	PulqX9EYjHGmYNRws5cO5BvBIN8iVNnzu1ZzIOldHs22hTq93/tkeZylJa/97D0vWZ7QlJtURHvmu
	8BLgOC/X3SSdWdp72pXTJdR9lERFUqwXXlEn61PN1QQQ3hcvnJKMVp3BvjJSDYM4EC1vPu32zE+cP
	vJvkp0XJd7PcXWEn/ydQHdl3+xaTtsZnaTZFSNabRkfYFZ2mIlUro7RZ80PcCzulCIvqkLcwRX5Fd
	SPjiVAUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjDUW-00000007Eex-0wab;
	Thu, 31 Dec 2026 10:34:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjDUU-00000007EY8-3vwu
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 10:34:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 001B560605;
	Thu, 31 Dec 2026 10:34:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF1671F000DA;
	Thu, 31 Dec 2026 10:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798713277;
	bh=CrwIHZT9yfdVmmfUtceYkDa5zfBVZlEnlN3vAhsx7vA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lg9GpoT4X8LUMNgWvod0N2kstQF+A4+3np/LHYG5BkmU1bEoYxipih07T9Z+pMoa2
	 rCqhAUswkhTgyK2GqIstBvWz02Dvg/WzYqWQJ8MHvyCx+Mno9c8/A67f7z+z8qp76k
	 Kl/w36zz9SPpY/2ayjaMqDqlZMTuwe0owufmmt4CxMFP1pArNbqLqz8EkicwtXIYYF
	 vH2EY47ZQ9dSyTV39DMGajyXbCnag9EP1OSn4mI2I4gWicWoAefEk8GsxfgA73km0U
	 58cZP7mwsr2cRRalFgPW3VLBEcQes6hC/XPRyPbCtHRc5VvWL0FP3PdyySKmp8znJa
	 3/cZvYyFk55Bg==
Date: Thu, 31 Dec 2026 11:34:34 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>, 
	pierluigi.p@variscite.com, Rob Herring <robh@kernel.org>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Conor Dooley <conor+dt@kernel.org>, Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Maud Spierings <maudspierings@gocontroll.com>, Sascha Hauer <s.hauer@pengutronix.de>, imx@lists.linux.dev, 
	Josua Mayer <josua@solid-run.com>, devicetree@vger.kernel.org, Shawn Guo <shawnguo@kernel.org>, 
	Daniel Baluta <daniel.baluta@nxp.com>, Stefano Radaelli <stefano.r@variscite.com>, 
	linux-arm-kernel@lists.infradead.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, Fabio Estevam <festevam@gmail.com>, 
	Joseph Guo <qijian.guo@nxp.com>, Benjamin Hahn <B.Hahn@phytec.de>
Subject: Re: [PATCH v1 1/3] dt-bindings: arm: fsl: add Variscite DART-MX952
 Boards
Message-ID: <20261231-delicate-cornflower-wolf-fe664d@quoll>
References: <cover.1798555375.git.stefano.r@variscite.com>
 <1318483a3819683b111d61c80915edcaaf81cd1d.1798555375.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1318483a3819683b111d61c80915edcaaf81cd1d.1798555375.git.stefano.r@variscite.com>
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


On Wed, 30 Dec 2026 17:51:47 +0100, Stefano Radaelli wrote:
> From: Stefano Radaelli <stefano.r@variscite.com>
> 
> Add DT compatible strings for the Variscite DART-MX952 SoM and the
> Sonata carrier board.
> 
> Link: https://variscite.com/system-on-module-som/i-mx-9/i-mx-952/dart-mx952
> Link: https://variscite.com/carrier-boards/sonata-board/
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
> ---
>  Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
>  1 file changed, 6 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





