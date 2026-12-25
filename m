Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A38606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 11:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3pk0Qd3M;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3442FHa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1JtALkWlnloE+ifajVgeAu7R4J/Q3zQXnO0RRiSe5hM=; b=3pk0Qd3M+69/6+
	MEA9bq/jqslPjVtjsbhmgWg8nRQPMHN7+1Zrkf6d1Hq5ShR/dURbgbz7VW+Us5L3ThJRApSi2sC2D
	rqi8rTSxiCasaodTMuQdnuzYKbzV5wQ3p91QipfwH9nD3duhno13BUUCXwbtVo5DdBmAFd8cAAJYm
	DOA3y9yVmBcs7SJtrBGoBmoR12WS3jc94Xyzhi02wLlCb6bOV1/gIfpiGsyGZQNf7JfokkaK1+yDV
	VhAqYJUGlkn3YsgD39vKrOXdMlpqygmW2a8hlTTQ87lA1Z/Q+HL+IQHjmxGUUcPpGhHowysyzWgda
	aR+da7j8ZlH/SuqS4PwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3UM-0000000GIpI-31oU;
	Fri, 25 Dec 2026 11:29:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3UL-0000000GIp9-0bTP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 11:29:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9102544468
	for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 11:29:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 652FA1F008B4
	for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 11:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198172;
	bh=1JtALkWlnloE+ifajVgeAu7R4J/Q3zQXnO0RRiSe5hM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=U3442FHa4YbTwTkfiaBnT23f1+Wiqo6xu+0QwQWo1rlT26O1iFQaDyojkb7p4f1WX
	 /o0UAmq53jYrAsOvd27opjrvrRwEib/LcopwaoM10DRFSqeLdABofI3BP4tlg4IJLH
	 mT6CDyp14Q2kuUXo1GEnBDvnOVUdBXmzt/r1rZRkKasYL2TxR3zgHxlMuJUsXoyQkb
	 b/nEBTCYEJ4y2bNm3UpsD1BAzqHt0JLMovCwbc2HZMAWMJu5l1ltSn8YxN/2TNL2bD
	 pfdXatHsgCIsJeGvEPQPiMXnH1Zysge1tUc0hU7bAc4aze6SpVpIcXhJGdSVbXdoIR
	 FZm0ZcXzxckTA==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3bca49451cdso29738581fa.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 03:29:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGFoU0QWtOTxsZxGvMSaHs+BK85dm4N+K+gV/9H954TVrdanH8CYZZFW/TJyqsV7nM7Dhs4hk84A55SSsP1MfIu@lists.infradead.org
X-Gm-Message-State: AB4q+uHYllQbuQ4vIEf4fevIo2ueCcQ+MFrgKO7scO9SrO5ZheXxxlvI
	T7sjPSL6idqCT1gZeJHlsJMkfT3A5XxBN2W7vfo71YEgV/+kq0dytGBfMDjG8D31PKZRzSMKVUa
	6gru5gtBPry3srLLinKGiRZbKy3Brf7I=
X-Received: by 2002:a05:6512:158d:b0:5c5:819c:e843 with SMTP id
 2adb3069b0e04-5c5a3f1b29cmr2834451e87.53.1798198171121; Fri, 25 Dec 2026
 03:29:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220061151.1717174-1-liuc63@xiaopeng.com>
In-Reply-To: <20261220061151.1717174-1-liuc63@xiaopeng.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 25 Dec 2026 12:29:19 +0100
X-Gmail-Original-Message-ID: <CAD++jL=xaiopxOvcQ2smSB26ZLnn4n_tDP8_913F8UL27vQLqQ@mail.gmail.com>
X-Gm-Features: Aa3M54ovf85QAKxt7d8QUg_MUROjLyqxggiEZkwnfdmwuwLjik1GcfuImL_zwGI
Message-ID: <CAD++jL=xaiopxOvcQ2smSB26ZLnn4n_tDP8_913F8UL27vQLqQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: microchip-sgpio: reject an ill-formed port range
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Steen Hegelund <Steen.Hegelund@microchip.com>, 
	Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com, 
	Lin Qiaojie <linqj@xiaopeng.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Lars Povlsen <lars.povlsen@microchip.com>, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Liu,

thanks for your patch!

On Sun, Dec 20, 2026 at 7:12=E2=80=AFAM Liu Chao <liuc63@xiaopeng.com> wrot=
e:

> microchip_sgpio_get_ports() validates every range it reads from the devic=
e
> tree and then folds it into the mask of the ports:
>
>     if (start > end || end >=3D SGPIO_BITS_PER_WORD) {
>             dev_err(dev, "Ill-formed port-range [%d:%d]\n",
>                     start, end);
>     }
>     priv->ports |=3D GENMASK(end, start);
>
> The error is only reported. With end past the width of the word GENMASK()
> shifts by more than the width of the operand, and the resulting mask no
> longer describes any port of the device.
>
> Reject the range instead of using it.
>
> Fixes: 7e5ea974e61c ("pinctrl: pinctrl-microchip-sgpio: Add pinctrl drive=
r for Microsemi Serial GPIO")
> Cc: stable@vger.kernel.org

It's certainly not that serious. Tell your agent to be more
conservative in slapping
on stable tags to stuff.

> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>

This patch is a bit overzealous, I won't apply it until I get confirmation
from the Microchip people that this is something they want in their driver.

Yours,
Linus Walleij

