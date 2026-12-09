Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9070606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KdOwpYdy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4rsWkFf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=; b=KdOwpYdyQGfmezTum/ODsNXkge
	xlW6/VXWy9woXaAUGd6iecSfIyX7MUr6A1UKpRQNsAHGu8HVeGCy1aZJprWHeFyfhHS1IlD95pnFg
	tG+bzmaRbvwXPWoqRWblFAXDxbp2u+xg4YWOfIVdofZO33ze/0PQER81ZnbatgcqQdI8USuloaLCG
	uZR9zyqFxyIfhnywLmEBiP2vohG3TjoN1I6PO2/G5d50r/r5O+vzT2bQOvm9HxeR4butCO5FvTJQb
	pFfhAJU0tqqK80gndQRNzBHYUpAJlt7A+6T3Di02zk9TRPdlmk7AJa8WiSyPTnEu4kBfPE+ZxJm0o
	63trzk3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCxE-0000000BDeX-0lB6;
	Wed, 09 Dec 2026 08:23:12 +0000
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCuy-0000000BD7K-3drf
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:21:19 +0000
Received: by mail-yx1-xb135.google.com with SMTP id 956f58d0204a3-67dabd38cdfso657724d50.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 00:20:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804451; cv=none;
        d=google.com; s=arc-20260327;
        b=BvQSkSYNbfiIPdNKbDId5rSAQlUTheAnOKy0vGNUnpzqQCmZi28u+VuxBzW4cTYlW/
         TdisEEq+u9eGu9AVd6z2WwpCU32ufPO2zsRffKrV15uObmZ/FA5PRRFS70NXsr2nwn/7
         IJShrqnTGu7ErOlf7gIlm8dNskdUDMxT82klYlpWM/nB+xdEYdrGqRx3IQ24SQcb1y6V
         tyhV3wCDeoxQc2qmAiytEjSLBC3E09/rvunXc23/8G6+qa2PoSa6DbCluaE4+/TBFu4b
         1o2i+6GfAtD2GCaQ3ZR6gvSJ/ybUcea/b3U+LQk/QxJklIdbPDvUXk8b98b4QMVIRlg+
         fxXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        fh=XXpq5faqcOQwyOFSkN6BCZZgev1RgzBdwvCvb0lUQQc=;
        b=S3vusvY9i7fhq7c06EK1H2AxNhHKojkhVTI3lrQh55SASWrPEzMn5sDYJgjy/wdplD
         RuFFpr8OZ3t1fWDOtokraIINz8+ojZgRiC4fba3oMSklxqErwqxSTXBQDslfyBAUvaoF
         Ff1fNbMUBVpW4akwZ3tcc9hA4Ie25YpqIwk8c5O1V/GI6hh2H+atcJYmbuou7F9mCfpT
         iM7geJotOfwX5UTU2LYresieb+e+2PwE6UNULi4VEfI9FJMfNmu2be5xcraFPS4djQ30
         rcpj48PybCK0QBRGlYEOYRb8D1naIYEfzn/wSVPBH7UQaypGKVC/wZ65tUzOK0JuqT7X
         vRQA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804451; x=1797409251; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        b=T4rsWkFfQ0rypR/PQk+J14wPpW800dRApDYBLiMPPCyweNb8p3izkPA8s+i/cgrKLi
         8xYMBWx2i9Bh50HdO47hSW2Y4qCCU2E5HrnkZSjzUIWH+PnDs/dJALXCNgW2W7N32Y4J
         Xbtmerkx/oTNNyIZkIZIV8H4G/3fzlLPgcG6ar7BORYhopL4+MkmzYdNq9FE/0IQWEb1
         n7YGlX7F44nNG6UmW0ng8bGCGCRWrFjUp0O4co3ecvofwJBzatv3ZoY87Kg7k6mRhmrA
         Fndn5mcughr59xiTmE+Q0tC67gB4gQTS0deNbnMlT1XnbZ9g9PcyW4JtpngWo/8HP9sq
         UOdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804451; x=1797409251;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        b=2BIdBoLok4Mi0j4m3L2IKZe2htxTp1D3O3OrJwH2C16JfcJz1CqvQurT66R1J9JxYF
         BLUZrTD8XNu6maxhd1iSupWrEwxGaypxQ+MqiLp2+EERyqY/nn3xUnrSVGxTDYt3139G
         yP0grBFeo8y1aVEyPz5OktlBskdm03MvVwX2gh72nT0WomcSJQKHNWSi0+WAGmvY/raa
         ocTBmtuaFd8sklnNYfTRbuey5TEgXN/M1zu/rgZGnX5Dnkn8weM5saF+flFenG7epGWO
         PViaA9YPFhMYSKHMyKQC31O2rmenm8TOP7qLfGgbMuAnoiNCUPh87ngrabwgC66/QkF9
         7oiA==
X-Forwarded-Encrypted: i=1; AL+hErEkvikPJXuUwKhbQy3aYv1bI+PFebuq+wZSEgxsDQvodymdGnvrn2IxHD9gNdUvG582PG4oFDkzb4/B6PlDg8J7@lists.infradead.org
X-Gm-Message-State: APuU4Z9IH6eIV/IS2sc9VWSWKk/C+0nNemFAYTjgx04nwmALDpgDilJn
	6W94G/XrM0DABfTCAzikOAgkz6vnkvfYizDI98lClm4NaU0VIpfFIoUsJEG+ngYZELuEkymMraO
	oRB8JFpc95giRJU0rE2DF1H5j/IFXjC8=
X-Gm-Gg: AZFdTZe9sFNc1WHz+Vvt7h+wKV9Ald+NKUMZLmc6tOzJrTW9LyFqpYdmdtqqGYewf20
	egDpsc8HoAFhupXx0xi7K9mxOFEtYEtuu9S2Q1wvV9BRfult41EQka/NZyywJ8+VAi5MOEfwnV8
	J3LM1sIUddsaR5eEh5BIIPV4kj/VOCu+X55Wfhijnz51TMTFBSJb2q3Vbw9RVZLVAJTti3bsiFS
	KRHj9uQ+dU7hITOiLWf3TlxwKMTdeJ2dZS/IZPZb6WhkcsU1AplV/714lb4JlmQM5JV1NfE1Z/M
	s+xcJkTjDagTGEEvyLsZBQqtORDimpDhd4BeHf1sP2kspALUKdILMDbGLv/2fhI6eSnFZoIMhSk
	qrspC8v0mp+rXjhKzik9W/45DBX8kaGtE60yXrWZAjr3Lqh8AQAtTs3ojw/+S3XqGiNCEWqicPZ
	7MLh+9VFY1gpRrGKcyTw6ntg2EyF9r4EAP4SMz/0T3ep9uE2FDaBUGOE2Nm7Y2GIBhbmPZC4/rj
	epz1a4UwZXsX6z5yi/0oykmIZy6cbRaIs9y1KE=
X-Received: by 2002:a05:690e:12c4:b0:680:2e6f:13ed with SMTP id
 956f58d0204a3-6802e6f16c4mr779984d50.26.1796804451444; Wed, 09 Dec 2026
 00:20:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 00:20:49 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 02:44:17 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <3418c0f3-665a-4b00-9768-0dd1693f0bbe@lunn.ch>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-2-e0ae0c27901b@gmail.com> <3418c0f3-665a-4b00-9768-0dd1693f0bbe@lunn.ch>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 9 Dec 2026 00:20:49 -0800
X-Gm-Features: Aa3M54qjAoNfjlpYkaOqqq2W7UKma1e9VJWi6YUVa_UeDUhjX-MfZwz2aDSHtk0
Message-ID: <CAKb52UTTt-AgMh4U_WrAdQ0Mc20a6Xj8OFBQAhC29uxx8HXT1w@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 2/8] net: dsa: add a tagger for MediaTek DMA
 descriptor metadata
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_002100_668074_6488BFAA 
X-CRM114-Status: GOOD (  15.51  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

> If there was another MediaTek switch which needs to use OOB data, can it
> be incorperated into this tagger?

Yes, if its conduit can express the port as a DSA user-port number on
switch 0. On TX the tagger puts that number in METADATA_HW_PORT_MUX.
The conduit encodes it in the descriptor. On RX the conduit decodes the
source port, and the DSA core calls dsa_conduit_find_user(dev, 0, port).
The descriptor layouts themselves can therefore differ.

The metadata has no switch index, queue or trap reason. A switch that
needs one of those would need additional information. MT7620 is the
only implementation I've tested. I've documented the switch-0 constraint
in the Kconfig help and commit message for v2.

Thanks,
Gleb


On Wed, 09 Dec 2026 01:23:58 +0100, Andrew Lunn <andrew@lunn.ch> wrote:
> > +config NET_DSA_TAG_MTK_OOB
> > +	tristate "Tag driver for MediaTek descriptor metadata"
> > +	help
> > +	  Say Y or M if you want to enable support for MediaTek switches
> > +	  whose frame engine selects the destination port in the transmit
> > +	  descriptor and reports the source port in the receive descriptor.
>
> I've not looked at this in too much detail, but how generic is it? If
> there was another MediaTek switch which needs to use OOB data, can it
> be incorperated into this tagger? Or are we going to get into a naming
> mess?
>
> 	Andrew

