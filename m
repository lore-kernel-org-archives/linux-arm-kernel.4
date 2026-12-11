Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011AC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=msqtMVDL;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TT0BfJKa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+blxTaKbmTxdHg3FaltMf296XX54d03qD/42Yw7HdRw=; b=msqtMVDLFVWbaL
	jUQgLkbV+8VY6943HS+3QXYyJmI0zcQ+JkfIvFRxOm90qF4wncxhBMS6cIpUo6zBPcYvoU/vi9BIx
	FaAIEZqBDaDS9hB0Wxguwapq0wvHI4kTWiCwDVqjRbIWBRwkeNe7WI4kXEUkh0hsyV6hoU5iWVAfA
	cSYzb8VyCYtYh75a9kTlf8Vn16nobIPiocHvop0yI9alAh09IKWAdRGytLRjof2Qu+m9/JIkaUXEF
	zq5v/GDHGMEI9j94k2OEzxCidBbpAvbS6R6ZrIUZJKkibIzS71wz+sdNnjw5EPK1ph4JLzaKsODBp
	M7DhYOucRiAlCsb8nyzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3VD-00000001Kdw-0Zg5;
	Fri, 11 Dec 2026 16:29:47 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3V9-00000001Kas-2EFp
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:29:45 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so10091585e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797006581; x=1797611381; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+blxTaKbmTxdHg3FaltMf296XX54d03qD/42Yw7HdRw=;
        b=TT0BfJKamHxokwqShA0lQUgFBU0MQujG4XnLTcFQaoMoMcu0zGZ3gnfXKay7oD1gbi
         6gC5D1fVXYIyiLGifCxqs+YuYzLKc4Wr33mNe6ZAd+2iEsBupqA1dnWTiw+eWFAZhmfx
         kzcdHmwEJJSIKJhI2v1sTYED7gqzOEFQvVI2UF9i0hXyZb9uPujRn7+CBQkJopZJlSdq
         x33XX6YJIPgbk2r4dn8O0Ra7dk6QmVFsbC+7ZS5o06hV6zUtJwF4FSbK567dQoTwK751
         zG4AIUiGN2h5PNh2Oy+XMpUCK9uvogvXoBsmDcgnioSlCVpCGvuZyEcHzE8pQha+djBn
         WM7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006581; x=1797611381;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+blxTaKbmTxdHg3FaltMf296XX54d03qD/42Yw7HdRw=;
        b=RkM841sMbAgGi1tgS/PCTw3AmW4cuqrFNyU5F9Uy6KCSxVTKWnMdz7QV8gQdCpNI26
         bOi5K05z/YKQcIc7MBeoeh8yH62z9RJ1YDCnwiaTX7dQOKWtvJOcY7LPMcXQYTNMyD5E
         10JEOFnUbu3zulBPzLQy+LBDnHG6PVGs1AsGcsig6grDZYtjPc7820hapVVY7QzvKMD4
         CgUB4bLl4Fxwx2mnXNsUyACpfqLLfQAn/0aOgkXzxZKE50AqJEBIBZR7sOcZA3zW0c5l
         5eZohy7iBBI/g6X23eaBcdfsMXjIWqhc2einpaI6Qv3C6/wikVIlXNRfRazLnEIFYRPo
         VT/A==
X-Forwarded-Encrypted: i=1; AL+hErGedaiBtJiaD3PxEtFtr17GIsAXFmtSvvEG5KVq4G8bYdCADo3cfJH0Ht2QOk2CJttK2w6590KVOXWa+oFZ7Sw7@lists.infradead.org
X-Gm-Message-State: APuU4Z819i0nyYJRq2nK2znRTIz0OY0FG6UwSQuBI29RWXNf0N90v2Zo
	TWiYGBcwoboOYH8N2i2mqWUbvpwwW3uA0i1r32XwBM8/4XiSjYsHgzOKmCK8CXSGzyQ=
X-Gm-Gg: AZFdTZedS8drA0ybyz2+rahoYYp5xUM4zC+5kEEvsUM8RwL1PAy9W7NsJHHxCFBkCxi
	hZt+7np762toJD15toU22DY4DbA8p5BYapdqeHwE4RL1I343EFE69ilswCuh7h1dUOGXMD+WTZp
	m4DksAONoQLLkif6dD5vg3suV+uEz4o9RdlWhJKjnbHdHabvFNtYoopnRZ2hGk732RUyFKnzzU2
	6WVmgiPld9fbjNWomQS91mo6vltpvaHUN4K090JKnpy2qnjn35OLjHSc9QYkNRGvXJf1Feltyzm
	mBv28Y42bxdstv5EpuLTxJAWKyQ8l3LU+AicTJoqKnDIqufDHwvjtaVW1EehvDVZmlMOsxc57ut
	lzlJ+5Yz4JDKgcxCH4kllNOJOXoyPFWW+7SnyvLFojMp6oN2VL5djsYdoZLJfw12gGdmzS9HERG
	4atnIiYskzeBukG/L+878hgJkmp/G3LsjeIXS9SjoJK26l3+bkybkSWyL/xFlQXTBF127NOFeWR
	pzZGQnQMWNcMWfFQZoi3hBj5gjfb9PlMdZsmn5qQ2MAK09rs29OnxxCMNhbknz6omm1Gys9LMCt
	D17jlG3HFmeVfKpBmuN8cPf4513GUypaka1dBA==
X-Received: by 2002:a05:600c:6995:b0:4bb:d46d:a400 with SMTP id 5b1f17b1804b1-4bc27a47310mr64536645e9.25.1797006581309;
        Fri, 11 Dec 2026 08:29:41 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bd2esm7108966f8f.47.2026.12.11.08.29.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:29:40 -0800 (PST)
Message-ID: <84b1f79e-b57a-4ed0-aea5-54b678da4032@linaro.org>
Date: Fri, 11 Dec 2026 18:29:39 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox
 driver
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Joonwon Kang <joonwonkang@google.com>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Brian Norris <briannorris@chromium.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, Kees Cook <kees@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 Juan Yescas <jyescas@google.com>
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261210185604.v4.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082943_610882_5DF7A08F 
X-CRM114-Status: GOOD (  18.17  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Douglas,

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

A few comments below, none blocking.

> +/**
> + * goog_mba_rxq_send_data() - Mailbox send_data op for RX queue mode.
> + * @chan: The Linux mbox_chan structure associated with the mailbox.
> + * @msg: Unused; TX is not supported on RX-only queued mailboxes.
> + *
> + * Return: Always -EINVAL.
> + */
> +static int goog_mba_rxq_send_data(struct mbox_chan *chan, void *msg)
> +{
> +	struct goog_mbox_info *goog_mbox = chan->con_priv;
> +
> +	dev_err_ratelimited(goog_mbox->mba->dev,
> +			    "%pfwP: Cannot TX on RX-only queued mailbox\n",
> +			    goog_mbox->mbox.fwnode);
> +	return -EINVAL;

maybe -EOPNOTSUPP?

Either way the client never sees it: msg_submit() treats every
send_data() error as "retry later", so a refused message stays at the
head of the channel's queue, no tx_done() is called, and a blocking
mbox_send_message() only returns -ETIME after the timeout.

I think the core should fail messages the controller can never send:
keep retrying -EBUSY, plus -EAGAIN and -ENOSPC which some controllers
use for a full queue, but drop the message on any other error, report
the error through tx_done() and a blocking mbox_send_message(), and go
on with the next queued message. I can send a patch if that sounds
useful.

cut

> +	/* Start with all interrupts disabled and cleared */
> +	writel(0x0, goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_CONFIG);
> +	writel(GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT | GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
> +	       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
Sashiko flagged this on v3 and again on v4 (part 4 of
https://sashiko.dev/#/patchset/20261211025619.3129204-1-dianders@chromium.org):
the startup ops deliberately don't clear MSG_INT so pending RX messages
aren't lost, but probe does, acking a message the remote posted before
probe without reading it. Clear only ACK_INT here?

> diff --git a/include/linux/mailbox/goog-mba-message.h b/include/linux/mailbox/goog-mba-message.h

> + * 2. Queued RX mode (google,rx-queue-payload-words):
> + *    Exposes a single receive-only channel backed by a hardware circular queue
> + *    of fixed-size slots. TX is not supported (send_data() returns -EINVAL).
cut

> + *	  completion before sending regular messages; violating either ordering
> + *	  requirement triggers a one-time kernel warning and returns -EBUSY
> + *	  from send_data(). Setting @init on a non-queued mailbox is rejected
> + *	  by send_data() with -EINVAL.
The comments might let the reader think that the core does something with
the failed, but it's not the case as per my goog_mba_rxq_send_data()
comment.

Maybe add a short paragraph on the overview and refer to it from both places,
e.g:
 * Refused messages: a message the driver cannot accept (TX on an RX queue,
 * @init misuse, wrong payload size) is a client bug. The refusal is not
 * reported through mbox_send_message() or tx_done(): the mailbox core keeps
 * the message queued on the channel and may still transmit it later.

Cheers,
ta


