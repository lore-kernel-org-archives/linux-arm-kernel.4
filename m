Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A4F5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TfaLi6xf;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RaHQ2e9i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3ZjnA5Ro/JSOrfp4gCKplrEfGIH2IMPqZT+mFRFX/UY=; b=TfaLi6xfOBw5rrq9VFllYHkrrR
	opCjiHQl8JTaBvAzaec35SOGWc4/dhqXByNP1lHKAS1NWBtzQKRIjA+kV4nsL+RS5C1JJUv04K3Hy
	gs9RVfU8IYgRrwBBllG0Kj0Hh7ot5qBP5em6nBSNvf0jKXrseWKaRvyU3DRfa84U6ral7Seer1gld
	pAwdedLGp/0Q0el/v5sDNx68q4AcUla/SrHq1Ir6GLmMMJU09CwmsPE6THnowiPR2iM43pT34sP60
	10k4isKWbz4lfiDrVgjHmmfspYvP01oTZBnFeeltsGgndQs8BYyAIhniTDVs0pjflM0MuPH8R9HmB
	UDe2mC6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayfa-00000009m9P-1ofd;
	Tue, 08 Dec 2026 17:08:02 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayfY-00000009m8j-0E1Q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:08:01 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so5545627a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796749677; x=1797354477; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ZjnA5Ro/JSOrfp4gCKplrEfGIH2IMPqZT+mFRFX/UY=;
        b=RaHQ2e9iEYaE+Q2doDJIorAjua4apbWPxigu8OZJ3LD4+0j7Ik5igl2D0t+QRdwqgE
         UE+9EEE1E78czwlZu0FeIZI5UIVQPSSJwqC3isuH3Vl5zPqe5pDB4ipgCYJyCVJIGtXR
         fkUJN4Skjd8qncvHKnD7S4FSkfu6fYxbNfXUU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749677; x=1797354477;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3ZjnA5Ro/JSOrfp4gCKplrEfGIH2IMPqZT+mFRFX/UY=;
        b=Jyp/UkxBCKxdugnIHs2HqPU5tzyxB0cgO7TqwX+SbYq4eSMmPFTA9zl05pcEt88Xe+
         /jAHiz+a5LVw88ObojUswjpe6/PmKOoHUqfMYzGaNz2J6HJqKi4oQHHij+ax5PIdn9HB
         SNHxnF5tKo/ApXNQvZvbTpCYKXifFk2zJStoAkMJC6YpTgg+NoZS5KxMQr9IULFGaFdx
         1gkxjEHrVgkMXnobm14ekDfW+wlLczB2voIkI4ezlDSisCEqK4aQLBoAuQFTAD88hmhY
         LmNCg1VwOL1pv2ulFP9TTq5eQjiIDe2n0ryKIuB6+BPR5d2Wvcw27JrBH1nImVZ4Z74/
         gg4Q==
X-Forwarded-Encrypted: i=1; AL+hErHRwmDFGP4qfMxUtRjLcSXrFHRgYU7kA3CPamvE/8jF2dw7E8Kz8nuNUPtdsYx92LvfZdlfzIcFF+przBs+bAl+@lists.infradead.org
X-Gm-Message-State: AB4q+uEwe1dZIAHCmRTxIKM7V0miAeaIPdGF0lb27pQ30zxXP1uKK2z+
	Oxwj/EorGGTWuR/wtdjt21YfOsF1DL26liJazhuGxi3J3fA8Anq3Um9ATwgqIYHWcSdccMkBkAz
	7wuj9aKHP
X-Gm-Gg: AZFdTZdf0LRPk+ypjkSL34N7OEUAsWNqCMuHhNta0BYwmyOECsmMR6QAbEjdQXyuNUI
	dEbMYksbSWbZkC/OFF86/sPT6CALW35sgF/KDPV+ipOQUA40C7VoASv2kGUWE8xB4JJetCR7ZfK
	Damsc25Rs6sOh2iu+Enb1sD1nJ2AjroNT7bBUpxu9uqpuvro1puG8UfiYu96Kw1wH//kwUkxVtc
	CGiAL6phRfIL3ggIuRctvHj7cHwNnpGXVRqzq3OnR4MnEuHCoq6QUI1vZgCf8Dqqtx5lzDVm04N
	Dr+juDkvielj921u04s6BhK7beZa5vX3E4Nk4AeTl3csR7jjNVvKA+KfY/Qinki1+Y142G3wr8+
	Rd5H4+l7AavlfHu37hiTyW9AxgYAhydOmGGNw3J9wQ38fZNE1R10XArEb3ENPj4e1QgaBdMPn8o
	3XB4Mnf66Xo1LXawyHzHm9OISTWpomHPZ9hz+z76mmWpl5LdKjNmdlJU9zIjPV2WhLGFPQl5Xpw
	G80/YwkI91tGtmdx1JmG/VeEifyxz3vhwKgpeNq3fwp3B4JO4fRh4hsW2Hp8WDRAyPVCBZ2bN0i
	KhD5ALwsKxglcWGqCRZH5aEPPIpHXgrzghTu37z+HwvX7QMht7NXLYTSGi5b2wBpkJM=
X-Received: by 2002:aa7:d7ca:0:b0:6bc:ab23:6fb7 with SMTP id 4fb4d7f45d1cf-6bd38e51328mr2901153a12.0.1796749677170;
        Tue, 08 Dec 2026 09:07:57 -0800 (PST)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com. [209.85.221.43])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe4570sm4084239a12.20.2026.12.08.09.07.55
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 09:07:56 -0800 (PST)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso41943f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:07:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH93WNaxZtLiHONsAH606Q23MTm1I+nbniqNE6JuewJj9At+eLvJbJNudFs6CjDjEvY62pxoKWwcQQIUnBRB7NR@lists.infradead.org
X-Received: by 2002:a05:6000:18a4:b0:48f:bcbf:26fc with SMTP id
 ffacd0b85a97d-4d1ecced498mr30253774f8f.53.1796749674039; Tue, 08 Dec 2026
 09:07:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid> <14ece239-497a-49ce-8d95-d789432aa142@linaro.org>
In-Reply-To: <14ece239-497a-49ce-8d95-d789432aa142@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 09:07:42 -0800
X-Gmail-Original-Message-ID: <CAD=FV=UNvwncoGxBEAk4SXw7oFhDSOCGV0UvbVihZd4e1EH7RQ@mail.gmail.com>
X-Gm-Features: Aa3M54p2T5SZhAn7Allkfx8RJTsypZH-y76L5PP-Ms6yZN_hcYJ5QijOApscEwk
Message-ID: <CAD=FV=UNvwncoGxBEAk4SXw7oFhDSOCGV0UvbVihZd4e1EH7RQ@mail.gmail.com>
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
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_090800_586457_8181B376 
X-CRM114-Status: GOOD (  35.22  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Tue, Dec 8, 2026 at 8:05 AM Tudor Ambarus <tudor.ambarus@linaro.org> wrote:
>
> > +  The "host" of an MBA instance has full access to everything in the MBA
> > +  instance. It can access its own private set of "host" MBA registers, the
> > +  "global" MBA registers, and all of the "client" MBA registers.
>
> would it worth to specify that the global registers are read only?

Yes, clarifying that makes sense. In hardware, almost all of the global
registers are read-only identification and configuration registers
(version, mailbox count, per-mailbox buffer sizes, etc.); there is a
clock-gating override register in the global space as well, though
clients only ever read from this region. I'll clarify in the description
that the global registers are read-only from the client's perspective
and expose hardware configuration.


> > +properties:
> > +  compatible:
> > +    const: google,lga-mailbox-array
> > +
> > +  reg:
> > +    items:
> > +      - description: Host registers (not accessible to client)
>
> why an AP-inaccessible host region is described?

Originally this was forward-looking: in newer SoCs the global register
space goes away completely, leaving only the host and client spaces, and
I thought keeping the host region in `reg` was needed so the MBA node
would still have a unit address.

Reconsidering it after your question, dropping the host region makes
more sense:
1. Even on Laguna, the GSA MBA instance puts the host behind a dedicated
   isolated APB port, so its host registers aren't even mapped into the
   AP's address space (the AP only sees global at 0x0e000000 and clients
   starting at 0x0e010000).
2. For future SoCs without a global region, omitting `reg` on the parent
   and keeping a non-empty `ranges` still gives the MBA node a valid
   unit address from the parent-bus address in `ranges` (matching
   existing bindings like `samsung,exynos-dwc3.yaml`).

Since these bindings explicitly describe the MBA from a single client's
point of view, I'll drop the host region from `reg` in v4 so `reg` only
describes the global registers.


> > +      - description: Global registers
>
> if both items stay, maybe add reg-names too?

With the host region dropped, `reg` only has a single entry
(`maxItems: 1`) for the global registers, so `reg-names` won't be
needed.


> > +  ranges: true
>
> ranges: true allows any number of entries. A maxItems: 1 would document the
> single client region

Sounds good, I'll change `ranges` to `maxItems: 1` in v4.


> > +      reg:
> > +        maxItems: 1
> > +        description:
> > +          Offset and size of this mailbox's client register window within
> > +          the region mapped by `ranges`. Must be a 0x1000-byte aligned
>
> can we make the dt schema check this constraint?

Yes, `dtschema` accepts `multipleOf: 0x1000` on the first cell of the
child `reg` entry, and we can also tighten the child `patternProperties`
regex to `^mailbox@(0|[1-9a-f][0-9a-f]*000)$`. I tested both with
`dt-doc-validate` and `dt-validate` and they catch unaligned offsets
cleanly. I'll add that in v4.


> > +      google,rx-payload-words:
> > +        $ref: /schemas/types.yaml#/definitions/uint32
> > +        maximum: 256
> > +        default: 0
> > +        description:
> > +          The number of 32-bit words in each mailbox message from the remote
> > +          processor. May be 0 for doorbell-only. If not specified this is
> > +          assumed to be 0.
>
> ("If not specified this is assumed to be 0"); default: 0 already says that

I'll drop the redundant sentence.


> > +      google,mba-queue-mode:
>
> so google,tx-payload-word implies google,mba-queue-mode but
> google,rx-payload-word doesn't.
>
> Would it be cleared to encode the convention directly, e.g.
> google,tx-queue-payload-words,
> google,rx-queue-payload-words,
> google,rx-payload-words
>
> Or maybe have a single convention property, e.g.
> google,mailbox-mode = "rx", "tx", "half-duplex", "rx-queue", "tx-queue",
> and google,payload-words.

Agreed that the asymmetry in v3 (where `google,tx-payload-words` implies
queue mode while `google,rx-payload-words` does not) is a bit awkward.

Between your two suggestions, the first option
(`google,tx-queue-payload-words`, `google,rx-queue-payload-words`, and
`google,rx-payload-words`, dropping `google,mba-queue-mode` and making
the three mutually exclusive) looks cleaner to me:
- Each queued mailbox only needs a single self-describing property
  instead of pairing a payload size with a separate boolean.
- With `google,mailbox-mode` + `google,payload-words`, `"half-duplex"`
  is somewhat ambiguous because non-queue TX payloads can vary in size
  per transfer (specified by the client driver at send time), whereas
  only RX needs a fixed word count in DT so the ISR knows how many words
  to read. Also, `google,payload-words` wouldn't apply to `"tx"`, and
  bidirectional doorbell-only mailboxes (which don't use shared memory
  at all) don't fit cleanly into `"half-duplex"` without adding more
  mode strings.

Does going with `google,tx-queue-payload-words`,
`google,rx-queue-payload-words`, and `google,rx-payload-words` sound
good to you?


> > +        mailbox-array@5240000 {
>
> mailbox-array isn't a generic node name. Shall we use mailbox?

I guess? I don't feel super strongly about it, but to me it feels
weird to call this a "mailbox" since it isn't a mailbox itself.
It's just the overall container of a bunch of mailboxes.

Do any DT maintainer folks have any opinion here? I guess if I
don't hear anything I'll change this to mailbox@ as suggested.


> > +            reg = <0x0 0x05240000 0x0 0x00010000>,
> > +                  <0x0 0x05250000 0x0 0x00010000>;
> > +            ranges = <0x0 0x0 0x05260000 0x00020000>;
>
> if host, global and client regions are always contiguous within
> an instance, we could have a single reg covering the whole block.
> Is the layout fixed?

Two reasons to keep the parent `reg` separate from the client `ranges`:
1. As noted above, the host region is not always mapped into the AP's
   address space (for GSA on Laguna, the AP only sees global and
   client).
2. On Laguna the global (64 KiB) and client (4 KiB per mailbox) regions
   are contiguous, but individual 4 KiB client slots are
   firewall-protected and may belong to other processors or security
   realms (such as TF-A, GDMC, or AOC). Keeping the client space in
   `ranges` and giving each AP-accessible sub-node its own `reg` means
   Linux only describes and maps the slots it actually owns, and avoids
   overlapping parent and child `reg` windows (which would conflict with
   `devm_of_iomap()` claiming each child's resource).

With the host region dropped, the parent's `reg` will just cover the
global registers (`0x10000` bytes) and `ranges` will map the client
region.


> > +            mailbox@5000 {
> > +                reg = <0x5000 0x1000>;
> > +                interrupts = <GIC_SPI 255 IRQ_TYPE_LEVEL_HIGH 0>;
> > +
> > +                #mbox-cells = <0>;
>
> direction isn't described for non-queue mailboxes. This could be
> doorbell-only, variable size TX or half duplex.
> google,mailbox-mode and google,payload-words would work here too.

That's intentional for non-queue mailboxes. Unlike queue mode (where TX
vs RX changes how the controller sets up virtual channels, queue
tracking, and IRQ masks), in non-queue mode the hardware is symmetric
and the controller driver doesn't need to distinguish between
doorbell-only, variable-size TX, and half-duplex with 0-word RX. The
client driver passes the TX payload size on each transfer, so the only
thing the controller needs from DT is how many words to read on an RX
interrupt (0 by default).

I can add brief comments in the example above `mailbox@4000` and
`mailbox@5000` to make it clearer what conventions they illustrate.

Thanks for the review!

-Doug

