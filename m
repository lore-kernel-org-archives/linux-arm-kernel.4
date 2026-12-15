Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4E8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 05:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R9HmEVBQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUAw4OPh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K9p5AUdikKfOD+Ulp1RbpLfozCeBl08IX8/1MgIjqLo=; b=R9HmEVBQ2bDA0StItzkEZBXdVY
	ncvENPv3zVX5UWROfY2Z/MG62WA2hf0x5xmiPCu/+q2a6GgmU0COE+zaQB22NnCzNEGuw823VG8S3
	Il2ackNDPlN7OgtSzX5dh1aUW5Yv1qakfPXGBhbx/mH/rD5o+5dUFMZJ7ha2bqW+dquvMw1A59y+K
	FY9GaOIz58bw2WHYUtxt7ZpNda2UFyzuaPNtDVU96+W65M77sVCHNH/DpBwmhAd5TikoDMpxLz10T
	QFip49smPI+Ss3lzmcHqlpBbEYz8J/CemSqKw2nazQ3QJBcXU95+Ld8UPt+klJsoMeck2qV0XPlsJ
	DY0yZFqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKjY-00000009chw-3hxS;
	Tue, 15 Dec 2026 05:05:52 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKjX-00000009chV-3M3C;
	Tue, 15 Dec 2026 05:05:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 401CF6126A;
	Tue, 15 Dec 2026 05:05:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD411F01565;
	Tue, 15 Dec 2026 05:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311151;
	bh=K9p5AUdikKfOD+Ulp1RbpLfozCeBl08IX8/1MgIjqLo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OUAw4OPh6GXpLbuOWtJWux4I/aymezQ2lZ7giYoAZxh11apc8K5POECHmHz8/ogGu
	 +4ggIbYQe1DvbcupQazro/N6cdsGqfUc+FdVvDJ8xmHoaN53X6DP62vcCdANVfN2VJ
	 47nhyvFYOom8zIar078/Dnc82fPYLCB6Yhhr8ECDi3S04QqnUHPY+GaxFyHsap/HJ3
	 o3NVW5B6qj3o4m/qLi3uSZlquh2mLPiQX6gSnTLbnR4w7VVKOHodzPOi0+grAWGSk3
	 7vnAUtlq4mwCjwD+bkQ84NIaVAiKsmFq2cdwzkfXL6A/2WXvmrKEZnPVdE2F84zy8z
	 +Cdv9/7tJXggw==
Date: Tue, 15 Dec 2026 06:05:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>, 
	Chunfeng Yun <chunfeng.yun@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Conor Dooley <conor.dooley@microchip.com>, Rob Herring <robh@kernel.org>, 
	Mathias Nyman <mathias.nyman@intel.com>, linux-mediatek@lists.infradead.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	kernel@collabora.com, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/4] dt-bindings: usb: mtu3: fix
 mediatek,syscon-wakeup enum indentation
Message-ID: <20261215-broad-malkoha-of-blizzard-da0aeb@quoll>
References: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
 <20261210-mt8189-add-usb-support-v3-1-c013073fe561@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210-mt8189-add-usb-support-v3-1-c013073fe561@collabora.com>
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 11:03:49 +0100, Louis-Alexis Eyraud wrote:
> Fix the enum indentation in the mediatek,syscon-wakeup property
> description, so devicetree checks can validate again the third cell
> given value with the ones allowed by this enum.
> 
> Fixes: 0cde051e5465 ("dt-bindings: usb: mtu3: add support mt8196")
> Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
> ---
>  Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





