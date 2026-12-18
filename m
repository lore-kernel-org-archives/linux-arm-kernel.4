Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A22C606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v8FmHLg/;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=G4o6l9Sl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TclJGIXclGhCG05glQecD5jNbRBBqxpd/pbHif8K+Vo=; b=v8FmHLg/iADuqnbYMvScRaRg8c
	tNrH1SFQd41D//N3cQ1Iu1RtmrZxVVFYGG5CR4niaTHb8F7qgL5K1SPlamLXODZVxsdCNvZIe+wIG
	CySq/ghcDt80GmI2AeytrLF+CHypyEoiUmNI4ExW88YzEW9PJuZNSQcWvTBA/01JZlBpZKMgC1HIW
	+ZztXSfl+N0zbQTHrBi8+LaIP0i5LCvM4WAn75sM6kVw1a1WZGs1hjjFIcEx1H1xnRWbYeycPozxz
	3qkQJVK7Y9DBM0UDMzAz0/Zf0q17NTFCWlklLtlYfpMj8EpJ6wU9BbvQCdq4IvqEpWI+sYWGbYAm8
	N6eoW79A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWNb-00000002ETc-1XvJ;
	Fri, 18 Dec 2026 11:44:07 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWNX-00000002ES4-2jZe
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:44:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=TclJ
	GIXclGhCG05glQecD5jNbRBBqxpd/pbHif8K+Vo=; b=G4o6l9Sl9Hu5aybSwLH5
	m+Bl3nV2RfXd7Ph6HotredFqdYfORnN2k8eoX5lRr90zbUYISgatgyJ2ZKNxEwcX
	S4kYPe2IhplD0/vZtP7ZBPT6/qLos2VHp/QPVLMFdosl5TUBseSeyS96zsvy1/U4
	4uL9KHzjLEF/TPcWlLkNYIT4ZPzq68TuPieHVfOAmRiyRjcps9VEedhUBfl/hSQ4
	BArg5UAV7KCo9fpwRtp3LCf3yK8iIr2fvIk6iOxKBNiMQERP5dguVgrIi41n8CpY
	9No0IMLf7cz90B+yDMelkxDGStQcCS0zn3zesT+yr/GTNVkoagE6oatMBy9PS3og
	qQ==
Received: (qmail 286755 invoked from network); 18 Dec 2026 12:44:01 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 12:44:01 +0100
X-UD-Smtp-Session: l3s3148p1@bnYvBudimKUujnuQ
Date: Fri, 18 Dec 2026 12:44:00 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 3/8] i2c: mux: add support for per channel bus
 frequency
Message-ID: <ayUcgIlNx6OusNv3@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-3-778a12cfe93b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261015-i2c-mux-v13-3-778a12cfe93b@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_034404_641081_BE694411 
X-CRM114-Status: GOOD (  14.65  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> +static inline int
> +__i2c_adapter_set_clk_freq(struct i2c_adapter *adapter, u32 clock_Hz)
> +{
> +	int ret;
> +
> +	/* Nothing to do if the requested frequency is already set. */

Minor: I'd think this comment can go, the code is clear.

> +	if (adapter->clock_Hz == clock_Hz)
> +		return 0;
> +
> +	if (adapter->bus_ops && adapter->bus_ops->set_clk_freq) {
> +		ret = adapter->bus_ops->set_clk_freq(adapter, clock_Hz);
> +		if (ret < 0) {
> +			dev_err(&adapter->dev, "Could not set requested frequency (%uHz)\n",
> +				 clock_Hz);
> +			return ret;
> +		}
> +
> +		/* Everything is fine, update the clock_Hz to the new value. */
> +		clock_Hz = ret;

Changing function arguments is error prone. I'd suggest to avoid it.

> +	}
> +
> +	/*
> +	 * If the adapter is a root adapter without .set_clk_freq()
> +	 * implemented, this feature is not supported.
> +	 */
> +	if (!i2c_parent_is_i2c_adapter(adapter))
> +		return -EOPNOTSUPP;

This logic, I do not get. It looks to me that for every root adapter, we
bail out here? Even with -EOPNOTSUPP despite set_clk_freq() might have
been called before? Am I overlooking something?


