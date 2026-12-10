Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B23606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eZ/lAuHF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhEezv+v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VgIpzMegeSZcTKLSh+NTWGDu4N/5oWIC0J+6EBq5lhY=; b=eZ/lAuHF3Jc4EZ
	IvwAsty4Ge+ZQFNArfyjNihJVooUN5oOXCrWx2aXQdpRPZoFE8Lp6exYV0axQKoj1ZDM+JepEd0J4
	b3FEU/hRQC304cPyuW36JWRW9moflsoTePKKN+DkUYKEXbLUMH1xgqOSESBjy168KEUeaLNqOS6sD
	q0Rw6Nxo0P5oecjsfd2wcX6ZI/pHHDagPW9ri4Ov4vv38l0Utw9jnUvrr9P9eq2U/TM75It8neWQ4
	AhZdjEZgmTTT5ersrJh1DvEUfxRsC2kGHxFJSi/On+JJLHu1kLXwzGqUUb86j/aLyE0EY13K5l2+d
	Avx5S97xHkEtgzOiQPbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl5m-0000000Gang-2aS0;
	Thu, 10 Dec 2026 20:50:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl5k-0000000GanW-2wHn
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:50:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B10E561EF7
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 20:50:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 685111F00A06
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 20:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935815;
	bh=VgIpzMegeSZcTKLSh+NTWGDu4N/5oWIC0J+6EBq5lhY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZhEezv+vZTr8n20rQZOSIPAObZ/lhqsWYO2s+Eo9BbJRtdz12gyHlIfRqGxmq1ovL
	 kzoz340RZhenHgUcA5g7OWq2LQbJno8tChkcTVDlsR+DK3jIq2BAcZCUtplhMTq9xH
	 +dgd0W+GUgnaEjhY0a5BzsjUNUCpHu/8iCQAmYhy16FHFkzelk5veLh4LE/Vv9jcRj
	 BW0IBgm8+lw06BxIrsawYmpIE44dBEZOuEVRhmbXyxndzPyCv3kKHFG7Lg7RzrBr7Z
	 BRYdbRo/PYbfpZNOLzcuFLxtt/zjvwGI3PzY34vBj7fCaLrPFaz1Kk5m/GmqmJx+fy
	 Q6Ml2j1o7e9gQ==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so128198e87.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:50:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHT0mtYn36XFkSL1RIYPbwADJhf2FjLiFvD7+h1xWcaVwqUGhtY2Q3/Rvxeml8Gea3eunzNoMfhK2nlbY+xT+9E@lists.infradead.org
X-Gm-Message-State: AB4q+uGq5MruNAmp9pC57QvWGfmXOrPabIhSaru3DqQi114eIenBV2NH
	ETdlnm08MGAB+nRu8bYQjuwVmK36tLg8YRcB9C73u6tb5mk/MFmQIfmWMA8DVEkIV3VP+ABJ2Wh
	TAcbzpEyOCj8VaHNZQqGhBWQum3TtxVo=
X-Received: by 2002:a05:6512:31c3:b0:5c3:a1b3:ccb with SMTP id
 2adb3069b0e04-5c5055042demr109985e87.15.1796935814164; Thu, 10 Dec 2026
 12:50:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com> <20261210-stm32mp21-sdmmc-remap-v3-1-025f882cf760@foss.st.com>
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-1-025f882cf760@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 21:50:00 +0100
X-Gmail-Original-Message-ID: <CAD++jLn+U18Sh245HgN_rWRjvkLzb1CB14ySBqgV2XCM3wksFQ@mail.gmail.com>
X-Gm-Features: Aa3M54prYZ6EC3FXrEHuvG7ydlWxf4LQELFaeKMwR8F8R2Jz5MHuJBtnVDIyMuY
Message-ID: <CAD++jLn+U18Sh245HgN_rWRjvkLzb1CB14ySBqgV2XCM3wksFQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/7] dt-bindings: mmc: arm,pl18x: Drop the PrimeCell
 reg size requirement
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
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

On Thu, Dec 10, 2026 at 5:42=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> The SDMMC register window on STM32MP2 SoCs is 0x400 bytes long. These
> devices supply arm,primecell-periphid, so the AMBA bus does not need to
> read the PrimeCell ID registers.
>
> Remove the fixed 4 KiB size requirement from the PL18x reg description.
> The ID-register discovery behavior is common to PrimeCell peripherals
> and does not need to be described in this peripheral-specific binding.
> Keep only the MMCI-specific register-window information.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

