Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA3E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z73Ba24u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1gdIZRw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P0jQdnJVJCzCQ+A1biiCCyGjANm2EpKZzyiNyj8SD7k=; b=Z73Ba24uH+v+k/4VgQG50nxoAA
	r9TMFLUFx56iKQkfnfd+w5H8WBxoTo0B9OjB30qzOj/2IqiZxNzSxuUUtDoHzWx68bezdTC05V23e
	XY8UfPqTv7iaXhd6QkiiwM84bdntaxGXzJWM83zWIUP9WJML1XhvBV8GIwfGvmPkXbtZN5wz0zaY+
	3qTvmWQLBtdj2UGVqo0s8e5gfx2VN8i1KPrmP0MUI/yqBgM9YSGbO9q14oKQeQXEPzzhoEbgTSkBz
	+n2Lsw5GSoRDdVoNxkCD8qpTmFOOLsE8iugozc+qj7Ar9dKH8HaBCuZxnQ1I/GljljGD3m3lTiz0o
	9Mo/8qCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyBh-0000000AYou-3XHJ;
	Tue, 22 Dec 2026 11:37:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyBf-0000000AYne-3ZsV;
	Tue, 22 Dec 2026 11:37:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9044D4343C;
	Tue, 22 Dec 2026 11:37:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA7051F000D9;
	Tue, 22 Dec 2026 11:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939467;
	bh=P0jQdnJVJCzCQ+A1biiCCyGjANm2EpKZzyiNyj8SD7k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e1gdIZRwPkVoeOowOWqTop8gwCjbcDiSxXWNe8TRlfAIuyzDUQTdBrFv5TUIrSihM
	 snZn/Ltghq15/0+7qEUtEm+SjXKH+xzTXPUahPZKhRgyZAktPi+O2u9cC/Y/QAwFTK
	 oXj1wbP9Px4fchLwEVh7iskz1tYA/v9yu8XZDMu7vNq0QiSh4Q6CX9YeQj+DAHSP8A
	 03IhoETRXu+UU/A15FRGoh0tK3MhX0t/OJ5KMtxawVjnRqWRvGSxcyR+o3Upf23813
	 wcDr45D1JnyXGbSzIH1j3cbhZu2aePsakXDVwidYMAd/YhWST9cjUNwqllo35ZN4hp
	 uDkwklxaJr6Tw==
Date: Tue, 22 Dec 2026 12:37:44 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Philip <dieselnutjob@tuxtab.com>
Cc: Andy Shevchenko <andy@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Airlie <airlied@gmail.com>, David Lechner <dlechner@baylibre.com>, 
	Heiko Stuebner <heiko@sntech.de>, Jagan Teki <jagan@edgeble.ai>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Rob Herring <robh@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH RESEND 2/7] dt-bindings: display: panel:
 jadard,jd9365da-h3: Add Higole F8R panel
Message-ID: <20261222-meticulous-junglefowl-of-effort-2792eb@quoll>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
 <20261220223720.483103-3-dieselnutjob@tuxtab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220223720.483103-3-dieselnutjob@tuxtab.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 10:37:15PM +0000, Philip wrote:
> Add the 8" 800x1280 MIPI-DSI panel of the Higole F8R tablet. It is
> built around a Jadard JD9365 (it reads back ID 0x93 0x65 0x04). The
> module maker and part number are unknown: the F8R is a sealed,
> waterproof rugged tablet, and opening it to read the panel markings
> might compromise its sealing.
> 
> Written with the help of an AI assistant (Claude); reviewed and tested
> on the hardware by the submitter.
> 
> Signed-off-by: Philip <dieselnutjob@tuxtab.com>

Same problem.

Best regards,
Krzysztof


