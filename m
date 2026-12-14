Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A650606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IJQInFDa;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=v7HJW9pA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:CC:To:Subject:From:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BM7jMJL+46K9VBgAqJ8mjaRXJrFSDZ8Mcuz2uyJjWYM=; b=IJQInFDagMYOcY
	SwNrQWsSAzE9OqzSpMg/wJCSIacQ77vQ4H6wQlunISnYBovzEbMh+ow71TEEA4BPnwAb+y6omBxKM
	pero6JAv0CMlLJs1215RvB6M8UGm/9YWYWIDWYFADCMswPPwLwvZH/WEtMp+ZD1UfFkPWbeVa7/p0
	lkYRr8euKzfNYOyYDlSoeVVxuGTNPyPXbbudwoipWN4yRBz6/+ExyE/LlDDd+qXtTPT2rdW11I7Lp
	TtsnkVEzttYMF7ka5ZgGtRkZM77BqLkqwfY6ZX5PO3t/1yz00YIfsiPNsBztIDFRdMDLBQuzYjshq
	KkFb45n/9IbnrAcHxjhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7ij-0000000807C-0W0c;
	Mon, 14 Dec 2026 15:12:09 +0000
Received: from 10.mo545.mail-out.ovh.net ([87.98.138.33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7ie-0000000805a-2B1T
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:12:07 +0000
Received: from ex.mail.ovh.net (unknown [10.111.182.86])
	by mo545.mail-out.ovh.net (Postfix) with SMTP id 4jp3Yp3Hb1zB5pj;
	Mon, 14 Dec 2026 15:11:58 +0000 (UTC)
Message-ID: <848a712e-c957-4bbd-a278-96c7eead57bb@aliel.fr>
Date: Mon, 14 Dec 2026 16:11:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Subject: Re: [PATCH RFC/RFT v2 04/18] clk: meson: gxbb: enable rate setting
 for HDMI PLL
To: Chuan Liu <chuan.liu@amlogic.com>
CC: <linux-amlogic@lists.infradead.org>, <linux-clk@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<dri-devel@lists.freedesktop.org>, <devicetree@vger.kernel.org>, Neil
 Armstrong <neil.armstrong@linaro.org>, Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Kevin
 Hilman <khilman@baylibre.com>, Martin Blumenstingl
	<martin.blumenstingl@googlemail.com>, Jian Hu <jian.hu@amlogic.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-4-e23b60e8a3d8@aliel.fr>
 <c786ce18-b296-4908-9e39-9fdd03d55ef3@amlogic.com>
Content-Language: en-US
In-Reply-To: <c786ce18-b296-4908-9e39-9fdd03d55ef3@amlogic.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: CAS7.indiv.local (172.16.1.7) To DAG11EX2.indiv.local
 (172.16.2.112)
DKIM-Signature: v=1; a=rsa-sha256; d=aliel.fr; s=ovhex24454-selector1;
 c=relaxed/relaxed; t=1797261118; h=from:to:subject:date;
 bh=/JNpKHud3Y5c/uQPMiz68CUwh8XjV9P6g71jlafshdI=;
 b=v7HJW9pAyE98eFHX+GGAJSmA0n4iZrcH4G25tJ3TBxzUzkisCHkDR4crVjNm0M//jK1fxCJqy9621jaI4CA84DWe/KJcxovkmI40wwrI4iagsHa1Uv6vf5sWcGhtfBQQiXpEmAvfbhD5DuYiFd3UgROqlolRRjKzTcayHHNegFwrY/+D8ES4fThDgVDVX3rABkUw/H9IxuTu3sZSLSGsW3V4xe2YwazB3nrSr8gB5Ic7DUfK1ZPKmjTCS9g+kVmPN+uBNKNerG2Hec0W67bjigJk6X9lvq0ehsquRJq61jB9Yridp8HvAxODNJOF7pRQ26adTuPdwH45/lYM5lIy1w==
x-ovh-tracer-id: 522136084394413550
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGCMuz7nK50TLwOtXpMflkIQfBlgmAfOJK4l97eWyWIYh7sl9Fsi3BvVirSdpKfrMDQF07X5UbfVgailDn0JBN4Fxd1a4RrKHC+rW1G4wMN1JgWsbru/QY2h6f7Wr3F0rUkbVOp5FBupSYEvAJIzqW5JGDsvV9FHjSALYg9h254H7LsSwEZJM0Of0ckWuFVIWnjMc4L8gnCpwFF2cgkaRJtHn2DkD5GlhvSs6g1lbtdtUkUSAicSbR13kW2bJheIPlQVrG2xFvq9KGPACzHmRtWPZPomokG8CblFUIBDwekBWPKplR8Rfb+w4admzww+Y+igJ6m3/y4pfsE6YNW7yMamlNOnU1qRadGmC+/p2yH2Vul91LrP/JbJgDk+7cwdvgp6K6K28KRknraUohaBo7Sd3Wm412at2yuywL/fgdEg+38ZRH4RuRv7SqgBQnK4uKknl0A3LU8Hq2WVTtP5DVJen5jXbAZdZgSHcc8mwGTtkKR4faUc/4C2k3sWntGgs+Sk3vVPUkPGtFl9n5hMr3d9e/rwJ3NKzBJzPrs8/daPMzvkOkIuwvNWgvNvcdi/E2/itrLXbxAZ+r+rIyiHYy0yjCaIxGGniiCR7zv5BQcka/tGH+OvOU8NzEtVCVWCkuxRVsBhWKoFpBlCJQWr1LT7r9j4QOQ03fG9xMZgUQwFA
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_071204_700129_A1CA1BD6 
X-CRM114-Status: GOOD (  16.68  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 15:12, Chuan Liu wrote:

Hi Chuan,

Thank you for your feedback and your help on this series.

> Hi Ronald,
>=20
> On 12/13/2026 4:45 AM, Ronald Claveau wrote:
>> Currently, the GXBB HDMI PLL and its output dividers are registered
>> with read-only operations, leaving HDMI clock configuration to the
>> display driver via direct register writes.
>>
>> Configure the multiplier range, initialization register sequence, and
>> `frac_mode` parameter for `gxbb_hdmi_pll_dco`, and switch it along with
>> the `hdmi_pll_od`, `hdmi_pll_od2`, and `hdmi_pll` dividers from read-onl=
y
>> to read-write clock ops.
>>
>> Also drop `CLK_SET_RATE_PARENT` from the output dividers so they can
>> scale independently without always propagating rate changes up to the
>> DCO.
>>
>> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
>> ---
>> =C2=A0 drivers/clk/meson/gxbb.c | 37 +++++++++++++++++++++++++++++------=
--
>> =C2=A0 1 file changed, 29 insertions(+), 8 deletions(-)
>>
>> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
>> index 69ba06c367f2..e33d35505692 100644
>> --- a/drivers/clk/meson/gxbb.c
>> +++ b/drivers/clk/meson/gxbb.c
>> @@ -233,6 +233,18 @@ static struct clk_regmap gxbb_hdmi_prediv =3D {
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 },
>> =C2=A0 };
>> =C2=A0 +static const struct pll_mult_range gxbb_hdmi_pll_mult_range =3D =
{
>> +=C2=A0=C2=A0=C2=A0 .min =3D 53,
>> +=C2=A0=C2=A0=C2=A0 .max =3D 123,
>=20
> Could you share where you got this parameter from? I may not be very
> familiar with the background of these older SoCs, but the information I
> have shows that the HDMI_PLL_DCO frequency range constraint for GXBB and
> GXL is 3 GHz to 6 GHz. Converted here, it should be:
> =C2=A0 .min =3D 125,
> =C2=A0 .max =3D 250, /* HDMI PLL supports fractional, so 249 might be mor=
e
> appropriate here */
>=20

The values come from meson_hdmi_pll_validate_params() in the DRM driver,
where they are documented as "empiric supported min/max dividers". On
GXBB, the DCO parent in CCF is hdmi_prediv, fed by hdmi_pll_pre_mult
(fixed factor x2 on the 24 MHz xtal), so the DCO input is 48 MHz, which
matches meson_hdmi_pll_get_m() ("The GXBB PLL has a /2 pre-multiplier").
53..123 therefore gives 2.54..5.90 GHz. On GXL there is no
pre-multiplier, the parent is the 24 MHz xtal, and the DRM range is
106..247 (2.54..5.93 GHz).

>> +};
>> +
>> +static const struct reg_sequence gxbb_hdmi_pll_init_regs[] =3D {
>> +=C2=A0=C2=A0=C2=A0 { .reg =3D HHI_HDMI_PLL_CNTL3, .def =3D 0x0d5c5091 }=
,
>> +=C2=A0=C2=A0=C2=A0 { .reg =3D HHI_HDMI_PLL_CNTL4, .def =3D 0x801da72c }=
,
>> +=C2=A0=C2=A0=C2=A0 { .reg =3D HHI_HDMI_PLL_CNTL5, .def =3D 0x71486980 }=
,
>> +=C2=A0=C2=A0=C2=A0 { .reg =3D HHI_HDMI_PLL_CNTL6, .def =3D 0x00000e55 }=
,
>=20
> Also the default timing of PLL configuration here is different from the
> documentation I got.
>=20

The values come from meson_hdmi_pll_set_params() and are the same in
meson_venci_cvbs_clock_config().

--=20
Best regards,
Ronald

