Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF48606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 09:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a5lhcfwi;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=drgzTrQm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=; b=a5lhcfwiaSjkBLJyjilORwtQHt
	fGq6ICExdtr4ycHP7iRtaP+oPJaTrFNX+cmO7E2H5XwM0Ysp6ogvHmoNZMIyrAFzmvpLjQ6pFxhqR
	ZzyvVoPt60/xwPWFwRA/yAWyp4E7J/Ln6F4h0cwEmeSq8VHCvUGVtkPxQ4CFXnzeFOy38ffoYZMR5
	74Bh2uohrMj+rixb0LK7f755119K09wqOfpt0L9WbF/DKjWGlEikNd3Udwq6sqfl8MXZkeNzhm6YY
	h2L2D9ShdPodKhi/DxfSHuNiH1MuoJu80PvOpeWnd21IW4VCtgVWA3PspAZza5NBQRqQ9HlrYg8ki
	ESQFRJzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgINV-0000000CsKQ-0Usg;
	Wed, 23 Dec 2026 09:11:21 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgINQ-0000000CsK1-048a
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 09:11:19 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so866804f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 01:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798017074; x=1798621874; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
        b=drgzTrQmSTR8MuyBh3ZJtccMeYJ9t4+Yeg6CKzwe3EF0HqbaI76g3K1QYqa2wo1DCS
         G7K1cdjBnimIAuy+4h6a0LY/3+1HhA0Y7xEhmcIOPG1HBkJ4yAqHuiGbjc+ISHdZ+VJT
         Nv8RObMP6rnfU7KmHa5vLr0A/OWz9N7oJnbtuoAZa2FBkYWp8uFtZstXGGYgMs08S9KR
         efa6yqyrwPJDG3zgGRlRwVUjdL4t3ooI0VhAmvArZrZfAMqKPCVDEmc3+BOv7lbmHt6M
         kcwPP+0VaGZpua2ozVQXfLVYoplMm/dn1yRvkwvlVowKPT1lGWA3NLTMuQkIUGshidGO
         0MMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017074; x=1798621874;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
        b=1Rq7EAX46SWdIYerHCzh9CagYwwmHuW4LDZdjfs0TU93qm9NqmNkubEnVN42iQhoU5
         KjnGy5HhHlNJxQFxjs6OVfPAdFR6UerYUZ6+Cm1ye/47/LjhYbvCfqzOgk6qXBmE0//u
         SoM551U5ZC+nzzwFvLngDZ2Eoo2NQ3x0ptZA2u/LsDPXBc7m2rba1rjod73D2NTcVXfs
         Z84xeE2ECSTJ0MeNumcFyFPTi7n4GGG5gkPtmUblR/8Sq4ws0ngxuFJCD0ZbDcSEpScO
         O8EybRK+4+WmO7QbkeFHzrSS/cDjymspvxPiaaSU2NF1RtLL14mUpHA3wdfVAJJJj9KV
         nglg==
X-Forwarded-Encrypted: i=1; AL+hErGz7Vf+IgNUNiPMPPyY18qpmdAM4TY93gq82sKGleQynRMVc02vLU+q5Db37GbZRsk1jYQBNqUuBEm/H9ZasbUY@lists.infradead.org
X-Gm-Message-State: AB4q+uFTYdyn8/yZ8tvpoecJxBimnwlVt6P6iAOOKClJlmh/RGCmAjFW
	A9WjAVJXvHmIAxwHM218+E7N9Z2HkfH8syzlj92YwNhNFvGNawXnpIRN0Q+/lsWjn30=
X-Gm-Gg: AZFdTZdsRJkfjpQbiQqSx+XOWlvBqYDluAvcHX+SaEzC+lSlpDajY8ReF95N0g46beH
	4IJNeVajABMfuJv2RkeE6s8Q1joiKfQdu3IjUe3E34Lepot8ZfaokznOde/rWYyZfUgrh3aW3Bz
	DIdoVGlNFulvUwtozgE9CDq5nQcUNWDNx2tWt56y5lpua3LgzR4UsI4RDOk/r9L1zg4X6aHCu9A
	W7A3YxYGJEOZBcybqrxtMUlGSELRtV+qq36jZEGoUDg0lpT0ZiW3jZDrdSmeXyeLTixj8dw75Xr
	U7YsQyikkx60+9hXrjQlaoA1GhOegNw4LZ8H9u/qbCeECXJ/1iBCaMEKm9Ltsl5yevcPy3A65TF
	HGGtwJLLQjdV8G/brDje/CaMhJOpLQTV3MaFhn2bbilJDBlH2wnxPp/zBO14iCTK3UwcIMGqFsM
	pHbmvna7hVWzvRQyVcImbWJu3J48FIMyfxwwFuQ48elfIOu7ACmGLMDQ7BoN+3vdim92vAsWZQr
	rflqtparTRNrU3AV3P07dqxmDgZ4k4SK8+bqSt04Dh1H4BeCQ3B/erG3MRZB3rKFHR7o1hmY7hE
	twIjC7Y6fqgiCoXXliGXD+xqWyPbeoBHldsGp0u5yZQb/6H33fZLhqE=
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id 5b1f17b1804b1-4bdcf8d0975mr93901035e9.23.1798017074041;
        Wed, 23 Dec 2026 01:11:14 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm116187585e9.3.2026.12.23.01.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:11:12 -0800 (PST)
Message-ID: <97fdf54576e6a422e89432801766d0d763256fee.camel@linaro.org>
Subject: Re: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power
 meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, 	mfd@lists.linux.dev,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Conor
 Dooley	 <conor.dooley@microchip.com>, Lee Jones <lee@kernel.org>, David
 Lechner	 <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>,  Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,  Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Date: Wed, 23 Dec 2026 09:11:59 +0000
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_011116_132087_6793AA21 
X-CRM114-Status: UNSURE (   7.93  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-17 at 22:34 +0000, Andr=C3=A9 Draszik wrote:
> The Samsung S2MPG10 and S2MPG11 PMICs, used on Google Pixel 6 (oriole)
> and Pixel 6 Pro (raven), contain an on-chip power meter. Each PMIC
> measures the power or current of up to eight of its buck converter and
> LDO outputs, and of three external rails sensed across shunt resistors,
> using a multiplexed 12-bit ADC, and accumulates the power samples.

Andy, Jonathan, thanks for taking the time to review this series and
valuable feedback.

I plan on going through your comments in the new year.

Thanks,
Andre'

