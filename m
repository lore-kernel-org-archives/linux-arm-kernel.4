Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA73606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lFmrii5G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVcbhV9u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=; b=lFmrii5GkRXFhv
	nsffIfv5qt1YeYGlOwY/ShR45ZNYWM1sUecryZ0XKBDgoCKxf3k8/zfnrOBSY6CnhKEGfKl4kLm6q
	Oo2cjYTnqx+volxJNLdPC+0BfEJEyd4SgCIUmRpW8++vDzQOxBNOAAtq+Dx8xo6Z/ISFN7UISFfSj
	vA6CjRftHDR306JVjduOoxb9bzyZy8PTMZeC6qG5YxneKpHdhybCsigNeLzoOfyivMq6kyPOVEjvp
	FmK4plkxSxwVEevI7oCD3PJUYA74E4jJUuAyqrU5cyQp6qEEjSCy1Vfs2Mq2e4+ZgyqZ15SFbRQO1
	Zb1JUwNo1FIE7GhxAesg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawQB-00000009Ggn-3mb5;
	Tue, 08 Dec 2026 14:43:59 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawQ4-00000009Geh-1YfU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:43:53 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-862aca1ed4dso336924a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:43:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796741031; cv=none;
        d=google.com; s=arc-20260327;
        b=RDSRl+T6JXoh57xTwsBo63L7rqaLrm5Ux2LjR3/dnqBKR24tGvZj4zMSgsh0U1aYP9
         KO8k6cVjeEIpVmfUljj0+I7ILAK1UkzIMQsmha7oWZOc2+dokKV2xgj9PVP6Pw6ripm9
         cPOFHA4ps+rVNVj0dziTAZJKr+LowbV0eN0SKXTeFvma/15Q0IPKbc8Ugp3fEZEQ6Diw
         Q69MVDnJq2QpsFnVx1hPQGjSIa+MfA4PDbcRIrpyXel9EMKWhhj3rsEYxzcEkZjFthMQ
         97H4XtbLZoqkImT6YewCF/FzLpgq59pRRHKHw4Q/LqIMtDHiTdLNeBl+2X8Jop4wEf/g
         w5Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        fh=KBT/tfX50hx1jt1FxryVsISdS3kqCKjmwUR90br0KhA=;
        b=ODqjxe/DJ94hGY7JarwBliscW41eqZJwDIa1Vc4oPkBm+0k6pg7aoWOBJxvHZiNlhe
         FD9CqlAnR204gIEDZwoge2eupEvulh4ywNEiaPdUSCVorENUd042P9DJNf2vuQqRsgx5
         /1NcSGrHBY3rgU6uH8SEcYnrytqJaYDH1cHF44iokHCosNbIERoW0m2SYt5TCVYfC1dw
         38xAnkwpbkLFRnu2MHjfS1XDeGh6PhpiUiWGD00l/RCsc6Wjb3mwu9ZnGbAhxNU2+Eh3
         ebX7A1iMT8OSA74jJHkE4Lw8l6AuRdnJtGMmNaPyhJC5VQcZ//yifALo0gRdZf+Rid/E
         U7vQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796741031; x=1797345831; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        b=EVcbhV9u/SMs4VQTqLwnEm2BptSUjAEBiUWxFHnkt81cRo8cf+32MCfKfI7mf/U5Ov
         Q3/FWR602B7RmgUNelMoHeJkP+7WfBz4jmXbl3uBE18NbuGPs27dmWB/1BDRcA2gVT/x
         5X5pi+ECN8x9l7ETeCLctg+/KgPxsUqJ1uEDzBZwDpn2vTM0s4bSuIf1tA0H96jkkpex
         Rg+weQm6oMHQ2NM40PIbL0ymwIQJ+ndhnyZFxE33QO8wsNniaoPNNfxI//+GxHh0dx0L
         AOXePbOhWdlcr4C/2RsAu50aivxnDOAnm1rUNziM+cIL03qK/WtyoPBf04e/UArtMEYn
         02eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741031; x=1797345831;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        b=u6koX5yd3nrRNPtW1Y+fQzgmIdtn1/LNhQq65jbZ8c98VAKxHdJ8qjheobAKBgzX0l
         lmn/sfD7J9E9mpwrjq7AisRRqIIc6UR+bfBT1mjCNQaXK+pWHVfN5qSxGlD9dWbsCxm8
         DdhZY4QTCy4FjoYD0ERyn8f5lx/rX0fwLjtnqBs2TJaI9FLXCNUaFWhNrliFHM+oq5l2
         Ir8EOgYMTM+/ytRDN2xihYVQBdglRNu2XRidQ/KlUYjQ53ICowzrsrwe/HBdnlDRBG9E
         7VrbdSgsHiTz+2Nu7jxiK7woWtIb7OS4UuLaO3Nmq0sbdAL9FoIROPUq7wFBZXLQE3ev
         tnuA==
X-Forwarded-Encrypted: i=1; AL+hErGm+3lKTI8gz8Se6mo/j/tldCO2ocg7v/z+tiC0wz57hoQ31r8uE7MkYqMmXfsA66LO2BvwyvxARKJVKT7596cy@lists.infradead.org
X-Gm-Message-State: APuU4Z9Xoh+S64qDWIHDy2Uqj9d6JeJVuAftxUsa5EaMnCU/62kVtooB
	YN3xThKlcoQ8INHXqRo8gUP7FpfWC4Pg9IeeUCU5+hNb16HNRJjyUlWdqDD9Dxc6SwOotrR1KWe
	wO2MA8Ple1PFfDvTTYaVf4IoxSsCmGI4=
X-Gm-Gg: AZFdTZdQfhlarIKzTD3LHfz/iVWymdg2CfAgOCOiwAm9Qgj9M2sC0ho2o/6PNY9vlIf
	vEVJn6qNsuHIQ19I66iUbk389GWoO58llADOQUuX6itbe8ZdYIY4UBR5jUceVm3WI//Vs6dL1wK
	9MZRsxUutSYcKVW+werqfaKAA3PiDDAWf5i/yvChfGIjTvufjky4Wvmnmbo8WUDinSwuQtxsuK4
	pvDIiXZ+jFjBTNoYoYXENow3EC120Cvt9lFcU/KnE4IOW7ou6MpiOqY292RzV1Sbe4vSc8+Tpc4
	OMTJ/+X131vXODRH2NBqR7iZf64fGSgFuO1QE2QTFakRgOmPWqiwPjuFI/NGLk1QbYSUfpC/2im
	DmuEAbnESlnB5tNYBrqIStPfXEYiNhntoyHof
X-Received: by 2002:a05:6830:4c0c:b0:862:f05c:2fd with SMTP id
 46e09a7af769-863f891bad9mr12650284a34.3.1796741031085; Tue, 08 Dec 2026
 06:43:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com> <179673647489.3307.14211419385270325265@kernel.org>
In-Reply-To: <179673647489.3307.14211419385270325265@kernel.org>
From: Zhi-Jun You <hujy652@gmail.com>
Date: Tue, 8 Dec 2026 22:43:42 +0800
X-Gm-Features: Aa3M54r8LZ1RJgz9z8tzbGEdiCKsa8mGreZ5fgJa6zpoKQxdD6lfEoAlMRVsBMU
Message-ID: <CAHGaMk9Cx39n=7Z465u7c66txmRLEU+dq+n5HaU0shXPn39VAw@mail.gmail.com>
Subject: Re: [PATCH net v3] net: ethernet: mtk_wed: fix double free with mtk_wed_free_rx_buffer
To: netdev-bot+sinfo@kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Sujuan Chen <sujuan.chen@mediatek.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_064352_673816_ABC8925A 
X-CRM114-Status: GOOD (  21.89  )
X-Spam-Score: -1.9 (-)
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

On Tue, Dec 8, 2026 at 9:27=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

It was found by Sashiko but this is reachable.
On WED v3 this could be easily triggered just by issuing SER.

>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.

Tested on mt7986(WEDv2).
Don't have a WEDv3 to test.

Zhi-Jun

>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

