Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDAB2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 14:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AV6hyhNr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRxxGau/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:CC:To:Message-ID:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cuvOo88Mbf+0qs8SkcebNxVspSWWbzC+RzS3nTQO+Po=; b=AV6hyhNrt33DW3
	ZgVNcZuOnRCfcx6g5GmqQsDo3NML/9pwn+wixKZvjftdFydCbzhP7Lt1UzzkkOypkBQrWVt22CtDl
	K0xDN45n/9YbUP2BOsn78/KyuyuxGxSTa9kyrxyEOEXChVpynoim29+eM44s0nlR+9sUutElfn6fw
	uBAi7A5QCMAQTzSeqyZx5vZs8edjyWHcE4MIPRg91ewJUGpsY8KXYob/gSzhLavvVPU/gyofLtXLi
	YrjM+97v7AhhM7cO3osAtEi8/i9+2fkyHxJc1QVeLF2O1JFCQUbyfG85kzo9Kd76SFCmpgaFfqlmw
	jqe2h/VAz+H0g4nGiPrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTsw-0000000Atfl-23Xs;
	Tue, 15 Dec 2026 14:52:10 +0000
Received: from mail-lf1-x133.google.com ([2a00:1450:4864:20::133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTsp-0000000Ate4-0fd1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 14:52:05 +0000
Received: by mail-lf1-x133.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so593255e87.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 06:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797346321; x=1797951121; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cuvOo88Mbf+0qs8SkcebNxVspSWWbzC+RzS3nTQO+Po=;
        b=kRxxGau/A6dBlIQ7VlXN7dWxfGIvMi0t+EVxt66Bz72eIx2DrDU5ATtqto7/CYqav2
         LDU9Ze5scqSco3BCBhgdWccSXAlycHME2JMSLk/Yaw+9ok5urDmVNGpf4I3mv19JR2qV
         awKHsAynqGtCXCDN4C1M2GTPvpD8I8zUUZwWsWLlP08EFWVBJGOxgqx7KlJOmpFSElLS
         irWDlOYy+evb1FxPoo4uUTYmARfY5lr2K3vvXMAaQCw+dg/N86UVpGN/8wB2yZtUSDnB
         q8WouInT2KY2Y+EeOk+4pZjwfqpaxb6zi8taAWyMfiJMw2LtjE9oyvYUt9SumRcBR2Bo
         9iAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346321; x=1797951121;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cuvOo88Mbf+0qs8SkcebNxVspSWWbzC+RzS3nTQO+Po=;
        b=vChHZkmtAH5M7FlkEkHsKmueceT24aGxYXSOjDQCqHsnmnOm+lv5i1qKWs2vKwt7AZ
         ZVo/N7ExOA8zxHV5l2kNdllyotylTNyHi/6tBvJ6Nim1MIre/k+mT/Gl0Pqb1p/HKVQc
         /7swtmWAtOl1YPx7D/kd96rNkKw9S+2omMUqpfazwWPHjQhnQmNNJLvINf3B1G8ZtC6+
         vUkak0GH+BTNihp+c+RKqteGtOZpBla7O6n2ODXTcVfhsuUTfQYCwj6ES+bRkHOkWp4c
         z7iY7pHKvNttUrI1FuD7AI72t1KGEKPH+nHo81BCC/fWgpXkpq2MY+XT/gm8D58bsont
         hv0Q==
X-Forwarded-Encrypted: i=1; AL+hErGVDl6cYB7Rq5FgqgkhVL5kDQyzERKlQfy1iiXd4TMR3MuBgrrXMD1xnVTWIi2MnN4MQWNe/DSYADsbMO2uG30U@lists.infradead.org
X-Gm-Message-State: AB4q+uG4rmVgoqt+u+n7+LIW/8SasscJhpO06k1swGdFlYnuXgoHU3fp
	y/RUWPuQtkxmbgm+1FNd+K3Q+JonsTjuW0GoQWUwdiYGlzixIU5/YFKl
X-Gm-Gg: AZFdTZdN4o+g86EOCyDNuWyqScuJqHqNiQzhxv1eM73sNNdbLXt1ePZYwUbi5PBkpT2
	a/609XBRtdncjlWRlH57TcgmNk1wTQHY9UfpytV5gFQtr0HSH8VLutvPBGKZSxf5K95zf6052mv
	QSkgAhSGPlwN/UXUIjlnJk4enXKvGnVybrij6GqwJnptQfeu6CiHAJ7pCbpSe7PUJ3Cb7egALPx
	UZbkMa4lwoggc8phA6FtsAgkVIWGBCThCydhR3xKqkLTmHhOjia8pQ7XlFUORCrVKZwYQzCeEwx
	lDbZ6vb1cxk8VVdxSXHL9crgO+C9G9pKjztbTjw8761coK6EzkbgsX7zFPBV4rAKnyP+fhjexAg
	Rl0FgSIMj+xkvoUE2XC/xZz1AeS5RI+JS4L3vTqCwcApiaRIH1nVRWVUGkP08NNWhRdLoviMMNe
	z7gRryme8E0/+v9kPPdMjnKOkFkOcP5ovWIzvwbg5cacsB18WBfXCfMHnRODHLGDWrrGcbjIejT
	GtXmuSLV++ZSTmvFYGVOWTstDW4RAPqzSeJMw1yV8aPU3sGqP3dYuJnjroWcN56cgUEHTmVP5rA
	zxJMDiV1s4RxeDDDWcBzf9MPA7xb7CC+acnEzA==
X-Received: by 2002:a05:6512:308c:b0:5c3:98ac:32a9 with SMTP id 2adb3069b0e04-5c518175b7emr2941941e87.0.1797346320591;
        Tue, 15 Dec 2026 06:52:00 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db66sm4615801fa.7.2026.12.15.06.51.58
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:52:00 -0800 (PST)
Date: Tue, 15 Dec 2026 22:49:19 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <2810628439.20261215224919@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Ulf Hansson <ulfh@kernel.org>, 
 Finley Xiao <finley.xiao@rock-chips.com>
CC: Jonas Karlman <jonas@kwiboo.se>, linux-pm@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Shawn Lin <shawn.lin@rock-chips.com>
Subject: Re: [RFC PATCH] pmdomain: rockchip: Keep the RK3528 VO bus active
In-Reply-To: <rLlFCASIQq-NxJPUcGQkCg@sntech.de>
References: <6b204afc.9fa2c45b.2241e9.e8ef@mx.google.com> <rLlFCASIQq-NxJPUcGQkCg@sntech.de>
X-Bat-Referred-Message: msgid:rLlFCASIQq-NxJPUcGQkCg@sntech.de?to=Ulf%20Hansson%20<ulfh@kernel.org>,%20Nikolay%20Vostrikov%20<anergo@gmail.com>,%20Finley%20Xiao%20<finley.xiao@rock-chips.com>&from=Heiko%20Stuebner%20<heiko@sntech.de>&folder=\\anergo@gmail.com\Inbox&subject=Re:%20[RFC%20PATCH]%20pmdomain:%20rockchip:%20Keep%20the%20RK3528%20VO%20bus%20active&date=20261215061826&size=0&uid=1601&baseindex=1582&action=reply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065203_812161_FD71B98E 
X-CRM114-Status: GOOD (  18.71  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heiko, Finley and Shawn,

> Instead of changing the driver, could you first check what happens
> when you drop the pm_qos from the node entry in rk3528.dtsi and if
> that brings back the domain into a working state, can you check if
> anything changes when you add back individual qos blocks one by one?

Thanks for the suggestions. Removing pm_qos from the VO node in
rk3528.dtsi didn't help. All three cold boots on the NanoPi NEO3
Plus (RK3528A) still hit a synchronous external abort on v7.4-rc7.

> Also we might just miss enabling clocks for the domain, when accessing
> the qos blocks, I guess. I.e. right now the idle-only blocks do not
> declare clocks that would get enabled on power-domain operations.

I also added 18 clocks to the VO node, including HCLK_SDMMC0,
HCLK_USBHOST and PCLK_USBPHY. The abort persisted with and without
pm_qos (three cold boots each).

I then instrumented the driver using the original DT. When the
USB2 PHY probe deferred, genpd queued VO power-off. I read CRU
CLKSEL_CON0 (0xff4a0300) before requesting VO idle and again 1 ms
after writing 0x00800080 to 0xff601110, before polling ACK.

The first read returned 0x4cc. The second faulted at the load
instruction, about 1.4 ms before the first Combo PHY reset call
(delayed by 2 ms for this test). With the same delays but no idle
request, both reads returned 0x4cc and the board booted. I saw the
same pattern with the PMU power status register (0xff601230) in
a separate pair of boots.

Rockchip's clock driver [1] notes that CRU access depends on VO.
Does CPU access to the PMU also go through VO on RK3528A? Is bit 7
the correct VO idle request bit, and if so, how should software
read the ACK at 0xff601120 once the request is asserted?

Thanks,
Nikolay

[1] https://github.com/rockchip-linux/kernel/blob/16f512f1e10375dc48aa6c26cedeb7079aba01de/drivers/clk/rockchip/clk-rk3528.c#L38-L43


