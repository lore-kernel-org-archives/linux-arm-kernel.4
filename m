Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D89A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 23:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wu4c4Zc+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfW+HxrO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nM00Kz8KQcSn/c5nrM7VXVxKGEt3NzTu+urppuBUlYI=; b=wu4c4Zc+uf0TiG
	eiURvsUBOfyqpwXHpC5rx+8mgf55Pjjp0ZQ8ervI1ywGM49g07DCKYVjPrqPE8Vw+/BT1yyk3f1p0
	dfRwBpAPtqRSKmr5G6CkClXV7KRsb13k9HJcvnPpQ9/jCG3C8AP5IVIC2k0SdBgRIojfwzZLRCc36
	TjggzLKm0gFOjpCW3rb9tNGT7/trTFJso2oHrQICoDg3BsyDFMGV1Ns881DP6sdMzutsSrHjuM22O
	KknRMUcxAyBDUcYTdmcU0XVaEdvHjFb4x1OG/GvjkGMvH2d2YkFg/BMcrNth/7S+WFC2Mq4e/aVA6
	oC8NpKW/sSKNhZhxc59Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbn7m-0000000Goiq-14Ru;
	Thu, 10 Dec 2026 23:00:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbn7k-0000000Goik-1w2G
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 23:00:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D3D8245737
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:00:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF621F00A1D
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:00:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943627;
	bh=nM00Kz8KQcSn/c5nrM7VXVxKGEt3NzTu+urppuBUlYI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HfW+HxrOTeuM83/NKZblY8ydRwzDRMnpxb08M7oDsmJLHgQ24Grh1H6xgLSWQ/ZLK
	 oRIA/nroyBDy9ixf9UGG+i67bTOClsyLOlJkc1Pd/FhdQUOBrXzClWA3Ysi7m34E18
	 5z3wV9NW0+9IsNeLcntqTkKz6wIYb5+x6hSneVMFkdU9OvqwZ82/DNpYqULfGBLTKg
	 MpxopNPLEabCe+geue8nr3Hnv4eojwwgsfbQrwh+vCqcT6TbFxHGUahwmmv80miQhw
	 Nrpqb4yH8i0LdUTuKGq2zo0DyAgEYPchQ18ByB5ey4qqeYJzR1j4x+00THFEfN1zgw
	 UiwGNmTMcqIHA==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so9258e87.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:00:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGWHdQyyMgBvlWMHOuIJzI31mI33Fnkco17ZbTXJPEQui5l9XZJm+XSfA8WWoSthXDNlSiImFqgCfpkRCoD9Oh8@lists.infradead.org
X-Gm-Message-State: AB4q+uHBPhz4192BmXWRj+kfqj6qN+8lp1KX92r0ocEvrrzIzAbnYHB/
	fbiHg6yBCWlEOpR3xBuwr1W+M/9k9eTz9xjkHz/yO4iUc+pKXlo674a+tlcVsndMztmi1Hzz9US
	wE6vkFmKyixBJsLZlCxn1YcgTxBhj7lM=
X-Received: by 2002:a05:6512:10d2:b0:5c3:9bc4:366e with SMTP id
 2adb3069b0e04-5c50556bf29mr126634e87.65.1796943626465; Thu, 10 Dec 2026
 15:00:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com> <20261209-stm32mp21-sdmmc-remap-v2-1-590a8679074c@foss.st.com>
In-Reply-To: <20261209-stm32mp21-sdmmc-remap-v2-1-590a8679074c@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 00:00:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLn7SGYFPP+faKwyj_sW_2u42JiA064uGbHTy=eDALW-Mg@mail.gmail.com>
X-Gm-Features: Aa3M54p7STgmm6_LQ4mEYqydVeameLFLGICSq96zb-HxDz8yfUslUi0WxFiTb6k
Message-ID: <CAD++jLn7SGYFPP+faKwyj_sW_2u42JiA064uGbHTy=eDALW-Mg@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] dt-bindings: mmc: arm,pl18x: Drop the PrimeCell
 reg size requirement
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 5:40=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> The SDMMC register window on STM32MP2 SoCs is 0x400 bytes long. These
> devices supply arm,primecell-periphid, so the AMBA bus does not need to
> read the PrimeCell ID registers.
>
> Remove the fixed 4 KiB size requirement from the PL18x reg description.
> The ID-register discovery behavior is common to PrimeCell peripherals
> and does not need to be described in this peripheral-specific binding.
> Keep only the MMCI-specific register-window information.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

