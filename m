Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F51606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1MVJQTfI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LC/ghAOR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ni4U9D2h06009w7dBZMvymCu8ZhkN5bVuJQ4k8Xh5b4=; b=1MVJQTfIun7uHO
	CqOXq5n5XP1fmwvTixfoGGlo/+hrGZGp7X6EL1MuGiSD2QLinrG83/NYvoMehSxiH3YnOhuY6uEA5
	BYrYQn8K7715jO9GpHs/n7TFBpMfFo757Njgny3/fvKlueHrrbfUPsJmrRuDgZxWQ8Oym73E09Kpd
	I5QYgjqOzz12E9vOwOfvqufjBO3c0NgOwacVl4KNf3rif9NkdnlOy+WbSqD1B/xerwukwI3t4kPZw
	GF1JmQf5yZTU1eQFOdFyOQBthTl161pyjZjzkOaNkt7sRineYx9YB+aYajQBcfUqGajPqbwOK2OBf
	DyjQbIdiq77IPtBZ1NKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8yf-00000005sYR-3o9Q;
	Mon, 30 Nov 2026 21:32:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8ye-00000005sY9-3ECQ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:32:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2849D4476C
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:31:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E0291F00932
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074318;
	bh=Ni4U9D2h06009w7dBZMvymCu8ZhkN5bVuJQ4k8Xh5b4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LC/ghAORHprQnqC9Lp3QlwFQFtQhUBFtGM3AjDm2AOd48/rCni1cDWr0dTCIzxo2U
	 6yX2jSInwQ5+kTCU1lv/+Fd7tOercG96J8nb68JdwQNPVnlOVlNe18IS6bdO9VhH8F
	 IrOBYbUyiAwbCr85vjL7jtXw8Zvuji0vgmgWNXSdcDFycDDX7cDlHtGXSwnYggEiub
	 a1cVEniFQaLPL1i7LMpsbjpgK00iYorjK9fFRDtSi+zC5E05XXz/q9qsjNuGkQ8r7b
	 +tqnU0Hs5CdBwPywt4ZXE98DdmBi+axj2HWX031uRC+4Da+vviNg3Bz6b7AeWr/MJR
	 3MAV/tWPaDDEA==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5bcdae234ecso6597499e87.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:31:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEXUIbw/KY5UyGnf+CMQ8pKEova8WFPqgYlCnj8W2E+opbTfiVp4vRUQ2v5ATMBgfc2gMv6NApSxwk8lcdNd1yI@lists.infradead.org
X-Gm-Message-State: APuU4Z9zlhgAWppglgDPD1uLi3d9NTOvQANhAclfek4jmFlMru+aN9vB
	iD2UCQP2NHDbgKEcx2/iwKfgvIuhD6sPCfRYiyXouDGsSo9y4bQRrTOqVKdXCiiJVtS6ZySHn1t
	DEzBP+DHKSlHZv1UoltICD9m8uAyQOms=
X-Received: by 2002:a05:6512:308e:b0:5bf:a2c9:97e7 with SMTP id
 2adb3069b0e04-5c1bc7f3716mr10375384e87.36.1796074317386; Mon, 30 Nov 2026
 13:31:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-b4-imx937-frdm-scmi-pinctrl-v2-1-911487a14300@oss.nxp.com>
In-Reply-To: <20261120-b4-imx937-frdm-scmi-pinctrl-v2-1-911487a14300@oss.nxp.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:31:45 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Y6i5JrbewYhKbr3B_ey-ZHiShL24X8kDW9UbO8yusHw@mail.gmail.com>
X-Gm-Features: Aa3M54pTbm-AdYOBLsZUBieBQlbPLyS7MhJYVDbQW9uYxscphGz5P135fWvHqig
Message-ID: <CAD++jL=Y6i5JrbewYhKbr3B_ey-ZHiShL24X8kDW9UbO8yusHw@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: imx: Use of_device_id match table for per-SoC data
To: joy.zou@oss.nxp.com
Cc: Peng Fan <peng.fan@nxp.com>, Dong Aisheng <aisheng.dong@nxp.com>, 
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>, 
	Ye Li <ye.li@nxp.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, NXP S32 Linux Team <s32@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, linux-gpio@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joy Zou <joy.zou@nxp.com>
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 11:46=E2=80=AFAM <joy.zou@oss.nxp.com> wrote:

> From: Peng Fan <peng.fan@nxp.com>
>
> Replace the hardcoded of_machine_is_compatible() if-else chain and the
> static string allowlist with a proper of_device_id match table carrying
> per-SoC data via the .data field.
>
> This eliminates the static local variable anti-pattern for daisy_off
> (lazy-initialized, shared across instances) and adopts the idiomatic
> kernel of_machine_get_match_data() APIs.
>
> A new pinctrl_scmi_imx_data struct captures the daisy register offset
> for future extensibility when new SoCs may not use register-offset based
> daisy configuration.
>
> No functional changes.
>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> Signed-off-by: Joy Zou <joy.zou@nxp.com>

Patch applied, thanks Joy/Peng!

Yours,
Linus Walleij

