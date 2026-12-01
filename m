Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C167606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 22:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UATDnZV7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfvI6fri
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yZU7tq4FymITNoDT8hOLvlB9rbj4c3r5wn2U/qGbuFg=; b=UATDnZV7Z95Rh0
	B6cHdE5iHDUaX8/mqNzWsZu9BB/tMxWJwFiwfgMTuKYPxeyAhpOdF+7vSwmUR4vwnrfk3BQ37DC4B
	hGb1L48wzSzbRnitvamaBa+QhakMOYwINgt4+ptvv2suZywhf59F3HJ2IFVBKqO282Wl+zk82JzyS
	lCTWwp19LLqbFhfDTmGZMKZVj7siLONRQDnn1iXduJzLcl2fqkO4Xr7Ecowp40psIR2fTWDIWACon
	jD5h2u3Z4iUROKCl7XiZ1LayFs/fIUi6XlDVSCjyx6kqlZq1nUbuV/WApY2F/DU6W2HgZyn/59byr
	xCGdm47PZhpvsmxr9zRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWAb-00000009Xc0-0vtE;
	Tue, 01 Dec 2026 22:17:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWAZ-00000009Xbj-2FUs
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 22:17:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0A5BD436E8
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 22:17:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0CFB1F0089B
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 22:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163470;
	bh=yZU7tq4FymITNoDT8hOLvlB9rbj4c3r5wn2U/qGbuFg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PfvI6frikLlq7kZcEboecg1Ic3JEsMTNtOW3T1ZvHlqQf76Kf3zae0yI4iD88JcMU
	 nMvGLYm1LJ7dRviRs7n9n6f6NfB2wXEs6wDczLHrk9NCyQzoG/0XpFVP4nCV1PfSVY
	 EJfixxoGt6ugkH7m6/+mjUAHyi6IK+uSsin7ib4o4/TbUYDT5Sx/vroLfOGC4XMg+h
	 qtmX0roxjTJrY1ZCAAngXpNduO8/pkEZpCIWeCzUgY263KH9IlKy2gtCrTd/i4N5bH
	 SaFMPrPYBBH1ha4MzE77Msek/oAJ0Qk8gZrnUnTYDboVJ0Is7X5dCox0dF4L5lvpnf
	 ECLaLsaf1Z1Cg==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ab30b3212aso102424811fa.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 14:17:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH43UgXbT6EkSxqqcXKdBP/6GvZbHzssn3ACsncfIJrLHRmlALCxCQ/D4kO95OAMqWif21v7+9xTD0HXgyeaM6L@lists.infradead.org
X-Gm-Message-State: APuU4Z99i1J3c48mL5pwjJKIIlHt/GGETag/SXNC97V2avYaKot3ETT5
	UdvSfPPUOE5ROmTdIlwLScKu1Tyj3CWE81SLR8czUDRqCpF92G7TORPogucKgfQAgFn2zzyCAex
	RkoERSyVK6ygHRXe8tH0JqP5EWvog7Es=
X-Received: by 2002:a05:6512:6687:20b0:5c1:53b5:92c9 with SMTP id
 2adb3069b0e04-5c1bc7d109fmr7541924e87.12.1796163469709; Tue, 01 Dec 2026
 14:17:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae> <20261201-s2p-asoc-bind-v1-4-2f9fb8031225@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-bind-v1-4-2f9fb8031225@mbzuai.ac.ae>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 23:17:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLkBoXZS6qBGHXQgixSMW0+SZajdYpfPp_nLF+z64V73MQ@mail.gmail.com>
X-Gm-Features: Aa3M54rcKAWdd9YRQ76VIOsHtGupJyeBjeAx8tKXzP3MCwMDvZK_5T97IDEDSgo
Message-ID: <CAD++jLkBoXZS6qBGHXQgixSMW0+SZajdYpfPp_nLF+z64V73MQ@mail.gmail.com>
Subject: Re: [PATCH 4/4] ASoC: ux500: Do not allocate the DMA data on every
 DAI probe
To: arina.kharlamova@mbzuai.ac.ae
Cc: Lars-Peter Clausen <lars@metafoo.de>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 8:12=E2=80=AFPM Arina Kharlamova via B4 Relay
<devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:

> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> ux500_msp_dai_of_probe() is the DAI probe callback and runs every
> time a sound card binds the MSP DAI. It allocates the playback and
> capture struct snd_dmaengine_dai_dma_data with devm_kzalloc_obj() on
> the MSP platform device, so the two allocations are released only
> when that device is unbound and every card bind adds two more.
>
> Keep the two structures in struct ux500_msp_i2s_drvdata, which lives
> as long as the platform device is bound, and only fill them in the
> DAI probe.
>
> Fixes: f382acbe163a ("ASoC: ux500: Store DMA data in the DAI differently =
in the pdata and DT case")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Looks reasonable:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

