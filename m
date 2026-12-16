Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92479606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kdNb4TPo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJqo61iX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TOiEvm7sd8xfyL6c8FNDdj+My1/tglkIShqD37ykzdA=; b=kdNb4TPo+6Yum8
	ZJKJC75SS5IYuJrpYbUs8j1/c09PWgTnpn+92JnHpcQyEYQ4zekTIhaacZf6lnlQA93AFG24sVaP6
	hfI2MWJ4YAr/sRz6Q63iJzYYCv1kMGN97i40HcHm8gSNjcDa5bjYq8XIU5b4v8OLM1MkuSxnXDnG5
	hGVkPQRaLAzTMKC4/MSob+2xiJF3elA3t61/fvyzRfuE/1AdOrF3jV9WhLr/VMMLCYXrQ7G2KOZ/K
	WmPztkgksgZmxHX5eoIfhcD8Modmxt/XCgsxRlUw9Nak1PEW1RsdIYm1qkmSExTLnlOirMH6Fq1h7
	JRGmdWk6cBcTPlqCjMYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdp6D-0000000DsTt-2pz5;
	Wed, 16 Dec 2026 13:31:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdp6C-0000000DsTO-0yRT
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:31:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8A185447A3;
	Wed, 16 Dec 2026 13:31:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A9131F00936;
	Wed, 16 Dec 2026 13:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427875;
	bh=TOiEvm7sd8xfyL6c8FNDdj+My1/tglkIShqD37ykzdA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=eJqo61iXQVmoG5kgRtdNYIOX/mFdYLUcGKQTy+KXJB2vbb2ZFt4x9UrevJgNwYvfe
	 w7o4w3L3DAk8ZdVvjS3lg16N4xJjtblEoIhZYYG5w6gY1qD83445QvyDxXAEShOD//
	 7te7L3Kkd8i2eqWDopxECGfI9EPeK3tvJ3e6cjnaOsIF96/gz90GqGiUVSv4q33mz4
	 dgwZIStaMA2busOo/GtpNL5B8FhXUeVZDyy2b/PRq+bCiMcvfn0e8no4g7g/am5bkd
	 a8D+F0FMbIJgZ5eUl1S8ml5coCuQiVAiDKyFBcAzuLmi/5Gto1i9jr/kcf1fEKM3kb
	 j3zN+eDnxi+IQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, Shaunak Datar <shaunakkdatar@gmail.com>
Cc: nicolas.ferre@microchip.com, alexandre.belloni@bootlin.com, 
 claudiu.beznea@tuxon.dev, devicetree@vger.kernel.org, mfd@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261207213950.415419-1-shaunakkdatar@gmail.com>
References: <20261207213950.415419-1-shaunakkdatar@gmail.com>
Subject: Re: (subset) [PATCH v2] dt-bindings: mfd: atmel,at91sam9260-smc:
 Convert to DT schema
Message-Id: <179742787135.67555.15637481420362601977.b4-ty@b4>
Date: Wed, 16 Dec 2026 13:31:11 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 03:09:50 +0530, Shaunak Datar wrote:
> Convert the Atmel SMC binding to DT schema format.
> 
> Changes during conversion:
> - Add the "atmel,at91sam9260-smc" fallback for sam9x60, as used in DTS
> - Add "simple-mfd", interrupts, clocks, #address-cells, #size-cells,
>   ranges and the ecc-engine child node, as used on sama5 SoCs
> 
> [...]

Applied, thanks!

[1/1] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to DT schema
      https://git.kernel.org/lee/mfd/c/5b9af5ae80dd

--
Lee Jones [李琼斯]


