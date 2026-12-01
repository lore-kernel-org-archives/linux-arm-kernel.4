Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC621606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 02:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OiR/y0zW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=Vi6AjnOo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SnVF/ka0OeCZQ8Hin8kTM4mbqkjniWQ0TTIssfsHBmE=; b=OiR/y0zWiMjs15
	RPLIqIkpLqvY/ebs00Q/erCJuCJ367AaCrPp4aK62pKa/TTyi9w/1Al7Sb5dP8okLXnxDzhgaqd86
	UHbp/xdAMXo6VuK1EZeTQJQiitoyOjbrvg7ks940fhjSET89bIqlRYbbMqxZqrSMYUs3k3wTbnDXG
	4rmJLBnmMPwqjfN4R6oEQqmx6vNiaQ9pezlxp0FPI/IQzHuX9IiH7CZREU7GOkLYDIixwo+eo951Z
	d3x3JaUuKCuB/vCQTyFemqcdwVPEOyuUvww2iuXTWYTN98XviBx1C7zKjIyXHDXjwwl8+uVseazlu
	++OsMsPE999m8bzgUxwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDZa-00000006JVF-2KZ3;
	Tue, 01 Dec 2026 02:26:26 +0000
Received: from sender-op-o15.zoho.eu ([136.143.169.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDZW-00000006JU6-4912;
	Tue, 01 Dec 2026 02:26:24 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796091976; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=ajXQw1fcZM3fW5XccOT+TFv3np4JeymUhTqLaD/w14xMDXmokfabEyWC5zKUXa1vcJnpxF5/ddcniZO/Zo75upvJkt7IXZH1/7Dw+jFxJyE44VNqfN18BCe1YGmqk1tWDWJaXW5HnSzHjwK9cVNGEl+1fnBJ2CfUHjZThDMDDdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796091976; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SnVF/ka0OeCZQ8Hin8kTM4mbqkjniWQ0TTIssfsHBmE=; 
	b=DTqmcVUtQSDivMzvmeHODtxPY26VjFNPAKgy9E+inhzsTaR9lpj/OAgSiZBnAgfG8EIOYeIGTKHATxUlnM1fNg9Xugi2pPEUs30StM34gFpaCn6W01j55O+iwqZC2wooj/HOlFDVOM86zd3O6fIEmZhbKGrdmM0hnAn8PRtxZ1Q=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=Vi6AjnOoNpy/o/UYE32Hnr52V9maQQaT7CqVWdJJAkUPJ3ANXwibzRmOmcvCVcT1UAYTtNs6RYqLyVQ3U6LCGLakuWgk3NQsjMDczxWYAfzy+dkio/yynh3KFml9LhTiCDMK0TqKCup7jwM4YvVZzNtt5t3aqlLzXbITNVO5Wfs=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=SnVF/ka0OeCZQ8Hin8kTM4mbqkjniWQ0TTIssfsHBmE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 179609197447361.65503287139245;
	Tue, 1 Dec 2026 03:26:14 +0100 (CET)
Date: Tue, 01 Dec 2026 02:26:13 +0000
From: Igor Velkov <iav@iav.lv>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the RTC alarm interrupt
Message-ID: <20261201-ping-hc4-rtc-phy-1@iav.lv>
In-Reply-To: <7ccd519c-9c45-4a3c-a0d4-2a082c4c0306@linaro.org>
References: <20261019-hc4-rtc-alarm-irq-v1-1-078fc79e596f@iav.lv> <7ccd519c-9c45-4a3c-a0d4-2a082c4c0306@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_182623_317336_424549E5 
X-CRM114-Status: UNSURE (   4.45  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil,

Gentle ping on this one and on "arm64: dts: amlogic: meson-sm1-odroid:
mark the Ethernet PHY as a wakeup source" [1]. Both have your
Reviewed-by; could they still make it into v7.5?

[1] https://lore.kernel.org/r/20261109-hc4-phy-wakeup-v1-1-d98784ecac88@iav.lv

Thanks,
Igor

