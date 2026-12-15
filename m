Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6E6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2ti9GEk9;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=ZyHJM3VC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IG6QgPE8I4DRHsrMEdRPZUCgEvvhZ1+S+2ufnVTSySQ=; b=2ti9GEk98RJk2Nil23mIDg6J91
	uwShKfEmjEDS+o4SeCWTRCEaLtz+GXIdatnni9KHCOtM5PtTyWksX7n01j3YyAEBfUBskyUS+51TR
	sqiRJEFZ1SCz4WXNdP+o5ZhG6oOcc85LEHKk3b/rmqLEC5YHrJqoPwONqBmcd5HjasRGDVaJhel5G
	SbwX7qgIb9vNqswsKKxONro//qyRFsNF9rjaMIn5VAU7bACyF3349He1hz6QA54i2SSphCeICPfrY
	yOGB0BKeTD2Gqe7HTE/FHClOHYugqkKeRtYhdLA5K57JyeEED9U5XteFxBA4k4ymtDopaTKgwDdUh
	878sOeKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4e-0000000BEdC-25o5;
	Tue, 15 Dec 2026 17:12:24 +0000
Received: from [185.11.138.130] (helo=gloria.sntech.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4M-0000000BEOb-2BAb;
	Tue, 15 Dec 2026 17:12:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=IG6QgPE8I4DRHsrMEdRPZUCgEvvhZ1+S+2ufnVTSySQ=; b=ZyHJM3VC5qHFAJP0KvE5zP8vKF
	6hLKIwuvYeVCLpVT1X4ZJOoR/LoLndV3WmBQWVN6pYEP8wUmwqWB/nf1m8vLN/RMzjfMpuEiDbpgw
	BuoFIhd5VMt5LeaFrrtntnG11YDJkec1Ojx9MTpAvfRVbkNJl6nbaVIyGZEHSIX487vWtA126bkG+
	axEbZwUc5J2z5g+YJApN9uaZlfCbD0/LjIKlwKfyhrpY0Qvj5H2rdF5GzhsO8qCyKDhzG6DvE0Rbi
	VisaS8wXxYtJJMvqm9pjYIX2RfF5XDyUTigzdfjj3J/jdJQmG3yHIlEOICZRAIMChORYBsrpE2V75
	L/HfHFTw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Ricardo Pardini <ricardo@pardini.net>,
 Igor Paunovic <royalnet026@gmail.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 kernel@collabora.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
Date: Tue, 15 Dec 2026 18:11:17 +0100
Message-ID: <CS85QZpsSnSzhI_U2uHIiQ@sntech.de>
In-Reply-To: <798cef54-e6c0-4e79-bfb4-9101fde716af@collabora.com>
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <2fad34e7-5731-434f-aca0-2c7811d9418d@pardini.net>
 <798cef54-e6c0-4e79-bfb4-9101fde716af@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091207_106389_46F76C96 
X-CRM114-Status: GOOD (  19.86  )
X-Spam-Score: -1.3 (-)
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Dienstag, 15. Dezember 2026, 15:03:50 Mitteleurop=C3=A4ische Normalzeit =
schrieb Dmitry Osipenko:
> On 12/15/26 15:36, Ricardo Pardini wrote:
> > On 21/07/2026 08:41, Igor Paunovic wrote:
> >> Add a shared simple-audio-card routing the receiver I2S DAI to
> >> i2s7_8ch, the receive-only I2S interface dedicated to HDMI RX, with
> >> the receiver as bitclock and frame master.
> >=20
> > Tested on a Mekotronics R58X-Pro (RK3588), on 7.4-rc6 with this patch
> > and a board DT that enables &hdmi_receiver_sound and &i2s7_8ch. The
> > board's HDMI0 output is looped back into its HDMI input (3840x2160@30,
> > default EDID). A 440 Hz / 1 kHz L/R tone played on HDMI0 comes back
> > on the "RK3588 HDMI-IN" card with the right frequencies and level, at
> > 48 kHz and 44.1 kHz; 60s at 48 kHz without xruns or dropouts.
> >=20
> > Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro=
 (RK3588)
> >=20
> > About the cold-start issue from your v3 testing note (EIO until a
> > video stream has been started once): the driver sets AUDIO_ENABLE but
> > never resets the audio domain, while the vendor driver writes
> > AUDIO_SWRESETREQ right after it. Doing the same in
> > hdmirx_audio_setup() fixes it here: capture works right after boot
> > and after each replug, without any video stream. I'm sending that as
> > a separate fix to linux-media eventually.
> >=20
> > Heiko: the binding (ee6a964dca65) and the driver (d667a3c4d003) are
> > in mainline since v7.4-rc1, so 3/4 and 4/4 left behind, do you need
> > anything else for those? Sorry for pestering, let me know.
>=20
> Thanks for the testing. Feel free to send fixes.
>=20
> Heiko, could you please apply the device-tree patches?

I assume the media parts got merged, right?
Because there (as always) was no public mention of that.

Anyway, we're past -rc7 now, so I haven't yet made up my mind if I'll
wait till after the merge-window or do a temporary branch meanwhile.


Heiko



