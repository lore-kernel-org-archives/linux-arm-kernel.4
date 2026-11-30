Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3EE606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xuG6LgMI;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fTOsyFmR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=; b=xuG6LgMI7zgGl3IOeMi80yeImt
	tSA1IXPd0g7csolwFbnzk8Z9YgdwWIjVKJlQ1hNVMVknVwdr7qg6pbnLHMdGvKyHNGC/9XWH8QIEk
	ec+HyKpAbpVvdVuOkntxkfQJOvKsBXzFQom7Y5HJJmw5c3gyPXBDGBSo6L0xqe8MdCxSeND0QUxWV
	+zpVMN4JnjqT5vxQNeZZQzBcsM70DPDsrrVQY8piRuy4qa8bbvQlD6eo475VAy4Yt1WzZM7ZDAwrK
	V5EKyqdoSD/vGSkCbWnVMj2THwKIjmocTcMlIS1ZzAR85DbEIrVS74FOs9imcRtQZf6Yg965O46y6
	wUj/+9Nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy8h-0000000421u-0MB0;
	Mon, 30 Nov 2026 09:57:39 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy8N-000000041u2-0twx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:57:21 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-491971ac844so8904135f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796032637; x=1796637437; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=;
        b=fTOsyFmRHqs+qd5RLTAIMM8E5SicXACMswi0RVCmdkycoNXE6o163rBknE6cVkUl3r
         CUz9pPMpjG5p7T/D3FgoQL4uO5GF+AK1uQKVWOHeXTeO1Rsu+bD0OQTcyKHiGcbZkvX+
         Qf7qjqSqDMBOGQ8zLKARCiv+mScBmhaRXW2pO6GCs+unKKNdvmgYWnInA2CZP31bEutm
         WRt9bNVgHEVCpRTzdAS0kxMgvZPPhKkWiyMgmzCmv8+A/UuDc7vN+B5sRG3a4FuV/k+N
         XyzXxQ3jLbZ1dqSqwCLdgkBdkjCs5SUsqRcTRpMjzRyh8nGJL0a5ATvU32Nphzpe94Ys
         bKzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032637; x=1796637437;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=;
        b=PwQ65/es47fpNJHOlH8eY25RZJsnF3g0szUpqc9ng8sMFX2vXhE2FJ/+/oygDFcVNz
         /vB66thFHHeXIUM4mCgaHpam2kCsSt05/1PkpA7ExuzFWMi/I83CQK1MgqkA2Igi1akJ
         iP73e39LA1dRG+kzyFerXIPwdY6fTqUXp7S3fuX6kmLGyk2yuMKJoEZrLKC14aGv6mN3
         +yR64YrHBe2+yQuV3QSYi5QCOlXXAXh+u8SXF/BrORh7JJTbv5Rhi8ibfxjo+yuYkvtO
         dY4i37vazr/gTrF3CZEDZthAHXLo1K65I9RZi1/vyyt90VO6bqhpEFopmNg6F4BWJkSt
         TzSA==
X-Forwarded-Encrypted: i=1; AL+hErHy4kqT7luBVlNLI44cMeaR6R8OMdX9GmWyFNnPrv1UNGZJMjafHjYt5P7AdhGA08NsS/6lIGDsoJQeh0FzUn1J@lists.infradead.org
X-Gm-Message-State: APuU4Z+6KyIdDvrf5B83q+XE0U9sIoE2d2P7neuwTfxWDpIP6KwO/X9X
	BPA75svPjwTJnIEG6aPOgdcqeP0cX3DdZOz2WzOFGRisXyek7DgRtWXwMC0xaHEgMaM=
X-Gm-Gg: AZFdTZdaOz+5VGiXRkT3Fo05gsMdY4rmXqmtZHaIHzr+a5LTQ/x7AFZC9iiCbF2fH94
	3PKN8GrXjtAGPBNdY9Nq2qwPvewOPLDzF3LVAGrzJ+ha2PfGT7hkIWSHaane92CaYVnloir/jVn
	iCujbdw90xjXi0J2TdQd902LgpxulWaDOhGXwQDSW6mDC3q4nBR95qYb2ZcMfFeXFYl2doRdK4B
	PxF853YL6H7BlB4e6Fu0JuzqJ5XjRlikcKzpF6wMc6cpc1b5xd2I4iRKZMIpxj4vqRG2qgTxT7r
	Jxa+dYWYFKmxh+0Eoh41BcPFgRNMr+cptcxG+xdFyacV4S1yBOHmWL4mwYRA+dtK9n5EszS8Pxu
	8RewGwirsQmYggHtJqIFP3b/LjnbC6DEsYwHJ8LYIJ0HOTGDcAaplsgznhbpq5msgQcZlzm8lRM
	hcBd47u/scYxqBKwe53j9/I23HUKFfkuq1phWnBUOcpWkgrJVZA/7kxVU0s+ez/zNPWMnVrKwnv
	dBGMVp9IXUOlm/SOl9UmB62Qy86wzv6YS5YlJwgy7tVFd5BIXE5nk8oqIS+lqm+qcBN3ZI/FYw2
	eDB9oDjUH8lxTyfGa43IGULG4KXPajldr7o=
X-Received: by 2002:a05:600c:638f:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bb8880607cmr628677485e9.13.1796032637155;
        Mon, 30 Nov 2026 01:57:17 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm781540715e9.2.2026.11.30.01.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:57:16 -0800 (PST)
Message-ID: <ff91db46fb6a98d3f600f1e7553d544416318554.camel@linaro.org>
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Peter Griffin	 <peter.griffin@linaro.org>, Tudor Ambarus
 <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>
Date: Mon, 30 Nov 2026 09:57:33 +0000
In-Reply-To: <awz3XATT4k0l4T0Z@google.com>
References: <20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
	 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
	 <awz3XATT4k0l4T0Z@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_015719_282743_06464010 
X-CRM114-Status: GOOD (  11.57  )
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

Hi Lukas,

Thank you for your patch! Great to see others working on Pixel :-)

On Sun, 2026-11-29 at 20:12 -0800, Dmitry Torokhov wrote:
> Hi Lukas,
>=20
> On Sat, Nov 28, 2026 at 02:51:29PM +0100, Lukas Timmermann wrote:
> > =C2=A0struct s6sy761_data {
> > -	struct i2c_client *client;
> > +	struct device *dev;
> > +	const struct s6sy761_bus_ops *bus_ops;
>=20
> Would the driver benefit from using regmap instead of
> hand-rolled transport accessors?

For an example (there are others of course), commits 5338709089b7 680ef5791=
5db
did a similar split into transport and common code.

Cheers,
Andre'

