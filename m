Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C044606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 05:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ca03C0Ye;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8PkiGF0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WDaiDe4HPYs32uBPlOEy3b4gZjxY58vPOXNz+Zac3ZM=; b=Ca03C0Ye26Qyskc8QC/JLofUNl
	A3FhPBdU6f/B5JaMHtkY6/ah2rbiSxSxlEtSoEF/YGX2T4mmJ9iCrnIzJF5S2J+fwNesCMqUA0/iM
	gj7b2n4n+WKMwBU0tpCLA+G5hY8UnkIkWPszUMN+Q+Ob05o36IL+IlsC5rV2XKvrcb/BV1ANfuAFA
	qBvoFVQ7M/n7TyRhoAzAbEvB4uRRXwELS5033s8fWqFryH2H/pXCcyS1fVmPdbgZt+w0byMuEbUQ6
	+3PBzyjRsQWlLqGg7Ycpd0qtnAIUMvVdjecWum2vvmVBfcEZOjIECKU5E9T/QXcAN/zW/GwgLjjg3
	7FtAJc+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGHR-00000006i4R-36CO;
	Tue, 01 Dec 2026 05:19:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGHQ-00000006i40-2d4f
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 05:19:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 64D7344982;
	Tue,  1 Dec 2026 05:19:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69DA71F00893;
	Tue,  1 Dec 2026 05:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102392;
	bh=WDaiDe4HPYs32uBPlOEy3b4gZjxY58vPOXNz+Zac3ZM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c8PkiGF08VvRWWt6jpFSx0s6n/W/v7bG+poHFwlnIFgqHzQcfPZ+D2cYIPHb8te+/
	 19Vj6Gg8/utKpcKupwIxygiBd0U3XUjO94p+dKx/nP+ohMkdDGKt+9lwoiFc++Xbb4
	 VCbvXnjIsNaSjr0rZYupce0oal9gqWSqXVl1FZA4b8/UJjXtDzhiK0enCd/KiLyLOA
	 Fb5fQWngDIEFkd7sByKtpsDp0WeOUeush8yjuoS5o/7rF4xwEYbUxvvJbeG4xqZdmk
	 zNoRmazgcXiLDu1ZDKi2sB5ysLx0l2CUQLdj+7aGVWNvBlImtp7b8RVAGmWjrsgkaU
	 GhuHO077c8k4Q==
Date: Tue, 1 Dec 2026 06:19:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: dineshkumarv85@gmail.com
Cc: Frank.Li@nxp.com, robh@kernel.org, conor.dooley@microchip.com, 
	s.hauer@pengutronix.de, daniel.baluta@nxp.com, imx@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, kernel@pengutronix.de, 
	festevam@gmail.com
Subject: Re: [PATCH v6 2/3] dt-bindings: arm: fsl: Add ADLINK LEC-iMX95
Message-ID: <20261201-lizard-of-radical-pizza-0288de@quoll>
References: <20261130061820.66437-1-dineshkumarv85@gmail.com>
 <20261130061820.66437-3-dineshkumarv85@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130061820.66437-3-dineshkumarv85@gmail.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:48:19AM +0530, dineshkumarv85@gmail.com wrote:
> From: Dinesh kumar v <dineshkumarv85@gmail.com>
> 
> Document the ADLINK LEC-iMX95 SMARC 2.1 computer-on-module
> based on the NXP i.MX95 application processor.
> 
> The LEC-iMX95 module is mounted on the ADLINK I-Pi SMARC Plus
> carrier board. The compatible string "adlink,lec-imx95-ipi-smarc"
> identifies this module and carrier board combination, while
> "adlink,lec-imx95" identifies the module itself.

Last sentence is redundant.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


