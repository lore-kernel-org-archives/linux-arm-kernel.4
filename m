Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0DE606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rYbQ6Vgy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEPXVttp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ahy4mctyxNBmQgr6Mg7My4085jyEFwFCQaAaTTLizvA=; b=rYbQ6VgytTJa+JXdS4+Rx44bV9
	63LWCQjuT0bdfpKFH/1dInUdNZu1EYOoTm76DeUGaYnwuslmJgvhlOP/DyZBD7pzqKoiuaQFe8lC8
	Z5sOgZcP7M41s/+avaZT+aD6D+88l0+lJf/QfsRw70adb4e7Dt8JgKqAMp4sp0w/8THJwXTIGg5oO
	lF0h+7N2KxWgKW19QAfk0Xvopi+VzCH6ynULwWFXtOwU7qP+dw++fvpXQGGa5+xJi7Qr9SjytTAVM
	qNXWrROYH2RH28VbR+XLs0w0C3CT60Zs1W41fQ8TngOBdme+78M0yy5gWWWhDhxdoi3a76906uBFX
	R2mGkk9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZB3R-0000000FWYt-020R;
	Thu, 03 Dec 2026 17:57:13 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZB3N-0000000FWXx-31TA;
	Thu, 03 Dec 2026 17:57:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DEF8862612;
	Thu,  3 Dec 2026 17:57:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1847B1F00893;
	Thu,  3 Dec 2026 17:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796320628;
	bh=Ahy4mctyxNBmQgr6Mg7My4085jyEFwFCQaAaTTLizvA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AEPXVttpTM/QZBqUPXO/9SCuZPFScVX6MLCQ+t1xJ7PidgwWkXRxhUJG5Q67mkt9Z
	 Wzrmm6sxlUcvmwkHPqhODX+aZVNEEuhCLcneWE0UHz8czAcj+CrVPgXRqNC5G83vY4
	 2PfAVxrpmb2e7dQqM8W0PSXMC0q1op/xkFCVGUSwxi54bypENaH54e/r52yqIwSMLX
	 Xn1T2Wzz4tMl3HZbUmJyFbQyDawRf5c+yUHwOTRQCTIaHKq9jY7vZbsytQAflR96Nd
	 dF6qqTY7gp7UEilk0ETmEEIq1Cw1KrNKCt4u+KjYlDJMeE4Cj2bvZiVFdNyNjeUgYX
	 riPzo5n/5ZRpA==
Date: Thu, 3 Dec 2026 11:57:06 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Vinod Koul <vkoul@kernel.org>, linux-pm@vger.kernel.org,
	Thomas Zimmermann <tzimmermann@suse.de>,
	linux-arm-kernel@lists.infradead.org,
	Maxime Ripard <mripard@kernel.org>, dri-devel@lists.freedesktop.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-amlogic@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>, Simona Vetter <simona@ffwll.ch>,
	Kevin Hilman <khilman@baylibre.com>, linux-phy@lists.infradead.org,
	Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	David Airlie <airlied@gmail.com>, linux-kernel@vger.kernel.org,
	Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>
Subject: Re: [PATCH v6 06/13] dt-bindings: display: amlogic,meson-dw-hdmi:
 Add phys
Message-ID: <179632062566.3808985.10419133926563616511.robh@kernel.org>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-6-5ccdf57a6cf5@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-6-5ccdf57a6cf5@aliel.fr>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 01 Dec 2026 21:12:54 +0100, Ronald Claveau wrote:
> The HDMI TX PHY now has its own binding and driver. Describe the link
> between the HDMI TX controller and its PHY with a "phys" property
> holding a single phandle, and update the example accordingly.
> 
> The property is optional so that existing DT, which do not describe
> the PHY, keep validating; the driver falls back to creating the PHY
> itself in that case.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


