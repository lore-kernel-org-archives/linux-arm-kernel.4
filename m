Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5345B606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 23:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dl6TuEeN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6nypmdh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=esKJDKFXnb9aM1qcITHRV7qrENCHYQh/f4Il7/mnjsY=; b=Dl6TuEeNbmrqBS
	nHwXjx/T9zxKJnhRdlqExPKB/b6vRde4fR59memasVTyzoAhDtBzsMBYVd9zseZa0kVnE5wihut6x
	yRANZPqYMdfd4Oi0MxmkE/12NtvoF/uh6kYLNYo1XZMS7HQtaBgcA0GbmiKCODCqI14WlL/BEOC07
	qJCuW98++mzZvQwbyeO6v8/vXpyfls/LJ75QVK5uC1qmzJzmn5Pt8Fb1bVtFKCg5/CNLCLPwOSBCG
	AraVgyx+oySQZAZHRnJSD56kxOF6nD54tTzbyJeYpJue8SKkt2TBJz4YrcB+mncCm8Zd/UBTTLHxK
	h/NvRUqAUKHIIE1D0okg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbn88-0000000Gom9-1i3C;
	Thu, 10 Dec 2026 23:00:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbn87-0000000Golw-0Flo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 23:00:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE9844079A
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:00:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1B4C1F0092B
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943650;
	bh=esKJDKFXnb9aM1qcITHRV7qrENCHYQh/f4Il7/mnjsY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W6nypmdhy9rPSeTf+v7fVW2Sh5iFHYq/spQoiByfduVgWtZ4ySOyEM8liDRNAeBL0
	 05mOLgdXyTcvm4ekhp8k8kEZnWxc4SR7b6XVEAaVFwHj1rxHX3HJHJYf7xy/CiiDgz
	 H5l//nfU59W/qg5p2aEFGLQCvMSORliL7hUDrQ0fRWL/8njnqWmHdmAR3mlPdIhFF8
	 DFLPfkggUuj6XKG4RWCGFXrEREaWYscZyEQ3aayCr9jE7iOAwhDq908G+zrPqQ91Fz
	 Hdszk2gAg/O8C730rqOsaCDAAgGbHH8g03cRBFAaU6eQp/XbKAF9VziqNWO1N6AO4T
	 I/73O/Eg4F01A==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so11606e87.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:00:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFZhneTWDx7Iu0u5P77Zf3V8vIxIXiyzGVNuDJ2y0VaheBjHbTJ7lr5bx3vF6SR+nZRc8RyK8JrcKzvbXaLwCNt@lists.infradead.org
X-Gm-Message-State: AB4q+uG55e9XUXo+i2P9t5ME9UR6CM+owCLcl8ZWJlfmB4jYeKTEcrkT
	JZ/wsz/stkoHDwmOyrCprb8k+xaSD87Zcjb3MK+wkP4D4CoTfqZFS6X80J3uV1dc/1Av7/1tIVD
	ikkHdFEhInE57Uup5YO1eLQCIGPMqALE=
X-Received: by 2002:a05:6512:3f1f:b0:5c3:2502:b504 with SMTP id
 2adb3069b0e04-5c506d15ca2mr27187e87.9.1796943649565; Thu, 10 Dec 2026
 15:00:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com> <20261209-stm32mp21-sdmmc-remap-v2-4-590a8679074c@foss.st.com>
In-Reply-To: <20261209-stm32mp21-sdmmc-remap-v2-4-590a8679074c@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 00:00:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLk7LFEqnoUaYwv26kq8MhjUt=zzwvcL8tdSbzU9KZsOhQ@mail.gmail.com>
X-Gm-Features: Aa3M54op5NCizewZsruI7ZBT3r1tFMNfgNOos3i4eUkcPHxpfhZGSr0O04c25sc
Message-ID: <CAD++jLk7LFEqnoUaYwv26kq8MhjUt=zzwvcL8tdSbzU9KZsOhQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/6] mmc: mmci: allow variant init to return an error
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

On Wed, Dec 9, 2026 at 5:42=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> The variant init callback can't report any error, so a variant has no way
> to abort the probe when a resource it can't work without is missing.
>
> Make it return an error code, and abort the probe when it fails. All the
> variant init functions return 0 for now, so no functional change.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

