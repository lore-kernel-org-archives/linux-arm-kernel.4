Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687FD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zq2lhehg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnioPUF8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NZ4LTfQgTuylmziniQgbfZMUEWZtY4k+mvs+cSKnYBs=; b=zq2lhehgC3WeY2
	pIEIct/275D2s+6fz2Unx8SgaYYsJIXr7HSI4wmB7QayHIBELnjOK2+IM1qz4fGRcqU8V+4oDROEh
	piuvA4kW3HavdVpJMNdRFHZhO9LHtjXrOhSoGmzlHyXO6YeKUoD1PqXeC4ZYkw67ot5l/ssL1dq0n
	i55lN9NRpYexyYCd+/ajJ5SVbNkB7RcPf5tVTPdQcdmUAy6VNaDNHgbqdL664xA/me9+P8McdK4xk
	JJZePJvyxq2juCNCsws0zw6HIGpm5hAw9QGjUQsa+aWz3OGN0vNS3L83+rDiuXCGw8x1iDWN5JZRw
	sU4P8ONsroU4GGMlJQbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9IS-00000005ujx-1P6Z;
	Mon, 30 Nov 2026 21:52:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9IR-00000005ujg-20cw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:52:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8AF94622DA
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:52:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 371F31F0089F
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075546;
	bh=NZ4LTfQgTuylmziniQgbfZMUEWZtY4k+mvs+cSKnYBs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KnioPUF8AUtc4ZJFCV3rMlP+K8TNQvEHZpCCbpUv8aPWYCgQ5UCPqoRUmGHOj3Vaj
	 Q61CTxZiHhM/kEjJcdJr2ZJ+43Mn30wTce0yMwkhEGui6hv7jhBVVVBHVtYVubo7Rd
	 r9hGgFnBT8nO4U5+XU6pS0AsmZLUuOCwtUUR2rY+nN8YRcH0CLGWwvCN79uSCr7hVX
	 4RrJ9kt6wJkzLyitWi44tdq7tyXpAK6XwuGj138JACAhpCgEPGmqEUY09wjHHHK+WC
	 11uEisa4C1E8S19rs3PwruSUtRp9C086zmLZA+64wVI1vQ8bEYMtMimKrTgbSaWdBi
	 V9iKH7rmpLcrw==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso6403294e87.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:52:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF6DK0zWmBz+XCMUz6rV6vpeuUTAmoNMxsLvrBhgJExSRQHOaXvZC7np0BPGeJYDQDGf/1Zg+9XVRJzfoqXoGgU@lists.infradead.org
X-Gm-Message-State: APuU4Z8Jcg+qkbuUHLb5mRQ87fdzyedbPG82QGY78ZnJGnTLZUBORBqy
	LqJA2PYGtP/UBIwoEywu2WPa1nkPEYum4OgWrw3EJK8FFLvYKtHwZWWk4c9wtgNxoXbv+e4/a/p
	M4CR8pANGcVWzDdd0QqwgvyFPoYFgFsA=
X-Received: by 2002:a05:6512:1247:b0:5bf:cf80:aa76 with SMTP id
 2adb3069b0e04-5c1bc57644cmr10377502e87.0.1796075544968; Mon, 30 Nov 2026
 13:52:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120165908.3204369-1-shubham.paralikar@mediatek.com>
In-Reply-To: <20261120165908.3204369-1-shubham.paralikar@mediatek.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:52:11 +0100
X-Gmail-Original-Message-ID: <CAD++jLn2znz5gRT9DENbzrnwD9ZaB6QaKAH0Zeao7Oe_uSrrJQ@mail.gmail.com>
X-Gm-Features: Aa3M54pYtUABpOcMfwyH8G_AH_XjjEtYC1vJWqwx9pLHE2a1oU1GtYQyQ1ARXV8
Message-ID: <CAD++jLn2znz5gRT9DENbzrnwD9ZaB6QaKAH0Zeao7Oe_uSrrJQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/1] pinctrl: mediatek: Add MT8901/MT8971 ACPI driver
To: Shubham Paralikar <shubham.paralikar@mediatek.com>, Andy Shevchenko <andy@kernel.org>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Sean Wang <sean.wang@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Arnab.Layek@mediatek.com, 
	Fred-WY.Chen@mediatek.com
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

thanks for your patch!

On Fri, Nov 20, 2026 at 5:59=E2=80=AFPM Shubham Paralikar
<shubham.paralikar@mediatek.com> wrote:

> MT8901 and MT8971 boot with ACPI firmware and both describe their
> GPIO/pinctrl controller with the same _HID, NVDA9221. The existing
> MediaTek Paris pinctrl drivers only probe from devicetree, so neither
> SoC gets pin control, GPIOs or EINT interrupts.
>
> This patch adds pinctrl-mtk-acpi, a small ACPI probe helper for Paris
> pin controllers, and two SoC drivers on top of it, pinctrl-mt8901 and
> pinctrl-mt8971. Each driver matches NVDA9221 and passes its own SoC
> data to the helper, which reads the "ChipId" from the controller's
> vendor _DSD and returns -ENODEV when the device belongs to the other
> SoC, so the matching driver binds.
>
> It also extends the shared Paris, common-v2 and EINT code for ACPI and
> for these SoCs: resources mapped by index, ACPI _AEI event interrupts,
> fixed-stride pin register layouts (MT8971), skip-listed EINTs (MT8971
> PROCHOT), wake-event EINTs, EINT-only virtual GPIOs and bus-hold bias.
>
> v4 reworks the driver structure following AngeloGioacchino's review of
> v3 and fixes the problems reported by the Sashiko AI review of v3. The
> full changelog is in the patch.
>
> Known issue: MT8971 suspend behaviour of EINT215 (PROCHOT, owned by
> firmware) is still under investigation.
>
> Build tested on arm64 with both drivers as modules and built-in, with
> W=3D1 for drivers/pinctrl/mediatek/.
>
> Shubham Paralikar (1):
>   pinctrl: mediatek: Add MT8901/MT8971 ACPI driver

Interesting. It would be great if the ACPI experts (Andy, Mika) could
have a quick look at it at least.

I know Qualcomm have some pinctrl drivers probing from ACPI
so looping in Bartosz as well!

Yours,
Linus Walleij

