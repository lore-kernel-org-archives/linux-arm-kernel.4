Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DFB606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 18:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aBCtX5l/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXwk+Xah
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QZKF3ZX8ePIk3wtG9AkdILfwFTIxRDsNLhJh/KstZ3Q=; b=aBCtX5l/QMDE3f
	D+cTa7SFL5lhUfN6uW+DA1wCCMWEtR8K6TsmySbMVKJX8SOhxf/uKPhb6vIyIueQ1NWbaMn4kCxID
	65QbOyCIdAmduGuKuWDpRHgtWlDxU3gj9G+dcOqcB5tOshYjdKbBve3EF0opiJrnOaY3sEy8wIhCV
	9ZqdT+OcKiVDdySwIlrRdpoYnh4Ubk1RQF1j6DcYmwyZ34dAurnxJNi0jCGnCab3GbVJp9TrZZvRb
	tPKKhT/COtEtZJQay9cL8tfT6oaZdmYljpvC6b5F4LumyNAQSrylEXGliD4PygZIDs82Rb/NVB+nK
	AUKVDeWVyqyG/BM/Dgzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xibob-00000004Per-2poe;
	Tue, 29 Dec 2026 18:20:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiboZ-00000004Ped-44wA;
	Tue, 29 Dec 2026 18:20:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 73E9943981;
	Tue, 29 Dec 2026 18:20:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A6461F000D9;
	Tue, 29 Dec 2026 18:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798568451;
	bh=QZKF3ZX8ePIk3wtG9AkdILfwFTIxRDsNLhJh/KstZ3Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dXwk+XahssirDlhh/QXhZI0LLEHjFIhyo1Lu9GBu3n4hvZKtNk06D9fClin+bJI4i
	 ic3dF8CPs2Kp0mewkDFj82uZKS90LDy95a93/N/e0pX6F4Gc9pRxvu44gpkkyTkdn7
	 LDVuvPeZajrAeOu9XQksYLOzWNas7LhCogIdmy2CocGyjsHP7arYn3rhtEY6kUGuIT
	 D9f6wZ3pLdU3JBeI8WwylP1JPzxiltTQ7QtVzDrNL7z6yFOhTXcuGJzuFNaK8IW9Az
	 yu//xOwevqSA9UNJA1ldO6CLcB6xktEcgox1uYqgbrD8tmlDO1GSMjQvzpa7ZjBRJ9
	 7MzNs4WNuwHWw==
Date: Tue, 29 Dec 2026 18:20:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Conor Dooley <conor@kernel.org>
Cc: msingh2127@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome
 Brunet <jbrunet@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, Nick Xie
 <nick@khadas.com>, Christian Marangi <ansuelsmth@gmail.com>, Mauro Carvalho
 Chehab <mchehab+huawei@kernel.org>
Subject: Re: [PATCH v2] dt-bindings: iio: adc: amlogic,meson-saradc: Add
 Amlogic SC2
Message-ID: <20261229182038.4141cc93@jic23-hlaptop>
In-Reply-To: <20261223-magnetize-snack-2926ade141be@spud>
References: <20261221-sc2-saradc-v1-1-f442aebbc00a@gmail.com>
	<20261222-sc2-saradc-v2-1-4ed21f1f5039@gmail.com>
	<20261223-magnetize-snack-2926ade141be@spud>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 23:09:04 +0000
Conor Dooley <conor@kernel.org> wrote:

> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> pw-bot: not-applicable

Applied to the testing branch of iio.git. I'll rebase that on rc1 once available
and then push it out as togreg that gets picked up by linux-next.

thanks,

Jonathan

