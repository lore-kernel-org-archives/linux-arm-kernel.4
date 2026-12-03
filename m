Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D9F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JMpGrFsV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhDg+jZ/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eTOpInW90+6Mmcq7h7+rOHWziHg0EfxeIGky84iL0pk=; b=JMpGrFsVDscsfc
	/G7MnJoEFa/WTyY6hzApdQFO+2+8hBdpcjSdWL9OsxGGoLJI9XfSHAOVOfoUS7moZER/lwOjULpQR
	EyNUe9uQf3xn5xKdY2hiMzaDJHtBhvmiLHbUU6TCASdGdJdaqTyqdz8wRJBoUuBWm1CnmEX3pTmze
	FGf2nsQgcz47SrUzLWgQol6h50xOC35WgJDkMZ5RFY/GpImOG/e4v7sV4rA2mkx+Z+/iMW/GZmsdt
	DOMA3yqeLBoEGvs1TVoFjgNQG/TBYQFXZodJ15vEsBaePl0vo2FLPTVmAFRh++mGKQdMeJgHQO5xV
	UMWuuMjoZuqo6GG/h8eQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7YH-0000000Esx8-2vy3;
	Thu, 03 Dec 2026 14:12:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7YG-0000000Esw9-2i3p
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:12:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ABA7F6296A
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 14:12:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF21D1F008A0
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 14:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307166;
	bh=eTOpInW90+6Mmcq7h7+rOHWziHg0EfxeIGky84iL0pk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UhDg+jZ/lEuXZIYmmJbqTbfGxy/6k2b4C4NKLccQ/HSlpmE37gvv3+hSIbAMxDlvb
	 sUrx41fxnGZNHnnyw2T1mFhWUGoaMaR4osctT/tVqHrEYZtl+1qKbtUA8ALgoYiA9t
	 e1XFP9RRihzOP5s9OVDG9bZmDbWw4uoTblHyavA7ScHE9n1Q7e038eyNxmtLj1W7Xy
	 hN2tdwI95mm4OD+QFRztlhtT8muHSvR6dQTXjR+Qr1bHGRqBxRTVXjiPoG7Gsb8X8r
	 T5Cl+d6FIOuZbOQe3h4DHmlGqru8kbY0trSBqBzwHpaxOaNg/YpK6sp3eJ7EBxyDLN
	 LqVrnw4ZDpvgQ==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c31cdbeec9so7007001e87.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 06:12:46 -0800 (PST)
X-Gm-Message-State: APuU4Z+CvGMM7e/eiey3MgLrWCFJpnZ9SwsjOHReNwCfFTxb1CnzbY9c
	vHP1KQOr3XNP6dKupANuPdiUjyQXNTCAOT+Nb7enBBts37iqPiwHaSDLuVz2vKqL3Od4chp/3hG
	b29UF0I8QDcSUMhmIN+FhHiPdd9SuzBE=
X-Received: by 2002:a05:6512:4006:b0:5c3:24fb:4fa9 with SMTP id
 2adb3069b0e04-5c324fb5137mr8472890e87.29.1796307165722; Thu, 03 Dec 2026
 06:12:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125222606.1448637-1-elkin@google.com>
In-Reply-To: <20261125222606.1448637-1-elkin@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:12:32 +0100
X-Gmail-Original-Message-ID: <CAD++jLnjoYVRQdiBeV5QF7yvdqiivODMcp+QCVCsBE0sAVNihQ@mail.gmail.com>
X-Gm-Features: Aa3M54rEYhQ6WGWhQNJQv43XiSKm_spvuRL8jedn2VEfmmwyk1MKLLqs_RFPTyU
Message-ID: <CAD++jLnjoYVRQdiBeV5QF7yvdqiivODMcp+QCVCsBE0sAVNihQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: nomadik: validate DT pin config property read
 and range
To: Elkin Cruz <elkin@google.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Elkin,

On Wed, Nov 25, 2026 at 11:27=E2=80=AFPM Elkin Cruz <elkin@google.com> wrot=
e:

> In nmk_pinctrl_dt_get_config(), of_property_read_u32() is only checked
> for (ret !=3D -EINVAL), passing an uninitialized val to
> nmk_dt_pin_config() on other error returns. In addition, val is signed
> and nmk_dt_pin_config() returns 0 even when val is out of bounds for
> nmk_cfg_params[index].choice.
>
> Check (!ret) after of_property_read_u32(), make val unsigned (u32), and
> return -EINVAL when val >=3D nmk_cfg_params[index].size.
>
> Fixes: e32af8894588 ("pinctrl/nomadik: add device tree support")
> Cc: stable@vger.kernel.org

Nah it's not that urgent.

> Signed-off-by: Elkin Cruz <elkin@google.com>

Patch applied as nonurgent fix.

Yours,
Linus Walleij

