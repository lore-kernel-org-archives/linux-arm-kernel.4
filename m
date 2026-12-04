Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54D9606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GyCnNOkS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEwCvrhD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ro3Tm6yNJRTcZsNRWEOdD9y3lKJERLZ1nD/kvOhpKd0=; b=GyCnNOkS/dEIlXhrCb275MnQwl
	WJFqKxu0/uo6ktRkho8jIZxLcDzdA8KrNKl/cc+K5TupJ+dUS7TtRfETaJv93Nwxwh8N4v075MobQ
	MEHcliKdg0G5HgKG/5hJBXdFFyN39SVtfuY1N0mLVFVcapFAPROWMlSNnPylo4uFmL8RJl/ZD6Hoe
	lf0eKjcuy1aeU2PAs/DrtzV4LYZXsuirGTmVTDmACXd92ofIwW8yAdMduh0iww/XG06d4gj3O7l7j
	ATrC9D2nXI2CpL0wc5OXnAmgKMwfAFAntEaWR3qSAajg5tIggEKhSI9exAN1+xJ+mwi4C8i12uWza
	N1OLCc7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUzU-00000000j0P-11EF;
	Fri, 04 Dec 2026 15:14:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUz4-00000000ixE-3s6U;
	Fri, 04 Dec 2026 15:14:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AB6B4445CC;
	Fri,  4 Dec 2026 15:14:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB9E1F00931;
	Fri,  4 Dec 2026 15:14:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397242;
	bh=ro3Tm6yNJRTcZsNRWEOdD9y3lKJERLZ1nD/kvOhpKd0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lEwCvrhD0TYq/ew+oMCWeKaPWrjK8M848d0ySfZnLP6hprWT1D39BhoO//JtXGufi
	 CWMsN7YFvckm8vvd6AVDwb+ol1MxuarX8AuCLEycQWOFTx91VqSsXEiG21PKAWwaft
	 Kh0CGWMb80SObXETr0O0DjzW+xuKNlf30kXnLI1JFlveXY2btEUppmFzSOb74fd+zg
	 ggGi5dR/tcM2q+H9o5e53DBZ10e+LaE060/aleMb+6pbKJn0mkam1PKlljv5m9GfHL
	 pBUs2i9RxADF1X33QigP6TsC8ZmfZnCs3kBDiOA8gGP0Y1QsCwgf1wGpYmA+i9VB1s
	 e5j/AqW+XPSpQ==
Date: Fri, 4 Dec 2026 09:14:00 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Gary Yang <gary.yang@cixtech.com>
Cc: neil.armstrong@linaro.org, linux-phy@lists.infradead.org,
	mani@kernel.org, linux-arm-kernel@lists.infradead.org,
	fugang.duan@cixtech.com, krzk+dt@kernel.org, Luo.Liu@cixtech.com,
	devicetree@vger.kernel.org, conor+dt@kernel.org,
	linux-kernel@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	vkoul@kernel.org
Subject: Re: [PATCH v9 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
Message-ID: <179639723952.3252837.11488581653328622290.robh@kernel.org>
References: <20261204113906.563606-1-gary.yang@cixtech.com>
 <20261204113906.563606-2-gary.yang@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204113906.563606-2-gary.yang@cixtech.com>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 04 Dec 2026 19:39:05 +0800, Gary Yang wrote:
> Document the USB/DP combo PHY of the CIX Sky1 SoC. One PHY instance
> provides one SuperSpeedPlus USB lane and up to four DisplayPort lanes of
> a USB Type-C port; consumers select the part they need with a PHY type
> cell, using PHY_TYPE_USB3 or PHY_TYPE_DP.
> 
> The PHY performs Type-C plug orientation switching and USB/DP lane
> muxing in hardware and is therefore described with the properties of
> the common USB switch binding. The plug orientation is switched through
> the S5 system controller, identified by the "cix,s5-syscon" phandle
> followed by the PHY instance index.
> 
> Reviewed-by: Fugang Duan <fugang.duan@cixtech.com>
> Signed-off-by: Gary Yang <gary.yang@cixtech.com>
> 
> ---
> Changes in v9:
> - Separate the port descriptions with blank lines, as requested in the
>   v8 review.
> 
> Changes in v8:
> - Rename the system controller property to cix,s5-syscon, after the S5
>   system controller it points to. The previous name read as if the PHY
>   node referenced a syscon of its own.
> - Drop the redundant type of the orientation-switch and mode-switch
>   properties, which the common USB switch binding already defines.
> ---
>  .../bindings/phy/cix,sky1-usbdp-phy.yaml      | 150 ++++++++++++++++++
>  1 file changed, 150 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


