Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93121606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q5xT2Vgh;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=pRU+TX3s;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=07H4Pz1Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V6eYLVvNuVK1BJaJkJhd5w/tuQE4ZX3fmjp15QHr9g0=; b=q5xT2VghwI34ux
	EISE0qktBsqNdMEqGEcpieEkh77jNBx4dhy2lZr295N6ruaNIZSARLwH0TdMnsnTix+Dp3GD8Rpv5
	dfbVlo4I2IPAuLUeUJ1Qiscvzl46Se2sYSAns5WqmUr2OWGIBf5YHX/PdOWKILL3fxWVFF4MzfrA5
	dO4pWCA+l6/ghLCkaA12+IF/FQdxM1mh7eixn3fDg7qrAKZqMKOkhNGwzHDLIH7NliwbWqsO1WrM6
	NIqrH5TSR87koaY4o7RVG8OW5PAPsdlsu8Z+BqqgExq1HhVc7e0fdcf2SYeV8Ek8Tl4m+1neVVF7l
	8Ea9dF4LDYjGJEGs7X6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqUr-0000000E7pF-1TNl;
	Wed, 16 Dec 2026 15:00:49 +0000
Received: from fout-a5-smtp.messagingengine.com ([103.168.172.148])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqUn-0000000E7nr-2Iic
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 15:00:47 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id DADCCEC0128
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:00:39 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 10:00:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797433235;
	 x=1797519635; bh=V6eYLVvNuVK1BJaJkJhd5w/tuQE4ZX3fmjp15QHr9g0=; b=
	pRU+TX3sm2KMi+WKf9gGcZPn/hKIFHsc3heTHZOg2AJGseymRmz2rAlYOKvSY1bA
	Xxkfbk4xbJ9PVRXDrFq2Yh82auZk1j0WyyghkRpmOlMTP74ZVrDwSqaeo0/k7CYd
	fEDS5IBfdsnDo+MQFZD2PQUBh2P4AHre2jbq5iRt41iVh8UbqFrDSmXhfCPiI//S
	VJtQfWGpztvdrEB6iBGHYwM9VjMdhdWAYMfaqai5DVev2ptItAJk6hVdAwp7CpHu
	VF7ZRZK1Z3KQ/5RgPAnffPJ8UVtDTjcH7MHwPR5Sybs8vcbKwaJNPrgZHOATUYEJ
	JIYLIYGIcg/tkLdduxYglg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797433235; x=
	1797519635; bh=V6eYLVvNuVK1BJaJkJhd5w/tuQE4ZX3fmjp15QHr9g0=; b=0
	7H4Pz1YOTwQc5bjKJ8WqCl5iG/Y+ExUyRmp7ss4guQJsOXyPewbcB6k/3TK1hNJk
	HmYhvP9MVZxF5r0TnuQM3EQPR7WSPVP4f+7ctIY/nCGxHygPod3ASXLh9WlLbabp
	DE95Kef5gHKhBZ1/B8EMhnKGs2mgT+csMt98yDEZr80dk34O8nrLGvtpwm2pS3N0
	xmGGUzASVkPOuYNyn0j/bCdleSbUVcc+q8V84MEA7Cg4rWuOjgVtlt0O3BY0idhu
	uegfoE3csU032gIbnha4wOzzVvhA79BLkJWzA+csU0OtaSItO28M5jUu/3kVvXMv
	eQO02xH9rJYNLbLAGmGag==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797433235; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:rIqGLYHsFoDnPUQN7xYXe/VPZztkIw+a9Kz+xA60ET7ToMN
	ACT3/wpS1+Yd+7hZUCx4spBmrVNuOdMVVvHerq139+wPQh8uhXyPMqfJU6GDu3dQ
	eowqOW6w38g/2V5mmtZny330i9d2F0q7nrQkXxvPmRZKHP7qTghDcdpoojU5eLnr
	V3tp9Va/fWc0rYXzTT4lcakzb4GC/NRDrMmNadJdUv0SK5snhLrveHLjreKhE/7A
	/rGu2qk46K2rguCOLP9+yuZQqqkPSyXMI4uojESeNhxkrE2ZNAWWFGRSD5NXUvNk
	Fs5zXZdZ1t3PvOmMEPYOE63uDaFwBBGBL8GPqiA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:l7GznrKZB9PFitEnjR07kB6DBtHO/6Ltwz6WG3MSZrM=:DpION5mOXSSdQMLtbGFrkAwLHz9Jqtiytt1Itup3G6Y=;
X-ME-Sender: <xms:jacia0vdVv22Ec5rAW8PPp1a0XVe__sNKKTkLh5RR5gQ6AGfloTIDQ>
    <xme:jacia8RugM9QfqE4JbSMlVVLw1kJakKTFxSpTtfoGtlqmOhvArxLXNLCVB9Qe50Sl
    BckVIwO94Xc6vYi5xctsFpRpfvROR4JWJWPIxjEOlLQE4Gsi2rIWvi8>
X-ME-Proxy-Cause: dmFkZTGP6vN7qeiU0VmdEZnoEmiZJ1Vv7boBkznFXjm8hQp/R4EAf21xiTaX5ItZXFgYS8
    SxDqT5WxcFt+2MjD4SUGuyJVAYmq4E0aEoRY3jZE22Yk4SDU5Avxu0jA46O4T7Yfo9WYoN
    F2jihscebfkI+CeCxHWpeoVHAUTBVhwiAZKWWEgCk9vRedboEMNbT+OO2efV52BZo1WH1D
    CuXeGi1j2kqHGOyt2ZP/0b8kwRK/lkv/8f6ZnN0EqheBELM9HgApQb+i4SvxjQdYWbQ1WG
    p3gp82TE4Jx2+GxWbyVyWqM72IVrFTxYJiNsepm/axIZ+ywLzQdLnVr4zHPJ+AFqIvZYhe
    OfocUwWlS94wx5OcrwdLZ7Dd4mDSgNrdHg7tilfz+2HDgM0+gNuBBz3vqlmjNvqc3AQlis
    wISbzJSrtFKvL6Qs+VVpq+nIt9poR5GzoZFyjQbG+nvrNLqJ8G/NXhYEgMLvG2fWsmycjZ
    v+uK3Ef55nwLB8kJ3+jBYkSZK7MzORLkfl2sN68qEdz1teQVUrhwJZfW3H9giB2lIG3hSn
    rm22M6aHKuEbNRcmaw+G9cLC1/REHkP28VngoGw+OTGeUAQDRuBvEu7cSCP/eVLkaGJDpi
    Bw9iEzoOsSZy1ybzxGD4G3/JHrohheKFeUCA8Z05elhJeI5eC7Vq1/LiaL/g
X-ME-Proxy: <xmx:j6cia9mVWy6bzR1yu1hsBtwuvi9HEvIeDzBrAvwri219yprVLmfbFA>
    <xmx:j6cia4YCyvUHuRsIqG4L6YvNmB3fv1ZuEdhU6xyADjYoL7MG9DwKjg>
    <xmx:j6cia38KS4__Wu3cAOYSSZpqZSCMsCs-FKitxx3vDjoo5X3CcRgy6Q>
    <xmx:j6ciawESVn4Vv1EYB3cpflhH6f3UJLQ4kM-g0WX86JDB7gUc2pr7YQ>
    <xmx:k6cia0F7GAbnsdmJPNo7DrTmrcqPoyX3SnlL4Im17bbW9vtgvMNsRILD>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 78A7732A009C; Wed, 16 Dec 2026 10:00:29 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AHaruv5fOK0o
Date: Wed, 16 Dec 2026 16:00:09 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Bartosz Golaszewski" <brgl@kernel.org>
Cc: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>,
 "Linus Walleij" <linusw@kernel.org>, "Chen-Yu Tsai" <wenst@chromium.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "James Clark" <jjc@jclark.com>,
 "Will Deacon" <will@kernel.org>,
 "Thorsten Leemhuis" <regressions@leemhuis.info>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 "open list:GPIO SUBSYSTEM" <linux-gpio@vger.kernel.org>,
 stable@vger.kernel.org
Message-Id: <cd2f519d-ad9b-4a50-8ac9-f8aefe384f9f@app.fastmail.com>
In-Reply-To: <abb3foljdga6bdhhicsixgp6jj5mh2s5dytuprjgs76whimlgj@aazyg6weu7xw>
References: <20261211-gpio-shared-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com>
 <35af0b6f-1c9e-4907-bc2f-717e44525490@app.fastmail.com>
 <abb3foljdga6bdhhicsixgp6jj5mh2s5dytuprjgs76whimlgj@aazyg6weu7xw>
Subject: Re: [PATCH] gpio: shared-proxy: make the module built-in if building the
 onboard USB hub
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_070045_883270_62169F1E 
X-CRM114-Status: GOOD (  10.87  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026, at 15:37, Bartosz Golaszewski wrote:
> On Fri, Dec 11, 2026 at 02:34:28PM +0100, Arnd Bergmann wrote:
>> On Fri, Dec 11, 2026, at 14:17, Bartosz Golaszewski wrote:

>>  config GPIO_SHARED_PROXY
>> -	tristate "Proxy driver for non-exclusive GPIOs"
>> +	tristate "Proxy driver for non-exclusive GPIOs" if !USB_ONBOARD_DEV
>> +	default y if USB_ONBOARD_DEV=y
>>  	default m
>>  	depends on GPIO_SHARED || COMPILE_TEST
>>  	select AUXILIARY_BUS
>> 
>>      Arnd
>
> Yes, this looks better. Do you want to send a patch since this is your
> idea?

I'd prefer if you can take care of it. You can add
'Suggested-by: Arnd Bergmann <arnd@arndb.de>'.

If that makes it into 7.5, you can also send a revert of the
revert of your original patch to soc@lists.linux.dev.

     Arnd

