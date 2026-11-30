Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1DB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 23:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qMzVDzeP;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ZfvImNRt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c1mIpYdfKawDaTvkXH/PLlChfmfNXCgtmMW1R8/Av00=; b=qMzVDzePLU7fPXHlap1IqdMOMv
	xEuhnPVdLF56KjuyqUAOHKCDtmI3v2vAOQ1xuiwtCC5bZXKr/eh4eCk97CkiZVyk7Gmux87sTy0H1
	hz7p3u52Z8fC6V0p5wTFZk5FZDYonzT0c+gg50NcPqt9hwRKMznxhL9W0zybw4njHewFsH5n7ymRO
	ITzCeE4emBoeu+Xiq1JyFn6PuSh4icN84LfqKCsMeZodJphYRDE6QuC2zo/abkfPdMk6qkuBCOsXP
	N57liHHBsPtnc1H9sSiUgGGFAQsu+oTGMJAyBT+7biZtcnqUFKwSf93yxF0NB1TnJSMVsdW0HWyyu
	XtIq9zkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYATX-000000062LG-3X6E;
	Mon, 30 Nov 2026 23:08:00 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYATU-000000062Kr-3LYK;
	Mon, 30 Nov 2026 23:07:58 +0000
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id 405AB4015C;
	Tue,  1 Dec 2026 10:07:49 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796080069;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=c1mIpYdfKawDaTvkXH/PLlChfmfNXCgtmMW1R8/Av00=;
	b=ZfvImNRtip2nuZWY2PNq6DxrQ9NZVUCipz2XCJF77EyuDwpg6boRGu48z2iB7SJDpi6JwQ
	XHBzsZSx1d7FdNNnAQK3JF2RAJekbVkSzIK74wWCiCW70CMjNdO3LzQ0Uk/pmneuzDPuby
	dT/ADBtxvlWxeXyAfM2m5Y0jye7ifVQMoCZ1Xj5cVhHeRiccJ8dQqNo5fFao1WMf7K6NIq
	ha64JIHUBPGmA2mKHHeoFfrsmMPzniRbLhqnB9yvL2BW153qQHkbF6im0L/WBfvF8u4DZ6
	x5vUHs6mTmsMx+hDNzxaUKPmSsKpGfcWQ3yx6fZZd2w4vQRjOB6cPpLveuDDyw==
Message-ID: <9b3dc660c6848fff732409000070a22643a5a593.camel@d-silva.org>
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy:
 Add Allwinner A733
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,  Manivannan Sadhasivam	 <mani@kernel.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman	
 <gregkh@linuxfoundation.org>, Alan Stern <stern@rowland.harvard.edu>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland	 <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 Andre Przywara	 <andre.przywara@arm.com>, Daniel Golle
 <daniel@makrotopia.org>, Enzo Adriano	 <enzo.adriano.code@gmail.com>,
 linux-phy@lists.infradead.org, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	linux-sunxi@lists.linux.dev,
 linux-usb@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 10:07:49 +1100
In-Reply-To: <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261130011623.3475209-1-alastair@d-silva.org>
	 <20261130011623.3475209-2-alastair@d-silva.org>
	 <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com>
Autocrypt: addr=alastair@d-silva.org; prefer-encrypt=mutual;
 keydata=mQINBGactvoBEADBFM2HqfQUUM4j40ZQPyYzmnM8S6zrycO0ipDDPMs7nZMzyzGzOdqfS
 VB/tuYvZOOKVWzJuWJ5aT/YyHx54r3L+D5hTkEG0sXPVJky3yTS9sbHEMSLBHb8TVVuhPVPuieV4g
 Nkqg5POMTidk8xAw50WpV++tUlewXVSciehnuCQPXhXMP7FcCh4uO8LdN7E8m7ir1LafKTFfoWPah
 KVT8NGG9r+ucrFcN5F+VnHxTDaI68yRPkNdtUWmp22wIX1KwDCtKFrndYO4p5Hv2hlDKomsuIIHHn
 muQGRwuh0xpf0nVJNF8ETZHMzxQLfo3e/HvxBFOTkwY9w7CuuQFZchbhS0I3PfmGT0+jiNcdfqjDC
 fPPB5uhy+DkR6wO72vuwFYUrpU2mdliDSdKEtWBHulnXMJjpBOXetfIwhI8G2dTVg59lN5i9DvJZc
 7y1Sp+qfZQ4P9qpYZyQEKR4GNDOdnm6F2LW2cZkcyAU/Ii765zdDMTQMIzZNSxT/FcDd0K1voTNRl
 QHbQw+kmIMhzSv2JefcC9oNbE0XYzcBDNP5T3O/4itOQ90GCKQEPAbIPeBjlQif7kkyvo/H6yv4s9
 duuK7zbJD9AID/+KGLkpU3p68VDB/C2ZSb9rQz3p1CJNSfsX/CPk7sPqA7RKZ4a2B0hSJ2pJCncNZ
 KXtMlkkm/FmewARAQABtCdBbGFzdGFpciBEJ1NpbHZhIDxhbGFzdGFpckBkLXNpbHZhLm9yZz6JAl
 EEEwEKADsWIQTQGemDFwqYyU/dBWv75AdnjVo60gUCZpy2+gIbAwULCQgHAgIiAgYVCgkICwIEFgI
 DAQIeBwIXgAAKCRD75AdnjVo60qHZEACJnLfpS71Hk8bX0CLCNJ5wgqdZD3pBHEdbv9Ux9kRlZp4a
 ZFwlg9ltwBjl2dZP3PLtD9xQdsdYKVippKd5a7ZZC2y81oDaHjeC9LnPYn8+ce3mGE/+gRyoNfToY
 N06DeUNJKSlZ9t11UIqZCgfp12u16/Yrigy8C4ihEeHXlLhNX6JkeJR5gsHXJnC7vSuMZY+Qz2R72
 ZidWg+cd2WDMGop5sbTvc+55q94A7vTMlWzaix5HdbEUA3sd2U0dMBju5QodRGGhDQMcCu64TydRD
 MtMzzOk9ThJ036ze3HASWGOppyQmaw58k+XNzbHlr9Sc1LsFUNF7zpWXac2rzlywbyRAdFIT/TC76
 hy9zOkwIo2nwA/tdIwLx1j0UZPpAMQmcDUvJqZh6sE+fv6HN0yMPr+sSYJmriMt8Z6leCEHQXOHVI
 SI5z5FvV3coMmHYRq6aXpfs/8SLiYgkV3B0HE/E18Y3j1OkeLYoqIH1VfzQZeCSL/S77NYvk60/MV
 1HFSyqLdUR3uWZI4uZzoEcMoB0GX33uCTp2Ntc00+wSntwekCUQLCMLUb7dZrbpVuobHoWWtkiD2I
 uE5kAiaVwwwzM0BUwiM6VzVoKbeECz93rdsNtwoDqM0NtzoISC46H/BKVQ9mRNXDO4ThEBpJ4H2Tn
 mPNRYYcR0u2mNy1EJII04w==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_150756_990822_03C3AD42 
X-CRM114-Status: GOOD (  14.38  )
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


On Mon, 2026-11-30 at 08:24 -0300, Vinicius Pedrosa wrote:
> Hi Alastair,
>=20
> On Mon, 30 Nov 2026 12:16:15 +1100, Alastair D'Silva <alastair@d-silva.or=
g> wrote:
> > The A733 USB PHY requires the OTG/PHY register bus clock (bus) in addit=
ion
> > to the two PHY reference clocks.
>=20
> My A733 PHY binding v2 [1] already adds this compatible with the D1
> fallback, and Krzysztof acked it. Your patch adds the same compatible
> without the fallback and requires a third clock.
>=20
> On my Cubie A7Z, USB1 enumerated at high speed with no bus clock
> specified in the PHY node. I haven't checked whether CLK_BUS_OTG was
> left enabled by firmware, so this doesn't establish that the clock
> is unnecessary.
>=20
> Is there a manual reference or a test showing that the PHY needs
> this clock explicitly? Could we keep the D1 fallback when combining
> the binding changes, if it's still appropriate?
>=20
> [1] https://lore.kernel.org/r/20261116105544.669029-2-vinicius.eduardo.pe=
drosa@gmail.com
>=20
> Thanks,
> Vinicius

Hi Vinicius,

Thanks for pointing out your v2 series. I tested `CLK_BUS_OTG` gating on
an OrangePi 4 Pro via `/dev/mem` (`0x02003304 BIT(8)`):

- With `CLK_BUS_OTG =3D 0`: `phy_ctrl` (`0x04100400`) and `phy_ctl`
  (`0x04100410`) read `0x0` and writes are dropped. `pmu1` (`0x04200800`)
  is unaffected.
- With `CLK_BUS_OTG =3D 1` (even with `RST_BUS_OTG =3D 0`): `phy_ctrl` read=
s
  `0x40000000`, `phy_ctl` reads `0x00034818`, and writes succeed.

I also booted your v2 series on the OrangePi 4 Pro without
`clk_ignore_unused`: `bus-otg` stayed gated off (`enable_cnt =3D 0`) and
the onboard USB 2.0 hub on USB1 enumerated at 480 Mbps.

I will rebase v3 on your v2 binding and keep the `sun20i-d1-usb-phy`
fallback. Since none of the four A733 boards enable USB0, we can leave
`CLK_BUS_OTG` for when PHY0/USB0 is used.

Regards,
Alastair

--=20
Alastair D'Silva

