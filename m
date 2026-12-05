Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2D9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 22:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jF3jv/8+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHw0ghzP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MPsFk7nAK4fX6rwVXbUrQTd2tQ5+5TvbNoHFrD7iumI=; b=jF3jv/8+HtjZmQ
	D2cQjw1OacsyLImcqJcRJnZz9SxVsfjzo9DH/VmxHP79XD/P9j581IeOgyvE2GUhxkRv2cOtDUPFb
	b/EV29F/GCkZXBgSqHct+R08Caba2grKG+MlXZ5Pv/eQL25Ier0TxYtx2gr9vfFl6a914GUbqWidl
	xer5dkQw4J5/mh/9feLQHEZ0jaozCeSXBCBOmIe15P9lER2W5CAfwje2BX+4dL7mUXnNEOIrBha2q
	ZexYiwX1mkRML0a8Y6wfR90KCi2za7AlykWbNUXojSrMuP7y6CqR07zUbOKDERafLgoCg9Revc9zM
	MVRaYqTY9ckp4aZC51lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxth-00000002vnH-1LPt;
	Sat, 05 Dec 2026 22:06:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxtf-00000002vn2-1HPD
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 22:06:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 05D52453AB
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 22:06:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEFCD1F00A1C
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 22:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508382;
	bh=MPsFk7nAK4fX6rwVXbUrQTd2tQ5+5TvbNoHFrD7iumI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZHw0ghzP/4w0wmBZ2r3Qx+P+QNVGfppv6w+n+EZAqZsqKJrhwrmD43NEryHK4l9Za
	 kIU+vaExKMFfdQh3AFxi0gBuVROmoVqUM0X6K+2XS1N4SyjxmZCWh0Xn57VbgyrXX0
	 zGxaIFkjN420SwjKPqHT5xflfHD+lnpmWuSb85VNmczaBD38p9/nyJJXHv/IT4Cmex
	 nlS2tBtV3vDdTbeT7yHLJd04eZsvj+2DssRItEggWfe0btamd+uXytc9PgeDw/7E4u
	 ysc8KZYFc/SNmTUQIgPNr/NBkEtXydQFUMCYwqG3xORYzqfmJYPnOSWEyoFj2T/6V6
	 pJkr9Nssvb8xg==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3974c774fso119521e87.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 14:06:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHsX/NanJTB9t67zeG4aI6VDpCiIcP4Mi4TQrmqn45iK+Zu7xf2IZcNIYT1ORHBhquHJryfsP/i8neTQcK1ziU0@lists.infradead.org
X-Gm-Message-State: AB4q+uGoWRgFCQi4MYHQfbB5ehypQdQOFumFas6l0gGJ8/3H69rBLmUu
	aCsdyoEdQqgACJuTkPJ5TWI3ALdFPFAzO8zz/aVJ4qktFgswK9YnY4QL0yEhd+Pe2rXpfYzXZp9
	moA9YfO6/kWvgetsbC/8GA2hVizTlPWo=
X-Received: by 2002:a05:6512:3e1c:b0:5c1:5976:1d30 with SMTP id
 2adb3069b0e04-5c38619f285mr1492914e87.57.1796508381673; Sat, 05 Dec 2026
 14:06:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-v861-pinctrl-v2-0-b1875a6a9bb8@iscas.ac.cn>
In-Reply-To: <20261126-v861-pinctrl-v2-0-b1875a6a9bb8@iscas.ac.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:06:09 +0100
X-Gmail-Original-Message-ID: <CAD++jLkDDbt1KkZp6VWGWZzdp9PxzF2hmdcxtzLtBwpFm4Jvhw@mail.gmail.com>
X-Gm-Features: Aa3M54oJ6_LEC7C9-qat3qlR65p2dOthUnF3a73Nw_zzFl2ZX3vaGSR74ZUGKrk
Message-ID: <CAD++jLkDDbt1KkZp6VWGWZzdp9PxzF2hmdcxtzLtBwpFm4Jvhw@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] pinctrl: sunxi: add support for the Allwinner V861
To: gaohan@iscas.ac.cn
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Han Gao <rabenda.cn@gmail.com>, Conor Dooley <conor.dooley@microchip.com>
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 2:41=E2=80=AFPM Han Gao via B4 Relay
<devnull+gaohan.iscas.ac.cn@kernel.org> wrote:

> Add the pin controller bindings and drivers for the Allwinner V861.

Patches applied!

Yours,
Linus Walleij

