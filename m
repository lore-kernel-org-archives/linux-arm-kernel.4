Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20D9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 13:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q3wjaSx7;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DkDRo2DQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4L9KOlANj8ugbmDmypcFDhGNOH2bW0gx8akPTivLczA=; b=Q3wjaSx7ClMa59VENjGzLv0jfw
	dHmdEX6zLJtFrBhV9aeucoa18w2dYDxVIk9tXtj7Djh3hcX0wx0ZdTrxvi7G2lvugXam60DSq5sJ+
	7fWdJltspMSyNWJcwejMw0WlCBos0mSrIw8PTiT2Wsl9F3+5pCdEOOJBiCPT3iXoVHLz92hbh+LmK
	n6O0RYG1uM3wMYubBi+geIcAOwZzXzBerv6D8H/iLHM2rdsNCR7Oq0l1vuI418bTHgSfBIs+x/Nfe
	UMiFYDn9JuIlpXEsalTsX9sKaPE2Xo9QLPKwFR7OHlKLLgP4rOFtwgx4Gm4NgHkuf1tsxUh2tZHgS
	NnpVWTSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiyK-0000000FD49-1gS0;
	Thu, 24 Dec 2026 13:35:08 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiyH-0000000FD3J-1vyn;
	Thu, 24 Dec 2026 13:35:06 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C91A8C0D61A;
	Thu, 24 Dec 2026 13:35:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8D81B604ED;
	Thu, 24 Dec 2026 13:35:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2EB57103C1A89;
	Thu, 24 Dec 2026 14:34:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798119299; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=4L9KOlANj8ugbmDmypcFDhGNOH2bW0gx8akPTivLczA=;
	b=DkDRo2DQHbC2Vztpb7Ol8U82IMGSFAmiYTS7gp1D+M5502bmeecr6rbHnBKeWVubzrC67s
	oLdsepjqTGaCnZ9wTjUYPHUs+AWpj//3JtVeh8i6pYuI7u6Xay6y/DhsyaTfJLNbQbF7Cx
	FvYUUQi8QU9Lygq9s+tboUbPofVOtxWo7JMKgSsh6SaB7e05/ixjjLc7tmBTHBzIpAUwhT
	LAOnUQa9riPgcbIpjmH6YobM1vHV92XrA49DZuqi4Ng/JwlCw40u/mygqlPLM3pZzH7oo/
	vgqF7Z7Zd3KlAYo7NtJZA/RTg6FRMKQIarqcCM1HjdVDLNwAc/YvNZBD5hWOow==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>,  Brian Masney <bmasney+clk@redhat.com>,
  Jerome Brunet <jbrunet+clk@baylibre.com>,  James Hogan
 <jhogan@kernel.org>,  Mike Turquette <mturquette@linaro.org>,  Michael
 Turquette <mturquette@baylibre.com>,  Krzysztof Kozlowski
 <krzk@kernel.org>,  Marek Szyprowski <m.szyprowski@samsung.com>,  Ulf
 Hansson <ulfh@kernel.org>,  Sergio Paracuellos
 <sergio.paracuellos@gmail.com>,  Heiko Stuebner <heiko@sntech.de>,  Neil
 Armstrong <neil.armstrong@linaro.org>,  Kevin Hilman
 <khilman@baylibre.com>,  Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>,  Jonathan Corbet <corbet@lwn.net>,
  Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>,  Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
  linux-clk@vger.kernel.org,  linux-kernel@vger.kernel.org,  Stephen Boyd
 <sboyd@codeaurora.org>,  linux-arm-kernel@lists.infradead.org,
  linux-rockchip@lists.infradead.org,  linux-amlogic@lists.infradead.org,
  linux-doc@vger.kernel.org
Subject: Re: [PATCH 2/9] clk: only set req_rate when a consumer asks for a rate
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-2-3c515a04a7f4@baylibre.com>
	(Jerome Brunet's message of "Fri, 18 Dec 2026 20:05:08 +0100")
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
	<20261218-clk-ccf-range-fixups-v1-2-3c515a04a7f4@baylibre.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 14:34:47 +0100
Message-ID: <87sdzm4xag.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_053505_813645_FA6B6652 
X-CRM114-Status: GOOD (  24.39  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On 18/12/2026 at 20:05:08 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:

> req_rate is the rate that a range change aims for. It must be the last
> rate that a consumer requested. Currently, this is not always true:
>
> - At registration, req_rate gets the current rate of the clock. A
>   topology change also writes the current rate to req_rate. Thus a
>   range change can move a clock back to an old rate that no consumer
>   requested.
> - clk_set_rate_range() records the clamped rate as a request. When the
>   range becomes wider again, the clock does not return to the rate that
>   the consumer requested.
> - clk_set_rate() returns early if the clock already runs at the
>   requested rate. It does not record the request, and an older request
>   stays in place.
>
> Record req_rate only when a consumer requests a rate: clk_set_rate(),
> clk_set_rate_exclusive() and debugfs. A value of zero means that there
> is no request. In this case, a range change aims for the current rate.
>
> A topology change now drops the request of the clocks that it moves.
> This replaces the fix-up done at orphan adoption.

 Nice.

> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
> ---
>  drivers/clk/clk.c      | 55 +++++++++++++++---------------
>  drivers/clk/clk_test.c | 90 ++++++++++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 117 insertions(+), 28 deletions(-)
>
> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4feffd45244c..c8ab47762194 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -79,9 +79,9 @@ struct clk_parent_map {
>   * @num_parents:       Number of possible parents.
>   * @new_parent_index:  Index of the new parent during parent change operations.
>   * @rate:              Current cached clock rate (Hz).
> - * @req_rate:          The last rate requested by a call to clk_set_rate(). It's
> - *                     initialized to clk_core->rate. It's also updated to
> - *                     clk_core->rate every time the clock is reparented, and
> + * @req_rate:          The last rate requested by a call to clk_set_rate(), or
> + *                     zero when there is none. The request is dropped every
> + *                     time the clock or one of its parents is reparented, and

I don't know how precise we want to be here, but while I understand what
you mean, I believe we do not want to reset req_rate when reparenting is
taking place during a clk_set_rate(). Maybe we could add something like
"(except during clk_set_rate())".

Regardless of this, it's a good step forward.

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

