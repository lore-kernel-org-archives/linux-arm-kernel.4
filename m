Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FBD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KR+E1ylQ;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=hwHrKHjT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aFCnVa4PSybsymQeBmZnCHS/yFQVMn9syVb4DQOALFw=; b=KR+E1ylQapjju/
	U0ZBzY8tp8DNxeU2VeWpCfD0zRuWrrGmEelRlL57PiCo+5zlzH7V/+gm/+Xpin9FMV2fhnToxVCiJ
	FiTkhFzJavM7Dlcv27dv0rfv8+lYjKCyu2dbWvQ4QSd43hsEYJM2KtdAuku/WaSADDQetDPeZAlmg
	HdH2CrthOkDVdvgv5QuVvHn97isKGBFXlea9EX6J+3PV0RQYMqFzD6JzziElk93Yb0Lx5Yt+zkNk8
	JDq9uhIdPkoaZa1hyfe4Hhl1y6cwzh80jICVCzkI0nc2iBmg9oo4XgxjvllRyZCiDZrNWAWI35YZN
	66NQXmuiRqsnIWPkUi/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcqEG-00000005hyT-3rFZ;
	Sun, 13 Dec 2026 20:31:32 +0000
Received: from mout.gmx.net ([212.227.17.21])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcqED-00000005hxp-3W2W
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:31:31 +0000
DKIM2-Signature: i=1; m=1; t=1797193887;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
 d=gmx.net;
 s=s31663417:rsa-sha256:MRBOYZh4BZoFzRghcc8NdNdrMMme
   ZuhH/ETdjlhLjsD+1TvokPwzxj1Z80WiKiyMLcBMblt5UsYKZOGrRy0ocIPMEFZe3VRNMzs1Hxi
   yIbV7EhjxIY0+4GGLSdTcYCMV4vHi9lxAlY8OcdRPuy8YhEbIJVXQO7IJV6WggQYSHzzn6C+o8L
   Y7cUsni5oqZU/MmI5sJ/ApCbpU+aiplsn4Bj8QZru358Igi8USFx2zWrtpK0TQrUviOC8rct/ng
   RxwIhhlmjpXBZRTmJJXT7ODxHxLDHzGKtDWidaj2flXxRJdy2z836q6L8sjgzh/SL4yJscIbHi9
   DaAMl2bTf0GFog==;
Message-Instance: m=1;
 h=sha256:
   +Nv/YDv5MvqWifNntDEZeEhSqiAYf3d5d5yKXglV1Mk=:
   LPLNHoe2bFkussy3g60O4gYPC3SWeJa8FgrcklL0mPQ=,
  sha512:
   1StPW/RGhOWU5G9lVDB/wf+ErN3xVuhzT+4L30ciEZ0RoS5rci10dEz4vyrV6eVjczg+emoLKGZDtU+b2AkpdA==:
   fvsc34ZFOcvR8p63JTD084pMWijyF5ab91iKj8n/JfoRr/ClhfbF/pEiK9ZCBMrF/ffcRfj4MOXMbTtXMxacWQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1797193853; x=1797798653; i=wahrenst@gmx.net;
	bh=aFCnVa4PSybsymQeBmZnCHS/yFQVMn9syVb4DQOALFw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=hwHrKHjTenrvDfUOGHqPM6r4HJTwgnqY/c5aqCd+eSYswZ9elImIaOfa8A40wV2l
	 pZ/Ix3fKOezc/zvcoTC2YYEd/Ba6bSBSyam1BZcDAfTKpy6XGuj8WqrRFJ9TpTiNM
	 XRj6iS2NFtaD+K+zAH8uuKqWzlfItCvubSuRRuTQRl/98YTN0Sxh5XO7ilkh8oonU
	 UyxAf/m3Derd4vsdFeJqRBB+E9jrCkY2NDD7e2Y+mTAtRuje50ZPHHOTLuMBBpcR9
	 1hKUR3VfcymD94iIUM7YEMWPr6lkYfqekt0A5H6uYGAg3OolOXwJLYpkBHUTk21yV
	 nOP+gLUheaq4gnFaPw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MLQxX-1xtgeE03kJ-00PAzQ; Sun, 13
 Dec 2026 21:30:53 +0100
Message-ID: <0529c9b1-7fbb-414f-85f3-92c9529ef52b@gmx.net>
Date: Sun, 13 Dec 2026 21:30:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] arm64: dts: broadcom: rpi-5: Enable RP1 ADC
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>,
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Stanimir Varbanov <svarbanov@suse.de>,
 Andrea della Porta <andrea.porta@suse.com>
Cc: Phil Elwell <phil@raspberrypi.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
 Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171954.86438-3-cheng-yang.chou@linux.dev>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20261213171954.86438-3-cheng-yang.chou@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:88vnfugSQQbqvAtk+uRE1AGkWG03ncQ1+h6ZCSb9GM/OwX9JVxb
 cQJiFGCUle5Ecl8vkdTmOJfv3zO6VzO4CH1icU2SxSaQv5d+AqpAjMP5ENdlZNS/CRutPSg
 3j/Q8wmt9YEliaYKPdwBRYndIkbU4w3sytldrRXh8hk2YLOYE8EfhbzQ07g+Zh2OJYOv5rb
 Wi3eO0OJWGL2o/OLwKd2Q==
UI-OutboundReport: notjunk:1;M01:P0:e+9Fmt5x+y0=;t4wiAcRbO/UChVJM95xqWYGO3UX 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 ZJoiMJ8uxFuhq5Lbgw0eYKnC0cvMfgMZv6V7g==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_123130_170271_8F189126 
X-CRM114-Status: GOOD (  15.32  )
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
X-Spam-Status: No, score=-19.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Am 13.12.26 um 18:19 schrieb Cheng-Yang Chou:
> From: Stanimir Varbanov <svarbanov@suse.de>
>
> The RP1 ADC on the Raspberry Pi 5 takes its reference from the 3.3V
> rail. Describe that rail as a fixed regulator and enable the ADC.
according to [1] & [2] there are multiple 3.3V rails on the Raspberry Pi=
=20
5 PMIC. So we better use the exact name VREF_3V3. AFAIK the reason why=20
we need to use a fixed regulator is that the PMIC is controlled by the=20
VideoCore firmware. Please add this reason to the commit log or maybe=20
even better as a comment in the devicetree.
>
> Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
> Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> ---
>   arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts | 13 +++++++++++++
>   1 file changed, 13 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm=
64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
> index 75b262e292cd..e387d6df3d9b 100644
> --- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
> +++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
> @@ -16,6 +16,14 @@ / {
>   	aliases {
>   		ethernet0 =3D &rp1_eth;
>   	};
> +
> +	rp1_vdd_3v3: regulator-rp1-vdd-3v3 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vdd-3v3";
Please adjust the name (see above)

Thanks

[1] -=20
https://github.com/schlae/cm5-reveng/blob/7fe61ca8/README.md?plain=3D1#L12=
4
[2] - https://rpi.dpetzel.info/pi5/pmic/
> +		regulator-min-microvolt =3D <3300000>;
> +		regulator-max-microvolt =3D <3300000>;
> +		regulator-always-on;
> +	};
>   };
>  =20
>   &pcie2 {
> @@ -41,6 +49,11 @@ dev@0,0 {
>   	};
>   };
>  =20
> +&rp1_adc {
> +	vref-supply =3D <&rp1_vdd_3v3>;
> +	status =3D "okay";
> +};
> +
>   &rp1_eth {
>   	assigned-clocks =3D <&rp1_clocks RP1_CLK_ETH_TSU>,
>   			  <&rp1_clocks RP1_CLK_ETH>;


