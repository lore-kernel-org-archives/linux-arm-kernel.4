Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33901606A329
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4y1g2zvE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJrdm7xD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rZ44A77/9RUhMUS07lu3s5XJYY97CzhISg+IzGrkg/g=; b=4y1g2zvEYi6CjF
	T/p856xna7PbkmsbrxyktX3Nc1mOeQK/Cp7zXcgUJojGqNnkJWSc1lJMghXV7w4Pdtmf81C1+YGH7
	rLxSnjkJO6QzRRnmwEEFrbwrcL8Wvm7ZGFg6jyu+Y7OfOmEpOanW36GI0NcxgUK53HPJAEidZRFu9
	i2oVf1RaPb+nE4Q+BkG0kYaZUWezUQ6uAFsLEIMZAy6GpCcuFITrZ5qTHXHDryxL/XbxpOZgwncOW
	vgEVOXJyl0tBPOOn8RfadCOJujeHwuTXZDSwJQyt2BQh9cdQv3XPApEM/OhATjtxJErO1631nVaaV
	OMyCPLYy9EtWeKapQx+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1P3-00000000vrp-0xMp;
	Fri, 11 Dec 2026 14:15:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1P2-00000000vri-0mpJ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:15:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C3D5B45853
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:15:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5F231F0092B
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998515;
	bh=rZ44A77/9RUhMUS07lu3s5XJYY97CzhISg+IzGrkg/g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oJrdm7xDo0GCOrW7zLHyXWfaV8pXbRdhiNhOSMvEbSH9JtZZy700nNeepnMiZmKfr
	 nN/tG29IFQle5xq+rZTj4Q7LMpZj2WS6b6Z9HbEPWzwqnaz08E9TyzzaxOMUD/D8bG
	 0Mx8K9yrfEO5t5vbum0JXEYHSLiCloxFv6Z+kD4oHeBUWnxdxUqC9iPGbkKcKRXNKm
	 HCAzUeywhFwPvW78hcpmbEvUIkRbFRQ4MiR3/AtAI3OqeUQQDC2l9++EkJSEluNsMI
	 0pg0u9Rzwonytt7GLljjtF/8c0+VoKYUWkzz25jbfraGfnzJw+zWVvdcnaoKhFzsk/
	 JgdpilAoZz89w==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so735913e87.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 06:15:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE3uvXR8UWF+Iy9usw5jiw5YUoB7lRfJMcjdw2Z+SOmoeiTyEonAZ0dO8gIqoYKRzU+uYh2vGEkWdA+CtRuyTS/@lists.infradead.org
X-Gm-Message-State: AB4q+uHVNDzOWFiSHQFiXF6SKzTkYljTioOqgLN8ctLuh9vYsfHiHFCs
	lXwvX4C2XXSFAp6dQWjUSwGc0C5b6vV4PlERZqLDMofJXxvQJPyK4IXQTgimAEoQB66Kt4ZWAVW
	t++wi+v+Tsvm1Ucbi4m22Pwj36cxikec=
X-Received: by 2002:a05:6512:6ca:b0:5bf:c239:71ad with SMTP id
 2adb3069b0e04-5c50552aecfmr682880e87.38.1796998514453; Fri, 11 Dec 2026
 06:15:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com> <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:15:01 +0100
X-Gmail-Original-Message-ID: <CAD++jLnHHj4QeE5BDwc_ti+5haV86mWv_EreDXRKfCi6rCww8Q@mail.gmail.com>
X-Gm-Features: Aa3M54oNBgXLAe1nWBeR_fRAlwtdsorpZCv1N5PY8YcK_U3tS_UsMSi008Vao_M
Message-ID: <CAD++jLnHHj4QeE5BDwc_ti+5haV86mWv_EreDXRKfCi6rCww8Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/7] dt-bindings: mmc: arm,pl18x: Require the
 peripheral ID on STM32MP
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

On Thu, Dec 10, 2026 at 5:43=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> Without arm,primecell-periphid, AMBA tries to read the peripheral ID
> from the controller register window. STM32MP1 and STM32MP2 need the ID
> to be supplied explicitly. Require it for their SDMMC compatibles.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

DEJA VU!

I feel I have added my review tag on this patch two times already!
Are you missing my mails?

Pick up review/ACK tags in new iterations please.

Yours,
Linus Walleij

