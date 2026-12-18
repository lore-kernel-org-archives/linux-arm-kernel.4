Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9405606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hS7BR0rV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1nCM3/3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zFTp+CPMsIss6lTPNvAHkLML9VuhGC2onUBQUKaAvGk=; b=hS7BR0rVWreoN84b6g9sR9d0eF
	vknUMNY5+GqOKqgv7Ru4fmHxNi4qKcIQOxrh+1Jgr+rNVePn5irPKrvkQ78FfLc7EcWpVjGhDpHGP
	wSA/1sCu27He7ZzB7R6T8CxNsAPKhs+WdbNgaDVnlf1lXhSGm9AwoSctCQFMq+MgKbX2UqZkUZSqR
	TcmwtSxyPPjXF1GtuPgPvm7wV0vb8k+kBkT4Hc26cBo35Z6gsyH/kJReLoPzrDThUcw4pHcApU1Hp
	1BQdO8q5OsQK0Gu6yy6uEzSMbbrzws5m1wViFUcnLShAPfEyHRyP31ktTPoCEXdh/QD5sGk0QyCyR
	hCKhZg6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRr5-00000001OMj-34bZ;
	Fri, 18 Dec 2026 06:54:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRqw-00000001OJy-0s7w;
	Fri, 18 Dec 2026 06:54:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5AF4F61D46;
	Fri, 18 Dec 2026 06:54:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E6F71F000D9;
	Fri, 18 Dec 2026 06:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576845;
	bh=zFTp+CPMsIss6lTPNvAHkLML9VuhGC2onUBQUKaAvGk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W1nCM3/3KtgbayjBPfIBDtMXNBDVipZoamBV2iA97xMK1C7NwJqtBO4w9ODK2xFsN
	 RFeQQXdO6NBDd+OjWlwGHyCsnhxiZWeFX53FCB6pbwT2EAdTI4Wd1stYK5hby54NDs
	 CcTf8lfSyknJ511Yw6RSrJXRV1bpKhse/4qOY9261U/2UPGq6sliOSe3qsyTmn3mdV
	 wGDupae/6uAVlBJcVX92z7m7nuSjrBwqxE9WaSGrzB7uxRltdMxdcyAx834cwnaYsN
	 or2+/8OFiw2AM8+ClBlnaI+ugVgL1uuhRu229PAcLIz7PmhxLRqaoqj4FHYE21z0FP
	 aoApIcEUe3l9w==
Date: Fri, 18 Dec 2026 07:54:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jiaxin Yu <jiaxin.yu@mediatek.com>, 
	Shane Chien <shane.chien@mediatek.com>, Chen-Yu Tsai <wenst@chromium.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	bui duc phuc <phucduc.bui@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
	David Heidelberg <david@ixit.cz>, Stephan Gerhold <stephan@gerhold.net>
Subject: Re: [PATCH v3 07/16] ASoC: dt-bindings: nxp,tfa9865: Add TFA9873 and
 TFA9874
Message-ID: <20261218-spectacular-dove-of-refinement-8c8e19@quoll>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-7-d756b6ec56c3@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-aries-audio-v3-7-d756b6ec56c3@yahoo.com>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 02:30:16AM +0530, Venkat Yadlapati wrote:
>  description:
> -  The TFA9865 is a mono class-D speaker amplifier with an integrated boost
> -  converter and voltage/current sensing. It is controlled over I2C and
> -  receives audio over I2S/TDM.
> +  The TFA9865, TFA9873 and TFA9874 are mono class-D speaker amplifiers with
> +  an integrated boost converter and voltage/current sensing, and no on-chip
> +  DSP. They are controlled over I2C and receive audio over I2S/TDM. The
> +  board specific settings of the TFA9873 and TFA9874 come from an NXP
> +  container file.
>  
>  allOf:
>    - $ref: dai-common.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: nxp,tfa9865
> +    then:
> +      properties:
> +        firmware-name: false

Please move entire allOf to the bottom, before
additional/unevaluatedProperties.

With this fixed:

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


