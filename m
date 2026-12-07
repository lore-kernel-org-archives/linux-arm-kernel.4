Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848F9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PJdfu7RM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTxm7xfV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gTdK4RpnvCXb0MhEDaiFWJnzvqGiZeKPultkWe//toU=; b=PJdfu7RM4TM7vLZipSsw3P+JLk
	n9roiMYhz9zep0jLZL9Jl6sc31SBdb60yUQrBTKkflq+WYZvKrSovk5OvmOPY1gtrCRTkj52PsX1I
	MTVrT6k1tKnDhGTzc35eQX8iRPBeSppdED30jpjsnWNpd1hT+VrJQe9pWsgj66AICfpm8xqp/cwAh
	7y6m+EL3+7ia/9JzkwIObDobN6v1EEGcy2cGHI0nkTu0/dqGLWtRPA+WBmrvig9jU0f26Y84CSOsq
	6sZB7XA8Mfbt9Zp4vGW4Lrjex40Tt571S6kH89DRvB8+c023UMTeW8BlZIfYHPI1jCKDtfsoCFfow
	I9+q5X3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf17-00000007ABZ-2oA4;
	Mon, 07 Dec 2026 20:08:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf16-00000007ABB-3zBU;
	Mon, 07 Dec 2026 20:08:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9DC8A41F9B;
	Mon,  7 Dec 2026 20:08:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A3471F00A15;
	Mon,  7 Dec 2026 20:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674136;
	bh=gTdK4RpnvCXb0MhEDaiFWJnzvqGiZeKPultkWe//toU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jTxm7xfVNyKQW5cPOQZd4mA49R9nFxDUb7CTkWC+/qcbOv+1hQZbDayVUJ4tbp+By
	 7f8EJgfB1TdlRjFlIF0+U50R/wX4QbvVy9lfu+YaDT6POAD3wdQad5kk2GPt8HXfhO
	 dlxXefD2CQlUUxhNmRzp6WW+ECr19DxpUqz1UCtKUi20su55Qiexsq0bkK2soMmPTX
	 QXXg+nsDYTIIE/8rQH75RD9ifap/8cqsB7LmtktG3IMQmjxlq6fHhxSqandPfXom4l
	 D38Sg7vs+5SGjJ7d72RjB7bBf05wX6yUvyD775T7FJoIN0swnWiSR6LO39+2nZGMAl
	 Mah0Rjvp5EE3A==
Date: Mon, 7 Dec 2026 14:08:54 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Aryan Sinha <sinha.aryan03@gmail.com>
Cc: Leilk Liu <leilk.liu@mediatek.com>, linux-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Mark Brown <broonie@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2] spi: dt-bindings: mediatek,spi-mt65xx: Add MT8189
Message-ID: <179667413443.2993255.15486306089404847377.robh@kernel.org>
References: <20261128151643.16934-1-sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128151643.16934-1-sinha.aryan03@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 28 Nov 2026 20:46:41 +0530, Aryan Sinha wrote:
> The SPI controllers on MT8189 use the same IPM design as MT6991. Add the
> MT8189 compatible with mediatek,mt6991-spi as the fallback.
> 
> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
> ---
> Changes in v2:
> - Sent on its own so it applies to the SPI tree, the rest of the
>   series depends on unmerged MT8189 patches (Mark)
> - Fixed the subject prefix (Mark)
> - Link to v1: https://lore.kernel.org/r/20261128141443.13065-2-sinha.aryan03@gmail.com
> 
>  Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


