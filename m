Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2306606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nx5BcK5p;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLtqAbp7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g4zcaKmicO7EkAoTlajFaGCSiZklBQn9lahJC98/yc4=; b=nx5BcK5pT2WiSv
	3AZ15GKrsDergpa/Kmj6qTGgTDONLq4rCTixKPfDts91J4mW+uZVPVss1WWwW/UG0ntsVtj1ZmK/8
	BTqFhbU5lyta0z0yL+c/sQtvgD+Zj1KeoPuxM0Kk2IIsMUQqMfDxOTNYa/e8HEVmYj1JL3hT9lESk
	VAWT+OZg+dS5LWyVOU4F6Y/tcXdPzvtfXCWMjJH4cuA71iAYNWeKkJKSsHfx4f/AenQeh/4airNZ+
	tabRpevRgIQryKAwwvjJFdvJoi1ALhTCyvGLkW7gICQ7qvlah3ArvYZ2QwrrchbAr+OcC+JaQGkfn
	J+0CvnWyeLzvt+5Uj3Ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdHc-0000000EzfZ-1XJG;
	Thu, 10 Dec 2026 12:30:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdHb-0000000EzfL-0TcW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:29:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 73EB4627D1
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:29:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CD8A1F00A24
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905798;
	bh=g4zcaKmicO7EkAoTlajFaGCSiZklBQn9lahJC98/yc4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CLtqAbp7HxSDLfMdQepW64xdtCf/xOO+uDbohRZkcFpzzk4fzxCgPDCELnnwBiL0d
	 tTR+xmppy7/yJtCTYQePwHH4yIKaZqjqgWSkoiPMKKyCjTcJADBoz5xZ0S75Po3ylz
	 R7RblrsduywVK5a5t52Hbfmf2tm5atuvDOxOFAitXBbx3J1tTUWinCO1g+SojfI5K/
	 ih/dKDijx2qSnNaZTFxfon3UzBJJpG5mYTTC6JDJ51lysOmsPKi+Z4MIn0XvPYEDSW
	 O+Xd2npgKPNVhNKIRDNUHvrm0xPqgjsmHozKj2Dq85t/5QJIcbrBoFWfdEJGFni2Ij
	 NzGMKKrXgS+eg==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so374122e87.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:29:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLKmCvv3n4CAmGmCYISOZB+bnxyYUkEy+o9uCb34VYLEkzjYjc9vqOQuU18QBbPF+0YKOmaoEVCK3aGmW20OYu@lists.infradead.org
X-Gm-Message-State: AB4q+uFzcGqIM9b+2de+GQia36cwIEWE5N+SB0VMpJnKj0LmjP9ZvcPy
	fJro1DD1wMC8YUS1C/1zwXh6tw0WIqYMKI01DP90+B1m5nCIoX2oACeCqE27o/cwtnqJ7HN/z+B
	93QMSdMROhiDcR7f0a14keBNoNIdnvNE=
X-Received: by 2002:a05:6512:b9b:b0:5c3:80c9:2b91 with SMTP id
 2adb3069b0e04-5c3b4bfc43cmr1637578e87.54.1796905796754; Thu, 10 Dec 2026
 04:29:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <179683320689.90236.9542022765678895560.b4-ty@b4> <20261209162359.GP12361@kernel.org>
In-Reply-To: <20261209162359.GP12361@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:29:43 +0100
X-Gmail-Original-Message-ID: <CAD++jLn+Zhm_7ujwuraFkKNjYDf4KUfm=xYY87zhv-09at1BQQ@mail.gmail.com>
X-Gm-Features: Aa3M54p4Uqhh2dzKSvITJuTwVkAf42dms_B7jy_1-flzKTjuoVCMa9EZoISAA4c
Message-ID: <CAD++jLn+Zhm_7ujwuraFkKNjYDf4KUfm=xYY87zhv-09at1BQQ@mail.gmail.com>
Subject: Re: [PATCH v6 0/6] BCMBCA PMB power, clock, reset and hardware
 monitoring support
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Rafal Milecki <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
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

On Wed, Dec 9, 2026 at 5:24=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> > Applied, thanks!
(...)
> Sent for build testing.  When all is clear, I'll send out the PR.

Thanks a lot Lee, really appreciated!

Yours,
Linus Walleij

