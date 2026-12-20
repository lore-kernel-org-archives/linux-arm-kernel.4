Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72844606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 21:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EjWb7sQQ;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Uqj1/WRh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=; b=EjWb7sQQAzb7Kp
	OxAWSDVTq17F53obMM5p3mqtQAea6l+Wc92TxThJjgTEB+Z9xbmOxIzIw8Umtl7+eyMAwE26ZUxW1
	uZ3MCqzV3UZBt8XH8fdltlcFPxhR5dLXbyJxvlCXQ8j2cWCRvL+8GIxhsNzJXfJKtZNbNW8Dj+iyS
	KoLDg2sUaUIuEXUmEq/zm7GP1kPNXOJ7YKv6vqHkuhgyeHmOo0pVTH3tWPUN45xex1oxAosJsD9nV
	IPZWhQU0QEyNdCmCCfIXYJJHmPfFAHvhPWJJWB+/qjaBg7rT2DWFc0LGYv1Kjfc5DTSQJqf0kURwC
	N5LBgU0eISxyWCaLskKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfOEh-00000006nbi-2uKD;
	Sun, 20 Dec 2026 21:14:31 +0000
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfOEe-00000006nb5-30cY
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 21:14:30 +0000
Received: by mail-yx1-xb12e.google.com with SMTP id 956f58d0204a3-681ed7a1f78so411496d50.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 13:14:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797801267; cv=none;
        d=google.com; s=arc-20260327;
        b=dleWWopAXcVad18yUIF2m/hbq4sWGSHQgFXtBfE6v7MPXed74kh38WVrQA9Dx/+iSe
         fkrsIdb2gioAE3HXY9EvbLZDaaGvHdXdo8gCMGj1BDVLxf/xFpSiffLK5B+B19sbL014
         5EWG/wtRL1OZ1OuMmPIFbI5wT6f8GPHOlYXQB87sOiGEiLBfkRfwPeN7wz7yFiJDNSQp
         1LEI2DdrhD8ShAE+WmuBbv09X5HASIgiNRLnjC/xtTHrRFAAvM0KVJiw6GMS6POcZmYx
         Aq3Li9CyoVCqNaCnvCLpe2zB6eMrqIecPU5itvJgn0H8OaoA1mvV9hfOWHZJA9CmIhst
         M+Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=;
        fh=APtr2r6JBgxhmZ5Yegqz+HEWlUcOf/OUrj8sG9fveCY=;
        b=gK419sycCNjOtE6v3Kbze6fqRObbcijAdTZyrsSY6/W8qBaflBFe40wtyYspeqGPso
         gxHVUrwa7BPPNFAM3NnMRpfZV2AID/SbZCdBxxPXe5DWhMDsFsKGbPDDnC9xzhdOb0hq
         19zwdh+XoysIOfDZMkkxwr0n+lq9qRXDlErfQr7PjoUNi0SQ1S+/fLeXN0CLE+Ui8X6e
         J4b/D/+pcgjNnhA/TFBhr/4tbMeeI/3vfzGDA9Okheyl3aMCTa5HII68xfaCD3ITt0ts
         vCO5tEqG9fuybicVTRk3jgTIuyqQBRpGaoAE7GU5cvihM5L/HzcQEVcTk1BbDN8kzHcM
         cHBw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797801267; x=1798406067; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=;
        b=Uqj1/WRhP/mtrsKwsLELeJvn92Dqmf5rGktAH9Te0hVQ3FeNUn0+vDnKbHSY5q02rB
         ee0OECGeKvK961frN5DuXSb9zvgUN6MLTJfs+Lfqo/DB3/iqNFPyP9RJZgMzkc5oYm7c
         1HdMUfGpFyk4UGXgJZJ9iewi98lKxe4LiW0QwBjNPvlBGRW2dnZW5zsw2RbYTJX2tG5/
         8/sPTRk3WgTOE3JEOv1XeOzBqRKArt+iLMBpoIGnZdHvodUxqT94x3ryAAUs04inEIqO
         Xh1CudZQHsVthXvY75Z5wWl2zAoYCRp6a6RDIAuuKZXQMelBd6w2dWiZyeJZ1/ydryKF
         T1cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801267; x=1798406067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=;
        b=TBcoQ5ZeAmFujKExTG4jjUV5/PXwqQAEzBlBv5dlWaQOWbus11ANYv7qlMvQ4g/OrR
         0Fqwn/Ls7iYd0L7gxvaMu+mT3MLilbodeweIbH1lHT+KCd06+0crAfUZDXS7TEcr2b8X
         gQod34sZ75yb58lHMtsQWj8iwctR7svSuHEXLDFE9GkNQkcR8UWf4Da6NTkMJlKKei6d
         M6i+Rbq+Q3BlmXhncrlS94ndsOoNwP8g97TUmNmiPWAXaX0e2Jxo/VyrQ/D9bpxYD0JF
         el48zUNXhcow8XOkFEzMrP08pKmBAPDRhB4SSyvQEL+WjwrETcB76afw7u2ag26kFjr2
         Tu9g==
X-Forwarded-Encrypted: i=1; AL+hErFSvW8rpH32jRY3BHAEFxPls7dOg8nyV6MMAbgVh5FYba1lwX0Me0FaiUgrMtvW35joBEK7h1/ykB4MWeuC+Quc@lists.infradead.org
X-Gm-Message-State: AB4q+uGQonEjKZ/sOUyecKhCsnoY1Pq7srAAmPIFIlfDuqsyBQBH9z87
	N45dBRTJlyLLIu5NppSTtVFlMnftXS7X33cEBglAgAjN07k83OYBdrkqEdeZlSzsqyQmsEofrv2
	qlR1z4ZpjnFCm3xSq4CCas1uCQlwzSYw=
X-Gm-Gg: AZFdTZfst1P97ZHynXV8MevFWsXTFvL5qmRRA7+jvhDPRy6KdiOAm3CU8k8eaa1/CFD
	UOYydbB/i4gNAXl58Ux2mTNlS+cSCk6gxkYSjtxtUji0n/DBn8p6+FxD/QtSc6NL+4VR2VLNAWF
	UUYM1+A1vVhafMnTSlqlRDLntBg35hIx5Namw5XJVOeDJomkrWthe1N6wGVKz6ehBLKh40pdcSp
	PDp/qiNbvUDkTFKVYrr05bpprFhHOBLqJl9oTo1sYU8OrRNVe4nyY2W9wksjDAhR3VkmStMO5cQ
	oevYXi+pUYAm9nemdXmZnl9smWXa1hJa0J3fT7d1mNuPdNtwhjmwq6uY87Bf/DeJ9Eu91EYBC0r
	aJ6TuuxTteQfV2CUh0bUb21C2IUaYH29tiWi7w5FmoF353LCxoEIuuR99K1k4wwocTJFv/HqB0z
	holpdNxLhcpPOCW1Lh
X-Received: by 2002:a05:690e:4147:b0:67d:c1e5:9094 with SMTP id
 956f58d0204a3-681d9de2f46mr1711813d50.34.1797801266960; Sun, 20 Dec 2026
 13:14:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com> <20261217-audin-increase-reg-range-v1-2-701446172a8a@baylibre.com>
In-Reply-To: <20261217-audin-increase-reg-range-v1-2-701446172a8a@baylibre.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 20 Dec 2026 22:14:15 +0100
X-Gm-Features: Aa3M54ov8HdYAtk0FF8BMFKJ1G2VXrgjJh0gD_o34VhAieWUYGfe4n8drwJMKF4
Message-ID: <CAFBinCC7m60KusaOe4=zzEu5=eOxToc2UqP26ERw4U7Bz--Uwg@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: meson: audin: extend regmap range to 1KB
To: Valerio Setti <vsetti@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_131428_767252_7885417F 
X-CRM114-Status: UNSURE (   8.90  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 11:53=E2=80=AFAM Valerio Setti <vsetti@baylibre.com=
> wrote:
>
> Following an offline discussion with Amlogic engineers, it turned out tha=
t
> AUDIN actually takes the full 1KB range. Extend 'max_register' to match
> the full block.
>
> Fixes: c8874647313b ("ASoC: meson: add AUDIN driver")
> Signed-off-by: Valerio Setti <vsetti@baylibre.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

