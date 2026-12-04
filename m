Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5F2606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 22:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vcap4Sbq;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUWMM1PM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XyoZ1dkjsvwGiYhDVvT+TGgzj6CLOQPmeySwjxd/QeY=; b=Vcap4SbqAuhGkj
	puk20BpVgvMv4+G3+IbYcrN3i+uLNGn+XSYHBeZMl38/x/TXS7Yx6cy9B5ilNuqBY9lL/G2Ftj/aO
	LOINkW+JyrbYLYO4zDMjB4dd/swCjRC6sQOcoErQ0VFreMZkhswWn3O9+QCxlGSi3bSY1mXzYWZKp
	Em6fq0dcBPNjCN/7rZ0D/dOqrcmvoiAoamBwvi0cF8yjUnrsHm3OGraJsVZ9hxNY1TXeapAT3eJqd
	HwKL7njp7sqy/mPiy2z8b3LmUzM1t9avFqYoAIqJfPJzKEi+aKckpJh+NcyN9F0OyL68BwsankAJ5
	3+yTY+fcp4ijoHkSv3ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbG8-00000001bq8-3xuO;
	Fri, 04 Dec 2026 21:56:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbG4-00000001bpp-3fWF
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 21:56:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 403954629F
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 21:56:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21D871F00A14
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 21:56:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796421360;
	bh=XyoZ1dkjsvwGiYhDVvT+TGgzj6CLOQPmeySwjxd/QeY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CUWMM1PMkPseJO++1VafDI1Z3SrO4R5xI+co4J9QlfUH20boyi/MOcnSpPG5a8WmM
	 70UtyHsuAwbMq6VMJyC66EenrGmcrEzj8FcF/uj6+3SUmsROSnCiI/bGydz9TelCls
	 AZ5mq3aF1S6pjC7UsN8logd5mwhAW9GqkTgzSDL29aZzfH62WGTaD2Qw0EghPolK0d
	 +PsAhc5rVmgU7tzVKiQbrtclFRhoNUzSIUfetzNStTME/ldxfyeCxsEerGEn4p32Tm
	 4ywpsxKoqrnJH4pKAJLbOgHPY6s7/z/RqyWJmABHtc6QY6bkHRB35ED6COZByioaT0
	 ClpcvU0ZLQDvQ==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c14f7768acso855159e87.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 13:56:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE6hiPmHIcc/OWnIrRCFR/QbAbMnnGWL4F7XabHC94jP89egAEk2HrxEs7mlN8zBizatJWikBy0YiTbE4JXYpGe@lists.infradead.org
X-Gm-Message-State: APuU4Z/D8uRUkqrHCcjkTEGvZJragXGkOjuNU4xMm+1unJjdpMLTDpOJ
	P6OBXwrcV3WFbt11KtY9dRS1nHZ8VShr68Pns2ElZ/Ny9JhG4OJ40cUCcOLGFuQ9jghH7gVRPTM
	3QhO/A0lsQsbkHcwu/3FvIUfzU982zh0=
X-Received: by 2002:a05:6512:3406:b0:5c1:4e90:27d0 with SMTP id
 2adb3069b0e04-5c3861e5ac9mr939448e87.66.1796421358862; Fri, 04 Dec 2026
 13:55:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com> <20261201-stm32mp21-sdmmc-remap-v1-1-950e0f9abb43@foss.st.com>
In-Reply-To: <20261201-stm32mp21-sdmmc-remap-v1-1-950e0f9abb43@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 4 Dec 2026 22:55:46 +0100
X-Gmail-Original-Message-ID: <CAD++jL=hH1q5jSLHXFCyXzR6A1UQDZOG9OUriH3ZW_m8sW9rOw@mail.gmail.com>
X-Gm-Features: Aa3M54roWhvJCyV-eSyOblAzVA6oE-Uyt6bH5vwyRoliAy94wPt26HotQrS_4rA
Message-ID: <CAD++jL=hH1q5jSLHXFCyXzR6A1UQDZOG9OUriH3ZW_m8sW9rOw@mail.gmail.com>
Subject: Re: [PATCH 1/6] dt-bindings: mmc: arm,pl18x: Relax the reg size when
 the periphid is set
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 5:20=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> The 4KB size of the MMIO memory window is only required for the PrimeCell
> ID registers to be read, so that the device can be discovered. When the
> arm,primecell-periphid property is set, these registers are not read, and
> the window can be smaller, as on STM32MP2 SoCs whose SDMMC window is 0x40=
0
> bytes long.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

OK makes sense.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

