Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0FC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 18:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cI1Ce5uG;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ToyabfE+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZyHQg4zNhOepJ3yqqXIcqLXl/dWkCBgQL49t3k3bBPs=; b=cI1Ce5uGoEbYQZ
	6nfMT9xbwMI6SUwP8Jn8Ur1HgEJ5IrImXwg7btdbjbjdRkBN2sxvfb7Ezx2feXGsDGwXSYmpJ0J9V
	9btPVHEQiCRAZ0rgtXu+dH7LfL0BPA+Ni5sYkfnWfj+8AFPWq5iceUaDJRPxFbtSNWHD4eO26321Q
	4Z/ZC3q8QlmQJC5G8gEtkDYST3XDP29Ml6GGqoLNzsBwABRJRmNU33OkRYQh3mDfGvbHV55BNZ+I1
	ySHTOGPG08VVDiMxrSqYSsWl+0RjgVCSJN9Rd6i5jBktHS6/oCO4Iv+6iv5DgD9xCCLXD7zeayxGp
	nqoB+15iKxIbuiWVWIfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMY8-0000000Cz5S-1lh2;
	Wed, 09 Dec 2026 18:37:56 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMY5-0000000Cz4H-0ui3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 18:37:54 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c52640e8b95so241828566b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 10:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796841471; x=1797446271; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZyHQg4zNhOepJ3yqqXIcqLXl/dWkCBgQL49t3k3bBPs=;
        b=ToyabfE+4o1dLiUeoJb+rKcTLw+TTAyYGQu1wVrukv6uenVwIWkPXBFgX0S7A9Jkke
         KMOSpPb93hlJWHlVhP481PM5awcOei/mxXPt5z5+XIJDY+PCApBWPBr9N87rT6f4v73L
         me6umpnGzH0SwELmMLdaaaz+HEG16V/BXlaSg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841471; x=1797446271;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZyHQg4zNhOepJ3yqqXIcqLXl/dWkCBgQL49t3k3bBPs=;
        b=NxllkF/5XolQXCMZPH/vSYGSi8vBN8ZcQ1l4RDTUMk7s/47Pk3U+fBeYM6/8RyxAXy
         TXsNgRRjkiuVcRxLNWAyMyoEC2DxCdHS85yE+UUH1FeE85HH6Onm8hh5KvQkUaf5clo0
         gQcQPvdzhGU7bFH1cRxCQTAdww+DLVGO1AnL1lXrbWgTYyoId25HXoU86kM5k5+3OJID
         YZirxu06rR3AXiaZI1faAW5Y4RZ8ahTgzQsTnu+4UqZcBD/tXo6SBuxpm1eICnwsvJHd
         i9VzYDeRCziNvGs+i4Dv03y39quIyDukQ/gjt4JxfSxfbbPH8q1cSH/Cjdloxcg/BeTd
         qHYg==
X-Forwarded-Encrypted: i=1; AL+hErEE18jegouGudMoLMDtL9Nk/GSQ9iZsg3WKcd2vJBxduUiqIA4a6rmIbJp5FJ8S0Z/lTwveL/hmPRLQpAPrJ5ch@lists.infradead.org
X-Gm-Message-State: AB4q+uF6fDU5dJGQgOFnqx/j1/HnogoZQPpGdijRSHgnG3DatLuSW7fH
	dxNydvATbSOgMDmDHfq8LgUK3x7V8FXUOw6RX/0yfcdXjidUKA80fT0d4+FjPpuA89DFvQGPSl5
	Nqc9OBkgd
X-Gm-Gg: AZFdTZcIYhDOrUXrmmPBNsxLfZOzgYZN/xYx4NmDZngT3jqJle4U4TFtpCNzuUycVv3
	s5Og4tAbdmgArhwgGySqKbgvHkWbnobe+Um6cbc/jgSdRQC4n6uBLVLYJl0UtVvRSGuNEv5+sHL
	sSOXFrJoS+fmtZ9OYTPatzzvNe7FbaHGc6cPj0+N3NR/X1vXkSE5ArjnGAutf5CbQJZspMNcXcJ
	NJvuYs63zZ3WehaKP/zSOjDFczTk0IRUW7iXGwyF4dEfm9JloCG3xJfM+aVojEW04hxBO9uAm0g
	yHrlVIMg5WKEDY2iBfcy7hnVufHib3UiLtj94lsP9gaUcNBiM246FhywATH7mbBxZ6U6GkDHs6y
	AlVY9nZu6mJOJ0lVNjNscMBkD0uvSkM1PtXcp1Bp4XJp9uj+oZ4dGd1f5nJYaGF9lEkYrmaXwlp
	+s7VyviMY9XrRbGhLDqZ0mpbG4GWSJpTNR8FutT8C14gS+uTDus7gLX+lU8pzwTZSMtGSY8h3ib
	sd1L6XYQAoFtlJTZJc7715xKspJoKrXwbqp+k41Vnjv4WlnHxfInEOgludREKzcZd/WWuaA9cWk
	B0mhMb9FvGvwHY955hrDqUtt9PCYMgEAyvvY9Rs7naBRduJYPnb629mF4QYZWTT17XjK
X-Received: by 2002:a17:907:96a1:b0:c55:5eb6:7ee8 with SMTP id a640c23a62f3a-c55962a08e9mr316295366b.42.1796841470720;
        Wed, 09 Dec 2026 10:37:50 -0800 (PST)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com. [209.85.221.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c98e83sm100987166b.81.2026.12.09.10.37.48
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:37:50 -0800 (PST)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e09aa5264so812562f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 10:37:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHP/Ez8b7nqqD/s5dkZd7B5WP7xwaXaprjJn08PwqMLaoFvGlrI8nO+v9+0mf6xk3wwjYb1gRExelFR5oWWyea@lists.infradead.org
X-Received: by 2002:a05:6000:29d9:b0:487:b50:101c with SMTP id
 ffacd0b85a97d-4e040259e0dmr5289829f8f.5.1796841467707; Wed, 09 Dec 2026
 10:37:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
 <14ece239-497a-49ce-8d95-d789432aa142@linaro.org> <CAD=FV=UNvwncoGxBEAk4SXw7oFhDSOCGV0UvbVihZd4e1EH7RQ@mail.gmail.com>
 <cdf3ffa9-7981-4286-bb5f-78914bdca1ef@linaro.org>
In-Reply-To: <cdf3ffa9-7981-4286-bb5f-78914bdca1ef@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Wed, 9 Dec 2026 10:37:36 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WJ2u4TAqfSbEMeAWXZ85W3h3iqpw1ztn+d8cJVVN8k0w@mail.gmail.com>
X-Gm-Features: Aa3M54r4XwUYSo7zcH_F9eUjrrHhL6iI4J0m-OJ2qN3bkLIhesvRX7W_gHkpEaQ
Message-ID: <CAD=FV=WJ2u4TAqfSbEMeAWXZ85W3h3iqpw1ztn+d8cJVVN8k0w@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] dt-bindings: mailbox: goog-mba: Add goog-mba
 mailbox bindings
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Lucas Wei <lucaswei@google.com>, 
	Joonwon Kang <joonwonkang@google.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Subhash Jadavani <sjadavani@google.com>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org, Juan Yescas <jyescas@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_103753_317945_0CD454F0 
X-CRM114-Status: GOOD (  21.27  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tudor,

On Wed, Dec 9, 2026 at 3:45=E2=80=AFAM Tudor Ambarus <tudor.ambarus@linaro.=
org> wrote:
>
> >>> +  The "host" of an MBA instance has full access to everything in the=
 MBA
> >>> +  instance. It can access its own private set of "host" MBA register=
s, the
> >>> +  "global" MBA registers, and all of the "client" MBA registers.
> >>
> >> would it worth to specify that the global registers are read only?
> >
> > Yes, clarifying that makes sense. In hardware, almost all of the global
> > registers are read-only identification and configuration registers
> > (version, mailbox count, per-mailbox buffer sizes, etc.); there is a
>
> Can configuration like google,{tx, rx}-queue-payload-words and
> google,rx-payload-words be discovered by querying the global registers?

Unfortunately, no. They are a property of the remote firmware. The
global registers give us the total amount of memory present but the
protocol agreed upon by the remote firmware and the local processor
decide how that total memory space is divided up into messages.


> >>> +        mailbox-array@5240000 {
> >>
> >> mailbox-array isn't a generic node name. Shall we use mailbox?
> >
> > I guess? I don't feel super strongly about it, but to me it feels
> > weird to call this a "mailbox" since it isn't a mailbox itself.
> > It's just the overall container of a bunch of mailboxes.
> >
> > Do any DT maintainer folks have any opinion here? I guess if I
> > don't hear anything I'll change this to mailbox@ as suggested.
> >
>
> yeah, I'd keep mailbox and mention in the commit message that the
> parent isn't itself a mailbox provider.

Sure, I'll change it to this unless a DT maintainer pipes up and overrides.


-Doug

