Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB27606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 13:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RWHbUdax;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRg49c4G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IZUn6xKX4LUiLOAipGV4roggeuqvcX3g8sdii5LlaEw=; b=RWHbUdax+ZYOwk
	vhF90JlgtZwBsgj3jT3YF/Ya0dho94iuSCbULtOCWzK07Z03SiFPall3uOZ5/5fkxOiXsfyZNNaRa
	+59ksGZTWXpiGvNEcU9K5/3n6yEHzSQiUjYzPeO/2AMXZEhMTYeTPOE4hfqy6sozg2haQrT7E781v
	sbCKyW2sbhwFTVmsjHT7ZWpLRoC6IPu8S8/gD+4pi7cndDF+91y6GxkOgcGwnfd/FNsKgfos8fq8h
	vNT4LHLbHsRoJ0uM6uY25XPRrbl05lZ/yR9QAJvJhavkGExbu+pKIxJD2JBOFFC8Yxtlv3J9wWGK2
	y1Bx9Nm6PilHZDbgALlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkgc-0000000Bd2U-0jjd;
	Wed, 02 Dec 2026 13:47:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkgb-0000000Bd2O-2T4B
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 13:47:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 270EC41926
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 13:47:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A681E1F00923
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 13:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219272;
	bh=IZUn6xKX4LUiLOAipGV4roggeuqvcX3g8sdii5LlaEw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZRg49c4GOGzSCKWKzwWolGs7EKlvtF5SAbQdZ4xIOxHwGjHVo4pMT+hewHw8hq7nP
	 AKWI8b5iIpZJUhz5gCdISNVJB2ZXrgB21u6m9IQZx0BVhmiSRMygG3EUCMRoajm78d
	 BUjQRE0C65QEHBCtftW/2Rt6T+tcXNa3W59Rety2kf+WmFmY3uGB1KlpZZHj4vFJBj
	 +ka1nOW/8p06rxiWdK1ps48P+tOAt34X03POnl3vqNuIKwhhTFdPFyNSohby7r8yf+
	 4drlPs5ud35FMOQMJcyrqxAtNcqaR9XPdknnsFbJWl5P1ogxKN7fULI4QleIS/DlBr
	 z/HLk6hwYibNg==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c148d4dbfbso10952288e87.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 05:47:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGzAax+YSPGKIszyLdOjbZ1UM3rigxHu25mpdXf/F2RNENK5P3SfWMbsjcF4RbgKEJapl1gNzSznHuNRHF77qrL@lists.infradead.org
X-Gm-Message-State: APuU4Z+vLP0yF29l07F1JpSyP/HmkVpd08oYVJplaghllufVARIX0g57
	b/iMOD1xV4+OcveUewT9vX5TuWdIICwSj4YwIpw1PZE82tBwrncGZvykck8Uj+cHLEj0sAG7M2J
	xGqGE7F3WZjGPPKGE4JpBGp2Xs+7xRns=
X-Received: by 2002:a05:6512:3f03:b0:5bf:e7af:8db6 with SMTP id
 2adb3069b0e04-5c1bc7c3b6bmr15546332e87.15.1796219271461; Wed, 02 Dec 2026
 05:47:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201165751.2692571-1-sudeep.holla@kernel.org>
In-Reply-To: <20261201165751.2692571-1-sudeep.holla@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 2 Dec 2026 14:47:39 +0100
X-Gmail-Original-Message-ID: <CAD++jLmfHeKkRzDddFQ-popPEBpdsXvdzX_ZY3YXUO1D4SPMdQ@mail.gmail.com>
X-Gm-Features: Aa3M54oGHQ7KoeWhi3FoLUYgrEXavb3lfGaszZ19H37LinS38jUppH8CrPu1LZg
Message-ID: <CAD++jLmfHeKkRzDddFQ-popPEBpdsXvdzX_ZY3YXUO1D4SPMdQ@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between SCMI and pinctrl due for the
 v7.5 merge window
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: linux-gpio@vger.kernel.org, ALKML <linux-arm-kernel@lists.infradead.org>, 
	Arnd Bergmann <arnd@kernel.org>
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

On Tue, Dec 1, 2026 at 5:57=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.or=
g> wrote:

> As discussed in [1], here is the requested branch.

Pulled in as prerequisite, I'll apply the pinctrl patches on top.

Thanks a lot Sudeep, much appreciated!

Yours,
Linus Walleij

