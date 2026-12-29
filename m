Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25B2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 08:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KCBr4rUo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwtLVDj4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yOBtSotXegdKzypAaPqagn+/dicNyt3Qv3P2u0j2RNk=; b=KCBr4rUoLtFeEsusQSU14teeH1
	qMm8pDjsSNENMp3JSUZCCQjZ7xXxpXp3t0ENjqymrnZ0EKduSYfXkOb9oiH8N9wjqDqs9V1k/nzHy
	PUcUkvyydGaGvwQebBWitzOEWVFZVD6Z7euIrkGESPqi61GJMNLD38a8gkXue48bJMULHUQHGCw6K
	IEfuTEIpUwjF9jre6n4/jdpRAmASHnX0P7K4m/FARzHjLwZj6iF4jjOT/VAuQOcaY5ufdVKlILbR6
	ZWn0ubrxzCUMEDnvQcwwF4JJaZ4dNOewRfSt0WQQ+AF+xG/fkVj0KlGPe5stBp4thVfRdwgxX0jD+
	ZlMZslwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSV1-00000003bDM-2nGH;
	Tue, 29 Dec 2026 08:24:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSUz-00000003bCw-3w7C
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 08:24:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 689F160E64;
	Tue, 29 Dec 2026 08:24:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166251F000D9;
	Tue, 29 Dec 2026 08:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532641;
	bh=yOBtSotXegdKzypAaPqagn+/dicNyt3Qv3P2u0j2RNk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kwtLVDj4J7WrZz5M9Ert64k01gtQLEx/vSTYTp2lgf4d2qz4M228OwsNJ9y+e7SbC
	 qud/VMDVe+uvM1i4PGfi+EU1cCZOE8DMyk9/AGwr7Ot84p3Rpp0IEnR6XNhim0V3g+
	 bWRrScf9Sklsxg7hepcq0QYVclsDJErHJUu6seSkb+ydfWerJ83E6tPSaJ7xWF5QK7
	 D8wTcdAuY4A0VVLSKUUOCOYSarPD4rhz//EsR++vGis7TYLZe1+PsN4abf9/mEhv/J
	 Iu0XrK6Z0KSMZWqpufXYyPgnQbMFxoH67pECtQJVYnirJo8FD9F/a0pHfGFONjB04Q
	 +iJB7mleEPsmw==
Date: Tue, 29 Dec 2026 09:23:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kanak Shilledar <kanak.shilledar@axis.com>
Cc: devicetree@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
	Jesper Nilsson <jesper.nilsson@axis.com>, Lars Persson <lars.persson@axis.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	linux-arm-kernel@lists.infradead.org, Guenter Roeck <linux@roeck-us.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-samsung-soc@vger.kernel.org, linux-arm-kernel@axis.com, 
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: watchdog: samsung-wdt: Add
 compatible for ARTPEC-8
Message-ID: <20261229-godlike-charcoal-husky-f1d6cd@quoll>
References: <20261228-artpec8-wdt-update-v2-0-d3f7a5e7e43f@axis.com>
 <20261228-artpec8-wdt-update-v2-1-d3f7a5e7e43f@axis.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228-artpec8-wdt-update-v2-1-d3f7a5e7e43f@axis.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 28 Dec 2026 11:35:55 +0100, Kanak Shilledar wrote:
> Axis ARTPEC-8 uses the samsung watchdog. Document the specific
> `axis,artpec8-wdt` compatible in samsung-wdt binding.
> 
> Signed-off-by: Kanak Shilledar <kanak.shilledar@axis.com>
> ---
>  Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





