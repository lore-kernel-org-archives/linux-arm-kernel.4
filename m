Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4BA606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZeBMwvs6;
	dkim=pass (2048-bit key) header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=dkim header.b=ozrs0B/Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:Cc:References
	:Message-Id:Date:Subject:Mime-Version:From:Content-Transfer-Encoding:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g+dTPLNHdIjlDH74AzR4OlO/JZ5Z0euXuDjtRcZBfME=; b=ZeBMwvs6EMuI+5
	jf8uUPbI8Z+yoNIgDDgY0yZ+Md7f+Y5lXTvWxjSX/aZXGv+FO2IGjjDb7bp/51msBXKyRoDORyQLs
	umKOrQbP4uFXnWxs2dS9c5fzxaqr/tvuO8HPlGbmBise0D8mroBYDIBqAO8RV/Jhd9mf+C0AzNY8G
	a31gkn3Tl27o9jon54GnSwPjdz77BGxN/Yxt5C6zUVfchMvZU6dIFYodc3dfgkw0Bui/ihmg9Wa7r
	WbrnURP1W2Ie3mBYYSs4ZE+XQi+Q8qELl8uOn2X+zybuoK37GL4/IKX3+AZofkAKzCE09M+KbfNqm
	5H2+j0H/M/X7y0kFn09w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWg-00000007TKE-0EN4;
	Tue, 01 Dec 2026 10:55:58 +0000
Received: from mx.kappa-family.de ([2a02:c206:3015:147::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWd-00000007T8p-0ljh;
	Tue, 01 Dec 2026 10:55:57 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2C9CC1894613;
	Tue, 01 Dec 2026 11:55:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=merkens.bayern;
	s=dkim; t=1796122544;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=g+dTPLNHdIjlDH74AzR4OlO/JZ5Z0euXuDjtRcZBfME=;
	b=ozrs0B/Yjh9ZmV2CUop9aay9bCLllODburWoQLPG7HvYv27c/VWG7+XkH571mcl5DhCSjf
	RpWIpkF8Sr6kB/LpaUhRRzrJZ+g8KLkkEIIeIf2yElyh7xtCW7IKqo5VjtwaxVCKfedASZ
	cqNp0BDkk1NanSjjUj5Psjz8FcjS1pE/EQNn/f+nG7OwVZWwduLgHcjrOcxf1OGx5iLzex
	JConk+NEHexvwK9tLSDFQlIQ0d8hqnhDMJYZeyLGwnmHRfu6Zhq8Btq24YhyiVRrvlrWDe
	T1tD9FBawCt8EIZVVfybtKpkRhdhRQyPf98d1QVtIIqpkHbGY3jiUr5LWf1+Mg==
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Tobias Merkens <tobias@merkens.bayern>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH 1/1] arm64: dts: rockchip: Wait after SD card power-off on NanoPi R2S
Date: Tue, 1 Dec 2026 11:55:29 +0100
Message-Id: <2998B5ED-59E8-4EA5-967A-027526B1ADCD@merkens.bayern>
References: <y4l6ZwP_SdyhgbQK0CfbMQ@sntech.de>
Cc: linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-mmc@vger.kernel.org
In-Reply-To: <y4l6ZwP_SdyhgbQK0CfbMQ@sntech.de>
To: =?utf-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
X-Mailer: iPhone Mail (24B156)
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_025555_658333_1F86DAF3 
X-CRM114-Status: GOOD (  20.68  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_DEVICE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey Heiko,

Thanks for the quick response.
I have a look at my mailer and also trying to get a shorter commit Message b=
y my self.=20
Then i would submit a patch again but for the rk3328.dtsi=20

sorry for the inconvenience, first time getting all thinks together.

Tobias


> Am 01.12.2026 um 10:49 schrieb Heiko St=C3=BCbner <heiko@sntech.de>:
>=20
> =EF=BB=BFHi Tobias,
>=20
> Am Montag, 30. November 2026, 18:46:20 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Tobias Merkens:
>> On a NanoPi R2S with a UHS-I SD card in SDR104 mode, the board hangs
>> after a reboot until the power is removed. After the reboot only the SYS
>> LED lights up, and the board does not answer on the network.
>>=20
>> The cause is not confirmed, but the likely explanation is that the card
>> is still in 1.8V signalling when the SoC is reset. The boot ROM and
>> U-Boot then cannot read the card, because they communicate with it at
>> 3.3V.
>>=20
>> Commit 3c6f98b6e64e ("mmc: core: Add power-off-delay-us support") makes
>> the delay after switching off the card supply configurable, and its
>> default is 1 ms. Set the delay to 10 ms so that the card has time to
>> discharge before the SoC is reset. This keeps the UHS modes of the card
>> enabled.
>>=20
>> On one board with one card, every reboot hangs with the default delay,
>> but every tested reboot succeeds with a delay of 1.5 ms or longer. The
>> 10 ms is about seven times the shortest setting that worked.
>>=20
>> The devicetree change and this changelog were written with an AI
>> assistant (Claude, claude-sonnet-5-5). The submitter reviewed both.
>>=20
>> Signed-off-by: Tobias Merkens <tobias@merkens.bayern>
>=20
> For that bit of changeset, this commit message is way too long.
> Please try to write this yourself - way much shorter.
>=20
> Also your mailer mangles message-ids, breaking threading and one-patch
> messages don't need a cover-letter.
>=20
>> ---
>> arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi | 4 ++++
>> 1 file changed, 4 insertions(+)
>>=20
>> diff --git a/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi b/arch/a=
rm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
>> index 308e526..cc53a3f 100644
>> --- a/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
>> +++ b/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
>> @@ -27,3 +27,7 @@
>>        };
>>    };
>> };
>> +
>> +&sdmmc {
>> +    power-off-delay-us =3D <10000>;
>> +};
>>=20
>=20
> if this is needed to discharge cards to survive reboots, somehow part of
> me things if that is more a property for the rk3328.dtsi, instead of later=

> having dozens of of patches for each board, after more people actually
> discover the issue and possible fix.
>=20
> Afterall most boards follow the reference design and 10ms on reboot
> (probably) don't really matter that much.
>=20
>=20
> Heiko
>=20
>=20


