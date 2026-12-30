Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50E2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cMpCfMrh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvBaKEA+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q+PmxoZ6vltvo24mfByAl3ay784A6nhO0FHZRz9g0rs=; b=cMpCfMrhBHM3CFGdwyc0qG8jK1
	MJ7RfYQ2NMt/PPCw+VnEC8ATSGxGJo5Z95vYBjBveyT8NBFrb7doYVN6PXCRyTi59xNq9g5rkPrKN
	QMoevv18E82Ct09LKwNRRRHLJoxaCcR+Z21GfO9MNVDkkQY5UyqKfdhyLMin+VTlnSYP9tQfbIakd
	XhA3y5dXKDF+Y4y+UNU5WYPWYakFxLie28nuW3FmZucGA5m7y+s0nYk7W5gjyFwHW3VaBnsf48BTT
	8D7CDU326cbs1j/WauGMKYOSYn2QTxj8b5hWx+k/BnGhXoyNP8pPPHs/FjGhciG+m9bxnoDK7g/tC
	k0nK1vCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir3C-00000005Q6c-3SVO;
	Wed, 30 Dec 2026 10:36:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir3A-00000005Q6H-3yjs;
	Wed, 30 Dec 2026 10:36:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4CC6243C2F;
	Wed, 30 Dec 2026 10:36:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03CEE1F000D9;
	Wed, 30 Dec 2026 10:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798627016;
	bh=Q+PmxoZ6vltvo24mfByAl3ay784A6nhO0FHZRz9g0rs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CvBaKEA+xJN+3a40DL56VWk62nb7s+W4QNldwJ8jROgebpmoFhYffNVgqkPl2Resn
	 YtUUZ8DzAMCPJMLf3vJHZLciIN5l7SjDxnMaG0fyc8oB6bw4QxzCFSW9cmACU5BDqu
	 eOfh3v8J1fnD13RpTWcvWmSSjQZRjx0/SQtYzrvJQRrMMmpqtDsegU0iphhOD9Bspk
	 OvyA9/309voN/FqIVHjeue3d0c/YfDjv+GXanLkSETSNcwNxSuT1KuhClD2uMhcpOt
	 OfM1ol/QY4Lwc6Jr9kpocdiXTidC5sfPguOeR2tg6AdoIrD6ykZ/hF5RfI+Mk02bAK
	 wrmzpZxLKbxkQ==
Date: Wed, 30 Dec 2026 11:36:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Carlo Caione <ccaione@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jiebing Chen <jiebing.chen@amlogic.com>, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH 2/4] ASoC: meson: axg-toddr: Add S7 support
Message-ID: <20261230-prodigious-controversial-nightingale-f30c06@quoll>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
 <20261229-upstream-s7-audio-asoc-v1-2-b92dba53f52e@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-2-b92dba53f52e@baylibre.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 12:46:50PM +0100, Carlo Caione wrote:
>  static const struct of_device_id axg_toddr_of_match[] = {
>  	{
>  		.compatible = "amlogic,axg-toddr",
> @@ -335,6 +388,9 @@ static const struct of_device_id axg_toddr_of_match[] = {
>  	}, {
>  		.compatible = "amlogic,sm1-toddr",
>  		.data = &sm1_toddr_match_data,
> +	}, {
> +		.compatible = "amlogic,s7-toddr",
> +		.data = &s7_toddr_match_data,

Entries look ordered by compatible, so don't just stuff things to the
end.

Best regards,
Krzysztof


