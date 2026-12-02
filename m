Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CB6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 13:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eOVZOXyz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Swa0Pv32
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Eyo0yw3K1mcSoEpW+gxJK8YAIfJls702b4PhtIZ9mIc=; b=eOVZOXyzPcYyES
	4SenMB74DhD63boJ4vSY4ULmkj6SGv+RtTTmfaln5c62Froh/5gDwdQgnWyTIBCeMiCHrz1Trt/dH
	C5A3ovtZk+Vi7lU9JtfsMoIfEttk3+cwo7JjbhYCBzCTZjYuawMFjnDcvsAEHKOwG/GdDOrTXuHcC
	ZUQ24yIjr2fkRVFEDDq8FDGIRWVZAhlIhvmjshEfohuc1fH3LZQ24Y8A1LfJkdqRF68H0I0TqOLnP
	SA74aFRSg1UPcm3AOdZPc3hzePS7IXBMamVqGHV4YP46PCDZxf/uzSCc+CxDQNO5TW/JlX7YQXet8
	aNCckPXv0dsx3/yhnGFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYknC-0000000Beqp-2Eab;
	Wed, 02 Dec 2026 13:54:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYknB-0000000Beqi-2Sxo
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 13:54:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2571140E00
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 13:54:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD4A31F00919
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 13:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219680;
	bh=Eyo0yw3K1mcSoEpW+gxJK8YAIfJls702b4PhtIZ9mIc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Swa0Pv329kQznOCNhW7woC6Gw8vjCRkat9uKhQ+AkWGcveysqq7+0XA9ooThmaDJi
	 rlcBrBhKeUOghM3rCK9nADQ05gltoIqnNvQjmsD7sshu3qKxM1sDQdbAS/Y3cxPcbV
	 p1ZTYjCHMGO1G1aGRR8C5/jYPeLaD3u+LTgDLbLVXcPjZISUJjagAmH5OWVWB6yNQ+
	 GkRRfZPOSmGwmPRq7a31E4l8OguyaOq2rFngBpyObkm7uz9TB3h4ls+p3mKzOV76JG
	 wySUqsQzUQdeDnW8Pa/BBxxcBC/s7FhALrCTrtUaIX91/NBwzgFtFuK7Al4yLq8PR9
	 6EcupLZx5gqLw==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c335ff461aso3277942e87.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 05:54:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE88vLti6SrURHCoTeqXmQFkwZ0AEjJ5bPonwNbQyZztm1jnAMt1H2puWgAo/SjzAJOYA1/hHUNGcQake1l/+1V@lists.infradead.org
X-Gm-Message-State: APuU4Z880eMihCaN4idGPYWkZG2D18blg8ZHchbY9P8d9tnxGEomddDs
	n+L5B+lMq+ChF6LyTfhyD70JKSXmnRjyQPcpP5i91gss0wsJnK5FTpDbcezJmQWQdVLvYAHjD0J
	FKu52F36ZiBe/svtelBmGQrpoZuIEE2o=
X-Received: by 2002:a05:6512:1093:b0:5c0:46a:af07 with SMTP id
 2adb3069b0e04-5c1bc7dece9mr12181397e87.24.1796219679528; Wed, 02 Dec 2026
 05:54:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123-clegoffic-pinctrl-scmi-gpio-v3-0-d61f039be008@baylibre.com>
In-Reply-To: <20261123-clegoffic-pinctrl-scmi-gpio-v3-0-d61f039be008@baylibre.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 2 Dec 2026 14:54:26 +0100
X-Gmail-Original-Message-ID: <CAD++jL=aUNbdTPhMsTAfnQDro6DFD0p+L1VNnEAe05UNM_p+pw@mail.gmail.com>
X-Gm-Features: Aa3M54q3QJCPj0HxgFb75L-ljTuTudwxeKIyTfgD9odIqCachdjRw7e0PfM9YQo
Message-ID: <CAD++jL=aUNbdTPhMsTAfnQDro6DFD0p+L1VNnEAe05UNM_p+pw@mail.gmail.com>
Subject: Re: [PATCH v3 00/10] pinctrl: scmi: fixes and GPIO function support
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>, Cristian Marussi <cristian.marussi@arm.com>, 
	Peng Fan <peng.fan@nxp.com>, Oleksii Moisieiev <oleksii_moisieiev@epam.com>, 
	Andy Shevchenko <andy@kernel.org>, Dhruva Gole <d-gole@ti.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Geert Uytterhoeven <geert@linux-m68k.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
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

Hi Cl=C3=A9ment,

On Mon, Nov 23, 2026 at 4:21=E2=80=AFPM Cl=C3=A9ment Le Goffic
<clegoffic@baylibre.com> wrote:

> Cl=C3=A9ment Le Goffic (10):
>       pinctrl: scmi: report an off setting as not set
>       pinctrl: scmi: refuse an inexact drive strength in milliamperes

Those already applied.

>       firmware: arm_scmi: stop reading past PINCTRL_LIST_ASSOCIATIONS rep=
lies
>       firmware: arm_scmi: report the pin-only and GPIO flags of functions
(...)
>       firmware: arm_scmi: add an operation to set the function of a singl=
e pin

I pulled in these from Sudeep's branch.

>       pinctrl: scmi: give no groups to pin-only functions
(...)
>       pinctrl: scmi: mark the GPIO functions
>       pinctrl: scmi: report whether a function is GPIO
>       pinctrl: scmi: select the GPIO function on GPIO requests

Applied on top of Sudeep's branch.

>       pinctrl: scmi: convert the drive strength with MICRO / MILLI

I applied this for fixes, because otherwise conflicts ensue,
also it is small.

Yours,
Linus Walleij

