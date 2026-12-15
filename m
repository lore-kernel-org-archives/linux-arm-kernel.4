Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6047D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 05:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LAtsq7CF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMJ4dFtS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fhAR7WdwFlZ+WyV/0K7gWoIOT7noXbI47TKeGesHWds=; b=LAtsq7CFvLwg/VQs3wXLWfAwXY
	LZDrAGSWvc2b2W40KouhTFFRiANYBDTCohp6OOJFt6ejKVHGbb/5NCp3E2glJwj09sXiYQaXLsSG2
	I0o0/DKL0wDZ94mIH3CY8jbVMFgzEbnKaX9sXyXqulfz4Mh+rg5xuptdvhyCiXe4fYPvUL2wPwjSe
	Zf0074IPqnOdHDcmrk5NSSQnOB5kRqfvNa58SMD/4f0/C9qggKVKuya8+Jm1ENWzlsRwcdOpXiDIU
	ErPyNSyiiKoU0OV4rUpht3zGtvlCRagqijSxR5jHb8apC+HMXAsR2pL6R1l3NYrAwzsRoBfsNmpsl
	CqBc9TIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKj8-00000009cex-3Em9;
	Tue, 15 Dec 2026 05:05:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKj7-00000009ceO-1V3g
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 05:05:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6C6AE6126A;
	Tue, 15 Dec 2026 05:05:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 624981F00936;
	Tue, 15 Dec 2026 05:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311124;
	bh=fhAR7WdwFlZ+WyV/0K7gWoIOT7noXbI47TKeGesHWds=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AMJ4dFtSMULdhhSg+d5tSzEQaQW+s10ESGCIF+lc4j6n5R23tWlotSyPhhZvebDm3
	 4XwwmBlKByKC/6THRac4iq835Iy81ovWP2m3bO/GVeNkGtPstp4MXUoL/tr7WhGaxs
	 eZ8gp9Qk8ww96Zi9ZnVWOCqhKNY5Vc2vdc5AwDh7PdvwXr37kQnKZ5nzISy2OG6Bft
	 A59EKqJOVIR2SVqs6oIu59OOufy6WniPDYaS+gf3UcejtUNYWInSqhn+enObKFZqdl
	 xiVnFXmJHGhP5PAuqrYD7glzbv2HB584dNzh45dHe0LPtChfaC/UxkjYuqzYYqEnS4
	 T043QIxxacyQw==
Date: Tue, 15 Dec 2026 06:05:20 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Shawn Guo <shawn.guo@linaro.org>, linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux@yoavmoshe.com
Subject: Re: [PATCH v3 3/5] dt-bindings: timer: fsl,imxgpt: allow to use 32K
 clock input
Message-ID: <20261215-inventive-vigilant-dormouse-6f69ef@quoll>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
 <20261209-imx6-idlestop-v3-3-802ae284208c@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209-imx6-idlestop-v3-3-802ae284208c@kemnade.info>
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 09:53:49PM +0100, Andreas Kemnade wrote:
> The clock of the timer can be selected, to allow that to happen, add
> a clock with the name "32k" to give the possibility to alternatively
> wire up a 32K clock.

I do not understand this explanation.

You describe here clock inputs. Device either has given clock input or
not, but it is not a OR choice like same device sometimes has and
sometimes does not have.

Best regards,
Krzysztof


