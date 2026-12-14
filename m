Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05F8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 19:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r42GG85k;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=C1XJxlLv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nFblm2j+Kx4auxWONWnfVn9N+wpd1UA6eG2Ab9bzvl8=; b=r42GG85kWPKgRHERvWFujjsBxb
	gxE3SXrbf/lGkqhDBBBs/8/+q7ApEzcxrHibQZ7GGAwgynkOO4Ql/15zKYbWrAAl7vMkcngyFAT+I
	V3DrPMJSgoQIY7GILW3NcKLjamB1LSmoRG07jKsbpqfv8OIdY0oxoaj5EJR9Ikz4uqcADyGxP+Hf/
	bDFWrYUgiqmlHpbUy3MB0j1Ly9wqPM19qnQLY96PoA7TXKuGl09Lxv4Ead5mb6YTgvJDoyEGa/s+Y
	nYgMNddcOFRWtfqdUNfvZicpBrAlKhgdzC3mKe+6kblt+huOGE5nTQ6pWOnkHkdYsTgJAEgEQ2T9q
	1A2ofrDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBgR-00000008iVp-1P0j;
	Mon, 14 Dec 2026 19:26:03 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBgO-00000008iUq-1bPz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 19:26:02 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c55d67e5a29so572148366b.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797276358; x=1797881158; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFblm2j+Kx4auxWONWnfVn9N+wpd1UA6eG2Ab9bzvl8=;
        b=C1XJxlLvkh2WmxGyw6tV6XrU/nx796PC6TbnU/9qdQyYzQ2mOHCnd2iUcUDejlQ8Wk
         38p8MMDvDbv/VwV79O9SvPU1RgMCdMR3lWGuhKTPHn9OkKm7jMv4Dv0opEvFI6NOo87L
         faQ/r7H0SF4if6FW213pUmu3q5eEm/DJm9ZqE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276358; x=1797881158;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nFblm2j+Kx4auxWONWnfVn9N+wpd1UA6eG2Ab9bzvl8=;
        b=JVi/XM+62wqPmlRNqJR8xWzDEV6Atf4HhjiR/SshoqBotUgJI4TrU8Tm+mZC5v2Rjf
         UNvpUUpx30XDBg6fxbrS2qo/d1Ld3i8LP9yZlSO/lmgQ6amhzzOJXc6d14SZeMl7NZPI
         /jODPCDf2ZmX3qi0x/AoKauq10DzNXBG9qgaD92S9B3L+++16fvzR9gP2qzsA6KME200
         wKTjsrlTXyeEGL9wmOf7C/03uqpYiKo/ez3CvjPyWOGNs8tuVJxFRZwgXLSZxzhLEIjG
         qAVTFBApOK7uhAAULRMTd3fRqk6Q5HYAtJuYm/CIhFUA5+LwhNWiQWfsA/FttngUpDCT
         SjTg==
X-Forwarded-Encrypted: i=1; AL+hErFxRharhMi5XRpHKYHRwHpy17Ov5m9XnZ0K6FgfikzDMLXlbHq5m/6CIumOpNQZIGXxgFi2gCGDIOu3oGi7ie5S@lists.infradead.org
X-Gm-Message-State: APuU4Z+l6qLSjPl4rflGkQFG68f5s4jakgja9DHI33E+FDxYgifqbapR
	W0M+s8HhchUSXUpEPXBWWYOM4HWOMxuxA7wQL6Fkulu3QQJyj6BcaV/PUheHPKu5eg11lIZW6Du
	ipG6qBUnK
X-Gm-Gg: AZFdTZe6diUh/YRDizZDQlcGWlhZu1P1/sro91Q23wjBQhSQGZofNtUc2IMYDDvjRSf
	2eKp1Gu1kWH8O7SkFdZpFev1ewBIgmFIZWXkdi7iIWqG7r1VyO1+Q5ItBpz8BPKY2/IURPuV45x
	nj+5r/aelheL+ZfbIgmodvpN7GAIqlBTy4x+wGkwyIePY+9Rh+65t/zSZLeIi7mwudBgPzyPRbY
	Piaas7PDTRZ1OXfxZh31H1c8uPwU5xAP0nqwvCY6OrCnw3UWkVSVBru4DBAY/+3HJi/JGqgJNiW
	qkKunqeiGR+t5g2Ggfk9VlotIX3gDTg2VRzzpFeGL5Cof6oAtrzcAHk8lrNeM2vZGLmbpr2zvQ2
	R8UttpJLgI4eeBmcpTOHqHoCZmHpBzjg6hNU4P8GFNwpZ/rCyW7Z86kUGIgyLtw85IEzgQ3dQKY
	G2xjOu1YHqZEpFtnz9IdmWqlVHMdAUhcZBDbhIafY+LcygROUn7qVhFATct9yyyHIG6/r+h2uON
	wZUy3YYPow1fQsHGgswKgDT9pjVraWxeajX/5EoGGw0zKUbGQ7Llw00VfRGE32xhwU+Ef/5cz40
	eYbxxxQ2FcAWtGBTSoDZq98ZXh58+cv/ncTkgIh7EcjSgFqvyaoVii/NyuV8GHveVAwgFAEhBVS
	zzjVZOZa2yXUh8Q==
X-Received: by 2002:a17:907:3e1a:b0:c34:e9fe:82ed with SMTP id a640c23a62f3a-c564b369ab0mr1502166b.28.1797276357802;
        Mon, 14 Dec 2026 11:25:57 -0800 (PST)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com. [209.85.221.41])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56018074cesm217404866b.79.2026.12.14.11.25.57
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:25:57 -0800 (PST)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2256272f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:25:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEU14ark1u9PyQjqbzlthJAPL9rwXrdmxcmjz5wa/xj3qW1Jvr91ore52rN6irS4Le/L1evYLWEW/PYMysl9twY@lists.infradead.org
X-Received: by 2002:a05:600c:4704:b0:4bb:e306:b046 with SMTP id
 5b1f17b1804b1-4bc34d696f7mr150957895e9.27.1797276356627; Mon, 14 Dec 2026
 11:25:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid> <84b1f79e-b57a-4ed0-aea5-54b678da4032@linaro.org>
In-Reply-To: <84b1f79e-b57a-4ed0-aea5-54b678da4032@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 11:25:45 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WMaJm+brn6XhR_EdfJ_6YKDVrBchmOJmHei0Gv54eOqQ@mail.gmail.com>
X-Gm-Features: Aa3M54rQjrjpWkfCgMy4ggdRXfGH71_co82Yu8GYrUptY0DvI4MscxiON-aGNFE
Message-ID: <CAD=FV=WMaJm+brn6XhR_EdfJ_6YKDVrBchmOJmHei0Gv54eOqQ@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox driver
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Joonwon Kang <joonwonkang@google.com>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Brian Norris <briannorris@chromium.org>, Peter Griffin <peter.griffin@linaro.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Kees Cook <kees@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	Juan Yescas <jyescas@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_112600_490227_E5C40D52 
X-CRM114-Status: GOOD (  29.68  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tudor,

On Fri, Dec 11, 2026 at 8:29 AM Tudor Ambarus <tudor.ambarus@linaro.org> wrote:
>
> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
>
> A few comments below, none blocking.
>
> > +static int goog_mba_rxq_send_data(struct mbox_chan *chan, void *msg)
> > +{
> > + struct goog_mbox_info *goog_mbox = chan->con_priv;
> > +
> > + dev_err_ratelimited(goog_mbox->mba->dev,
> > +    "%pfwP: Cannot TX on RX-only queued mailbox\n",
> > +    goog_mbox->mbox.fwnode);
> > + return -EINVAL;
>
> maybe -EOPNOTSUPP?

Makes sense, switched to `-EOPNOTSUPP` in v5.


> Either way the client never sees it: msg_submit() treats every
> send_data() error as "retry later", so a refused message stays at the
> head of the channel's queue, no tx_done() is called, and a blocking
> mbox_send_message() only returns -ETIME after the timeout.
>
> I think the core should fail messages the controller can never send:
> keep retrying -EBUSY, plus -EAGAIN and -ENOSPC which some controllers
> use for a full queue, but drop the message on any other error, report
> the error through tx_done() and a blocking mbox_send_message(), and go
> on with the next queued message. I can send a patch if that sounds
> useful.

Yes, that sounds useful. Right now a permanent error from `send_data()`
silently stalls the channel (blocking sends just hit `-ETIME`, and
non-blocking sends get no completion at all), so failing non-transient
errors back to the client and moving on would be much cleaner.


> > + /* Start with all interrupts disabled and cleared */
> > + writel(0x0, goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_CONFIG);
> > + writel(GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT | GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
> > +       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
> Sashiko flagged this on v3 and again on v4 (part 4 of
> https://sashiko.dev/#/patchset/20261211025619.3129204-1-dianders@chromium.org):
> the startup ops deliberately don't clear MSG_INT so pending RX messages
> aren't lost, but probe does, acking a message the remote posted before
> probe without reading it. Clear only ACK_INT here?

Right, clearing `MSG_INT` here was defeating the startup logic for any
message posted before probe. Changed `goog_mba_mbox_init()` in v5 to
clear only `GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT` (interrupts stay
disabled in `CLIENT_IRQ_CONFIG` and via `IRQF_NO_AUTOEN`, and TX queue
mode keeps `MSG_INT` masked in both hardware and software).

Odd that I never got the Sashiko review in my email. Maybe Jassi has
it turned off for the mailbox subsystem? Thanks for pointing me at it!


> > diff --git a/include/linux/mailbox/goog-mba-message.h b/include/linux/mailbox/goog-mba-message.h
>
> > + * 2. Queued RX mode (google,rx-queue-payload-words):
> > + *    Exposes a single receive-only channel backed by a hardware circular queue
> > + *    of fixed-size slots. TX is not supported (send_data() returns -EINVAL).
> cut
>
> > + *  completion before sending regular messages; violating either ordering
> > + *  requirement triggers a one-time kernel warning and returns -EBUSY
> > + *  from send_data(). Setting @init on a non-queued mailbox is rejected
> > + *  by send_data() with -EINVAL.
> The comments might let the reader think that the core does something with
> the failed, but it's not the case as per my goog_mba_rxq_send_data()
> comment.
>
> Maybe add a short paragraph on the overview and refer to it from both places,
> e.g:
>  * Refused messages: a message the driver cannot accept (TX on an RX queue,
>  * @init misuse, wrong payload size) is a client bug. The refusal is not
>  * reported through mbox_send_message() or tx_done(): the mailbox core keeps
>  * the message queued on the channel and may still transmit it later.

Added a "Refused messages" paragraph to the file overview in
`goog-mba-message.h` for v5 and pointed both places at it.

Thanks for all the thorough reviews and the R-b!

-Doug

