Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B78606B47D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J6/wek//;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RemQUlZY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=; b=J6/wek//X6uzXw
	0uhVNFtG39no9ecKQIkIgvAb31iX8jh7ZZ16Zequ8PzTfyuG8lHHb+KzqGdFKZJrkrpJ8im/dI26S
	9K3NBrte+0uEYnh6fA9wUuPjx43Hhhev0Xp/uzslUinaz+oNPTSf4zdeHc75s8kPcySOj6zstSRV0
	oI9ndQkC4oPX4VFNXvzSQvjTsz1brEcQ24mR4VQJNt+1Mkbe5fDD4Pj6DPYUb2AGaGxOWGaYhCyEO
	3cpDrVFn3NJroCstHPKtJffCg915I/MfvylMq/K1R6clNcj02+XjMFVGhQ3I9eEXMQyvsAknNqQHQ
	jyZN3LUv8cB1qDf1wTEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapYm-00000008OBh-1EUz;
	Tue, 08 Dec 2026 07:24:24 +0000
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapYi-00000008OBE-1RHc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 07:24:21 +0000
Received: by mail-yw1-x112e.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso33825157b3.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 23:24:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796714658; cv=none;
        d=google.com; s=arc-20260327;
        b=AKan6g38FrEtW9ucA1Q9HQMydPqKjDvJ8B5mqfubdtz06H+d/BEjxxbfDklfhiyqFr
         qyliZAfbv7kMLunvoBfFrvyjRlG0Vsa3L6nnpB28FinCoHHpLOODnwtiMLc95YoZS8Xg
         SAk8Kh4roPuuJTM/Ni+IueibIrGm+OzrgMkubzIZv0VDYKTJLo6CpRjMCUfkU5SfOJxC
         OU1lEjQUcnclsJQE9WG29n5+wjTQgvlS5XPPZ0V8FER6g5ZsqS1YZd/zuEymx8Mr8FvF
         /xyXg6f4Zn1Si3U3WZXuHOWgu8Pdnsu9Z4AnIlfXF7MtmwIvsRfF5DlWIaN+htQXJ2g/
         0gsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        fh=IbjKTHft5ClNxO/+8lXG2w9hO0CJPHptS5eEVuV8D+g=;
        b=VxNVybV9ds75a61o6ht2ilOebFCwSbGQQa8zQHywCt97t74iOFPkMQJyLPkSzStUUZ
         tTd4VOePvPE0bJI1VEGmhoqajiV+wyXXQHSk4ME/WIfjIX1F7wE28gDya9AsZ3qz2DIl
         BfN1WknyX7yfZ6IwKn7n/gUFbvfuLkFuMCOn2OweaRUT4yyOqVA5vquaRKbbLIy6n020
         5xKgObxjuzVYJ3J8vIMuodtk8Dh583smQz7GCuchDwBF2JphLrLsbprr9fKxg6kxk8Qq
         LxYS5+Z95IyDdQHTz/wvekFtV5Q4ZD6uHVfTcdn8yJrSmFMkcLmajLu41NS+UwLaB1tc
         Qzmg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714658; x=1797319458; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        b=RemQUlZYCU5Tu9MPwY4PfqotZSnV+CLwadG/UCPB/MrOEoMGSzwub1gtsVXD8YPXY9
         UGC9Vscm0Wy8azf6tcqLvvPKtSY34v7tZzH3v7HpsOsTYXKmOLVmketyGqmlJaAruGEM
         ycGw1yHA4Dvz818d9QwRFQfTx38Jcn2d8C+Gd/NYQqtEUMLw/dsOTg65FQJuiRAtrHlc
         G7d3215Ao0+zCYCrtLvUFf55flBmJWfkNYBNnCnxWkONGv5uEG8tp+MJ21U7Ijxu9fXm
         3P7+TkUtNrfbC/aEKPYuWnO8JEqKvdS0suB+HzH1dYnXV8DxAbo2Nd/5LuDQj6lPGnma
         ZFfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714658; x=1797319458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        b=reX9Jh/R4v9xtJZtXbxwpxS10zdKH1b6SVmOpi4olmyglmL2u5U78oOea0KcwUlWCS
         rLkAAEbxs+9rQafiKC/QpF0qCawOOdgyDYseIIUI+zub8TJi7+W3FJt9WdTB0mtaZVq+
         nOxSjCO1HqNTWfUtjIimws4H/X3JgS+3AwjWwUulY29LhPZstVdh3KLha0R8K8pvRR7G
         BDsPHb/gBrC9gEOjOOZUdB+ThNnMP4z0CQIWt04QWOht63ZkSIeTAa5SV9YTwolDuPLC
         X8IpEfy5WXmUo7rusoTqMIYMcXB5PHi/AIwKBb7ZG9BbapSLB41v2Y2d2FFcaa7t/M3t
         vjAw==
X-Forwarded-Encrypted: i=1; AL+hErFgOy25P6tBES6UsRvpGYz/xX5IqbYeM7uoRAqaAYEtGgvHbkTTjFDETr4bx5VLbMt4anJX52BQkRI35vdIWBJB@lists.infradead.org
X-Gm-Message-State: AB4q+uHkHoTLByN6lS47NvPN67TYuZJbHXzWpfRiZ1o2dIXx9SXrTs95
	sglzEQLy/3PoIchK+xcBLg9cogjDRXGYOf06knjxLnMAHLKENsNxUHnXsKnfhqfr7s3FLEBmCMa
	/OppEoa5P5upfT1+tOabjD6N0x37iXfY=
X-Gm-Gg: AZFdTZd332ChRVIF2pU50eNlBWkIfu7JR9+SSdaOLRSbPPxvtVqarM1qk5600hFiS0d
	rs9XJ8nowl83yikR2/DQO2DqvHgK6DGZwPkfJgS60RBdmZ/L6c/y8K7p6t46bsHJ1botVB6BzZM
	G3TlwKE+DqlnGsO4XTvpiind0kdvxp6BgYsiIf7uUryzf8ZJFvY+G7GXrqNLTorTpkTxN8u5VNh
	wDB9wfdf1Z5SrhoNbboofZmhceuqba/+R3SO77KjC1lM9ZXdl4gNBqom7EiPPL173zn80A/xo2B
	Dj/qHHOEaVAnS80a8tbKZbfeo4dAUE8ntxAHhsVNDU4xiG6huwo2w3PvSNg4Jw6lUckDPO4pLyZ
	h6gIX3olLW0aFXoF2wXb/W0mwUUdw86bfQ4e4fnoECsGaPHd+6/arayd1+Fnyggoo4ejBtvO4pc
	LWc6+TnOH68O2iaq/ONrbwyKEDIbEUIttWf9qCp9Biezi1X9M=
X-Received: by 2002:a05:690c:79c:b0:8b4:e2dc:3f18 with SMTP id
 00721157ae682-8b659db80c2mr67438557b3.3.1796714658190; Mon, 07 Dec 2026
 23:24:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com> <20261207-haven-arrive-8f07b1223590@spud>
In-Reply-To: <20261207-haven-arrive-8f07b1223590@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Tue, 8 Dec 2026 18:24:07 +1100
X-Gm-Features: Aa3M54rR0n5lgsnfDyARISqrTQN3UdKFnIgfo7JCxX3TwBw6WLy0WJdeoLNV5Jg
Message-ID: <CANpmGNtJeWGsoBi6C581Dug7PDz5nbJDeSg9jn71ezsET+xrVg@mail.gmail.com>
Subject: Re: [PATCH v6 2/8] dt-bindings: input: Add common HID properties schema
To: Conor Dooley <conor@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_232420_412604_2871B426 
X-CRM114-Status: GOOD (  16.21  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Conor,

On Tue, Dec 8, 2026 at 6:32=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> What does "non-localised" mean? That whatever the device reports is
> accurate, and the populating this means the device does not report
> accurately?

No, the device here does not report anything at all. This property is
filled by the bootloader.

0 is the default value to mean that the HID device has no specific
localization ("Not Supported" in the spec [1]), i.e. that the specific
localization is either unknown or irrelevant.

In the specific case of Apple hardware, it means that the bootloader
hasn't been able to determine the localization of the specified
device, or that the device is not localized.

> I dunno enough about USB HID to know why this is needed, but it is odd
> to me that something like this has only become required now.

This isn't for USB HID (which can report it at runtime). It is just
the HID country code according to the USB mapping table [1], which non
USB HID transports (here Apple DockChannel) use but can't necessarily
query from the hardware.

It is needed now, because for Apple DockChannel HID devices, there's
no way to find out the localization at runtime, and it must be filled
in the DT by the bootloader (which Apple does for macOS, too).

It's unprefixed in a common hid.yaml schema per Rob and Krzysztof's
feedback on earlier versions. [2] [3] (in [3], Rob is referring to
[4]).

[1] Section 6.2.1 of
https://www.usb.org/sites/default/files/documents/hid1_11.pdf
[2] https://lore.kernel.org/all/3b5ac166-17aa-4418-bdb8-c7b9de22b991@kernel=
.org/
[3] https://lore.kernel.org/all/20261006160049.GA2406717-robh@kernel.org/
[4] https://lore.kernel.org/all/20260925121638.9F4B51F000FF@smtp.kernel.org=
/

Thanks,
Michael

