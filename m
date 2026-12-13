Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0282606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XTcciA1p;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=gx7eZDEG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:CC:To:Subject:From:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LN9wV4b9wocmZ7+rp17yW1CoUmrpfuLMWHxFHVY4deA=; b=XTcciA1pwjNzSQ
	Vk12r+d7bgjh3ngewrKSMgt76FWGuX1oogx4doK7wOkSZiywXTvTI+JIYgQh31Q47drH3gKezok3b
	5rdv4fY2050RWeG0sZPQH6gCKZCc9fNguuhIP5oT+SR6V8z7D/c0Gz9utiBDJLFQ0nsDC8a3hjdgC
	+bUfJbfHGOcp666Zc0MALkDRVk/4ewYTWFRODa6Q3bKubdnSeMuuAP3kDvWdhve60S3GK9/ifMA4W
	TL5fm9Zkts12A3kwDbhDWkNVqPj99xEqww+la1iW1o/K/KX4hrciJoZmX4j8nssClE1YBqRJL8XKT
	pi6d2za8O1cPXXqLzStQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjf1-00000004zkT-1Ht3;
	Sun, 13 Dec 2026 13:30:43 +0000
Received: from 15.546.mail-out.ovh.net ([178.32.105.32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjex-00000004zj1-3rVm
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:30:42 +0000
Received: from ex.mail.ovh.net (unknown [10.111.174.106])
	by mo546.mail-out.ovh.net (Postfix) with SMTP id 4jnPMD1PrTz5vY7;
	Sun, 13 Dec 2026 13:30:32 +0000 (UTC)
Message-ID: <8e6c01bd-0dfe-43b7-a803-17634b262568@aliel.fr>
Date: Sun, 13 Dec 2026 14:30:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: <linux-kernel-dev@aliel.fr>
Subject: Re: [PATCH v6 05/13] phy: amlogic: meson-hdmi-tx: Add GXBB, GXL, GXM
 and G12A support
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong
	<neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome
 Brunet <jbrunet@baylibre.com>, Vinod Koul <vkoul@kernel.org>, Manivannan
 Sadhasivam <mani@kernel.org>, Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>, Ulf Hansson <ulfh@kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-amlogic@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-phy@lists.infradead.org>, <dri-devel@lists.freedesktop.org>,
	<linux-pm@vger.kernel.org>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
 <CAFBinCD0DrA_pb8gGDSdNKDHDbXfUYG1eo0Si70pdFY7tfbaoQ@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CAFBinCD0DrA_pb8gGDSdNKDHDbXfUYG1eo0Si70pdFY7tfbaoQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: CAS11.indiv.local (172.16.1.11) To DAG11EX2.indiv.local
 (172.16.2.112)
DKIM-Signature: v=1; a=rsa-sha256; d=aliel.fr; s=ovhex24454-selector1;
 c=relaxed/relaxed; t=1797168631; h=from:to:subject:date;
 bh=AGCoxj2XLjKBu5DSGrZ3FLTBDJ+bZyNPoVtNKxWvETY=;
 b=gx7eZDEGQuyPvO5HVSe7IfQjUJzOg89WK/kH5oU0V/fVvbcohgsj1ZGNjLfNxFW4nlutpkpHMjnWmvoRXux17ha6wFQI/jUUjfuwsv90S5sp2EzLv81B0kKO3AMX9ljtGs0CHZ8ER7uRFJAG9vFJ0Pgh7dwgKMTbiQVxMs2iMD+lcrzgt+jhnEkjXxvTuoYNtcVUoZ26PtpgdKhI8ZbeD876xbyw0Afb9Alq8RCmgTkL9mTYSKsbggv1YVRI9V7meLIdmJwflroRXDfiMxySgBCsjTCM96lT6ud1MW7+j33Ifq6qWvjkEc1uuCCZQH4Z6bDqyJxDp1I5qzkGhDrhXw==
x-ovh-tracer-id: 11383129535908613484
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGk3IXqLdfSZNRRA2Rk/slcNI19ZN5TiDt7gP0XnoMiAGK5WT3z6fYMVvETRa6/4eNXmSukwNU6FGHxak8RXwJ7xlXQEm/xaXG5vem1OXR+syvzHDTxLqZ1TICfhM+7oVOQYavKfdtfgNBb/XlomquOSzmyZIsAJwQ0ErA3sVTUp3R+nCFrwMvYv5FNHgWZgRGb3YVwSG8aAomj7lTSUCwp0dcg1VyO7tfjc1yIFPMYAUefR5UVPvi7XvIbLY2PFUIgQXXIDcamLt2GPrEr+wwmCErLnUKidh3N5ONaNdlnThpktZdvZoZCGtBk18MQ2GTM36PJbuLPrSIIKHX1yCAeHupNotBBCsTf8aGu1KsV7YKZDRi2bO39zBPllniDO0m7BzqqXQyac9Wm5QXR8dr7YJex+WZ5ByEhTK9nDSpEC35LW6vtF8Ox8UlwO5qSZvMIa987hxI9y+3fU8fzN0wGohrYZMNUyqw8s1nKS5HfP7ek0LNjX1Nk/0X9k5t7NZWTvyIx+RL4AyAcfXbXodOlAKWNds2EWsaCzSsLafo/MJbpEdAxpWMAXEtQlKRoQ2QRjs8Vm0Z4viEk+ZtDuHta4Ukh1P8CeZ7wJGM3A9wCe41J44B2KJHXGo/h652upy0MsjFOUtvhFsXnG5NTmprl8G6WHqPEbaxQIAl81+Rhgg
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_053040_099145_768AA17D 
X-CRM114-Status: GOOD (  21.91  )
X-Spam-Score: -1.7 (-)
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 01:10, Martin Blumenstingl wrote:
> Hi Ronald,
>=20
> thanks for your great work!
>=20
> On Tue, Dec 1, 2026 at 9:13=E2=80=AFPM Ronald Claveau via B4 Relay
> <devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>>
>> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>>
>> Extend the Meson8 HDMI TX PHY driver for the HDMI TX PHY found on
>> Amlogic GXBB, GXL, GXM and G12A SoCs. The PHY is controlled through
>> the HHI_HDMI_PHY_CNTL0..5 registers of the same HHI system controller,
>> but differs in the analog settings, in the CNTL1 enable bits
>> (FIFO enable and FIFO write enable on GXBB and newer) and in the
>> presence of CNTL3 to CNTL5. On Meson8, the PHY node is a child of the
>> HHI syscon, so the regmap is still obtained from the parent syscon.
>> GXBB, GXL, GXM and G12A are instead probed as auxiliary devices
>> created by the meson-gx-hhi-sysctrl driver.
>>
>> To support this, move the Meson8 hardcoded values into per-SoC match
>> data (register init values, rate table and maximum TMDS character
>> rate). The TMDS clock is now only requested on Meson8, the only SoC
>> where it is needed.
> A while back Neil has shared a diagram with me which explains the
> whole video clock hierarchy. I'm not sure if I can share it, but in my
> words:
> - HDMI PLL is the root of all clocks relevant for video signals
> - the HDMI pixel clock is derived from it (via OD1, OD2, OD3, VID_PLL,
> VCLK, ...)
> - ENCP HDMI feeds video data to the HDMI controller
> - HDMI controller creates TMDS packets
> - at the same time HDMI PLL OD2 is the TMDS clock which feeds the HDMI PH=
Y
> - HDMI PHY receives the TMDS packets from the HDMI controller and
> sends it out over the wire
>=20
> So my understanding is that HDMI PHY's TMDS input is still present on
> the newer SoCs.
> That doesn't mean that we have to use it at all: even on Meson8/8b/8m2
> we can omit requesting/enabling it since it's implicitly requested and
> enabled through the HDMI pixel clock tree.
>=20

Thanks for your feedback.
So we can make this more generic, and maybe use the same binding as you
suggested on v4, to keep everything uniform even with newer SoCs like S4/T7=
.

>=20
> Best regards,
> Martin


--=20
Best regards,
Ronald

