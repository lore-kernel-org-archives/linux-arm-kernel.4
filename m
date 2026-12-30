Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FDA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 19:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nsXCFsjn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyIuw3Vq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fuEq3FPSgoYTrf45/9sIjAK2ponL+OecGyaETGTb8u4=; b=nsXCFsjn5HwlCc
	OxtLlyaZ53hqZKyR1FvYROPoOMfdyrMktIZpXjDm5gTyREVnDulnsctPSx6M0Dl73tBVO2OkfmThO
	woiVat/PH4EMffdUlTPSdu3mVh75lAJs5Qp7isQeAzd0pQkXfePcr9tBCjoP6TzLTUws4ry9QUPqr
	qxbXi95JsU7u0svq2+3UARhzE6ZNNsx8Abmvp9TRbhZmXEE2Fgsp47eKA7w7OKZYKSjPph0RlImCK
	MX/neuBLadxSQnLDPiStY7AxDTTA3HWvvy1noW4Q0FisIG/hNvXH3uxtd/zCW2JW2L0Sj/uMrSTq7
	snIDemJZpSMNS0dHG3rA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizY8-00000006JdO-2Xx1;
	Wed, 30 Dec 2026 19:41:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizY7-00000006JdD-3Aty
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 19:41:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EB1A3619E8
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 19:41:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4E051F000DB
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 19:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659686;
	bh=fuEq3FPSgoYTrf45/9sIjAK2ponL+OecGyaETGTb8u4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PyIuw3VqpGN8T28E8t+HcHJfAu9PwlEx+KfLil61qKxa39/gPdh6la894zUGeXw04
	 3pCoWdYIbPxkE80mSK+7MNLYuvMEDpI9wl6UdRfXn9QW9Dx6M/d9KqtgAt8uDvj61p
	 dk1MnNzw3lCp0Fzr8/Hc+Y1E8exGevSbu2tg0+6xwtdwovlt1C3/PCcYSpXP/ruhL9
	 fIIp9mqmsS3wcPA2kSjBwalAkYfMghSEXS0yViM0d2Ifw3q3jZO8xeLrkXGhhTWiKD
	 iuGmbKD7ruROCJgcpV6RvMj6uN+tTKrqFm1hwvccT/Jvg/FVEcuQrnDBcLFlDvYMOY
	 LDY0OYjD5b6QA==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6de3cd256a3so3594835a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 11:41:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEzTEvhjgWcsmE0pwZ+SUSZ/Tu94zllweWUrEenBFKpLa3Jx+akzbVqP52Y2OARd5krRmB+AQe4QXYMaAfC2Mzk@lists.infradead.org
X-Gm-Message-State: AB4q+uGzK1hSzRh2JGa6h9ojQQW9lnzPVtJLeSZyI1R46+sUxr48NPAf
	QwRQe/iaJ2Hv8odrRjvwtDjvC1UGUFjhRkJwn3TFVNy/tSHOMnpZ+nwDAUNgNUJqyT0/H4OUGZF
	jJLvz7jnrEUbXz7r/UWIvCAVVrcyAOA==
X-Received: by 2002:a05:6402:5106:b0:6b7:8ace:4be0 with SMTP id
 4fb4d7f45d1cf-6d2fed37720mr14120749a12.15.1798659685409; Wed, 30 Dec 2026
 11:41:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261111-dtbs-hisi-v1-0-6c9f5f80716c@kernel.org> <6B0934D3.3020302@hisilicon.com>
In-Reply-To: <6B0934D3.3020302@hisilicon.com>
From: Rob Herring <robh@kernel.org>
Date: Wed, 30 Dec 2026 13:41:12 -0600
X-Gmail-Original-Message-ID: <CAL_JsqJ361PdokW76ZSACZKWYTYJ2_yLYTqu7Cx2iWDXAKyFUg@mail.gmail.com>
X-Gm-Features: Aa3M54p902_7e0LTZmndDwxYEcGAKMHHbbgedjRA-lloEHDoXVMUTK7bKh5CGOU
Message-ID: <CAL_JsqJ361PdokW76ZSACZKWYTYJ2_yLYTqu7Cx2iWDXAKyFUg@mail.gmail.com>
Subject: Re: [PATCH 00/12] arm64: dts: hisilicon: DT warning fixes
To: Wei Xu <xuwei5@hisilicon.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Lee Jones <lee@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guodong Xu <guodong.xu@linux.dev>, mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 1:44=E2=80=AFAM Wei Xu <xuwei5@hisilicon.com> wrote=
:
>
> Hi Rob,
>
> On 2026/11/12 3:40, Rob Herring (Arm) wrote:
> > Another batch of DT schema warning fixes for HiSilicon platforms. This
> > fixes most of the remaining warnings on HiSilicon platforms.
> >
> > It's best if the whole series is taken together.
> >
> > Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
>
> Thanks!
> Series applied except the patch 02.
> Maybe I will send the PR in the next cycle since the patch 03 depends on =
patch 02.

Sigh. This should have gone into 7.5. Without patch 2 it just causes
some warnings, but it's still far fewer than without the series. And
IIRC, Lee picked up #2, so when everything is merged there aren't new
warnings.

Rob

