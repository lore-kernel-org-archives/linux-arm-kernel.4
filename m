Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC71606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 19:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2rmcw75x;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYjjcVw3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iP2bHNjdLcZXjTuLFtdklPJ+dpoqlR/27Gb/k964GrI=; b=2rmcw75xk6U7LSUUpNFlCHDbJB
	o4yE5j9bmxX2Losp0lml5cdHtDXa57NjAC++x6u2I7ED8+eHpOXv/f3mf5agMQfFmQlUe/9w37uwd
	urRZQE29RsQITVy43g/Wj9+Wu7n0twmTbD4p1K1RKSDv+UUG7KuBGwmv0pHi1s+VPo3RWc43Hvgsj
	Q/qQdoBcvPvBtKYlBj3SJ/zyrsI6Xcd92OxbcKIJFE0GnB1wVTDLlHuC4kG3+yBFRRKwEUShQcMDs
	rGtLVU9/BpDZ5JqqTMQb5PEuAhsELl37Tjwz6TQfs1i34u2yZN/f+zfmgL6EtNxFTHh3oI5Soz9dt
	p3m3EB9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk8F-0000000GRoM-47ES;
	Thu, 10 Dec 2026 19:48:47 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk8D-0000000GRnV-1DsR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 19:48:47 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4a9be758734so98981f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796932123; x=1797536923; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iP2bHNjdLcZXjTuLFtdklPJ+dpoqlR/27Gb/k964GrI=;
        b=gYjjcVw3bAmzl3Dvje975Sjanrot5xrxiiwmzByu2OXs8a6TcD7vTzvqvAItcofaVv
         TWJgX3X3VHB/eLom3nehQEnW/cuBAGZ1831AFOR/XabhbELWuu1uziGsTP3sLVSLTA1I
         K/grKGIE8ZOEWEk+SJemk8dHrMPr+sQrh2I8Rnf9sX4pwxF8ylsxM2kkjvTBdUeP3jID
         WPAtTiYH9JKN8yHqpNVE5JyZcrfXLAP2wq9R56KqvPBU55j+JYEA9cpUvwvSMCDdh1mD
         tG2xWohuMb0fxPfOBe6zlpDCHqWWmPcAulRjWRSxSl8Y3M/v/k31mOmyLvZ9/E4ldbN4
         XuXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932123; x=1797536923;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iP2bHNjdLcZXjTuLFtdklPJ+dpoqlR/27Gb/k964GrI=;
        b=YgMj927QFXfN8tZ5h/5nKWkP7gmFmW7FldN+Q6PQDbVvDe56Bd+JuBAOJm6dAr3M5B
         IsDuaNcL8Swnw22rF2/i/SbzSz5WaSZU0WpizwnlzJtt+nCLKPBPOIq0kQSKY9qdD46s
         eJMphQstRBAhXroFfOCYTfNFk/o89m5adPeAkemZLUiwZDkWKc8nsqB4bxm40EpQbGe9
         SDvEyzMy16dD6KPHfUsU+WG8hVQni7jaBo55b2h+HSaFDOqtQpTJkqmISMxImT7+uqQO
         asyPFL+KQ4uQ0CoqZhd8WO5f+hBXieXLDR3i7jap941c8NSZ/RRI27pfNOfihtuqesKd
         HSbA==
X-Forwarded-Encrypted: i=1; AL+hErEcGD1XcyNDf94luJgzOqxIrXZdZ9BoiLMpkitZH0dBh5DLe3aWinEg/V8NIYf/TJSRnUZ1eLngDDbvOs8JnkTO@lists.infradead.org
X-Gm-Message-State: AB4q+uFnGPJOs7577U4y24av9XWP/lkV0G+rz4LCniZPG9Uj91KokpiI
	enBZeLWlFJAH+MLIaWacrt1tFUSQhWCOSlwD5p0K2YIHh/7bLl0gndxw
X-Gm-Gg: AZFdTZfylBGX7HOg/cIISXvEMb3CxlldfpNI2NnYDj1b/nD7f7ANjoKXA2q/eUlpVYV
	n7S16q2YKiV3lPz1jEfgtZVE4hRyI/qzgEnPOIOQ0IrmH2uI+5YtADQH66GAurRusQ4vdChXWy8
	EHlrfCfuvmB9miAjed0JYw/gjJcz0qEXggW8DtdCuKDJmEXle0Z1pyDAen0Zyz7jNnw+00kZNb4
	pEsWhE8sPdRGaixjpkmK3vDTp5cLiK7f9EsHjIL5CdocxcL+YoEcWUHVQS18+5V8HzCOSd6BE0E
	FiGRpdHxJza2is8hlBXC5mF1Jxh28n2jkP1lBuMcNCtEsLAwwgIi2oF17+MnRPyUYBplBtRWcRZ
	vLxkgG1qYp+tYVC0LAqfy8GLEPPrCsr/S1Ac+rqgvr4fWwZoY+6etyYXs5KKPJGi6lCIGSWefH3
	Pdp+tHUH3/6jfFf4B7yo1eK/tX4VxJ2BfsTXtscZctRmFUM6H/Mij3c/9Ebic3vUm9xQxiVhaSs
	ognkuZUBR/PHw17TAkDwrGG/VBLLZxOxjKyrIEQQaoopmboX42C11jZQx77rt53FAftyMEj7wBf
	YazKr6Bct1ictBZQbNPQoRsdSbvQkORNaeQ7Nfro++v+jj+90IHlR45d6zxCDSFj4xo+WKyKaJp
	qx5NEmlZvRKNqegw8YpJd4iHtiYlmbOTGskxkpJ/BIlfy2XSpjt4Y05sSMdcekGuXZNsFMDMusJ
	MVupJ4sAyYsedwQP+eVibWsjpfiNRT+g/hgdtRmLKn2p7UF5erxK/4ZxkrmPw4CUDcqpqXuS82+
	OxYL6eXhMKanPLoyIVSuFSHaU9GdaeOUx+jIVfpsx3i/J8zHhAHZb6E6hcyLj6Pkw==
X-Received: by 2002:a05:6000:2212:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4e33dc028bbmr444997f8f.45.1796932123307;
        Thu, 10 Dec 2026 11:48:43 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b75afsm375172f8f.53.2026.12.10.11.48.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:48:42 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Samuel Holland <samuel.holland@sifive.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Han Gao <gaohan@iscas.ac.cn>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Maxime Ripard <mripard@kernel.org>, gaohan@iscas.ac.cn
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Paul Walmsley <paul.walmsley@sifive.com>, Palmer Dabbelt <palmer@sifive.com>,
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-rtc@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>,
 Han Gao <rabenda.cn@gmail.com>
Subject: Re: [PATCH v2 14/17] riscv: dts: allwinner: add the Allwinner V861 SoC
Date: Thu, 10 Dec 2026 20:48:40 +0100
Message-ID: <go_MdTLvQB2J29lX9w1LtA@gmail.com>
In-Reply-To: <20261208-v861-v2-14-5f227d05c20a@iscas.ac.cn>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-14-5f227d05c20a@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_114845_401650_7AF4FEFF 
X-CRM114-Status: GOOD (  13.54  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne ponedeljek, 7. december 2026 ob 17:09:53 Srednjeevropski standardni =C4=
=8Das je Han Gao via B4 Relay napisal(a):
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> Add the V861 SoC with its two C907 harts, PLIC, ACLINT devices, clock
> controllers, RTC, pin controllers and UART0.
>=20
> The cache geometry, PMU events and ISA extensions come from the V861 and
> C907 manuals. The C907 is RVA22 compatible.
>=20
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  arch/riscv/boot/dts/allwinner/sun252i-v861.dtsi | 295 ++++++++++++++++++=
++++++
>  1 file changed, 295 insertions(+)
>=20
> diff --git a/arch/riscv/boot/dts/allwinner/sun252i-v861.dtsi b/arch/riscv=
/boot/dts/allwinner/sun252i-v861.dtsi
> new file mode 100644
> index 000000000000..673ce77c62ad
> --- /dev/null
> +++ b/arch/riscv/boot/dts/allwinner/sun252i-v861.dtsi
> @@ -0,0 +1,295 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
> +/* Copyright (c) 2026 Han Gao <gaohan@iscas.ac.cn> */
> +
> +#include <dt-bindings/clock/sun252i-v861-ccu.h>
> +#include <dt-bindings/clock/sun252i-v861-r-ccu.h>
> +#include <dt-bindings/clock/sun6i-rtc.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
> +#include <dt-bindings/reset/sun252i-v861-ccu.h>
> +#include <dt-bindings/reset/sun252i-v861-r-ccu.h>
> +
> +/ {
> +	#address-cells =3D <2>;
> +	#size-cells =3D <2>;
> +
> +	cpus {
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +		timebase-frequency =3D <24000000>;
> +
> +		cpu0: cpu@0 {
> +			compatible =3D "csky,c907", "riscv";
> +			device_type =3D "cpu";
> +			reg =3D <0>;
> +			d-cache-block-size =3D <64>;
> +			d-cache-sets =3D <64>;
> +			d-cache-size =3D <16384>;
> +			i-cache-block-size =3D <64>;
> +			i-cache-sets =3D <64>;
> +			i-cache-size =3D <16384>;
> +			mmu-type =3D "riscv,sv39";
> +			next-level-cache =3D <&l2_cache>;
> +			riscv,isa-base =3D "rv64i";
> +			riscv,isa-extensions =3D "i", "m", "a", "f", "d", "c", "b", "v",
> +				"zic64b", "zicbom", "zicbop", "zicboz",
> +				"ziccamoa", "ziccif", "ziccrse",
> +				"zicntr", "zicond", "zicsr", "zifencei",
> +				"zihintntl", "zihintpause", "zihpm", "za64rs",
> +				"zawrs", "zfa", "zfbfmin", "zfh", "zca", "zcb",
> +				"zcd", "zba", "zbb", "zbc", "zbkc", "zbs",
> +				"zkt", "zvfbfmin", "zvfbfwma", "zvfh",
> +				"sscofpmf", "sstc", "svade", "svinval",
> +				"svnapot", "svpbmt";
> +			riscv,cbom-block-size =3D <64>;
> +			riscv,cbop-block-size =3D <64>;
> +			riscv,cboz-block-size =3D <64>;
> +
> +			cpu0_intc: interrupt-controller {
> +				compatible =3D "riscv,cpu-intc";
> +				interrupt-controller;
> +				#interrupt-cells =3D <1>;
> +			};
> +		};
> +
> +		cpu1: cpu@1 {
> +			compatible =3D "csky,c907", "riscv";
> +			device_type =3D "cpu";
> +			reg =3D <1>;
> +			d-cache-block-size =3D <64>;
> +			d-cache-sets =3D <64>;
> +			d-cache-size =3D <16384>;
> +			i-cache-block-size =3D <64>;
> +			i-cache-sets =3D <64>;
> +			i-cache-size =3D <16384>;
> +			mmu-type =3D "riscv,sv39";
> +			next-level-cache =3D <&l2_cache>;
> +			riscv,isa-base =3D "rv64i";
> +			riscv,isa-extensions =3D "i", "m", "a", "f", "d", "c", "b", "v",
> +				"zic64b", "zicbom", "zicbop", "zicboz",
> +				"ziccamoa", "ziccif", "ziccrse",
> +				"zicntr", "zicond", "zicsr", "zifencei",
> +				"zihintntl", "zihintpause", "zihpm", "za64rs",
> +				"zawrs", "zfa", "zfbfmin", "zfh", "zca", "zcb",
> +				"zcd", "zba", "zbb", "zbc", "zbkc", "zbs",
> +				"zkt", "zvfbfmin", "zvfbfwma", "zvfh",
> +				"sscofpmf", "sstc", "svade", "svinval",
> +				"svnapot", "svpbmt";
> +			riscv,cbom-block-size =3D <64>;
> +			riscv,cbop-block-size =3D <64>;
> +			riscv,cboz-block-size =3D <64>;
> +
> +			cpu1_intc: interrupt-controller {
> +				compatible =3D "riscv,cpu-intc";
> +				interrupt-controller;
> +				#interrupt-cells =3D <1>;
> +			};
> +		};
> +
> +		l2_cache: l2-cache {
> +			compatible =3D "cache";
> +			cache-block-size =3D <64>;
> +			cache-level =3D <2>;
> +			cache-sets =3D <128>;
> +			cache-size =3D <131072>;
> +			cache-unified;
> +		};
> +	};
> +
> +	osc24M: osc24M-clk {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		clock-frequency =3D <24000000>;
> +		clock-output-names =3D "osc24M";
> +	};
> +
> +	pmu {
> +		compatible =3D "riscv,pmu";
> +		riscv,event-to-mhpmcounters =3D
> +			<0x00003 0x00006 0x0007fff8>,
> +			<0x00008 0x00009 0x0007fff8>,
> +			<0x10000 0x10003 0x0007fff8>,
> +			<0x10008 0x10009 0x0007fff8>,
> +			<0x10019 0x10019 0x0007fff8>,
> +			<0x1001b 0x1001b 0x0007fff8>,
> +			<0x10021 0x10021 0x0007fff8>,
> +			<0x10028 0x10029 0x0007fff8>;
> +		riscv,event-to-mhpmevent =3D
> +			<0x00003 0x00000000 0x000000a5>,
> +			<0x00004 0x00000000 0x000000a6>,
> +			<0x00005 0x00000000 0x00000036>,
> +			<0x00006 0x00000000 0x00000038>,
> +			<0x00008 0x00000000 0x00000027>,
> +			<0x00009 0x00000000 0x00000028>,
> +			<0x10000 0x00000000 0x0000000c>,
> +			<0x10001 0x00000000 0x0000000d>,
> +			<0x10002 0x00000000 0x0000000e>,
> +			<0x10003 0x00000000 0x0000000f>,
> +			<0x10008 0x00000000 0x00000001>,
> +			<0x10009 0x00000000 0x00000002>,
> +			<0x10019 0x00000000 0x000000a4>,
> +			<0x1001b 0x00000000 0x000000a3>,
> +			<0x10021 0x00000000 0x00000003>,
> +			<0x10028 0x00000000 0x00000036>,
> +			<0x10029 0x00000000 0x00000038>;
> +		riscv,raw-event-to-mhpmcounters =3D
> +			<0x00000000 0x00000001 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000002 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000003 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000005 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000006 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000007 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000008 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000009 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000000b 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000000c 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000000d 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000000e 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000000f 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000016 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000001b 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000001c 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000001d 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000001f 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000020 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000021 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000023 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000025 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000027 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000028 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000029 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000002a 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000030 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000036 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000038 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000009b 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000009c 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000009e 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000a3 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000a4 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000a5 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000a6 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000a7 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000a8 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000a9 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000aa 0xffffffff 0xffffffff 0x0007fff8>;
> +	};
> +
> +	soc {
> +		compatible =3D "simple-bus";
> +		#address-cells =3D <2>;
> +		#size-cells =3D <2>;
> +		interrupt-parent =3D <&plic>;
> +		ranges;
> +		dma-noncoherent;
> +
> +		pio: pinctrl@2000000 {
> +			compatible =3D "allwinner,sun252i-v861-pinctrl";
> +			reg =3D <0 0x02000000 0 0x400>;
> +			interrupts =3D <67 IRQ_TYPE_LEVEL_HIGH>, <71 IRQ_TYPE_LEVEL_HIGH>,
> +				     <73 IRQ_TYPE_LEVEL_HIGH>, <75 IRQ_TYPE_LEVEL_HIGH>,
> +				     <77 IRQ_TYPE_LEVEL_HIGH>, <79 IRQ_TYPE_LEVEL_HIGH>,
> +				     <81 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&ccu CLK_APB0>, <&osc24M>, <&rtc CLK_OSC32K>;
> +			clock-names =3D "apb", "hosc", "losc";
> +			gpio-controller;
> +			#gpio-cells =3D <3>;
> +			interrupt-controller;
> +			#interrupt-cells =3D <3>;
> +
> +			uart0_ph_pins: uart0-ph-pins {
> +				pins =3D "PH9", "PH10";
> +				function =3D "uart0";
> +				allwinner,pinmux =3D <5>;
> +				bias-pull-up;
> +			};
> +		};
> +
> +		r_pio: pinctrl@2000540 {
> +			compatible =3D "allwinner,sun252i-v861-r-pinctrl";
> +			reg =3D <0 0x02000540 0 0x60>;
> +			interrupts =3D <85 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&ccu CLK_APB0>, <&osc24M>, <&rtc CLK_OSC32K>;

shouldn't be apb clock <&r_ccu CLK_R_APB0>?

Best regards,
Jernej

> +			clock-names =3D "apb", "hosc", "losc";
> +			gpio-controller;
> +			#gpio-cells =3D <3>;
> +			interrupt-controller;
> +			#interrupt-cells =3D <3>;
> +		};
> +
> +		ccu: clock-controller@2001000 {
> +			compatible =3D "allwinner,sun252i-v861-ccu";
> +			reg =3D <0 0x02001000 0 0x1000>;
> +			clocks =3D <&osc24M>, <&rtc CLK_OSC32K>, <&rtc CLK_IOSC>;
> +			clock-names =3D "hosc", "losc", "iosc";
> +			#clock-cells =3D <1>;
> +			#reset-cells =3D <1>;
> +		};
> +
> +		uart0: serial@2500000 {
> +			compatible =3D "snps,dw-apb-uart";
> +			reg =3D <0 0x02500000 0 0x400>;
> +			interrupts =3D <2 IRQ_TYPE_LEVEL_HIGH>;
> +			reg-shift =3D <2>;
> +			reg-io-width =3D <4>;
> +			clocks =3D <&ccu CLK_BUS_UART0>;
> +			resets =3D <&ccu RST_BUS_UART0>;
> +			status =3D "disabled";
> +		};
> +
> +		r_ccu: clock-controller@7010000 {
> +			compatible =3D "allwinner,sun252i-v861-r-ccu";
> +			reg =3D <0 0x07010000 0 0x400>;
> +			clocks =3D <&osc24M>, <&rtc CLK_OSC32K>, <&rtc CLK_IOSC>,
> +				 <&ccu CLK_PLL_PERIPH0_200M>;
> +			clock-names =3D "hosc", "losc", "iosc", "pll-periph";
> +			#clock-cells =3D <1>;
> +			#reset-cells =3D <1>;
> +		};
> +
> +		rtc: rtc@7090000 {
> +			compatible =3D "allwinner,sun252i-v861-rtc",
> +				     "allwinner,sun50i-r329-rtc";
> +			reg =3D <0 0x07090000 0 0x400>;
> +			interrupts =3D <138 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&r_ccu CLK_BUS_R_RTC>, <&osc24M>,
> +				 <&r_ccu CLK_R_AHB>;
> +			clock-names =3D "bus", "hosc", "ahb";
> +			#clock-cells =3D <1>;
> +		};
> +
> +		plic: interrupt-controller@30000000 {
> +			compatible =3D "allwinner,sun252i-v861-plic", "thead,c900-plic";
> +			reg =3D <0 0x30000000 0 0x4000000>;
> +			interrupts-extended =3D <&cpu0_intc 11>, <&cpu0_intc 9>,
> +					      <&cpu1_intc 11>, <&cpu1_intc 9>;
> +			riscv,ndev =3D <150>;
> +			interrupt-controller;
> +			#interrupt-cells =3D <2>;
> +			#address-cells =3D <0>;
> +		};
> +
> +		aclint_mswi: interrupt-controller@34000000 {
> +			compatible =3D "allwinner,sun252i-v861-aclint-mswi",
> +				     "thead,c900-aclint-mswi";
> +			reg =3D <0 0x34000000 0 0x4000>;
> +			interrupts-extended =3D <&cpu0_intc 3>, <&cpu1_intc 3>;
> +		};
> +
> +		aclint_mtimer: timer@34004000 {
> +			compatible =3D "allwinner,sun252i-v861-aclint-mtimer",
> +				     "thead,c900-aclint-mtimer";
> +			reg =3D <0 0x34004000 0 0x8000>;
> +			reg-names =3D "mtimecmp";
> +			interrupts-extended =3D <&cpu0_intc 7>, <&cpu1_intc 7>;
> +		};
> +
> +		aclint_sswi: interrupt-controller@3400c000 {
> +			compatible =3D "allwinner,sun252i-v861-aclint-sswi",
> +				     "thead,c900-aclint-sswi";
> +			reg =3D <0 0x3400c000 0 0x1000>;
> +			#interrupt-cells =3D <0>;
> +			interrupt-controller;
> +			interrupts-extended =3D <&cpu0_intc 1>, <&cpu1_intc 1>;
> +		};
> +	};
> +};
>=20
>=20





