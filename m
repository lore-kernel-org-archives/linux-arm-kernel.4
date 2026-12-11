Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE8E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JMs9rY0d;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZb5azvi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TS9aAHAYn3kN7cgnNvWsJQ4B3QEmKZGVjEkFQlxwMHQ=; b=JMs9rY0dlU4mBf
	wpAVac2wGSdkspOEcSeHa10ciBRcgaedhzO6/vksY1yvuvEp+PEjrE2s/TubFOjkj3BpHA413GDN7
	TUIyI4DseOH5ES/QCvwnuswhkmfFqVZ96oCOIxXXuByIGCzbSBkeqn+JvOLdPHx21nQ6mFfLWW0gn
	8EcivmpEJbqkVLyhXVebp00qn4+M27a/SjDfSogu1qaPXyr+VPc5UM/EwUfyXtlihd7f21RGyBcxC
	u5Ej+kplfmLekNY3qjXkkBY8VFGEkbWMeCVUp0Z38KrM+gqR+X9A22PEGU5XVgwFFDvrbOzM2l8oX
	C2MEgaN42XeBPadRtisQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1JV-00000000vAi-0aBy;
	Fri, 11 Dec 2026 14:09:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1JT-00000000vAV-3BNy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:09:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EACF862CB8
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:09:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D0951F00A17
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998170;
	bh=TS9aAHAYn3kN7cgnNvWsJQ4B3QEmKZGVjEkFQlxwMHQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GZb5azviC05MP/Iguw/haCXXeQ1jMfwNlkQcmylbM+hQ0kM+VT/5puo8BqECsWDBe
	 8v9FMVzgoHXHCLPJ/yd6IvRSXpvJwMFz/Wswkt/gJLWzZVnYnGfwFAwNYyCCkcf2Ot
	 ER4YfXG+viOQb6ndfkCbC2xhkNVJziyA1vGLREBPBrVEZzEFtlQWZe/LCPOAQA5N0i
	 nlVImZDKgdwfs4xN0Wfx0mBELa2arO2C1OtfVMZbST88oAovxhwuLRIdQC5dMOUrC7
	 JQ792xxP/rstyrsBedvsGFU4XdPFpeBZhLEYc7GXmRA/lpg6+DflNlM5wKqdEl5Vfr
	 R577MHddcWiFw==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39f43238fso444632e87.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 06:09:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE83KYUF0PyPwZsAWY9NYtGi8B98LfGTp0+JBW3DH9mSHusdOMbKkWDJwXGVVotcpf8yqlOOH/2cMrcHdEIXh+Q@lists.infradead.org
X-Gm-Message-State: AB4q+uF3Gz9BjisQQmNRZu0yF+qKCJrpu+8IUPSwe5kvdt96MgVwSZGR
	ZqK6okOsnp9v5xDwfODK1RxbFLIrzxWWM36EozfSQcCT9FrWfxQftlXWCqiiakSt8WfTpH2hrtJ
	56lvLpdSN0QxkBLyvy2LFXUwiWFqlBRk=
X-Received: by 2002:a05:6512:3c92:b0:5c3:ab7f:4bc2 with SMTP id
 2adb3069b0e04-5c50555f237mr731706e87.55.1796998169420; Fri, 11 Dec 2026
 06:09:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130142053.189002-1-shubham.paralikar@mediatek.com>
In-Reply-To: <20261130142053.189002-1-shubham.paralikar@mediatek.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:09:17 +0100
X-Gmail-Original-Message-ID: <CAD++jLn7gXmdxE_f9JpbDtOjr3imucymZopgb7Za6fqiJRjG-w@mail.gmail.com>
X-Gm-Features: Aa3M54rcyvUCvU0tsgC2kVVNYJmK2h_LbpmnuPw6luWUxvhDE60m22MbD24KscA
Message-ID: <CAD++jLn7gXmdxE_f9JpbDtOjr3imucymZopgb7Za6fqiJRjG-w@mail.gmail.com>
Subject: Re: [PATCH v5 0/1] pinctrl: mediatek: Add MT8901/MT8971 ACPI driver
To: Shubham Paralikar <shubham.paralikar@mediatek.com>
Cc: Sean Wang <sean.wang@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Fred-WY.Chen@mediatek.com, Arnab.Layek@mediatek.com, 
	linux-gpio@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

thanks for your patch!

First: look into what Andr=C3=A9 said: split up the patch it is way too big=
.

I have some overall comment as well:

On Mon, Nov 30, 2026 at 3:21=E2=80=AFPM Shubham Paralikar
<shubham.paralikar@mediatek.com> wrote:

> MT8901 and MT8971 boot with ACPI firmware and both describe their
> GPIO/pinctrl controller with the same _HID, NVDA9221. The existing
> MediaTek Paris pinctrl drivers only probe from devicetree, so neither
> SoC gets pin control, GPIOs or EINT interrupts.

Is there a version of these SoC:s that do *not* have ACPI support
so the drivers should actually have device tree bindings and
.compatible fallbacks for that as well?

Yours,
Linus Walleij

