Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A1E606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=szjroxqN;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=8bB3vqTV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RboKr4qlYqyKAyaCy5gboMybr92fyesD9GCzwCIzAsU=; b=szjroxqNk1o/n0
	Rp6dnv6yaZb840bpnX68uP0SfvSljGlLeD7hUYw1MT2XKJMRwi+c245+JZUPGVEtDr0FkAjZH/F3H
	XIVVmnfGwiXT4tcKb2i1EzmbRu4OgZn9A+q/ORE+aZCS7n8MOj1Uz30sXgqvGdAcAbuN2cUw4Ba2w
	JcUC/Ts3YQ1pkBBhJPkSOCLa2RF7ZUSxfBL0HzGGFfYGvjEXGitFIG0f87Gn5CbQeVSF2+Lpwjq/J
	tczFvXDOxAbyl6bb3cdQO9vA5hxsHSpoafjEsXH5tPT/O0xNwenAczeCvkVKMlzDvD3O21punsaq1
	8dcRqGfiZFZTf0J2g/0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Cs-0000000F1rm-3K8l;
	Thu, 03 Dec 2026 14:54:47 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Cp-0000000F1q9-3MVS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:54:45 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c521de65d01so372750966b.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 06:54:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796309682; cv=none;
        d=google.com; s=arc-20260327;
        b=J/D8iVKvaIEpAolbesa6N0e9ZGDd5SEPret9UASeguB7GBxnJoVePGgEWL9NolMd9o
         sRGNzbsmkD13M+oXriqilNLkoskxNpzLviNrJtBFSSyGZIGbSPIys8F1T+nMXJX2OAr1
         gPosUynqm8SsVPE2Rl558/4pATk9cD2tmOYNAxQv7cJopuB2rvsNoHSqhMWvAiKD4sKs
         dN52CIO1JE0gT2bV5ikQb986F7mOKe9dqMReHlitksXgk4uR3O0yH88ULBT+y9pAg+GD
         51FvQOZjUgCrYvzitgVSSW2prrdEgoefdu/kE356pNr/nIY/G9Gr5is206gO95oELOPa
         CXRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RboKr4qlYqyKAyaCy5gboMybr92fyesD9GCzwCIzAsU=;
        fh=6IHzbp/c/ZTgY1nCtyJGojNXW8a/9MBtmF9uU91BkVg=;
        b=MtPqwqdvWiNwyNWr5fnuEZBYstCS11YZtDkOxeCkwEkT2N3z6acOGHf/HryJU5LdCl
         ehH1+dGLkyrDSLvEX+9kvuPfYFq9pOXzI2MLaqgoJSCKYngRK0ENaDm6WRqXOKpQIhlI
         HMI8zCG9JwFxPrLSkGjmmpOQeKNd2VKVQBICjgg+1rGA9NwatpqNA11bEAsgBoW9XLs1
         DZ8NQEsH18HzyRUkU+SVMHRwYTob2wiqaG0u/NCjofmR53gq7IhDAZQxkJXPhdzuY4vG
         Q3RMPwmHNzpCeH4s2v3nICcy5fcBJOLONwHi4lKATzHcvtQ76BuOYR6kM7hHfAr73rG6
         7+zQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796309682; x=1796914482; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RboKr4qlYqyKAyaCy5gboMybr92fyesD9GCzwCIzAsU=;
        b=8bB3vqTVDFcBMRdpURV9DssxujPl6o1Tm7QJfYLr5deguzCaKTj3HzgJJnH/qpaWHH
         t4qHd3LEzVQfgFthe1H1qTnVNGZK0Z8bduIVZSK1W9hrD5K0cFkjrl0b9p0xXWWU9j1j
         la5ivRifCpEgCjtU7ctfYjgvb68tF58QtrGbiCn4+WI4s4jWHfGIVU96xLRKW83oVwIF
         FFX92H+qW8O/AYGVvlQm1IXEMpdFTpbCEtxUiEO1tKMGbJu++kmYOd/G5KUtK7klbRWV
         ilR7R9oEuHC9nC2fcX2ASTZF1Tu6+yMbK5FnObn74M+kA9AIA7MA/HBhUl+uA0kSlInH
         jSDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309682; x=1796914482;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RboKr4qlYqyKAyaCy5gboMybr92fyesD9GCzwCIzAsU=;
        b=vUIDGwjQbv+k3+ARF+xhvBQKRXeqBVeDTcxSHgn5sIcfmCVyqMJdWWd6RygHYIeH0X
         lgHINRPGvx3ulA8IttPvaFg+SF4oY1oxOR0Os5BrYei8G+szK7LLOKVfh1aaAz4okYXk
         bMlnzlxfvtP7W0r0mA3WmhJ8iO7+x/50f0MwBKLy9bicx/WfIksiqfibHt6kYVpqpE/5
         ay/MDRRE/OCD3RIDYZpKlSL0+fwwDpudtGccFoITI2S+d5nZJCR2uK2q9BzZTPR9UjyS
         PbW7ng9a0kAZkPPPdQ2WOpaouJ1ITy3PC/kILeiPaAfF4EDiB6T05OplTquVPLTq1Y96
         c0Xg==
X-Forwarded-Encrypted: i=1; AL+hErH51Z24RQOf7xbrYestrnCuS7fRUGDN0D3GnSaTNwX4MJcyMd5ZBRX1wPCd7nv03UgW6hwmMRUKFmJcR/WAIPHO@lists.infradead.org
X-Gm-Message-State: APuU4Z98jJba1kB4kDcZWzSw9FMITNECG5/cVp3DyIY6coXJ/IoqY5uI
	AxLDdpj2zB5pWjR6RGsyWzkmUsSWaJHVQsX9bVU9v2Dg0ldotdl7FeIdXg/hG85Ar2zdzU8Uey/
	MYdtx/exxEPZjo0XbzBpAFQ/Gc0vEXvkVlYVPZXbrMw==
X-Gm-Gg: AZFdTZeKyRNyPm401HmDgWNa9I10ie90o6c3ka4s5QpzP+3KI7MWpi/cPyufy57uuGm
	yjK8zwvfGPTMtLrV4mDQHCJ52yv2kuq5y+wtwp0WEhyazOp/0yQHq2wC2X0cWkdaas2PtMMUXBP
	111jadUD5ZZZCl6x7ixEe+6hP9+3FmRzAd5yS71ckKcPE9zYVBEFgpYx/w1mRI1NOh1MAQvhzeX
	0Q717hMPlFmVvMxvB4YKMcZn0vcO0MSxnXgjw1ZM8CmhwYrh9xlISy7QlRsezKh3x/Mg89R3JPA
	u2sZvxVd3qCRNCEX5VLC+UcA6eU4P8MI0NHK8bRfUyL3X/4tqZ0Dr+ZMcTAOSsa1g9jIaXwoGP4
	SUzcc8RjuPNy+aUsk4RS/yzJDOUW1D7wIiWgyjG0ApWbVBxBvgbLdAgsEjr31Dvzwj/R73g==
X-Received: by 2002:a17:906:9fcd:b0:c52:5426:7efc with SMTP id
 a640c23a62f3a-c52542680c8mr49913466b.10.1796309667929; Thu, 03 Dec 2026
 06:54:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-rk3576-phys-v1-0-6382cd14e3dc@flipper.net>
 <179563805247.3885553.6358930861216631692.b4-ty@b4> <CAKTNdwFrQErYOgG9gnCc3g6JOGoimKa2AOKMs3LAcBVYuDuE0w@mail.gmail.com>
 <Cu3H0uEZRa63R-pg_rJRCw@sntech.de>
In-Reply-To: <Cu3H0uEZRa63R-pg_rJRCw@sntech.de>
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 3 Dec 2026 18:54:17 +0400
X-Gm-Features: Aa3M54oSJgRjZ2RMesD3iHfPXQVBZcqU-F017iMsNJOiUrzH56mlcpqoJxpdcC0
Message-ID: <CAKTNdwG470DfHBHOxsDs=dtoYT6_DHCEnYLuq9s1PmHn5mOKiw@mail.gmail.com>
Subject: Re: [PATCH 0/7] arm64: dts: rockchip: Updates to RGMII PHYs on Sige5
 and NanoPi M5
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, John Clark <inindev@gmail.com>, 
	Detlev Casanova <detlev.casanova@collabora.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_065443_857807_8428DFBA 
X-CRM114-Status: GOOD (  18.44  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heiko,

On Thu, Nov 26, 2026 at 2:08=E2=80=AFAM Heiko St=C3=BCbner <heiko@sntech.de=
> wrote:
>
> Hey Alexey,
>
> Am Mittwoch, 25. November 2026, 22:58:09 Mitteleurop=C3=A4ische Normalzei=
t schrieb Alexey Charkov:
> > On Thu, Nov 26, 2026 at 12:21=E2=80=AFAM Heiko Stuebner <heiko@sntech.d=
e> wrote:
> > >
> > >
> > > On Fri, 20 Nov 2026 14:48:08 +0400, Alexey Charkov wrote:
> > > > Both ArmSoM Sige5 and NanoPi M5 boards use the same Realtek RGMII P=
HYs
> > > > which currently share an issue preventing them from enumeration unl=
ess an
> > > > earlier boot stage left them out of reset: at power-on, their reset=
 lines
> > > > are asserted, so they cannot answer an MDIO probe. Until they answe=
r, the
> > > > OS cannot look up the ID to match a driver. And until the OS has a =
driver,
> > > > nothing releases their reset line.
> > > >
> > > > [...]
> > >
> > > Applied, thanks!
> > >
> > > [1/7] arm64: dts: rockchip: Describe NanoPi M5 Ethernet PHYs by their=
 ID
> > >       commit: 693e0c4f00389a097d710577ed5c24c4ac3f75a7
> > > [2/7] arm64: dts: rockchip: Describe Sige5 Ethernet PHYs by their ID
> > >       commit: 5d839ad9553f90c727157c45471a911f64cd067a
> > > [3/7] arm64: dts: rockchip: Drop NanoPi M5 PHY reference clocks
> > >       commit: 9c83b53e6c858a9a8f00ca82ecd1f46d2d723b70
> > > [4/7] arm64: dts: rockchip: Enable ALDPS on NanoPi M5 Ethernet PHYs
> > >       commit: 620ad5b09bec5abd83d35bf23c1af1fb68eed80b
> > > [5/7] arm64: dts: rockchip: Enable ALDPS on Sige5 Ethernet PHYs
> > >       commit: e48f1d304f7b69b47c6f98b701aa6f8c84ffbb9a
> > > [6/7] arm64: dts: rockchip: Shorten NanoPi M5 Ethernet PHY reset to d=
atasheet timing
> > >       commit: 5efab9e7c28448f6035e7216255f7b76b28ff97b
> > > [7/7] arm64: dts: rockchip: Shorten Sige5 Ethernet PHY reset to datas=
heet timing
> > >       commit: a2a390e7fa9e73ff07d2a9fc002114e299483202
> >
> > Would you mind dropping the last two patches here? Sashiko pointed out
> > that a later revision of the datasheet prescribes longer reset timings
> > vs. those in the revision I had, and with those in mind it's not worth
> > the churn.
> >
> > The rest should be fine.
>
> I've now dropped
> a2a390e7fa9e arm64: dts: rockchip: Shorten Sige5 Ethernet PHY reset to da=
tasheet timing
> 5efab9e7c284 arm64: dts: rockchip: Shorten NanoPi M5 Ethernet PHY reset t=
o datasheet timing
>
> force-pushed the branch and re-created my for-next branch, so they
> should be gone now :-)

Sorry for the back and forth here. I've just run into a Sige5 board
which carries Motorcomm PHYs instead of Realtek, so patch 2 breaks its
Ethernet connection. It's revision 1.3 and the schematic still names
RTL8211F-CG (like the one I have on my "main" Sige5), but apparently
ArmSoM swaps them randomly.

Could you please drop "[2/7] arm64: dts: rockchip: Describe Sige5
Ethernet PHYs by their ID" and "[5/7] arm64: dts: rockchip: Enable
ALDPS on Sige5 Ethernet PHYs", too?

Best regards,
Alexey

