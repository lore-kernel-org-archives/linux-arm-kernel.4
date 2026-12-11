Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D533606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 12:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UAaVdCPT;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=WAMFSS0z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oFbB4mXp9Is3ug0xvJFRNPlpjKz3jvN/oj+h5jtqjbk=; b=UAaVdCPT5/vaDHXQkYavXOMVd7
	OgIEZAY2bRFFx1hTxpBw5Z6Cg2uM+I+5Ir+IzaeVygs+I+DEVkls860873s5QVGfM3cJbpUpmI4GI
	72TAXr3wXtucUA0170xZdSi+kocqO32LVnDpTTq4ExUgYDr1OY6NgsaZPSWqGKOO4LjhlY4kofpc1
	egGvl4RU9sskpArp7XBHL9EF8xAGc1GsocfeDNOnInE2jgApdtuIjuG7v/fmU/QGY0oJ2MdDkWdt6
	GNlucauUCxgO4EWE/c0pdc/l80cX+ElCOTl0Sl7zwa/R75hMRZwtbFdQWaiU4XFCkQTeeZ91I8+GR
	JPCyzRIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzaF-00000000f9c-1CJp;
	Fri, 11 Dec 2026 12:18:43 +0000
Received: from abb.hmeau.com ([180.181.231.80])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzaC-00000000f8R-35DT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 12:18:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=oFbB4mXp9Is3ug0xvJFRNPlpjKz3jvN/oj+h5jtqjbk=; 
	b=WAMFSS0zyT9yl012p7peSoFJYiAY5ngZH6Msqs1+RXYyuHYt2sTEwBKnbPJKE/h+lm6gJDVTdrO
	xyVG8XlvS2EiY4/ti+tyxSnO97BloqGLSRQdKPPXLS9ypr+HdC3gWFxOgZ/TVgbYIwvuDK612E8kX
	9HKwwxiBIdZWMeDPilzd8dFRTlFVhX2YuFAvnGO11mdXkFcKElduVoxj120Qp0WInRRpvD4uNj8E8
	QBliggaLmQt/OP/nHTKebM/CxSGuOMzuY3OZy18oY8H2L64lnF8yOZJL1T7SiIuotVZjhLYmxLqeG
	yii7HYXr+ZwFC28BedcQm3OmP6sCMnZzZZ7Q==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbza3-000000082lI-02Oa;
	Fri, 11 Dec 2026 20:18:32 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:18:31 +0800
Date: Fri, 11 Dec 2026 20:18:31 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Thorsten Blum <blum@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] crypto: atmel-ecc - use guards to release i2c_list_lock
Message-ID: <axvqF1Acj1FRSf-I@gondor.apana.org.au>
References: <20261201112137.1550383-2-blum@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201112137.1550383-2-blum@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_041840_771175_C70EAEDE 
X-CRM114-Status: UNSURE (   8.91  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:21:38PM +0100, Thorsten Blum wrote:
> Use guard(spinlock) and scoped guards to release i2c_list_lock
> automatically.
> 
> No functional change.
> 
> Signed-off-by: Thorsten Blum <blum@kernel.org>
> ---
>  drivers/crypto/atmel-ecc.c | 25 +++++++++----------------
>  1 file changed, 9 insertions(+), 16 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

