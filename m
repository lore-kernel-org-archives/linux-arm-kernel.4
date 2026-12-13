Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78676606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 16:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iok2ID5B;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIsKomEq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=leLRawasiEwvFHYmWRZfXxvIV+GCviuXJMmBGSjIgVo=; b=iok2ID5BQJB4OB4BgPf9KuDxfc
	7xMaMa2UcIATkTphPVLkQeShYGI8z53lzg/+IBtNyeGkzKg0JDybQXfiTHLn5zJYuJ2R55ueOXS5B
	iBXwPT1eBcM0HwHq8FK64D9sszpv1uyyz+A0LHa5p3zE7DvQxUG3BfoRoJk6PakYZVbLgHtEbiQr8
	vm9ZOoJqHiJOwpniZItLm0ltL4SxSYDNqTz+teGR5A5rH6JQzU6+jakA+au/9Ud4vubXGopPWYbrz
	IT1X1DTXN+Wv83iSNBDe26waBNkTD2BeN4mrre8Z/+6M8UXXbfFem2zj/ezhH3reWXy7qhAN7EnTx
	QFnPTDZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcm8Z-00000005HpC-244x;
	Sun, 13 Dec 2026 16:09:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcm8W-00000005Hov-2vM2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 16:09:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C1CA448F4
	for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 16:09:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D90B1F01563
	for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 16:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178160;
	bh=leLRawasiEwvFHYmWRZfXxvIV+GCviuXJMmBGSjIgVo=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=aIsKomEqyysaFJRsH3VF9gi96GGuhzx0ogmcozDL0pvjLHDazMW0nGUljTgiIqMc9
	 3cfjvsseaptv6jpTt27fvejY/uY1qYgCfz/V4Warg4CvQxxhX/EpEaDzciuvEDn0GH
	 fIZxMOYMk9RiwaGGwOQASTmpMmsnmltScG5Gl45I8Ygbzjq5dMnaK0UaN3xgBSk0Cz
	 aHPbBl8BYUileSkeNg+DaBmJDDX8oT74/PoG/0TfeUe+pLTnzno4+KOMSCEuzKMKRR
	 1mIx+F7IxKrzAOU96HONn6QuNlush7xOgGf7I9u1dLLvz5M0+OINUXWckAGDF4/1AR
	 6VV1c/PMzdoFg==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b0399a8e99so20626911fa.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 08:09:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG11iKjWcAkKPtqxYYYtzlCzx5r4Qrx8xlpm8SImQ3KvDv7kawWx5q+YD8NnY/39fCqVWhmbphRiXBYxSMiuZjj@lists.infradead.org
X-Gm-Message-State: AB4q+uGpvf8tH4tRI9HOe2K7WmeFatQM9V4m8bkkX3J4qz5GfKmFJMJv
	tivDY96dfzkuEsTcvgHGPKvh2ll3JJ0m7fjPmZxc7kLnbL6AjLI6cYaAmUbWUzJqQIybIHi4Yfg
	QC+CtlNgNYcuO3KNSX24Cicjz9AXeOsI=
X-Received: by 2002:a05:651c:25cf:20b0:3b4:7f1a:d09a with SMTP id
 38308e7fff4ca-3b47f1ad289mr6828151fa.18.1797178158535; Sun, 13 Dec 2026
 08:09:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213160241.3094679-1-lee@kernel.org> <20261213160241.3094679-8-lee@kernel.org>
In-Reply-To: <20261213160241.3094679-8-lee@kernel.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 14 Dec 2026 00:09:04 +0800
X-Gmail-Original-Message-ID: <CAGb2v6645PO9cjsjUp1Ya3nVtTfzhkWMson46xrVGWSiBtHqRA@mail.gmail.com>
X-Gm-Features: Aa3M54rdiP6W1uH-By79gGSKqCrFo3gdaA8d51Gjt2LjLvC5ww4nZXEyRrItbF4
Message-ID: <CAGb2v6645PO9cjsjUp1Ya3nVtTfzhkWMson46xrVGWSiBtHqRA@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] mailbox: sun6i-msgbox: Synchronise IRQ during
 channel shutdown
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:04=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> sun6i_msgbox_shutdown() disables the channel receive interrupt and
> immediately flushes the receive FIFO and returns to mbox_free_channel()
> without waiting for an already-executing sun6i_msgbox_irq() on another
> CPU.  Both contexts can concurrently read MSG_DATA_REG(n) and underflow
> the FIFO, and the ISR can invoke mbox_chan_received_data() after the
> client is torn down.
>
> Read back LOCAL_IRQ_EN_REG to flush the posted write and call
> synchronize_irq(mbox->irq) after disabling the channel receive
> interrupt and before flushing the FIFO.
>
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1fd=
2f9
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>

