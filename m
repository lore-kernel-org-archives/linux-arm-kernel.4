Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB2B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 05:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bLFbBdrS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5mEy+5l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=; b=bLFbBdrSZ6HnRNb5II9DFSEzrF
	h43PMJGGUuEJnu3/eyS17tC6kKdue225LK6SEZ9FQwvPVKWoeyJsHIVSJX+Lege6km9Hti9AM1er5
	Q83CEn0JTfvyqtqBRGS+Cx7HjYKqy4InzJj4uEmDcjgopMGBJN1ryhLyM2ALoRaO0Er/6tLN4QAG6
	3ywQMYxjpMUkzun0IOtGU6TNPWHyzXGkhUYHixTgEBRs6vWAKFWpXTCTdUVwgAulVW89WpXYaqZy9
	ezzbiXL9wK0p4aFDeBvAdLoNaN3fAV9q1lJ3C4zqzYPyTdop3FtSmMKIWLrXhyB4zoJxq6rFN9IYm
	x3NWx3UQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVc0-00000007BmJ-0kcA;
	Mon, 21 Dec 2026 05:07:04 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVbx-00000007Blc-0r3s
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 05:07:02 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1963242a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 21:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797829620; cv=none;
        d=google.com; s=arc-20260327;
        b=ffymrSe9vVm96TQNBjfQFPfj+zpe8y0UxeT3ZYm2aR/wfTM1uyg7jVJcmbXcM6awoW
         g5gR1aIgpBuKbjG8Rs7e2PVNJf27rkVQuDeqUQI0zGh3BMcnZ9ZIUUl4pEYwAkZKXSHV
         v1yb6FwdM24JT4cNWCPWSg9NrA72gegm0UzTxR0zAsER0zIEx2ohJoyc/vj7h6L4n2tI
         bBmrp9IWVp4CAXQPAxGo8hReQVKUbppzx5NRYBzSGt/HdGYluXqk79DxcRJX8HTkEtlw
         c60fmdfICOfw8z8/qNISUupq+k2J7nGCrTdiYvOvEZXDukc66DF24zVI+Of8xO3BeHhK
         SmFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        fh=aKwTbf38ZCr9yqwqOYruIItL6ENIA2rrrlvzMsmfmiQ=;
        b=phYIzt4BVeF4nPYD2ye3jXAiBaYTKSaM42zYCj/P6LpKlL6Et1uwcKOeo3GwrzK6mj
         /bQaGb17KC2bD5PQRxQILEQWoT3Ux14/Gb0BLFgLCG2VEtBLjvM8RjZOg0d9yJ138JvQ
         UjfE6T+/QV7UzKdfnCl0dBWqtO7ZcE2DAmsVXrgVZhI8x1MsmK7ul74CE/t/IfV1/Bk/
         9WU2h+c6P1TmHDdoOASjI1xJ9IX7fV3rMUtPvONxbgDl5dabExEWa7+cS0NEhxvV31ow
         6wODOWbclXuN/4eDHgPrDLAFZOpuf3fEBojxI5whUgnn82oeVaLGzHeWcWyQq64Y94Z2
         Iz1g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797829620; x=1798434420; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        b=U5mEy+5lM/LjUaWxIXtsya3CdZWkp5mtSEq0jt21ANJkkjWPb2IxOEgikSQooje8Z0
         1CWYaD8Vva3D8Guzv0L1wUWwtkN2HpyzL/FxXQ3FSAiaQ3MHJP18dtqaflawQYbShkiM
         P8CF2nbAgqT1Axtvs2MCXYJOmiA66Kicen0sdnGL8yndhsdzHOyKciTejgVsXFyFJ0gn
         j6o6JWTZCoNRPUxGMYrxuowQzqL//3ZGovH1UwvdDDlte4arYv7QNXOnoJc8PRybROE1
         ibJwniOP6g60y5H7X3GRPhe/4ABnvhbaWr5k0k+hu2Rx7x4E66kVSMADdG1JgTE5+GIX
         HmaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829620; x=1798434420;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        b=qE4pAw3C06fPptTt4a1QERI0CKJId3a/nHcQEsKunZL3+wx7TT597lodreO2taP7e0
         vbpIr7JBiZDSv9B8K78tS/Zk23exciEZcs8DaYZurLmNq+lH/uZoXb/exCXEZ9kSHNSu
         wHQUUAmLcEmMQXUttY5urYsS+5OEsXcPPND031taTvxGV02dzo/nWK7Utlick+njgZTb
         q1q6LjZeZ83jYB8QYWzfvl2CozIdTMHj4VQJW48Y+sZGUkRYD1TDNtRZ9anZh2diUZEk
         GqNGFljxBVtLtPpnjpDPpDyXrvlpQOTCKjguAkenTxUsbVRzJQeDHFDkLoZNKIAPlaGs
         fNtA==
X-Forwarded-Encrypted: i=1; AL+hErFpbbhDTK0TXZEbX2y4n0lrQ9n5mBTfTTn901Jm8+qP/Z0C+4JGCOwBy/TzKD+gN8xy8vDM6QFLMQsw9n8YrLD3@lists.infradead.org
X-Gm-Message-State: AB4q+uEo6xfBTN8OCzXMqaKZ60RVEVSNVJuLRGXjEtM5QYDJeDPRsDoY
	rpWN0FigCwLw9BQ4HFANjBGI/FQtLX87uZsnTkea0smt+u2nBpq8utT8E1aucruKV6rnLerCp/Q
	B2AMTfkq/m9uiuL0QBwcWoWu+5thkZ6E=
X-Gm-Gg: AZFdTZd0P1IKBTIgHVhwqnijExKBec2snv+HT4oIwLTmHbIAy6CbcxPNYicU4PSw9Sm
	YvDAsqGC44MzFdLE/0kR4B8mWqzleq7N2FxDpRop1NnJupZO40XjqROaVtlBNq2HZwHzDaJjArt
	Trh41UIR0f3d6Vv8P2KU1bB+xkQGNNWq76ei19mWKoYP2mj4CYh9+LVSwdWMfre4HjBIfkgXOin
	WcKOBE77tKcDXM182DJYE43Dn2xMqC5V4XsqGEhF5txCUy4wI2hQxKlgvSClpPGEnGVHk3uE9Za
	5PCKXHZuGsyQhUuw4fqzxoW5oFhmfYjrJHOkoRbwqJFIGcEbAKq9N5OiJNNHgti8Ctpr6MMgULl
	IzxBgDXrRv0160luA0zJxDumhNVBN1NWKrDcOKwc/dvjR2P1CSj81d+UD77k7mBbPD9OXff6s6u
	DaqlIdsc4+K83r2eS+qkkiWEEnaoNbHJ2BozH4yMJ6jG7Bn/IOv7f572I1/vIltsgyRti0RQ==
X-Received: by 2002:a05:6a20:10e1:b0:426:56f3:90a with SMTP id
 adf61e73a8af0-42cb399a957mr4945480637.2.1797829619950; Sun, 20 Dec 2026
 21:06:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com> <CAABR9nEAuzR=4fW8y_Z9PGHgq_JuEyFecj6B4YVT0dDLg9vCQg@mail.gmail.com>
 <20261218130249.1221076-1-venkat.yadlapati@yahoo.com>
In-Reply-To: <20261218130249.1221076-1-venkat.yadlapati@yahoo.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Mon, 21 Dec 2026 12:06:48 +0700
X-Gm-Features: Aa3M54r8ioGfjmdSd6dcQH1b4qys2k_QjP9hTMuxtMdeopIchIlmUscqmfpusrA
Message-ID: <CAABR9nF6EEUwfVK62T5nqZy42Dvur9u23bFYq1Mo+gQjmVJJqQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/16] ASoC: mediatek: mt8192: Skip audio pin states a
 board doesn't define
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_210701_246240_05420D13 
X-CRM114-Status: UNSURE (   9.65  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Venkat,

>
> For v4 I can catch a typo where it actually is, in pinctrl-names: at
> init, dev_warn() for every entry that is neither a known audio state nor
> "default". Would that work for you?
>

Sounds good, please go ahead with v4. I'll review it after Sashiko
has had a look.

Best regards,
Phuc

