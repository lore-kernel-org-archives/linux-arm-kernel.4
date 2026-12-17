Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3688606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kke640xJ;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PaBZpK8b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=; b=Kke640xJy0GRIp
	xLFwyIW8V+FAwkK0K7G+xuiKnoQnv++Gc/mPl1Hq7JSd7+H++RuKnQ+HbssFmdoObu+RCvzmlWjFR
	ieEPl9t9iGdqZwp0WkK3Sr8MSjbei988/eOeW+ICI6fmCWw7H+um7RIDBtLkrSCfhvrpHw+plpE1K
	rNweZNct0GBsWXDd5zqqAqj4F+Q0U3Vp6Z9/TQG8NIhrBXEpD0cb/upj/j+UihHEjM1Q5znUwfCpM
	/0UsbC5oZkCGFyK8mpJJyqkGKcMwn5/e+WbMdnF0uodKF3qiO99ZQv6IfG6Q/ohyuV4vX+x7FFdnH
	2NOgWqsJAVrozRhvccsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK6w-00000000eAS-44Zh;
	Thu, 17 Dec 2026 22:38:07 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK6t-00000000e9g-22nT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:38:06 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c5336a723adso193439966b.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797547082; x=1798151882; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=;
        b=PaBZpK8bIIhA3xl1jxvokJH/oKfe4hErlFb5aJGbfOfMDSdPHBjiXGppa2udEQf8FO
         XawXQDiXOuDE/bi0g0mimNvY81H6lpOI8Zg7Sh7SzQ90Ha1157DlTPw3eONWbyaodoev
         bwQlLIW99MmYgUIP31QauAm0/WB8pvIxcojac=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547082; x=1798151882;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=;
        b=rIuzwMAwgomNHyoxuWwcWp7VBEhVnFt6AZc8X4PtySEMYXbyhhHu51B8UgR28HGjWY
         RpGzsb2vuk1tqfzaDKspW8VXXgEuDGqElW7mDoYBsAj+m9MRXywaI6hEZZKPIIIqMA0I
         e5v8xTFOTQkJAFK0OBDGIjiUJH7TlkZzd6npB1cWJDIlPdY/EJGOWhsGCJT+Fwn/NSCj
         u2Pg/QimVIdFihzyzbsERXPDC8rkL37ECf83Wqao+oot1uy1Kcp4Hd6J9r4/aydwFaD3
         bYrfWR+sSZ9LtwOkZVdbfGIQhAcIgCaMWylFvyhgMcJRIX7Pz5J4v757W5Tf8XIbO1VG
         NFWw==
X-Forwarded-Encrypted: i=1; AL+hErGz45/CfyfZCdV6Lt9K0XsuwZO+tT9FBkJ3KCtij6vC/SgorH8Vv4Lb4+ncbfcauen+6wGnPhp67sC2X70FrRkM@lists.infradead.org
X-Gm-Message-State: AB4q+uHyBFnwwW1C4Y4yKftYfxKT5piKKw/RoA7BkjGRUhlWubURzgaz
	L5ZhcAgYZK7VL7i3B+o8lsrbgSHF5uc1r+fw3qM2dwzE41s6zye+tmzJ8Tc5cXxZG4w2f6nrrPS
	za3Vi1w==
X-Gm-Gg: AZFdTZdUfuhETeYWqj8AeBM2Ppp/lYgYDvX/YjkD5g6cn1odiGIiZHm3fMmvjZQ1gxG
	K+/I02vjkM75Xe2kpWcALbxQGLcmtOzlSXLJwXez1jEQ9NJkE9jW00cq+XGgJDK2MqAqnOYy5Hc
	kRSDfDeU8N9qXW+GaE009BSFowafeBvWw2XGw/fqZlLh1SAf6OFBp9JdPbyMkJY0ntAKURxFyKh
	6F+/lAgpHwRv8bkfDCOHuAsUsQBmTh0tTqnFKK1TxHlZb0FRfGVHgbV1/3q8L9p2QhLrMtGjEDY
	O4m08Ygw6yQtw6F3WxjjFs8/7Auw4JI26aZ1ALkhE6maAw067ci4qhLuY9aSe9rqdoOCfypA20W
	9zUmpw/qPXUov16SsgBxZCtI40ZdvrxKS2V7yMMHpnoghmXqbEp0VTJX+ynKhrs8XWJIGzqVZuf
	o45rLeUJlg/4ljephaMveA8eybRpoJ/C6vnbwsneH7epaPIhE6bDzdsXqvv8d8pbL3y/bc37nHV
	CNYHhqNMC1eg815Ohagh6pG6t32h/3+5P1+I00tlEpewE9gyJLZcNN9iQY2VT6Xi8J52hVTVtA/
	A9xZmvlL3upIecpbCgQLJql8Xz64x4fRVmMhcKFncb/g+bqS1rXgLyomo2X2MuZWZzzFtm2tkKP
	BA4KpnhJlXrptdg==
X-Received: by 2002:a17:906:f51e:b0:c56:5714:9b79 with SMTP id a640c23a62f3a-c56a36ed201mr236822866b.29.1797547081913;
        Thu, 17 Dec 2026 14:38:01 -0800 (PST)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com. [209.85.221.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm217648466b.73.2026.12.17.14.38.01
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:38:01 -0800 (PST)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so791597f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:38:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGSIxWG/PLvfQE6kGQpqVSlnZo9ABQFaraXEaSvac3nAHfnzb8IyHLfpo6jEANF1oLxG4UdIPyb3Qnoe+hKbuQF@lists.infradead.org
X-Received: by 2002:a05:6000:25c3:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4ec1a8836c8mr5980530f8f.2.1797547080586; Thu, 17 Dec 2026
 14:38:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216094143.440240-1-vamshigajjela@google.com>
 <20261216094143.440240-2-vamshigajjela@google.com> <179749153113.21796.693056214841981390.b4-reply@b4>
In-Reply-To: <179749153113.21796.693056214841981390.b4-reply@b4>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 17 Dec 2026 14:37:48 -0800
X-Gmail-Original-Message-ID: <CAD=FV=XznyxsoqR94bed+=egnW_30YajRz+zvOnDCc39o5zdOQ@mail.gmail.com>
X-Gm-Features: Aa3M54qvzEtlfeUO8Zq8eWEzN-WHJjOeNJ05YmfwbbJxsxsXSAio_oCwknzp9-4
Message-ID: <CAD=FV=XznyxsoqR94bed+=egnW_30YajRz+zvOnDCc39o5zdOQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: spmi: Add Google LGA SPMI controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vamshi Gajjela <vamshigajjela@google.com>, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, google-soc@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_143804_684894_EE09618C 
X-CRM114-Status: GOOD (  17.33  )
X-Spam-Score: -3.1 (---)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, Dec 16, 2026 at 11:12=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
>
> On 2026-12-16 15:11 +0530, Vamshi Gajjela wrote:
> > Document the device tree bindings for the SmartDV Technologies MIPI SPM=
I
> > master controller integrated in Google Tensor SoCs starting with the G5
> > generation (codename: laguna, canonically written as "lga").
> >
> > Signed-off-by: Vamshi Gajjela <vamshigajjela@google.com>
> > ---
> > Changes in v3 (dropped Krzysztof's Reviewed-by for re-review):
> > - Make "resets" optional (not required): Tensor G5 has two instances of
> >   this controller IP: one exposes a reset line to the AP, while the
> >   other has its reset managed internally by firmware. In v2 I had focus=
ed
> >   on the AP-reset-exposed instance when marking "resets" required.
> > - Add optional "interrupts" and "power-domains" properties.
>
> Please send complete bindings, not partial ones which receive review
> being later dropped.

FWIW, I think that's what he's already done here in v3. When I
reviewed v2 I noticed that the bindings _weren't_ completely
describing the hardware, which is why I requested that Vamshi add the
extra bits to v3. In response to v2 [1], I already mentioned to Vamshi
that "the DT should describe the hardware."

I assume your comment is to ensure Vamshi keeps this in mind for
future bindings, not that you noticed anything specific wrong with
this binding.

As far as I can tell, v3 looks good. Thus, I'm OK with:

Reviewed-by: Douglas Anderson <dianders@chromium.org>


[1] https://lore.kernel.org/r/CAD=3DFV=3DVLjPe1U_6LOtxZO=3DZkc0sRHH+28PgYVq=
yCGckEJ=3DnAtQ@mail.gmail.com/

