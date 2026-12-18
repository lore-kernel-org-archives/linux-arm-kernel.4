Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07977606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NflQcjN6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2/ceE4t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2IW4gLd9Ja2L+edmM5Etm2uDLV2hQ7fVatB/DadhOTk=; b=NflQcjN6yLLoAjcizbX9Bv/yZr
	WZeyWWKj0Ri16yivvyh4LGYPnexcdS6AlqeNsXaqZygXTNLO0y1mKb77g3jH4Q56PHCgS2s1pconP
	5iyawGv2YR9oEZJH6+moT0UwQgmP4IKKBOMdAuct5O9hqd4vaHOX4hiMYY8l+RSSftt30kwD6+dZN
	sIdNqVyM1pIpt2+l9Q80l1hIfwoeGFZ+PQRw6U9uVpAzK9p6EgijVWcac9/ZcUNwgVz/6iYLhvurE
	yg2NfiFNDb5uohleBgRUKDP0WUysGc9gBVztK4edCXDkY8Fd7ILnwYs6CpDJXC9HWu6yKLj1C2KZQ
	ywT4gEPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRuP-00000001OuQ-2YOz;
	Fri, 18 Dec 2026 06:57:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRrg-00000001OSO-00op;
	Fri, 18 Dec 2026 06:54:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 43D4E409A9;
	Fri, 18 Dec 2026 06:54:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 775241F000DB;
	Fri, 18 Dec 2026 06:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576891;
	bh=2IW4gLd9Ja2L+edmM5Etm2uDLV2hQ7fVatB/DadhOTk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K2/ceE4tpi18A4ZyhsPbhc/5DuKXl3BOWvh+mbfuyVL7NzaG5T0lxccVtOA5JfLLY
	 r8owX4W+3dLaMhb9NPrDBgTeaJHaTBnoPnSC1aqH0j5FcIMOkKdQI/oA4VaBWC+r5r
	 Ls2DCXmWqyKb/EmjnTQZyGQtoPEWoQDfqyaRY4EMiES3FGepaQju0pERzE7P/1XYvA
	 fA8lMn+3gcTBA1aOP3id1XXVg9nJjTMRRt9tlEgeFsF0iIsqrklj6khMhkPCMIFw6L
	 U9z0+kamtmamkmbqQRqgQHV5UvPnAgQh0Q+StmnwF4fHdZjmV3VcoZcYxTrVJXpfJN
	 IY+nS6Cg551Rg==
Date: Fri, 18 Dec 2026 07:54:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Mark Brown <broonie@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-mediatek@lists.infradead.org, Matthias Brugger <matthias.bgg@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org, Chen-Yu Tsai <wenst@chromium.org>, 
	linux-arm-kernel@lists.infradead.org, bui duc phuc <phucduc.bui@gmail.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>, Rob Herring <robh@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Shane Chien <shane.chien@mediatek.com>, 
	phone-devel@vger.kernel.org, Jiaxin Yu <jiaxin.yu@mediatek.com>, 
	Takashi Iwai <tiwai@suse.com>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 08/16] ASoC: dt-bindings: Add MediaTek MT6983 sound
 card
Message-ID: <20261218-honored-nightingale-of-opportunity-68e0a4@quoll>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-8-d756b6ec56c3@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-aries-audio-v3-8-d756b6ec56c3@yahoo.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 17 Dec 2026 02:30:17 +0530, Venkat Yadlapati wrote:
> Add the sound card of MT6983 (Dimensity 9000) boards with speaker
> amplifiers on the enhanced TDM output and analog microphones on an
> MT6338 codec.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../bindings/sound/mediatek,mt6983-sound.yaml      | 109 +++++++++++++++++++++
>  1 file changed, 109 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





