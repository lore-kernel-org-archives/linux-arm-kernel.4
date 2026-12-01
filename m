Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FC6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 05:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AGqN45EE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKQHGU90
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fG+jKIzQo0tto6fNH66QTENhDJui44rhOhZyzwhKH1Q=; b=AGqN45EEnxkbbAscsBh+KuXdWH
	nS5rCOjzYWB+zl4utBaNeT4hPqIaeF/Ri/4cj4FQYZF9EuuZn5d+7AFQ8RJ72s58XkfMjFzaEcY/M
	EDtD7TWqtE76eFI42BOM+oDlI8UhFyjsh/0LxnzrFG4cUxzTK/N6Wq40M3Iv/PtgojU1Bf7ZoBolD
	i/GoeST3fzXEGf2z3KmaZc5LdrleaFTyhb+vo5CHAfDYhyhj3QDuxBMd+XSokylKZz5HZXXzvdjbV
	PD4DLg/eiyUrxo5vPTLGOp3LaKYKjbHD7ova71tlDO1Q2sbYeFMIjxNMHn8JMIV9eNrh9aGLRuwus
	iZZprRyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGK5-00000006iQ7-1F3L;
	Tue, 01 Dec 2026 05:22:37 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGJz-00000006iOV-29yr
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 05:22:36 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so8713287f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102549; x=1796707349; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fG+jKIzQo0tto6fNH66QTENhDJui44rhOhZyzwhKH1Q=;
        b=mKQHGU90gICzrvit8SWWjkv8v23oI/+7eaGVAESi8Q4YBBURacJ64/YMkuGv3rkocn
         JQ/ig0KXSd+CmvLe80FRrFT69lGQZW0s+Xjfbr6lzUjbRvNKeOfo82sEjYHsgwvPjM+U
         yNTrB4Vih1pEmmDQnvv/4eYgzrik0pxV+pCJxl7cT3gFY3UDuHD7WjCXpPWAcFVLHmwI
         qWs7tHMKMKQ9zehjCyVKpZYhTeyDiI+KLPr4GcVu6J5fN+IvNMRLbHiHl+Kfh7cYcRgQ
         Nu7lBmnyuDcxphaH3rsl2z0sD+dIZXbXCzQFUUZbCWYQXHOQnoBjbllfFOjfsRGe0OxF
         a7QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102549; x=1796707349;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fG+jKIzQo0tto6fNH66QTENhDJui44rhOhZyzwhKH1Q=;
        b=AKdT/zy3p0q67AQx7KR9475LLwznMle+9eXJ8TEEDwWSvqjxkUCjvgRNboZIIG8wHW
         NopptsOrBVGVWriaH8GITzzh0BZS2TcCZYDzl4ZynUJTXzvYh/6R+Z6nwKEfkP6l9NLs
         ObWs5wmw3eZR6Av9t6H6TpiwH0CUK8NZz697TsJJ/l+b+9YFlulNlGqAVoWKGPLYYcUB
         A/KV7EXIVCHvN2rnqKuW7Yuh/uVm8qPELckaBubL3DYmC1Sss3L/sUgZcvFgDEf59dd8
         wB5TrsClTuafBtoLJK2lGeReHw2zJRt0Flu1TA0KaoTxxUVc/oET6SRgrDb6ea1boAU9
         iC+Q==
X-Forwarded-Encrypted: i=1; AL+hErGNe+Lng+FcpWBNHQ4XbJwqATZDVjfk4w+r2IWcXbMyvp9MQE+cHrVvUa6ot08q2mAm2CoYgrVRzOFCHwRPCpkw@lists.infradead.org
X-Gm-Message-State: APuU4Z9T0MQu6LhSSYxzZrKOupC/p2qhKXD9A81ekaOv44P6jN9M27tz
	AXz/G/bz+mTf8BEOSlaFbauVGCOSm0rXtKod2qTmFxs8elQNW9W1Rok0
X-Gm-Gg: AZFdTZc0wrjOoiSD8VxxRMPfzATKBc69rhx0TBHtnuGwFgY3c+k5lvCqZqbKsdo672B
	XG+0XETgj1gndwwzT5bgR2x6nNY6HhXuyBMpIUkrzqjNfS2UZkwHgDb3BeEQ22DvTh1YX6zet76
	vyUAM653PZ9MlDQI0uIJwBZdYnGeK7qn2ZjgrZYSBF8UETa1VfWbhcOoYCS7GEqXYqa4TWzXUCC
	Q863gw4YjjQaPjhm/vkcwlY2vDDAlfj/3dJFe8nV/PCSJ5WzKGyMdMaMTj+M530Ei2pnXGhkO1D
	2DJcXcOfEUZGO4Pc52eocd6osYLkS23RM2KaRgtRMNnOh874UxUYT/Sj9N6dlczQ+XIFksSQKpm
	TjpdqyXY308xMABW52i60G1LJ5u5zrIORkCsTrdoovsq2NZq5sFQLcsgVWNCEArG71f+WFFA9Tm
	Izrz0nkBm8zVxx19mk/1idHPT8XZSv9cqLe0pmFctvPpoDMSyNe+9LOVS2fDgHBe4LDYkA65aaj
	DZVGbyIgkawkVsbwaCdnPw2TkiLbL7pasCrBt4AwPeq2zwqjvEmxHg8jXoOAeaHLBnAacRB0Iql
	q1PHTMHU2Ji8JHC4wp2fb/iG70PtANjLJSeZVDNCvtWrRh/wLooZKLU8ePsndNJI3JqDrtjjWXT
	99wCAkvoYu/7hfFTaCg6tbCDr1FLb76UfifsneJs7rrqt8lADiR0lGFDB2iVfOW0JXeArFQnj0v
	pImln6/qgl2OplRR+8m27BE7UoEaLJAGA+zVqgjjgYNhW22vUy16z63TTa0q+02XZZOFlrv/qsc
	0lVw6KUfEwqvY2D3Y90UeTBeHecl8RJyDmDMiJmZwXHVq1QDcTqv685dNJrEe8Vx1KNHo45gs8=
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr781727835e9.22.1796102549545;
        Mon, 30 Nov 2026 21:22:29 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1800562175e9.4.2026.11.30.21.22.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:22:29 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: wens@kernel.org, samuel@sholland.org, Tim Douglas <me@timdoug.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, Tim Douglas <me@timdoug.com>
Subject: Re: [PATCH] ARM: dts: sun8i: a33: Add the Cortex-A7 PMU
Date: Tue, 01 Dec 2026 06:22:28 +0100
Message-ID: <cACh7CoRTFCbwq1N3-gbSg@gmail.com>
In-Reply-To: <20261201025741.74939-1-me@timdoug.com>
References: <20261201025741.74939-1-me@timdoug.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_212233_236543_0ECF2EE2 
X-CRM114-Status: GOOD (  13.84  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne torek, 1. december 2026 ob 03:57:41 Srednjeevropski standardni =C4=8Das=
 je Tim Douglas napisal(a):
> Add the Cortex-A7 PMU with one interrupt per core, GIC SPI 120-123.
> These match the arm-pmu IRQ resource (152-155) in the vendor 3.4 kernel
> and the PMU node in sun8i-h3.dtsi.

This also matches the A33 user manual, which lists PMU0-3 interrupts
at 152-155.

>=20
> Tested on a Miyoo A30 (R16) with perf stat.
>=20
> Signed-off-by: Tim Douglas <me@timdoug.com>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  arch/arm/boot/dts/allwinner/sun8i-a33.dtsi | 9 +++++++++
>  1 file changed, 9 insertions(+)
>=20
> diff --git a/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi b/arch/arm/boot/d=
ts/allwinner/sun8i-a33.dtsi
> index 36b2d78cd..7348fb110 100644
> --- a/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
> +++ b/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
> @@ -180,6 +180,15 @@ opp-384000000 {
>  		};
>  	};
> =20
> +	pmu {
> +		compatible =3D "arm,cortex-a7-pmu";
> +		interrupts =3D <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 121 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 122 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 123 IRQ_TYPE_LEVEL_HIGH>;
> +		interrupt-affinity =3D <&cpu0>, <&cpu1>, <&cpu2>, <&cpu3>;
> +	};
> +
>  	sound: sound {
>  		compatible =3D "simple-audio-card";
>  		simple-audio-card,name =3D "sun8i-a33-audio";
>=20
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>=20





