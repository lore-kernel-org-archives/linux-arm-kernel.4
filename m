Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2C0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 19:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ruuph/vs;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CCUxkMJZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EN6DFDNaulnqpoS/N80JgWKfa0tXsOPwtBLQ3o+PTkY=; b=ruuph/vsj61LJGCh8h3HTxxtOn
	3ssIOWK9jKM8lmORswH9uhZ04W/I4Rjd2eTfp/+JHx38Xfa0622YcVdFmvy+XKDOU3hhZ5/uZ26zF
	ZKno0bXgUUMn0WFIuAIF7wKG4/3lFCMd1hf7Xmle1qQ6haC2c8Y/bdf8YRjZxjx1fIYevyEXT76gP
	iEhpG3Z9Z7kXeR6JL5xBXUung2UpD8rvi95P+xG1Gr2rH8i+Ck+IaJ1mFy55CKKMAm65ejHReQ7rn
	CQqyOkaSfoNsoZ7iTDRaX/IUSCqIlTHx2IZtiicFoJelJbtdsvwMriC1k3CK5KLqJxsQUCvjg6Awp
	CAbtoLSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBel-00000008i77-3DSu;
	Mon, 14 Dec 2026 19:24:19 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBei-00000008i6F-3mWS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 19:24:18 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso681581a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797276254; x=1797881054; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EN6DFDNaulnqpoS/N80JgWKfa0tXsOPwtBLQ3o+PTkY=;
        b=CCUxkMJZeApLpjCKdRh71rq64GBDskNaEEIwMD3KIqo66SbSUfvipXXMBdsBoX+m4y
         tve5r4BkvNB6V6aYMIbSo6L/kZXsNznXXhxhMiAQS1hk/vcgB//uV5WmKl5sbz6LHUCJ
         EJWMfq5Lc/HR0HObzZckuB/u1HVMYlMmVinNE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276254; x=1797881054;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EN6DFDNaulnqpoS/N80JgWKfa0tXsOPwtBLQ3o+PTkY=;
        b=U0oWvKlPBj8tPXdT7bSYc/st2wQ+0K/haEFAK+/AS0yJqeb7E8L1iuOKqbWKd9KcfP
         npzAizsJUeDcsvBRVw2i94/mHwKE0Vzr6ebgB+cMf5YB4QbWNzuIrnBMlsXqMAN86TK3
         JBEh0NcVjQWkx4z8NLhkK3nzKCuGWSgvzeBMNwmGS09T5rOQr8p8IOtmLEIlVduaZfe1
         cE5snpj1bPQbOLLXOmSOBTPdcCEyC2N+5BrNVTdwk1VrN1HxbWhlJ6fdERg4mTo9rrEz
         gC042HNtj8uETSxncSl9ZPpTQMJxsmvkVp/+52vbqGA6nGX/0Pv4J/80z7TEbQKnpl4y
         E8uA==
X-Forwarded-Encrypted: i=1; AL+hErHbkavnQIvdxlpyt4XZ4n+6ZWF3JnpG3pZTcJ9Kn8vFrAJgrl9fddffLzhwqNPqGDzhjC/hdRQh4/G1iMqwwlhX@lists.infradead.org
X-Gm-Message-State: AB4q+uHX9F0XKVk5gnjjACeUqI7rGBtI/315aWkUUpBE90HBSBTxDlNm
	haiGWbRdh4ZvxWuV/7HDQR6qdmBADkX6bBedEehkmu3vJ8IyeDeR+SH5GeDSbZXRDhFbYnMk71l
	s6F1iQHmq
X-Gm-Gg: AZFdTZek9v1TbnVHGLUM6EdXJKmfn2KnlR0aqPdaxfyAx4ztkAoiMhkH/cjpwU/F7/n
	g9E4GQMkh9L5kPxOwc+FArbRumVmhZ0quOgGkI4SRNk/TMVKkMGr2E/SIvIb+ibRgW46ixpFwCj
	pcaruwxw5NNcPscESuPEkwF6TW5v8ebCyC6fo7j9L/606UCQ8HY8KP5PsPj9blTqUOwlSZEJXeg
	X8QaWVUiF+9QCo59cJGkkppfyRA9IZgVUliOi1n/NrlfZxy4tP+6bL/5q1kt9frynWCXIx4AGmP
	J4GLGMV80f7D+aa8/muf9ejr/iba4BKvcFYdByIKRDKeZQoLTTiCIA5IpxvOsu8JnyEEGJhc6u6
	Sy0gcYHQOXI2yr3wpfbtCkdPoZk2ljN60l7HYJT69Gi2dsKVTHCEq0ly4zZ4mHzB7FNB8rbo1ld
	lisZCus5sIzmc0wia38TgaXGpwnt2ZxBWPbPeJDseiVZt9foz1zyFwL0ImH4gdV7rmlV1a9sU4t
	nQ4xzc/q6GepRQjE5dSDXwW+YZBDTPg1onEo+UzgDP83sYzYQ2TWHr8c6XQngKAgvIfA5Uu6Xjc
	8h4tYKlWhroG806ljuXZsU8bByNcxKpAnhc4eh4IHjuuJ3M3zZtjtaOA0/oLKH1nIpJTc4jrH20
	nSLEBn26jGpJKdzj3an6O47lnTAtF+R/P9lQ=
X-Received: by 2002:a05:6402:88e:b0:6bc:a8dc:54f0 with SMTP id 4fb4d7f45d1cf-6c7c87a9588mr8281a12.6.1797276253804;
        Mon, 14 Dec 2026 11:24:13 -0800 (PST)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com. [209.85.128.46])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0f4fdsm2397778a12.22.2026.12.14.11.24.12
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:24:12 -0800 (PST)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so3305855e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:24:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEhKYmtRmBTuYNhI2c/PRW63BExgLRRlStcNdP2OnftFAdUW/8Yd29NU57arwYzO4f1cNBv1j/5bxtNNdxEErOF@lists.infradead.org
X-Received: by 2002:a05:600c:5395:b0:4bd:8327:c400 with SMTP id
 5b1f17b1804b1-4bd8b919cc2mr716935e9.9.1797276251317; Mon, 14 Dec 2026
 11:24:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid> <67456838-60e7-4789-877c-fde9e922c621@linaro.org>
In-Reply-To: <67456838-60e7-4789-877c-fde9e922c621@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 11:23:59 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Ur6PKVR64cS1MwcM5x1ZPnLy4fxTs=goWUofRFd-_skQ@mail.gmail.com>
X-Gm-Features: Aa3M54rquXuGpA6UFrsaTLHonhCN7B7eBK7NYcqAGRx1UTqH3IjpFHIH7dhpNbk
Message-ID: <CAD=FV=Ur6PKVR64cS1MwcM5x1ZPnLy4fxTs=goWUofRFd-_skQ@mail.gmail.com>
Subject: Re: [PATCH v4 3/4] dt-bindings: mailbox: Add Google Laguna MailBox Array
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Joonwon Kang <joonwonkang@google.com>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Brian Norris <briannorris@chromium.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_112416_987371_55488EEA 
X-CRM114-Status: GOOD (  13.87  )
X-Spam-Score: -3.7 (---)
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

Hi Tudor,

On Fri, Dec 11, 2026 at 3:44 AM Tudor Ambarus <tudor.ambarus@linaro.org> wrote:
>
> > +  Conventions will be supported with a small number of properties specified
> > +  for each mailbox.
>
> Nit: a short mapping from the conventions to the properties would help
> DT writers, e.g.:
>   1 (RX):            google,rx-payload-words = <N>
>   2 (TX):            no property
>   3 (half-duplex):   google,rx-payload-words = <N>
>   4 (queued RX):     google,rx-queue-payload-words = <N>
>   5 (queued TX):     google,tx-queue-payload-words = <N>

Sounds good, I added the mapping table to the description in v5 (with a
brief note on #1 that omitting the property gives doorbell-only RX).


> > +    properties:
> > +      reg:
> > +        items:
> > +          - items:
> > +              - multipleOf: 0x1000
> > +                description:
> > +                  0x1000-byte aligned offset of this mailbox's client register
> > +                  window within the region mapped by `ranges`, matching the
> > +                  mailbox's index in the array.
> > +              - description:
> > +                  Size of this mailbox's client register window.
>
> Nit: since the windows are 0x1000 apart, "maximum: 0x1000" here would
> catch an oversized window in the schema rather than at probe time.

Added `maximum: 0x1000` in v5 and verified with `dt-validate` that an
oversized window is rejected by the schema.


> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Thanks for the review and tag!

-Doug

