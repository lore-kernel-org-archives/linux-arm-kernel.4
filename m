Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43460606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bZ/Qh94G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCoucLs0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vtNSMhUq38aYrLOhcEwyBwhb7iRNoIotGAqQDWhMR+M=; b=bZ/Qh94GtmAzCI
	HMqtYJ2zldht2ng9+fud4XUX6mEczGta7xTxG5vl47MYmMu0BwpZ1OulOFfy5PwgVODn/mpRkpV2B
	h47IKon4LPdCM1HIMJIS6JUF7Y5TA4PT8L1n1prrKBdIsERSZ2+rwmTQ98oIhT5flyaN12I3Rezd6
	ihfj3BSIat550PXMOcCpVEvnxcng4vrHSxjhdq9Zj98TidtuXpb/Y+/c3Ps2ai97aosjIr66Ys3Vp
	baNdzbm3hkGmkhmSDSRDzD7uHoVYkp1t5r1hH19v9+ab13Hw5xXrlvb11ubJVeF9DvtK4kCBHG3lA
	kuELYL/T3SlgwoDfUDDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdlW-0000000F8td-0MVP;
	Thu, 10 Dec 2026 13:00:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdlV-0000000F8sY-0Oek
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:00:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 49FD36216E
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:00:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01C041F00A17
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907652;
	bh=vtNSMhUq38aYrLOhcEwyBwhb7iRNoIotGAqQDWhMR+M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KCoucLs0FxCgMcoWWyQkaaJZsdQ6l0PK20PKfPUo3MRaqpngRJpuG5trXiXTxzhis
	 Uk0N6epPDki8QTAfkvnCBZn5lQ0qDn+UbhR8OTSxfJ7ow/KD9FpwpXRpJck1PQJSfQ
	 Sw5mmLpE8M+H/I0wlw4MS2ksBAz7IFcQcH8wDPe3h6ihx8RAnBQo1nMAM6r5fb5s62
	 +6eBlTEn1gKXxKZs/tSsHusRtaxaXqEuaJN4ifnC+4dJBs8WUG5ZmYYz4zG/aGmpFJ
	 +BqOgcsXOTHex6ar6786a9qN3V0zJkPpp7QRWQQoin16ONJ785HJ4lPzV8YzrRyvAO
	 Kih0otMse6Mkw==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so404365e87.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:00:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEj2rOsgdbIJ2F/DKHIeMhRLUXqVC2IByNwAGvQD9TVc5LLKCsjNFGmIfdIhH6ktt9g9Krri6V2T3TYhwpSg+AJ@lists.infradead.org
X-Gm-Message-State: AB4q+uEkcFQSbWYzT/nriSYsGTqaohCKkqOeUME50tRlupodfJUE3Us0
	BtPA3u4vT5pfd2Ukn5Fu55qIpKJDvJSu0zCJdT5Hj4CsBSwNdPPzuiEkiUmYUE1jDkhHSGGutkt
	mKNH4By6S649F5sf5uvBXZO6uiOpYBR4=
X-Received: by 2002:a05:6512:2207:b0:5c3:a01a:ef7 with SMTP id
 2adb3069b0e04-5c3b4bc61b1mr1484089e87.49.1796907650840; Thu, 10 Dec 2026
 05:00:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201113351.342509-1-a.s.protopopov@gmail.com>
In-Reply-To: <20261201113351.342509-1-a.s.protopopov@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:00:38 +0100
X-Gmail-Original-Message-ID: <CAD++jLmdWeE3WG1tVWQPp5xLg9p9CYsktT4LTdbyr6YkPD-xrw@mail.gmail.com>
X-Gm-Features: Aa3M54phuIBYz3Xhrwm9_hfdSWig_U0dJgk7ZpHgbVavikvUrz0AqJe6KfNsTv4
Message-ID: <CAD++jLmdWeE3WG1tVWQPp5xLg9p9CYsktT4LTdbyr6YkPD-xrw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: rockchip: Check the error of the pmu syscon lookup
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Ye Zhang <ye.zhang@rock-chips.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 12:22=E2=80=AFPM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:

> The syscon_regmap_lookup_by_phandle_optional() function returns NULL
> only when the property is missing (-ENODEV). On other errors it
> returns an error pointer. Before commit dbd2317d7b9f ("pinctrl:
> rockchip: Add rk3506 pinctrl support") the probe returned the error
> of the "rockchip,pmu" lookup. Now it stores the error pointer in
> info->regmap_pmu. The pin configuration code then uses an error
> pointer as a regmap, which leads to an oops.
>
> The lookup may fail with a correct device tree too: it returns
> -EPROBE_DEFER when the hwspinlock of the syscon or the driver which
> registers its regmap is not probed yet. Return the error from the
> probe, so that it is retried.
>
> Fixes: dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
> Suggested-by: Bjorn Helgaas <bhelgaas@google.com>
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>

Patch applied with some fuzzing.

Yours,
Linus Walleij

