Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08032606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lg71OqdA;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=HGphNT9O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gIhq6PQVwpOfbWIzQSwNSkccDSJlPv8T5q5jQH26PJU=; b=Lg71OqdAm82RpD
	NTDsRLGzaFfqnov1f0D0+MWRwczpQGd5HdX+r9B1N5U9EA8xAZY6si7upgb5XxGB8izg85rRrMc2u
	DkVqYV6DsxH2ytXRV58O3Fdyitjb3+stqSc6wE1918hMQVSyUQQ8Cf6VY3NR5iEec7fhYWR2Eu6gc
	npxHgywdZ91cwd+nlbLfpqsEUfQZ2+49TSXxGYlL2GUWeEvglO9D5BZSKMlEftPJOmmLsqHn0WoB8
	t6qKv9EG8B0tavX5kx8pIbJ5EhKu86FKzHXpIPETLURj7m4PCcj8H4RMb2S5mbEmyS/TJmp8vFqvK
	qa+d+UdLGsIVOAooErcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayC0-00000009eY4-30fM;
	Tue, 08 Dec 2026 16:37:28 +0000
Received: from out-193.mta0.migadu.com ([2001:41d0:1004:224b::c1] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayBx-00000009eUZ-0sNW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:37:27 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=oyIqPptLVaJmpR+msUbXzt5kb5Fj3AFcJodBPg9Wv4A=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796747839; v=1; x=1797352639;
 b=HGphNT9O8OEhRW2R0GcNL7FOuO0Ui8gQwt5TH1hX96XnAFisiAcbirz14JWscSqDg6tgMW/t
 NaV5VnwFRvTk14EXfK4uJCa5OYHCQ+7wRmF4g5XFDJw3tyrMsafwB2GjWqKEYM4U+3z2UU/etuw
 ADYwcwNURJyx++7Tyc4w/sZYAIQ+2fEd/3fgIX9P8o2dpEeXpc+0RmR9ocjA4IyLvflq2Ma2FS4
 AlsiK9fgSmNIWa6Yc5aMwZNb6utbCGVvX+aDes9Rms+H4qx9D1eB7GlI6G/qZ28vrd64sgguzRy
 BS5epozvl5lu2MxNzHryHgkUWkFL4eVzcrr/I2nNmgyVQ==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 1f7fa42b43066cf6;
	Tue, 08 Dec 2026 16:37:19 +0000
X-Mizu-Trace-ID: 1f7fa42b43066cf6
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 17:37:17 +0100
Message-Id: <DNFHY9NB0WFJ.3R57R3HS33KI3@cknow-tech.com>
Cc: <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <shawn.lin@rock-chips.com>,
 <diederik@cknow-tech.com>, <michael.riesch@collabora.com>,
 <heiko@sntech.de>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
 <robh@kernel.org>, <daniel.lezcano@kernel.org>, <tglx@kernel.org>,
 <detlev.casanova@collabora.com>, <maz@kernel.org>, <david@ixit.cz>, "Chris
 Morgan" <macromorgan@hotmail.com>
Subject: Re: [PATCH V2 2/2] arm64: dts: rockchip: Add timer node for rk356x
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Chris Morgan" <macroalpha82@gmail.com>,
 <linux-rockchip@lists.infradead.org>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261117172842.65346-1-macroalpha82@gmail.com>
 <20261117172842.65346-3-macroalpha82@gmail.com>
In-Reply-To: <20261117172842.65346-3-macroalpha82@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_083726_176057_1CC65C4F 
X-CRM114-Status: GOOD (  13.71  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Nov 17, 2026 at 6:28 PM CET, Chris Morgan wrote:
> From: Chris Morgan <macromorgan@hotmail.com>
>
> Add the timer node for the rk356x. The timer is present at the SoC
> level and is register compatible with the rk3288 timer.
>
> Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
> ---
>  arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/b=
oot/dts/rockchip/rk356x-base.dtsi
> index 7e23f6983448..3c7178b013a5 100644
> --- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> @@ -1389,6 +1389,14 @@ i2c5: i2c@fe5e0000 {
>  		status =3D "disabled";
>  	};
> =20
> +	timer0: timer@fe5f0000 {
> +		compatible =3D "rockchip,rk3568-timer", "rockchip,rk3288-timer";
> +		reg =3D <0x0 0xfe5f0000 0x0 0x1000>;
> +		interrupts =3D <GIC_SPI 109 IRQ_TYPE_LEVEL_HIGH>;
> +		clocks =3D <&cru PCLK_TIMER>, <&cru CLK_TIMER0>;
> +		clock-names =3D "pclk", "timer";
> +	};
> +

On both Quartz64-B (RK3566) and NanoPi-R5S (RK3568) I get sth like this:

```
root@nanopi-r5s:~# cat /proc/interrupts | grep -i timer
  11:          0          0          0          0  GICv3                   =
    30 Level     kvm guest ptimer
  12:          0          0          0          0  GICv3                   =
    27 Level     kvm guest vtimer
  14:       6468       5630       4939       5619  GICv3                   =
    28 Level     arch_timer
  15:       1684       1379       1502       1342  GICv3                   =
   141 Level     rk_timer
IPI4:        375        585        679        586  Timer broadcast interrup=
ts
```

without this patch, there is no ``rk_timer``, only the others (109 + 32 =3D=
 141).
So feel free to include

Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # Quartz64-B, NanoPi=
-R5S

Cheers,
  Diederik

>  	wdt: watchdog@fe600000 {
>  		compatible =3D "rockchip,rk3568-wdt", "snps,dw-wdt";
>  		reg =3D <0x0 0xfe600000 0x0 0x100>;



