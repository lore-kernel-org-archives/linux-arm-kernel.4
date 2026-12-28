Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51F7606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 21:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fR6HgUIr;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=MF3gLZgG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hq3Rjz4W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=; b=fR6HgUIrOa3nbX
	1Xb8knWtf3iP3dRc0QJ+BGh791K/1BSrKaubW2umtEZ85SUJvl5HZooSx1NWgNo7JGGxhnJQU5Rd3
	EcHFgYiuTNUDavZITYIu1y1SNilMpExyT1JxAV8JqNRo7FQHSAQwlARdkp90OUCpVM8sbOPr32Sle
	CiA3odzk6/VgvC1qXw3nEUgOAKBrsLaG3zscjhMMsD7Tfl7xuW0ydZSRVWH8zWwJ9hYiSwQ5jwjhm
	gek7oun+YiWzePL5QgrAQ9VM3iAXd55qIsUQNholjpImuwHpDojHdNIjLfO4/7rhOqN1jtyX/GrXk
	Y3gZo+Gf+KR+xbxRAc5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiI6k-00000002tTX-1JKi;
	Mon, 28 Dec 2026 21:18:18 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiI6e-00000002tQh-0Egw
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 28 Dec 2026 21:18:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=; b=MF3gLZgGlpeA+yoIRETC1cbSWy
	UGF94EE6JEXdk2+07kkKOSW23iYgQ7Sur/6tV43Z63ZIX755nwFg36m7MWp68VDONKkVfw65wcRuI
	ORT/nGFQosqGD1SSSK73j/W31qjoFCC8rliK1A78l240VQpK2lMLNTn3M8IPiZ3xnjTqLn4lyziNV
	Nu2xllWJShlRsAdWPFr9KdRau7vkhyB3Ecz+irJtaANQnC/l2Zwy0MC8fYNc5QIDbVf+kEZEKMPKi
	9VNVSUbWT3yhsDfs1REll3pfkplHhz9bJbjTwYraun/MXkeo4HghLqx81RTyrfFllBNDt4GqpShfc
	OZxtQQxg==;
Received: from mail-wm2-x0b.google.com ([2a00:1450:4864:31::b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiI6a-0000000FCgj-1PgX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 21:18:10 +0000
Received: by mail-wm2-x0b.google.com with SMTP id 5b1f17b1804b1-4bf3caf1d6bso766865e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 13:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492686; x=1799097486; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
        b=hq3Rjz4WqqDtCAZYEH9xfPoS3ua5O/plcUpBlMnumModNmLNxioFaE3jnV2/Oolq5+
         O1tDclAqUz3zKXf6e5jxOhzf99i55Z/VNZAjqJFZj+47Za+/h3/l2XR3L7NoXvpK0v9R
         ECCGVUxNfXhrdTbv25hfdIxf9lu+6VXpsHdWZiEom4UKnlKFhCtTt4Psl608ZAbSjurF
         t+NkpJt/fl8yYWpmRq6bDp1+SwPfHQy45+AnsYh0SGxGG/SVLIXAAIc4deB/YPG8QKzn
         8xAjkj+LEaZRUbFoesjtOvMljOXR90EW9JoFN3iyWQpD6dQOU4nq+P57rGYrQDISnX9Y
         nGUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492686; x=1799097486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
        b=ks8RRBT3/ILxhui+0OYieShJ/l/AQXAS9H2n5X7XX0yr6D9rwxVUtWkSdK+HFRQiCc
         rMshbVFJ1s0LANMUKTSQkOEkMn68BUNugeUxzXHUS1hzjIgN3uGnRND600Tdm7Cw8U9Z
         h3VAqypisTGYrkzy52tIH3wzKk8Hxb45u+rHmSGg5SOnxLfESVdXK1FyKGpJ+UidAbl3
         3H4fvrMu1xgNDFo0QptusqTdyCyBY6+t8D+LfiAHeWZcaz5GEeRb6jNGdZ1IPIMxIigO
         VV5HD1f3D8rPHelvgTQ3pZBFqV2RLDYlCVGb8kxrpcNFE4yuTlldzL1iAVj2y+J7etUp
         ZMNQ==
X-Forwarded-Encrypted: i=1; AL+hErH5M66H5Tbh7obkFELFoawKH9LYBwqkrWtYJYGYhz9BbZH4+zyBeQtHI8+Pv+XlvkNnbYkM2oFQGBK7RDD/4Hlb@lists.infradead.org
X-Gm-Message-State: AB4q+uGWr4MpjftpRd+F3PKVujEyIqHKLcas+b0KC2JI/kn0wRJhlsvY
	p+Gd77zRdE+rMXM2hp/th24qGi94q5mKmuh5KXMT1GWhCsD3H5BPXsup
X-Gm-Gg: AZFdTZeB2ZISxRIJxx5gvRVa3UeXMglrkWDzfYC8iyeX6+eGKBtpTNvcBf0m1urkUO7
	hvfrWKXx++O8PffuuYy/KcLApGo9x6j8Ge6MYUgT2YA8gfAFE+e4QrxTsYa8bWjmIflCiMJD0r7
	koKcDF72z6dhgH38/3os4vxMJIbmXEiGwOjLE5fpAJ7sSVho8v7qIv/F1Zf/LrH22W2yJg1SXbI
	GZ/46MEdtjZYaejX6dXBc9w5Lv4jYxfWLTQx513zdarYVv5ynnZkw2aC8Mt4QpKT0LUfSyTrVHz
	HjFGHha6e7fxRK8HEnHF/m1VV3/AtsoyqoO4kRpg2U1elVP8axETTpfFlYzlHt5HgBekLs11SyC
	6hWLNI60H3bfjNqE++Q2+fy3s55P+a77g3V8zEaxmf181YIH8vQyU9MQ21hwFCNbaA9z1EckLKy
	VUCxze3kdNohA6Qw7keh2kIb5L/FImt4PhUbsLt6j/BQbovtJzCCle70Th0KhWepkVgHQu7+L2k
	+z4n0m+Ltoh77Oy+O9P4x05ydBrnRjC53Xu/z7/wTjBJTTuytgnM34h0t6PJWDLaP0JUJLB3g43
	+gsaOf1ETHHH5oeLZMRMfNFYPqWn/Hjwyr2RQgmULSCCJ4HGmaCpWMsMIWNx12IGOSjHdoShOzD
	1RHxevWVR6GcivDRnvJo2Ky5Rrc+Ju230md8zgF7ASCpNGaP9wMMA4w==
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr336332745e9.27.1798492685986;
        Mon, 28 Dec 2026 13:18:05 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm575783645e9.1.2026.12.28.13.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:18:05 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	sboyd@kernel.org,
	ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	jbrunet@baylibre.com,
	p.zabel@pengutronix.de,
	junhui.liu@pigmoral.tech,
	andre.przywara@arm.com,
	linux-sunxi@lists.linux.dev,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: allwinner: sun60i-a733: Add MSI-Lite power domain nodes
Date: Mon, 28 Dec 2026 23:18:03 +0200
Message-ID: <20261228211803.467648-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220222937.3460442-5-alastair@d-silva.org>
References: <20261220222937.3460442-5-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_211808_778291_6B1A825C 
X-CRM114-Status: GOOD (  13.26  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

I tried the series on an Orange Pi 4 Pro (8 GB, Rev B). The domains and
the clock tree work, but it's worth knowing that anything behind
MSI-Lite0 has to reference the domain, otherwise it stops working.
mbus-msi-lite0 is only turned on by the domain now, and it ends up gated
after boot.

With Jerome's DMA patch (dma0 node as posted, no power-domains) on top:

  0x020025e0 = 0x40000000
  dmatest: dma0chan0-copy0: summary 20 tests, 20 failures

Same kernel, with only bit 29 of that register set by hand first:

  dmatest: dma0chan0-copy0: summary 20 tests, 0 failures

And with this in the dma0 node instead:

  power-domains = <&msi_lite0>;

the domain comes up on its own and it's again 20 tests, 0 failures. So
the DMA node needs that line. I think the DMA binding also needs
power-domains added for it.

Ethernet is similar. With Jerome's v3 driver and a gmac0 node of my own,
opening the interface fails with "Failed to reset the dma". With
power-domains in that node it comes up and links at 1 Gbps. I don't get
any received packets on this linux-next build, also with
clk_ignore_unused, so that's something else that I haven't tracked down.

This is next-20261218 plus posted A733 patches. I haven't run it without
your series, but from the code mbus-msi-lite0 isn't critical there
either. I only tried memcpy on one DMA channel, nothing with SPI or the
crypto engine. SD card reads were fine.

For the series:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander

