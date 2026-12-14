Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01ACD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 21:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ayy6TK3I;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gz5opTUo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=; b=Ayy6TK3IetrATm
	r9en7BGFsDX1p930hvfeEswBVkchGq+WJFMNdJ9yKtQ06+cvM8nc3DjjjEX1Nqih3Q5ji9lJFP/O7
	I4ylHMpCGX4CViuBeX1T5KfK8yKv/JhdUUSkGWAjAHq9ZJUuq5h6oo4DRnDr0qT2HO/YqlcON29Bc
	pxxn9swPFGJgs2LkYzJ0WtToZdwakNGYq+KGZQ4VPtVx+Yaqd4XqGLss60f77Tb4nQamjSJx8O5Xo
	WoPBvQ/u0Sjn/5fK3orH6MLnTT2L6mrwp6mMV89xAUbldZVCCBDXtTerhUkOYFXJqKK3f/BQXRRm5
	VLQ2EqhNPDA4s/qs1+8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDXr-00000008y0f-2l9a;
	Mon, 14 Dec 2026 21:25:19 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDXo-00000008xzz-2I6M
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 21:25:17 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-386bd881d39so8277001eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 13:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283515; x=1797888315; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=;
        b=Gz5opTUoeHO982kxMVrqo4VHWCaPKFAcLtBBNwbNM1bC/OUKukAJXDHrdlrPvZcxd8
         65or911g3SK07WCnb+GGlpBWlOVBhhaZQhRM3qzlRW66eqxWbh5sHvcwxjGp/NXLJCaL
         h7mYgNmsQ8228dcdN67ORjeY8rqjYuaVE41k5R4/R0ku6xuWHbUK9w3GETohqPZW4JvO
         31oV2JQ1EZXN5JuqX2z4iaSznRdNBvo+NDAKED38miqr3C/+eCSqfuSn2kHPssNAuzpo
         li/uG5XDcXdGjN90OnDk26A+mtsg9o7PIxDk3UfTqpYpRFm3bS192SbIwcu4RSiP+wVm
         RlIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283515; x=1797888315;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=;
        b=pWzAPsVFf2DDP7izQ3NQuUS/gg6e6aWWwgbanDp6SZ99JHGD3UBcCLtt3eUJ+sW1Mi
         GSRNxG9VaFy6oG5MiWVPcm9dm52Kbd6lO0d9oz3YW2qs3yeMVX3MjzmBMJWShaTp1yxH
         JhA5+UeKd6jvp2lrAg/ra8vBzQz2HmmmWrnFWObCK5njrrtQgPgdz6TzXa8PfbkK4+Dt
         UnJnwOQpNIJHjsmUHs7BZeSgI3oKAVzixL/Sv8A8OfZbEP6Y3MRHAHqoIZwwjc//VQ2n
         r6yPkoXvd2Gm/D8B0OuzNqO+iMxWickY5/J7uuY1FvpnOLW4Nj4gjvqrllcfSB89XtQw
         AW6w==
X-Forwarded-Encrypted: i=1; AL+hErGSy+EYEAtELpWtMh7kKL2TH4pz+iwthwY1quXUgWKyvQbfyeiVVyJ8ZQDedu3i6vrOFYSQ6JcZqeS1cdFT4BOW@lists.infradead.org
X-Gm-Message-State: AB4q+uFlq9UIxJLCUEUylaIuppLN93t/dSvCwFB4/gv1n/1koc+FauD+
	tlz1yhVzhvt+tLoUlwzDL9pmzkgPnCBPpLzV/UDlkY2mSeG78dfWl7M8
X-Gm-Gg: AZFdTZcNQ7Y/CnlTJdUVv/1euWr1Re0NrvRgcPrfHbItd0RCDm4lqx6xcLcNXX934uj
	pnrMWrGYElDzX2fwddzhQmn1Q9CYx516/ncXJpmMx0jGj9qL+kdbBufuiKKaIlSojf/1oIv69Cv
	t4R+g2+fdb4Hb0KuYldVsW9G8dh9+6ybW62FIyE4jLkgHukx4xPd5elu4SPjPx9h3FV2TCYG1nD
	h9u+78YobXp6JZlzdgbyrUyBIH7dTgTQhU07LEWCWLlgjvLAZqMBkuLO4+uwlIlyIH1O7edtZB6
	AEXKJnyAHTLkaO6RNLfOLIbTahkQGsvTI9T5lbbZhjquL5OaMUVz7jRwL6morH56y6AEsuJ6pFi
	DzamFFmrj6Hr5e5LZKRCEyVu8Q9a0cRDAQtAqY8itjMhjZWRcr41G90KMQ81dRLx6VxgWHeF1/X
	10gJ4QUTDZ5rN/P//zOThD2q6mJVUTA6o9b/vYeAKe1qMC9AQbHdDwjtKpnHxlq9W64LI1Gpu5/
	zrfIit+JSLdWRPgwzANN6oTJ8JklvqnvSWEFzYUAeMec7FEWiSI0+/3307eiNR8pwH9k3S3PBrg
	p23qo2HHY/xrXJHFhMe5OyDfroQq1cXjkyltPY7475RoA4EUeCAIReaV9TXzY74WEXYMQscegZY
	1ATSYOta5Br4wC6H7p8q0SA==
X-Received: by 2002:a05:7301:619c:10b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a3dcd17d2mr440232eec.31.1797283515032;
        Mon, 14 Dec 2026 13:25:15 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm30827605eec.28.2026.12.14.13.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:25:14 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/8] Add Allwinner A733 USB 2.0 host support
Date: Mon, 14 Dec 2026 18:25:13 -0300
Message-ID: <20261214212513.6929-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261213013127.3204917-1-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_132516_592381_F8DD3BF5 
X-CRM114-Status: GOOD (  11.25  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 12:31:19 +1100, Alastair D'Silva wrote:
> This series adds USB 2.0 host support (EHCI and OHCI) for the Allwinner
> A733 (sun60i-a733) SoC and enables USB1 on the Xunlong OrangePi 4 Pro
> and Radxa Cubie A7A, A7S, and A7Z.

I booted patches 1-4 and 6 on a Radxa Cubie A7A (V1.10), on top of
v7.4-rc6 + sunxi/for-next (c9700803) + Vinicius' sun4i-usb v4 and the
other A733 series this needs.

- A USB 2.0 flash drive in the lower USB-A port enumerates on ehci1 at
  480M, with no enumeration errors on ehci1/ohci1 and no
  clk_ignore_unused, on 3 warm boots.
- 150 ehci1/ohci1 unbind/rebind cycles: the drive came back at 480M
  every time.
- With ehci1 and ohci1 unbound, mbus-msi-lite2 drops to an enable count
  of 0 and usb1-vbus is disabled (PL2 reads low); both come back on
  rebind. So the host controllers do hold the clock, and 6/8 switches
  the port's VBUS.
- PL2 for the lower port matches the board schematic (V1.10, page 14:
  USB0-DRVVBUS -> SGM2576 -> VBUS of the lower USB-A port, whose USB 2.0
  pair is USB1).

Not tested: cold boots, a full/low-speed device on ohci1, and the
A7S/A7Z/OrangePi patches.

For patches 1-4 and 6:
Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7A

