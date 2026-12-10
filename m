Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1926606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h7Ipx/G7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICFlE0iF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z8y40MwRr2dTNFBDcUcwrkGfjrnz0TmbEcxUGlW3AY8=; b=h7Ipx/G7Zpk+jq
	lttdkvdERo58+jubI/K2yt8hjy6H+E1U864zriVNYiShjlBocFaGmgHjyMebddccKU4qNSgdeVpBS
	HNJX4Gum36bTh5wK9PxX/T+keoWHbwzMl3bUqQKAJlxS1dsSK47nWhmF7tnTKHTLlXkQIDSuyNEn4
	/Kvo9TYrdt4fxgIt6kuM1tDADQpP1UTO/5xcG1eckxlDsexE/BJSIy8fv1K7VkBETnUahlFlI4OhG
	1Vp2tqT+zQdvL952We0BdBjqGtlYZyAgYcJKAKh67m4jquHQk5yw6nrhRPq+uSbsnfpBYEONAAjJ9
	rEVaduK/cLL7jsFpDH4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl6W-0000000Gaxq-3DCJ;
	Thu, 10 Dec 2026 20:51:04 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl6V-0000000Gaxd-0whR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:51:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5888361EF7
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 20:51:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F2FB1F00A12
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 20:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935862;
	bh=z8y40MwRr2dTNFBDcUcwrkGfjrnz0TmbEcxUGlW3AY8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ICFlE0iFsJJM+ZjCdDFv4CRc69kK8ww/cZr/VznBEMwGdCLqM+5hy/1gS38UYnlwc
	 HTWN5Su7fqueqdUuHQXZNG0ME/aoaZwNGoisop019HvbISvWtZvX74/8H7uI4PlLwu
	 g616Yx8TTlFVtEide+lS3SELVK2Dd5E5TYPJnmuvbE/DDlbWTqpTFNrx5aqpko1OTB
	 bl7FI/LNwzg2t9ySE4lFKDYEMgqHYf9o9Wn7Q3JQvh8ZBjZ84ONqaSnPaK3lNT/4ko
	 gQE6X4b49/bRA/3nyLwH2gMe1RWGmDJf1RIdeE84PxnfrDKw+clJ9soHMm3fQ6bBRH
	 WYpX3WT+QKzYw==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso106432e87.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:51:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFtAC/07hjKnbLHxmK5NSr38TzGXgk/f/qQ68xxN/V2nZNrJI6aANZgPLIArPYS3+silkIawlKOt6wG8caJ51PY@lists.infradead.org
X-Gm-Message-State: AB4q+uEQCfPIsF2BQ9eDekCYRqQvzRwmfOy1JVbYfeO351+7Ypd+ATYM
	Qn6MeiJvJMvtJC2NqD//iJrS/5jD9n1HzlM10H/BVAjwRwV33Nu7Lsj89qasXLGq2Pyf1/PG4yP
	ezEpje39/40RxgpkN4r/dcgbSJsVT/xc=
X-Received: by 2002:a05:6512:a87:b0:5c3:239d:57aa with SMTP id
 2adb3069b0e04-5c50552ad44mr98800e87.37.1796935860785; Thu, 10 Dec 2026
 12:51:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com> <20261210-stm32mp21-sdmmc-remap-v3-5-025f882cf760@foss.st.com>
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-5-025f882cf760@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 21:50:48 +0100
X-Gmail-Original-Message-ID: <CAD++jLmjhoDcADPMU=PtHxo-UMYAVJa79ZJfEtUdHfWCw3sAvg@mail.gmail.com>
X-Gm-Features: Aa3M54r1t9myrqfymdeaOCyxUXHNeHlOqRU69w_uPHBKAg3hCp2ASfnl8qiZMvU
Message-ID: <CAD++jLmjhoDcADPMU=PtHxo-UMYAVJa79ZJfEtUdHfWCw3sAvg@mail.gmail.com>
Subject: Re: [PATCH v3 5/7] mmc: mmci: allow variant init to return an error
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

On Thu, Dec 10, 2026 at 5:44=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> The variant init callback can't report any error, so a variant has no way
> to abort the probe when a resource it can't work without is missing.
>
> Make it return an error code, and abort the probe when it fails. All the
> variant init functions return 0 for now, so no functional change.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

