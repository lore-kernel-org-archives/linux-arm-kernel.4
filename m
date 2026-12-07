Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EE8606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KRCGnRbW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJ7SJaD5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9/7+n2rDHkLXIQNas5fx0jIeBN+qiUtU5DO0falv8CU=; b=KRCGnRbW1GNO+O
	TMzDms8HIr6tks7uRQOjpubvlmTmdBBODE7V4agWWnnaVo17y5CBNKGQ/5Rc8ieC3Byk1arYA4Vnp
	SAg1GCTBQdxy+pOi9ckrJzgB4wRgvuMK2ahIPlxWh6+kbADBIf5BR4BKJGjHrZMu0pmdFS6/sU8Bk
	LpFcXL05OHPjGSTn00kGMsV6p39qjontLSZaHs1aWW0UuZkqTTzsbQTfZuEVEV32ToPmh8lFQfiBP
	eCPc727ZihqfyXJ/IsKJdJAlqoKqYuUoZuqItLgs6CVKeU2kNRNIukMhSspCktSt5xMtJLF26hUAW
	D2x4vuZI7bfoDltb+EeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacpR-00000006kpv-3dP1;
	Mon, 07 Dec 2026 17:48:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacpJ-00000006knI-3ogq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:48:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 036D361135
	for <linux-arm-kernel@lists.infradead.org>; Mon,  7 Dec 2026 17:48:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A60D81F00A12
	for <linux-arm-kernel@lists.infradead.org>; Mon,  7 Dec 2026 17:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665716;
	bh=9/7+n2rDHkLXIQNas5fx0jIeBN+qiUtU5DO0falv8CU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OJ7SJaD5EC3myAfl2INCxe1+6X/FO4h0UzKcdvqmtWwsFbRvV+Fljo8/7wx/SHNIF
	 yWjmJOa3d47a/45bkndIwNIw61M6k1tFL8eiyln+8HfDgTaiB0VVA4sSMgvF+6YF69
	 mc8uDFbZXyLuEaLLxqDTOHM5SHVrdqc87oKpzdbjceZ/uOTX/07RtcCphYYDLfCkbZ
	 jbAZWo676ynKE5f+UxuTD0LLFcKmCLpmN6dthZL4seoQbNcqas2jZ+GwBEyHDBH16l
	 5vshsw80oMTTOkB7V94tFmT0tA6SoET2s0K2Wj/isnFHNw1GywmCm7gfVQwzZ2DyYb
	 B0bdJaFzpKpuw==
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so4431603a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:48:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFOVnbU0mKibbdpX6H09pzyCtBi+XKz9+fQ2Or6hRRZvz88/tSde8Ie2SZKmCoIHcgFicTa01M0USiMrVHzNLh5@lists.infradead.org
X-Gm-Message-State: AB4q+uExA5uRWz+u+/qyUmeyhQsIEKebCUQBFyj3l62S06qAYsNtrNTa
	G4ToENa7NeE1ZlIR8DoeNwtqkzC7vZuuvgPK0pZ9OuZx3PGywOzvdhFbIJDmNCiC5s2rGOv/hNG
	+iTGRlDuOIB48Ulhaj2fV0IXBa1PyKA==
X-Received: by 2002:a05:6402:4593:b0:6ba:a79a:348 with SMTP id
 4fb4d7f45d1cf-6bcc213f1bemr5938573a12.28.1796665715288; Mon, 07 Dec 2026
 09:48:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com> <179633215469.35928.14067100508861678749.b4-ty@b4>
In-Reply-To: <179633215469.35928.14067100508861678749.b4-ty@b4>
From: Rob Herring <robh@kernel.org>
Date: Mon, 7 Dec 2026 11:48:24 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+P0bvckEWCTXbKmPw4gokOJQHm_OG0wiLzTGS_ChC8vA@mail.gmail.com>
X-Gm-Features: Aa3M54pWV1tiC2UEo3wc_JtxQ6Wzc6xlWk95bpQUXP5FET0abpI3DNzOM1eQz0E
Message-ID: <CAL_Jsq+P0bvckEWCTXbKmPw4gokOJQHm_OG0wiLzTGS_ChC8vA@mail.gmail.com>
Subject: Re: (subset) [PATCH 0/4] arm64: dts: apple: t8122: Add SMC and NUB
 SPMI device tree nodes
To: Sven Peter <sven@kernel.org>
Cc: Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>, Lee Jones <lee@kernel.org>, 
	Michael Reeves <michael.reeves077@gmail.com>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 3:10=E2=80=AFPM Sven Peter <sven@kernel.org> wrote:
>
> On Sat, 21 Nov 2026 08:34:14 +0000, Michael Reeves wrote:
> > This series adds the System Management Controller and its NUB SPMI
> > bindings and device tree nodes for the Apple M3 (T8122) SoC.
> >
> > The SMC node includes its ASC mailbox, GPIO, hwmon, reboot, and RTC
> > child nodes.
> >
> > It is based off apple-soc/dt-7.5.
> >
> > [...]
>
> Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks=
!
>
> [3/4] arm64: dts: apple: t8122: Add NUB SPMI controller and PMIC
>       https://github.com/AsahiLinux/linux/commit/ab8224429ddd
> [4/4] arm64: dts: apple: t8122: Add SMC and its mailbox
>       https://github.com/AsahiLinux/linux/commit/ffbcfb46cc0e

Are you going to pick up the SPMI binding change too? Now getting
warnings in next.

Rob

