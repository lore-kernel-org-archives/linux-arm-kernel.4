Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28775606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rxyc5Zhb;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=B3hJhMva
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=; b=rxyc5ZhbBi8eyC
	5IXmB+/CkLyoXE2AUBngAVbDLwaG3OhbjeyTqslVg2DGOea6v5nSk+Uh9wxIsfCSjEXJBtNwJ+jvn
	3+3UNMSKme3o0JaLlrEHkZ+ekerSw+2iNJidShtTx0v7m3idinjAD4Al9xA+TYh2nmJ5RjaVX9e/l
	Lu/1ISE5NH210YX6cpk8OWCYGVvTBQfb53y24RIC020I9pgBjztQECw289YCZFyFNNM2NYVdsws05
	hBb4QPeJntD/01ig+tkrX3WLjv2ee7aN4VvxNg7hGh5bE96yv1KgYD8tGHtS4Oah/jxgwtvBlc+TO
	VCUaJkiq9S88jjlRUIHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkRo-0000000CxcX-3oiY;
	Wed, 16 Dec 2026 08:33:16 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkRm-0000000Cxar-1QsW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:33:15 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c527383d51eso283226366b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:33:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409992; cv=none;
        d=google.com; s=arc-20260327;
        b=fhIjCC4gWY1PuRaeauOybe6l4YOdrxI37MGciVROCjeFLJFHOG5ekyPZhXdl81zSWv
         k5+Opxf4lNjSsdqTp4n6kQneqwi5KzZePIFWZhTqyrRVHqNoQ6g2FJbkEHGylF9qmeZP
         vBELW4tQwcD/rGWagbf5h0xTMJiO/6GEP+SSp6hbMlUFuc4ENpoApqfjrqAa59eJxgX0
         jA4ehMJ1ExdLCyE2hqWypEW4rIKf2FjnlsZ3y1Iy+vO+liKD2yiH0K9H5ZirocFx8TgQ
         EDak4Z8G5j61Mqv7DL4lTyG9SMJOYrdqoYm7h8KvM96DR9HJtBmWmEXqYOrlROsDXYKE
         V5nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=;
        fh=KAUsdk2AywnoY/4fSKoQmBBZv6AQFT68jBcsLEL0vrg=;
        b=YHok285PvDYBSBRHqq73IncsfuUlyKYRw8sERPeoCEOFOZIlUm8oKN+0cCnojfZRPj
         LNuuJ8bfqDJlwB8LicAL8NV86ZZ6TqGNMmawrUGJhmpKPx8lv4wFs8//DQjHZf5ei/4P
         AoqY2YS42j1JLbV21AW9rANRyf4+KMWuC2qoTXAM//kMz9q63GdweWvQJ6/ZjhCp7QCB
         KUeQBg6OAXxiHznE3cpDpVnADN/LVKUIjaZoSJnHFV3Z0aQ2vkCo+l2nip7FFhRvCzXs
         nuX2zt/XMTy5s75IZFZsbuQxGVvhbly8zVBS+/CE0Jv/dGtQ0TY9vDb3bPT3u7wIANnR
         ohrQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797409992; x=1798014792; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=;
        b=B3hJhMvaVdbsNRo4Vhg9GRF8aDM72iFdHVxOkMEQbBOehmxK2TfndWh51N5ckTocng
         x8b2pIukOfK78a6ZxzI7i9gBishCrrcAX9D4GvuiWAq8kjodU2U7SjX0q07wwoSAsArK
         ssljzMniPa+gXXkAPTyRSZ2getzZYtD24LI8hsoA88TsorA1PGDTdxQwgTVS48a7mVed
         pAHrtO5wbTCaidhnQYa6frOWbyUT+jySWQUNt97cjHXgYImMYXnwLc7eBvWkg+slo8Fk
         iU94SZ62LBW7rEXPjBuKwGVZ8bavT2dtVqtL1wQZaqhCK7TVVSpVe68bi5QVgfYCHPbq
         aguw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409992; x=1798014792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=;
        b=i6mXeU8U33V0z9amXpJwBRqL2W5AWMexJplC6xP9BXg36dhXlb7Ul4mBlJHmh1y+WL
         9YdGbaTJTOxL2ktbEPrNX/UOUZuVVJVhfLoIqDij2yQ3hXBdPxekTdpTVVnDc1rjLfSw
         Zzob3mKNSjXwDUlaHOtNYm7B4UJvoRXAQo0eGzWZ10IhV1TpooIyFIHLgzU7b/EKsU0l
         X9FdbMv1GIPMoMHQ0g/8OlupZzskGj+7kr3Sp9/OjfOCJF+QRH+egyJqAr8a2My0OUai
         9eWkwKRPsiGyorkGsS8oF+RIm2pkRB9O3LIJpz1ye4FdoV+9LWs0kshaM8Jis73Rm2h5
         DaJQ==
X-Forwarded-Encrypted: i=1; AL+hErFjyJvEYJyqOy9DLty2QLZly15I3zY4UuvYg7oV3aEtYaelvdym3iHsUlrRcw1gAWNVeafdObdmVMM+cd9u9BeK@lists.infradead.org
X-Gm-Message-State: AB4q+uE3UxDzC6BlRR6RfvqztGCUWik54/cY/trh+6XJZWdg3314sIY+
	VgtfaDBAGwbwsn5cfbaNHDVkrn/mVaVV5KPQknEqZF44GI7DI4HKjP8KcThM8zWVsu1D1PdMX7w
	8MoipYjILvVYjr1YQwu4RNyIZcD4VfrUs+BpU4rwCDg==
X-Gm-Gg: AZFdTZdblB31efenvrMufx1KZH9E4vsFVhNY7zFopTwddPTI3YtnM/tNSeHtlExSJy6
	8921XyUdpBKelZEmElGy0KjuSU2CPol4udazDzYO/mOTaAG4ieVj0cB7l3dpb77HWj/+hb9au9m
	CqkEYzcV/2u1Y+CVwPYv/9JM1mGy1Z3x+WzhJWbWXZMS7a1Yu7HVGsw/ELeioiX4Vc88I57wIQu
	wrTUjxRmK0nylkFF6ra5mRCaZq2H8n35mC1G5pw+N0QftsdO5UfLf+QYce6i/iG5W3lNn3sYlnw
	pyZFBpRe3JwsWQrSHqd17sagqOVfRQq1CIm9D5ZKoz+AgsG+n6ioiiAuHggtYWySJ2sQbGzW3QI
	Xu1f0MEYjrbzXcCX7E8KerYyi9tx4V/E/V6CgnA+yChZ++tSjBuG3FaDTanBCZymTuz2M4X3kOB
	SHcpm+3Vofv4CEGw==
X-Received: by 2002:a17:907:944b:b0:c55:a2bc:f847 with SMTP id
 a640c23a62f3a-c5674a79d52mr112905366b.0.1797409992279; Wed, 16 Dec 2026
 00:33:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com>
In-Reply-To: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 12:33:04 +0400
X-Gm-Features: Aa3M54pQ830Q9mz0MZJQLNbSEk6yfSYmqludUd5nsor4Dyl52w6QssTG_4D5GMQ
Message-ID: <CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi
 NEO3 Plus
To: Nikolay Vostrikov <anergo@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_003314_400185_66D91215 
X-CRM114-Status: GOOD (  29.23  )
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nikolay,

On Mon, Dec 14, 2026 at 7:59=E2=80=AFPM Nikolay Vostrikov <anergo@gmail.com=
> wrote:
>
> The USB1 Type-A connector on the NanoPi NEO3 Plus is wired to OTG0.
> Its USB 2.0 data lines go to the OTG port of the USB2 PHY used by
> DWC3. R3922 pulls the ID pin low for host operation.
>
> The USB_HOST_5V switch supplies this connector, but its regulator
> is assigned to the separate host port used by EHCI and OHCI.
> This ties VBUS to the wrong PHY. Move phy-supply to usb2phy_otg
> and configure DWC3 as a fixed host without the extcon reference.
>
> Fixes: 6782665f70d6 ("arm64: dts: rockchip: Add FriendlyElec NanoPi NEO3 =
Plus board")
> Link: https://wiki.friendlyelec.com/wiki/images/a/ae/NanoPi_NEO3_Plus_260=
1_SCH.pdf#page=3D15
> Signed-off-by: Nikolay Vostrikov <anergo@gmail.com>
> ---
> Hi Heiko and Jonas,
>
> I based this change on the Rockchip v7.5-armsoc/dts64 branch.
> The schematic for PCB 2601 shows the SoC connections on page 7,
> GPIO4_B5 on page 9 and the connector and power switch on page 15.
>
> I tested the Type-A port on a NanoPi NEO3 Plus (RK3528A, PCB 2601)
> with OpenWrt on Linux 6.18.67 and with Linux v7.4-rc7. Both kernels
> used the standard USB2 PHY driver. A DN2101 enumerated at 480 Mbit/s
> and an RTL9201 USB-to-SATA bridge at 5000 Mbit/s. I tested hotplug,
> SSD reads and a reboot with the SSD attached. I did not test the
> Type-C data path.
>
> For these tests I kept the VO bus active to work around an early
> boot failure. The separate RFC is titled "pmdomain: rockchip: Keep
> the RK3528 VO bus active". This DTS change applies independently.
>
> I built the DTB on the Rockchip branch and ran dt-validate on it.
> The only W=3D1 dtc warning concerns /soc in rk3528.dtsi and is
> present with and without this change.
>
> I used OpenAI Codex to help compare the schematic with the DTS,
> draft the change and commit message, and check the UART logs.
>
> Thanks,
> Nikolay
>
>  arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts b/a=
rch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
> index 26f7aa4fe1ae..24bd7ce98760 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
> @@ -78,7 +78,7 @@
>  };
>
>  &usb_host0_xhci {
> -       extcon =3D <&usb2phy>;
> +       dr_mode =3D "host";
>         status =3D "okay";
>  };
>
> @@ -87,10 +87,10 @@
>  };
>
>  &usb2phy_host {
> -       phy-supply =3D <&usb_host_5v>;
>         status =3D "okay";
>  };
>
>  &usb2phy_otg {
> +       phy-supply =3D <&usb_host_5v>;

Why phy-supply though? If this regulator only feeds the connector's
VBUS, you can use a connector node with compatible =3D "usb-a-connector"
and vbus-supply =3D <&usb_host_5v>. It doesn't really power the PHY,
does it?

Best regards,
Alexey

