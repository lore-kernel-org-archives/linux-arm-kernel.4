Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199B6606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 07:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z70IX7Tc;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gBXTL17b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=; b=z70IX7TcJNUqdCXG1YguQ5OIIm
	CjYaJCZsYVS7XopxK6gCv3ysCy5aIEo9xlXRsNTwbP8BX6ztB5eUzTa4t321+onJW6FjxqxmpRTdD
	lVnjYgsL/G+20KGeyCVgOyjz4FwepIjg9bymklOZwNa1ae3ddyZlgkVX03sOOP0cDy5F2ILKShb9S
	G1ViOTWAq+L0FtOPNLVkMwYxB9l/Vw88w2gDP4J7xw4CP4Sn62izspp/y4aQsTzDxRo1LWLRjx5DT
	9g16qyP1zTcO3jyXeg0Tea8HHwMYwWY3DarkttxpUQ6vJXRb458XyR8HIFlRzxygjkRsuQB1ZfgSW
	uWwU7K6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSEQ-00000001S0p-2dti;
	Fri, 18 Dec 2026 07:18:22 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSEF-00000001Rya-43fI
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 07:18:16 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so12383655e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 23:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797578290; x=1798183090; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
        b=gBXTL17bVpMVrTmKd4Z8Mj6JJIvXAH/VWcrScl4V0lyGGRxdJQ66TqnVewdlBgAnoZ
         WRGC7AR99rVvodRgTlYATYlDlFkTO0SmpxSRXpYqJkE3smNdU+M+JNnpi3rQpwRvAGYL
         veziWudkwAYHSate9Ok0fR/a3QFEudqewfmC40V6+PcV/3JglCm5L8Uojl2u4Ky4Fwm7
         NEfD91x42CWGSbfNEziCvAjPMX+N7BYItCbfuPlzWxTvbrch4EXyPwBjZtzyTF+80pSd
         XQyHQH9JmYOfC/IPxbbQrcwyv49tjypUt0mu5B8e0RSElrBcYjvqxOhtuane0KTKuFEy
         dQog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578290; x=1798183090;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
        b=Fl3ZdwMRhyG1Xti+iN2nYJIbdqU02qNqB6WCOqYwpsBpU3gl5YvGuNyfvFXJ7/Jetw
         VEC7n7lIwjqeMz/yre3FXgv4h5PwkorUwWrqPUqy0SIcEdUgX7wJ0ucp4/snPo6cduJ/
         WOJud22cy34IzIf5JwKEAlbjhPlp/wCIQgGzpDHJpSivj52mzQLPPFQqBI/F6Df2vhPw
         4tXEH2dwawGcY3f/EuSNoQJQwxXdgpy0xmxMwkiddQC6P/jQ0d/ruFhwgD6O2XJb+Ss0
         YXi6QpL8D4S4QS1ohf08frlUemrVEb2w+2HmZnBntQBGjGjjIGFMLGvKQpER6Sau+Y+t
         hFZQ==
X-Forwarded-Encrypted: i=1; AL+hErF2VBN8L0So3+tndXq779GdGPQIo/nOlyoRQYdm237cwtDTxnQ9sN7kS1uCoE4bVghWLvAx6CZuaIcTOzjxWG6w@lists.infradead.org
X-Gm-Message-State: AB4q+uG5OZjyvCEanmC+ZEG7v49e5Ylyj6FHCG9x7DZXWvEMCCXkwOfU
	QRSaIFdaXk82srR4PQt4BysB6LcQ0FMlA3Kn864IrzaM57JFi7DgSFg0/25nLCtea7s=
X-Gm-Gg: AZFdTZfxzt8Dk/PiGUtPkJX58WvlwLsWK9SCNQyHrpT7BDUIzp8IZCf7tPMc0zpr9T3
	x1ZJpOzE6FUC1uLiXd7MKtf07dthWckukLDyMUDFv4ZUtgSm/UawZ+zHG8CmkD093pIADCcv6vK
	bOVtmitymfQGDq1HTVgVkifVXvsQ4RWKhP1T4IY3/u+nqzFC/1q53CxCu6JwfiTFVXXQG0AOV6p
	HR4QbBs1FngtPRz34a0x2X/ydp/RgCDo0QPX1K2tvaCQ5PsVD1RQ47wuqcIpqokckDbNNWxpC+0
	jNGzyCIv6nzPeQ+GJps/JRGgVSkcNQ+vexYvl31elvsrJ5XW3cPLzc1kO9Dlzpq0NuGsNvw+x+3
	xklFVKwY/iqmE+IZRs/jGYEnT9KuGoElQPFS05hdfgejKdgXmsiOkKCWIExDV5X1AwoXglwdRcg
	W+GkEnMyyTkbanTwcniRflTcQ55RGG1xFnoGcFmF7gCedV2hbaee3I+l7n5n9GXB+7CNEbnDUG7
	SZnm3Menu1RCng1+s8ihaIaQfK7vnx0hF/KTmbCWiqhzePPslVhiChlKwap+TelnuoFRzltip0o
	kxQETSvTP2tRfHg21DUXtxZ/iDIPckKwg9HYlCWomJvHSbEmkP8GqazVM4plzmZHG4sMxEFcSg3
	Q
X-Received: by 2002:a05:600d:1c:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bd9e0c085cmr58858425e9.25.1797578290109;
        Thu, 17 Dec 2026 23:18:10 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm16518380f8f.42.2026.12.17.23.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:18:09 -0800 (PST)
Message-ID: <658e25bfa6561bf7c7eac1dcf87faed14da9784b.camel@linaro.org>
Subject: Re: [PATCH 07/11] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>, Andy Shevchenko	 <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin	 <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Vincent
 Guittot <vincent.guittot@linaro.org>
Date: Fri, 18 Dec 2026 07:18:50 +0000
In-Reply-To: <ayHQrCAtM1DkzFXJ@ashevche-desk.local>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
	 <20261215-s2mpg1x-odpm-v1-7-4e28d6b77caf@linaro.org>
	 <ayHQrCAtM1DkzFXJ@ashevche-desk.local>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_231813_682653_9D5A81B5 
X-CRM114-Status: GOOD (  13.47  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andy,

On Wed, 2026-12-16 at 01:43 +0200, Andy Shevchenko wrote:
> Nice, but please, split this most likely AI generated code to a few phase=
s.
> Start with bare minimum to support one type of the device (I see there ar=
e at
> least two supported) and add feature-by-feature in a form of a patch seri=
es.
>=20
> 1700 lines is hard to review from scratch.
>=20
> Also make a commit message readable, and not a Dostoevsky novel.

I thought it'd be nice to have all the info. Anyway, I think the new versio=
n
is easier to digest.

> While deleting the code for this email to be shorter I briefly looked at =
it and
> it is not so bad, but due to length it's hard to review.

Thank you for having had a brief look nevertheless. Version 2 is adding
this driver more incrementally.

Cheers,
Andre'

