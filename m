Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85398606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 01:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e0IY0PHY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1n3gkCO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Content-Type
	:References:In-Reply-To:Subject:Cc:To:From:Reply-To:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=; b=e0IY0PHYdRe99f6+7yKdCSV5RS
	H22Ul8/nOWAGAlhc7onGA2NlpEoRR3FNoRwb/Mzm2BUNUgfpfZU/C6/T8zr2r9P1JYJo0dSMkozW9
	nfzaCMSoGjx69jkDOQ+PpyjKKc15MDYztRNus3r+RaugC/6Gkh3vL6zY7AUcc4rCAFnul+HPpEVWg
	y5BYUPMau8C3xJ5Tnub/BReZOCdPknLErARKA9PqAWcprFKNvvipcrKdzuVu0+/h/5Yb5Dqoy+aIH
	cB7z0U/e34hE6XLe8U57lQrh4rbNXUmBntjWu6RaM0keJGPHGAgOnLa+THy5fy4o1Ysm74RsuyEe4
	Sj602n2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBX1-00000002HM6-1Y05;
	Sat, 12 Dec 2026 01:04:11 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBWy-00000002HKd-2WJj
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 01:04:09 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1257503b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037447; x=1797642247; darn=lists.infradead.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=;
        b=o1n3gkCOdRCs9mBWRncmux3vtUjwcW5jUfty4/iA+IC1aIyl/Z5dJp7utx3GFyySxQ
         Bck4IZxvOu7gijMeIkoiWdopK+ZBkJfjlLqveewrR9Zk067q24VTTrUHhDWw8WRkuUhm
         v1BaAnn15WZfGP54nU/DTvrvRW3UdfHkcOKIDF3ugUZJw3Red8UmqYgk8sQc5ZTk2U19
         xNisvg70ok0m1QMfS1pxSTd6z9crOImGzC3ejvG5ZbQt6zT+u+1Cfv2p0rwFOuDQTek3
         IdHDcIvcTB9c6WqcVcMA21PVjlTx2gD2aL1jtLK7j097aUWmcngZF3hYZU99HYMfuz34
         ZU6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037447; x=1797642247;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=;
        b=FaxERa0CwnI5FrfvraE/fAhBdSY9wUrtlCJE+UjKX/w8sHMOo+CVq/w3QGbL+7zo5e
         +SU+w01TBSglvsXbL5ek079t8Y4YvnTBCK6iF7wJ5Zt9iFPLa+Ho81pZsdhXcO2B4VZM
         YE81P1Bf5Q5tdD9gEOhWL+M5jiCuF37G5DGwh56Slk07/FhbWTH/64TlYOM6Nd2xZWhP
         3nAytM2hIQC98CR3QklO90rSYTcmlTRr8F5rX3Vl+7XogfeZ+NLa9tfpItoGbbPnzVCW
         jj+pOYljO0fhdmTCCaHMFL+6HwkHJpl1gqydonCCXzUt/xQgqeSZRBnT1jJ68Lr2xs+h
         23Ow==
X-Forwarded-Encrypted: i=1; AL+hErHuVAI0luqMCsfx7QYu9X5BNLh38Ta0M+p2axvEDwpN5CvxLTlTFqlzi2acvtjk5mrBE+ggyAW2/dJtgys1U+NA@lists.infradead.org
X-Gm-Message-State: AB4q+uG918Q8WWzamEx4C3XQc+Vy2nE4CN7qdWgwk7fBUaedQIMsZ2+v
	f1k/shj841Fprmai9pIAzEXVQl5RqoXtMH5TBFYA1FTlEOlwVMLQtFZe
X-Gm-Gg: AZFdTZc8r/jjUZDWGV2L5H0aF679gsDZ9JqvyFVxob2P7iurhKePFv/h25QFO0qW9V+
	MHW1tpREMTrw9mYQtn+T8dwnbmN6aIi8mK81lPEKLs+6nDl/M8iPJ2D2uMATt105vEkAVYA56IE
	uS6T+w0rwd5yrKjapheMdmVPChlsBtrb3vulXxQqz9d48e3jT4msJPRMPBCY6WF1nrYWVfEkWbJ
	i4H63jUaGufl9tO6EaFFb6T2imbLemu0PV4ZefYEq4CfwbX2naSh/pyr/A3Kebsb3002E1lCfo7
	3GibsSudW0Noc2ekuHEJiH6hhpS13LyBJXzvM3cUCBqYiGYN4uYNRd6okhOjGIhV1gUKgBaVy1s
	74q1G7WAEgYn2TaYOwEPDN6XnUIZOvqZPB9kwy/kcpA/Y59qBMyKNHx1U3aPKsyR448HzE0hkyL
	utPYXM+f+KUTCkJD2ucrdNTV20lXcVbsFjxhqI9l/XijjagKi3rVPqznhG/zvhMxi3mYqwh7p5W
	rkATSGAAUbt0xYarzP9JnBI8gO9sGiyoV+zUbjxWzVwvZ8GUHsB8I98PrrzQ1ItjkbJ/l3A45Nx
	5B9vDzV7a+jAwxLXkpeUkT1WAC/0m6k+CIFv+g2gXeOvDkUxeL0rOlcpkUtNj0OWfRJLZjlB+td
	wUmWKgRtvzD/kYEGS2uZ0QHX+z7zpPcorCamjNXspXxTy6BwCW3lzN6SAbwVF
X-Received: by 2002:a17:90b:5690:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b8ba1c7373mr3917757a91.9.1797037446748;
        Fri, 11 Dec 2026 17:04:06 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2400:2410:bf75:9000:f002:185f:e0ac:bf9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm4460657a91.2.2026.12.11.17.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:04:06 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: broonie@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 leilk.liu@mediatek.com, me@adomerle.pw, Roman Vivchar <rva333@protonmail.com>,
 devicetree@vger.kernel.org, linux-spi@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] spi: dt-bindings: mediatek,spi-mt65xx: Add compatible
 for MT6789
In-Reply-To: <20261127030542.11696-1-iasnezhkov@gmail.com>
References: <20261127030542.11696-1-iasnezhkov@gmail.com>
 <20261201-futuristic-complex-koel-37ee1e@quoll> <7OBf8-EX63pSAPtqHY5XnBUbcG6tlajPzw45yI-jcCFLyElAXEW_Q_htwmvm3IEcsqPdThsKP3EabLGgsLIO88SSCwdDVxzrNPLLgB3F-Cc=@protonmail.com>
 <06979e95-93a6-41a9-b1e7-019fdb01d721@collabora.com>
Content-Type: text/plain; charset=utf-8
Date: Sat, 12 Dec 2026 10:04:00 +0900
Message-ID: <179703744063.99178.14380896636830179432@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_170408_635774_3B160699 
X-CRM114-Status: UNSURE (   5.50  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi Mark,

Gentle ping on this v4 binding patch. It has collected Krzysztof's
Acked-by along with Reviewed-by tags from Roman and AngeloGioacchino.
Please let me know if anything else is needed for spi/for-next.

Best,
Ilia

