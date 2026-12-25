Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EDA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 17:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CzNo/d+U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYO+rqXT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aXRbfuVsQBi1nol+6ITkajO1kKasVFwsOyve6A1tAUI=; b=CzNo/d+UwdNHr5EPV4FVjhnIqw
	eXnyYwh9bBKe9PUtkGv7szK7BH54ZcOqRsXIGmNAnZTtb6qTZr9d/hhZPF/8UYBFVGngDngVnl92g
	8NKSpGMbUnkhrxzHejHC/CsjAO3Tio+ViOZOI+vUx/MiCCtRcRXoLHAX97c+BmDpxAz/A04WRiAc3
	AooVV6juVTB5UmI2tqN9S6UVcQeDgKUIAUZ/c1MYVoZxy77mj+JwNcU5jznJ+Y39S49ofl6jAk6y3
	DKu1NS+dwjPdyEmgSw6xduJvHAjuq/8MCNLcXAXR9YEpVmHytgG3wzNUdatSbi53y6qJRTVbDph6a
	rbeYQpMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh9Uh-0000000Gchv-1fAz;
	Fri, 25 Dec 2026 17:54:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh9Ug-0000000Gchm-1yKx;
	Fri, 25 Dec 2026 17:54:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C7FB0444F3;
	Fri, 25 Dec 2026 17:54:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BAB31F000DA;
	Fri, 25 Dec 2026 17:54:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221257;
	bh=aXRbfuVsQBi1nol+6ITkajO1kKasVFwsOyve6A1tAUI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AYO+rqXTiPoAS5BSQtzeoKovdk0dmMWrL72ttqsutzMqHV8ktk4J+ITcl+jKoNfcT
	 qh6iYrCbjuFLCKsI1sOmgq4USitUwOPm1VsUsxJRZ98nppjs64s+vXeWiwGmqMEkNN
	 vHGpJ+XGgbeTnu8pMYGh8LTYt1Y8D0X8srqiDatsGemsJQxFwGgOKekrP/NcOsWOeR
	 +kx9sDWlgM/qOfBizehR30Rhfb+NkLFZq5wJfIbRtBJqHjches/0UQAH89a0sTsjJZ
	 GGIT+TJSmM/47YMerPfJWWYGN/YELIBqxHSpvnNeF6K3YzYzz/p8LIGztnz2WjAXA3
	 PLzdgkB3lnJBw==
Date: Fri, 25 Dec 2026 18:54:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Joachim Eastwood <joachim.eastwood@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Viktor Oreshkin <imselfish@stek29.rocks>, 
	linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, linux-gpio@vger.kernel.org, Alexey Charkov <alchark@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v5 1/3] dt-bindings: pinctrl: rockchip: Add
 input-schmitt-disable property
Message-ID: <20261225-rich-earthworm-of-vigor-04eef2@quoll>
References: <20261212-dw-hdmi-qp-bridge_attach-v5-0-7cd2428bc15c@gmail.com>
 <20261212-dw-hdmi-qp-bridge_attach-v5-1-7cd2428bc15c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212-dw-hdmi-qp-bridge_attach-v5-1-7cd2428bc15c@gmail.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 15:24:58 +0100, Joachim Eastwood wrote:
> Property is already supported by the Rockchip pinctrl driver.
> 
> Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> ---
>  Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





