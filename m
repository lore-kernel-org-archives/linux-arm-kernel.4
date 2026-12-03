Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68676606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nZiOOeXA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPxgoZ+b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YNwywkpp5R7wKaUOzJDCjV6vLtYW+IrCjvF0YHFwiMQ=; b=nZiOOeXAJODGmB
	Q8NXlAdW/ihTKxftT/qcn9Glj1CatbyraR4cOACdc1QYeXp9QnrkusrnDUMjPI/xpwunfJ0VgpoFv
	+CPdzt1FlkOIOgafIuvM+G/zzrypepsSeew7VOkPBM1aNfVAZ5YaZ682IW+uk8Gmst4KCZd9/0LXE
	d02UtwEP7dg16F9dvtzfXeaeFAd/0SFlyqrl+UiU9SEMW+3A3Evoebyq7mLS8GUX7y/5ZmBcMi9xt
	ox+0PLtCtJzoH3d1UoVHs87ZclB+NMHL3y4LGs3vmmUk2zXGvLmChh//XPilZcZRFb0Yb6cW3zXny
	Q8YYP5dzQZT4OqMIEONg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7nu-0000000EwmO-0D3J;
	Thu, 03 Dec 2026 14:28:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7ns-0000000Ewlu-1vwm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:28:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6E020629C5;
	Thu,  3 Dec 2026 14:28:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03B31F00924;
	Thu,  3 Dec 2026 14:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308134;
	bh=YNwywkpp5R7wKaUOzJDCjV6vLtYW+IrCjvF0YHFwiMQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=nPxgoZ+b+7M8SCzN2F11zTi12ghVlbwY9qzj5F5OctCK/pAo+9kccbqXlB+x4AsqQ
	 NJxhGsKXnCr7hxBHzo9OhfZMbWZcmNAJ0y7ZVIlxJ2DQm75X9U7GcfzidJ8OarGAqR
	 907w/gPnJCBPEMiHc4u9p+MDkvH6OdfuNzLQioFp2zwROHN0m/Cf8ks1FZOqd0RJko
	 VCqr3rH/Ht/3yx/OjSp52GXEjL1zaapmY6DLgOL09ClxgaaxHpEr3f18ZPZVZ+bro9
	 ET98OYxVz1id6FTZ1wn4FsW/h/ChsjL8NZDNcbEUJUIEDP2lUNjvnJ9CRzW41zoGR1
	 y8zHaZFJRn+RA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: spi: airoha: add AN7589
From: Krzysztof Kozlowski <krzk@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Ray Liu <ray.liu@airoha.com>, 
 Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Christian Marangi <ansuelsmth@gmail.com>, devicetree@vger.kernel.org, 
 lei.dong@airoha.com, Linqi.zhang@airoha.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-spi@vger.kernel.org, Rajeev.kumar@airoha.com, upstream@airoha.com, 
 Weifeng.xu@airoha.com, zhengping.zhang@airoha.com, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261202180735.3591430-2-john@phrozen.org>
References: <20261202180735.3591430-1-john@phrozen.org>
 <20261202180735.3591430-2-john@phrozen.org>
Date: Thu, 03 Dec 2026 15:28:50 +0100
Message-Id: <179630813091.127483.13240011966374833495.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 19:07 +0100, John Crispin wrote:
> The AN7589 SPI-NAND controller is the EN7581 one with DMA addresses
> wider than 32 bits. Document its compatible as a fallback pair, like
> the EN7523 one.
> 
> Signed-off-by: John Crispin <john@phrozen.org>
> ---
>  Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml | 1 +
>  1 file changed, 1 insertion(+)


Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

