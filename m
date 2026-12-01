Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A4B606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 22:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l5QPdIeF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=JOXdf7F4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjuaQei2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:
	Message-ID:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=; b=l5QPdIeFjPY/HTI9d6W3fNR+ab
	vNpLXovcHqbo/75ijPID+KppEZbl5XzqkKTnnejiohEUoOUkQexSg20etUEeqwxw4mBL7w0LzJsNn
	q0D4MHn9UMO7Q3+e65obvdPTf/RZ/lWj1dRSNzvDX7k1c51WXzDHxMcmG7b3unfbSHsdgwnnfyGRk
	OuzoYYNvyJhvh17BTsqwk0wNzNFzsCb5923DSx/JZ45KpoAlHidCUhna9Wjmas0nEuDNxB3a73Mt5
	c6ttt+glT9EXm3A2VIhGgGL1RW84vL9IIL1unTkI8EARQh8iW8EcVT0hF6x0hxgE88goH+HuUku1z
	fCawpC3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWkN-00000009ar8-3kmY;
	Tue, 01 Dec 2026 22:54:51 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWkM-00000009aqU-1dOx
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 22:54:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:Message-ID:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=; b=JOXdf7F4bl+x2JmfrWr1oNUO1R
	wp3+oSyNo0y9iTObBVUocPOsiuL0OkHh9JzvwMznntkbotzNhCsaCLlZLILR0eodgqnpQv3obniGM
	Kh8eFRH7+sALMkZ5tRiJYIpwQgiEnHtUvIYEjAY5gKCJuI2tLAZlD6WDdj0ReWxHQilczKCmObSjo
	osJoqXcjkw/3daYlXnxYRShCHfpvaFgsNsCe670jh4vgwggCTE1ZumcezZwS0+zl2c9/fzD7OIUcz
	QHWn5kogjwR5EO48KtpTs7h4scX5S3FUVB5DMXxCI/cy3sdilZAJlAyD8jXOPNUcG+NMVim6283mH
	WDfOvAhA==;
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWkD-0000000BZNm-32TB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 22:54:47 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-15ea896ddc8so20173914c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 14:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165677; x=1796770477; darn=lists.infradead.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=;
        b=WjuaQei2Q4E3jynTStsuKypBa6MGnHJ4oUe8hvxbt/JRbqsxESxdIudZRf+uuarJ6Y
         9crxRfgHTXoc5Ir38+0mp3bWFp44psV0txrdQ+WVSuN+cf6XniWXF2ytq8umGIs0dCX8
         IcN5iwdtYlUzJdEeTRTGyNDaA67S4t2dn32ijtmLrT6WaHafkEMYt1TV0o4rXXTZx0wP
         JIadJy7SmJMzq0D9OFpFSt7KpwobYxHtfWgDT13jPJPWLQt2aCN81aNwsMphICx7iLIL
         sPwQnBl2ogACMn1j+SEa1xS+ILV5RasW8QqXf3wk8rycVVLeIwR8RJsUkVG/i59oq5kk
         c1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165677; x=1796770477;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=;
        b=Pus7bQNlQ0FwUh5XR0RxPKbY9jcs7q23vSGYSKhRVJnZMOnMXduTi6Pl1LSKVfbafq
         ZzCm8r53/Wv9H2luB+hMhqR2srC067rTLrf8EqXfgz+Bu+agQ3SpUJ+zlmvv9aU5rpp6
         ryFKOMkiucYLv9EERS4/avj8yNpqb25qrpa8VUvqYMShIKb8oZ0MMblh+IT0UY58Z++m
         KMLXPY8QSu8Dn1EYdP2gGdggORTwgc3We0yKTCrbxxE4j98fbOi3MPnP492oo0c95dCv
         EZzFQ8fOcWMbwfhNyNJ/vlVQIM+3kozD7CUzhid1b/dIx4Ni6QJ+HjS5h7QtHjqraq+4
         5Sjw==
X-Forwarded-Encrypted: i=1; AL+hErH94MhOwTX9xwjooADRFEOVbvKtFoBSEnYaLsFn7/bq2ERBOUYIaQmGjpX2KZw+/qUxs/yYSBawhRBgQUDukWZJ@lists.infradead.org
X-Gm-Message-State: APuU4Z+l/lwG9k0pPD/DFVehrpz/oejq6BIPQpMI5mCJOgOLLLfvuMzR
	kNEg5gKZc5eBBe54x548KN+nEpXvQuCwjRkHz72bZDxbzh7rHQOX1LxF
X-Gm-Gg: AZFdTZdgRjjhF+g2SBZHms7t/u4vBHOpcsF+aRmPvJgDl887jiSJcTGcDUTtx0Ge980
	UW4rBBQkI1NUd7hORZTZaxtgAXRazpnXLHxaHLTFjXgDKFLjjsRz82FBbPcsb9koIOf8ADE3nE2
	OSzAswuyZoegDKDHkJGTveLb1mSC973odCcAIdfMTMOE+5+5BeYov+RqG8vT6DWVXu+0nlbzo+0
	bT2NJWZx+5AOA2zhbUlEfBhd6H+zLRu+fogh2O4ILEKa5Pe/0QJG/YhhA9bC5svB7pwBSA2zUR/
	pMbIRRO+850IxRzT20bVoqJIOxXgUMUmyq8uDKWlE6peGLjHCFXnP0HqBFWKbkkDcYm8qnBLvhF
	nJMIzPkUZOXo79hjAWNmAQDipIhoTsrwy8rblC/ny5GTkAXOum0YgtV8hdirisbywVBTFP+D+pg
	ExIFk6EZ9IFr/3tr+90D/0/CdYtZC9+8fv8CSDF7IZdKXOe8lDWqiR2xT9TKjh+T7c7+z+JZrI/
	XMQL275vsJnJqIt8JuBkc1DY9ZHxU3Pp2M2v4U1SWzNr9MHtQQrjNsKulvHDc3HzikrFUpewf85
	g7WQRww2XM8LYmsFeg0H/tk2uhP5cbVOKweNT96YhK/SbrqVzvQqKTC0mo1izsfibvkZ
X-Received: by 2002:a05:701b:4502:10b0:1b5:3616:5968 with SMTP id a92af1059eb24-1b556898b59mr37877893c88.14.1796165677256;
        Tue, 01 Dec 2026 14:54:37 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm90659595c88.10.2026.12.01.14.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:54:36 -0800 (PST)
Date: Tue, 01 Dec 2026 14:54:35 -0800
Message-ID: <4649eef33d3524e43cf5ad871653f593@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Michał Kopeć <michal@nozomi.space>
Cc: linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	allencl_lin@hotmail.com,
	tylor_yang@himax.corp-partner.google.com,
	felix@kaechele.ca,
	dianders@chromium.org
Subject: Re: [PATCH v6 1/3] dt-bindings: input: Add Himax HX83102J touchscreen
In-Reply-To: <20261011181633.1778969-2-michal@nozomi.space>
References: <20261011181633.1778969-1-michal@nozomi.space> <20261011181633.1778969-2-michal@nozomi.space>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_225444_978954_1DA4EB87 
X-CRM114-Status: GOOD (  15.34  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michał,

On Sun, Oct 11, 2026 at 08:16:31PM +0200, Michał Kopeć wrote:
> Add the binding for the touch function of the Himax HX83102J, a touch
> and display driver integrated (TDDI) controller. The touch function is
> connected over SPI and shares the analog supplies and the reset of the
> display function, so it is powered and reset together with the panel
> and has to follow it.
>
> Co-developed-by: Allen Lin <allencl_lin@hotmail.com>
> Signed-off-by: Allen Lin <allencl_lin@hotmail.com>
> Signed-off-by: Michał Kopeć <michal@nozomi.space>

There was also a patch posted earlier to support HX83102J over I2C with
Himax's custom non-HID firmware in himax_hx83112b:

https://lore.kernel.org/r/20250220130749.2019419-1-mastichi@gmail.com

That is the same silicon, just running different firmware and using a
much simpler binding like the other HX831xx parts in trivial-touch.yaml,
so taking bare "himax,hx83102j" here will cause a conflict in schema
checks.

Should we use a separate compatible for the SPI HID variant, similar to
"goodix,gt7986u-spifw" vs "goodix,gt7986u"?

https://lore.kernel.org/r/20241018020815.3098263-2-charles.goodix@gmail.com

Maybe "himax,hx83102j-spifw" or "himax,hx83102j-hid", depending on what
the DT maintainers prefer.

Thanks.

-- 
Dmitry

