Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81759606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PhpkJmhD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrPmgfmd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gyQ01an3MhMjYXICpdmD1PTiIoILGjgdOqRXCbTjYA0=; b=PhpkJmhDXgH0UfyRUeJh8ycdkU
	y7TVVAGs7K5HqCnvX6CBLBgSuIhFg4Lv/CyLxcBjyyhU/w7Hir9nzP/3vTRkFbk05unkc6m8Agtbc
	Hbc7wQ2GUtCKe0kAjvmh6MFmqDvNrDqJBNwoiEObxV4tH2RiN7AfoAeNRv9UWfpRYUchYSLBopmWp
	+5bKrHcbEPaCYN719BD0fOwsIOlT480vpDHcaoxgJMJz6ZCh83tt6bfD3Ju+OSpgu1zn0CrIKrY29
	CdAqR6WPfjiBRhZPBtBdaKXls7rzWicPMcVe5NOrwntQXdPUJhqToQOpbOXTyA5Ccqjlo6EEgbYkT
	F2PFT55Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTvg-00000000X5V-1UFh;
	Fri, 04 Dec 2026 14:06:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTvB-00000000X0a-0MhX
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:05:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D309540518;
	Fri,  4 Dec 2026 14:05:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7932E1F00931;
	Fri,  4 Dec 2026 14:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393156;
	bh=gyQ01an3MhMjYXICpdmD1PTiIoILGjgdOqRXCbTjYA0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JrPmgfmdLTNE+PvFcuAqVWhP7HWyXNAmfAu+W5PFOv4TnwY5grlSgjrzbtJAVtut0
	 vfsS7C4z33qSyZniK57d3MorelgX0ERa9tUKi7DNa0voIeWFaqdgsQkidj7nGCtOyS
	 R08Q0Uy5EwiSgHXUZntBRoH/aNmnh4IIUX18uWpgZMejSKwgGFW+dM7jKb3MAW2oFV
	 d24WHJgPkf6jKcmqha84OsOp8rTHw7/n2fxbZIawmB7f+EOUFXkI4a5kvpE8Jbxyd3
	 zsmigPDHGRHeJpJNoUwT5mAsR3MWm9S4vEM4BI/kvjPt04a56baW2dlY05Wq/V7se6
	 w4s0+giF8wiKw==
Date: Fri, 4 Dec 2026 08:05:55 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: David Virag <virag.david003@gmail.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH v3 2/5] dt-bindings: usb: samsung,exynos-dwc3: Add
 Exynos7885 support
Message-ID: <179639315477.2795845.674689062692338961.robh@kernel.org>
References: <20261125145458.2594179-1-virag.david003@gmail.com>
 <20261125145458.2594179-3-virag.david003@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125145458.2594179-3-virag.david003@gmail.com>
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


On Wed, 25 Nov 2026 15:54:53 +0100, David Virag wrote:
> Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse the
> existing Exynos glue layer. It is also compatible with the Exynos850
> variant. Document Exynos7885 compatible.
> 
> Signed-off-by: David Virag <virag.david003@gmail.com>
> ---
> Changes in v2:
>  - Use samsung,exynos850-dwusb3 fallback compatible
> 
> Changes in v3:
>  - Use an enum with the exynos990 entry to keep the exynos850-compatible
>    entries together and keep code clean.
> 
>  .../devicetree/bindings/usb/samsung,exynos-dwc3.yaml          | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


