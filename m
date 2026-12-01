Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D946F606A339
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TlgMki6K;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=FIgNSHfn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ry9FMVKInZ5jUquUUryKAZe4JAALmRbwnVLQ6cz/Z04=; b=TlgMki6KWVFWXt3rxM6ZKjIx7j
	ZsmplM4m322UmWufvDUpUBauBMwtTJ4WSz3RMj6WiP3Wa36WtNxYZZW4CU+huGwcvubp4So3RPVAl
	lhiZtDmUMtDFySYQScqBqBKuI12uIwqFOJgAA7wD1kZ8t/dby/3/e1n3quLimkAOMy8bBHrag4OKG
	UQYWwaaYFqPspvE8cxixHkTRfrJ9g10k+eH8K4DJya/GlB4uTN2nsvO+jMNmRtJNL5L3eDXUPUo2t
	DtCbXldFVmONKXuE7fPTSI2A27RDtrDtJuBFdIsmIxgq3jbjXlb/nabxrJLCbN/ScOchnMClcqr6c
	yodPkXwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKUV-00000007G64-2wlW;
	Tue, 01 Dec 2026 09:49:39 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKUT-00000007G51-2e4i;
	Tue, 01 Dec 2026 09:49:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=ry9FMVKInZ5jUquUUryKAZe4JAALmRbwnVLQ6cz/Z04=; b=FIgNSHfnBq4HO8AFPdKVp9suDo
	1lJinyabMnTbbXPI53M6KZv9mOc+MCwxv/4EfgDEeAdD14pr50b++EIo2M4xV0EGQDbly4TuDWXIP
	KQesS4utYolILcHur25KCZjBbK1G8XCqsqNmoPrjCKchGyr7OAkRI8O4g1pgWXDWef1syEQUmlqjP
	knCrtW302LoCKu6Wx3rxvGB5+Fk/Z5CsCM9xfEPIx9WgPHW5TTs/QZVsJ4HR+NYTxuz59KOZBCBNf
	uYRlnNOPPZ03vEJHYakQJv/gGOMIZ2Dacw3vUYIfWaM2gt3x7QMLVCtnapG1cYlLOXNKUVy6zBplq
	NdGieFog==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Tobias Merkens <tobias@merkens.bayern>
Cc: linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-mmc@vger.kernel.org, Tobias Merkens <tobias@merkens.bayern>
Subject: Re: [PATCH 1/1] arm64: dts: rockchip: Wait after SD card power-off on NanoPi
 R2S
Date: Tue, 01 Dec 2026 10:49:34 +0100
Message-ID: <y4l6ZwP_SdyhgbQK0CfbMQ@sntech.de>
In-Reply-To: <010201a22d909746-21eeb94f-7a0a-408b-8c55-24572d7a64ea-000000@eu-west-1.amazonses.com>
References: <20261130174550.2304-1-tobias@merkens.bayern>
 <010201a22d909746-21eeb94f-7a0a-408b-8c55-24572d7a64ea-000000@eu-west-1.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_014937_666019_65EAE0E6 
X-CRM114-Status: GOOD (  22.34  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tobias,

Am Montag, 30. November 2026, 18:46:20 Mitteleurop=C3=A4ische Normalzeit sc=
hrieb Tobias Merkens:
> On a NanoPi R2S with a UHS-I SD card in SDR104 mode, the board hangs
> after a reboot until the power is removed. After the reboot only the SYS
> LED lights up, and the board does not answer on the network.
>=20
> The cause is not confirmed, but the likely explanation is that the card
> is still in 1.8V signalling when the SoC is reset. The boot ROM and
> U-Boot then cannot read the card, because they communicate with it at
> 3.3V.
>=20
> Commit 3c6f98b6e64e ("mmc: core: Add power-off-delay-us support") makes
> the delay after switching off the card supply configurable, and its
> default is 1 ms. Set the delay to 10 ms so that the card has time to
> discharge before the SoC is reset. This keeps the UHS modes of the card
> enabled.
>=20
> On one board with one card, every reboot hangs with the default delay,
> but every tested reboot succeeds with a delay of 1.5 ms or longer. The
> 10 ms is about seven times the shortest setting that worked.
>=20
> The devicetree change and this changelog were written with an AI
> assistant (Claude, claude-sonnet-5-5). The submitter reviewed both.
>=20
> Signed-off-by: Tobias Merkens <tobias@merkens.bayern>

=46or that bit of changeset, this commit message is way too long.
Please try to write this yourself - way much shorter.

Also your mailer mangles message-ids, breaking threading and one-patch
messages don't need a cover-letter.

> ---
>  arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi b/arch/a=
rm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
> index 308e526..cc53a3f 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
> @@ -27,3 +27,7 @@
>  		};
>  	};
>  };
> +
> +&sdmmc {
> +	power-off-delay-us =3D <10000>;
> +};
>=20

if this is needed to discharge cards to survive reboots, somehow part of
me things if that is more a property for the rk3328.dtsi, instead of later
having dozens of of patches for each board, after more people actually
discover the issue and possible fix.

Afterall most boards follow the reference design and 10ms on reboot
(probably) don't really matter that much.


Heiko



