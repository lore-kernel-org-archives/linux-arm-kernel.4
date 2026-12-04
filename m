Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68C3606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 23:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lklb0mTY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8iyq/Ax
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=; b=lklb0mTYvoJXNE
	7OFOrAP4lJF0fl7fhohE9D350TkCAfNwJ4k2zPnT0Ca1tHPggcr1xwhxoTPEm9jfPsPZ56FRXoncD
	2HK8LKSNINddjCk/pMG5m0+zlN/LYsRSaI2y+OAD9LejhFq+iL3NcMHKl9PtUkg3fPIkUIgVUg1+t
	w2Zof2k77E5ccSi8FLfdj4KY1x0RAC/tI9xDHk7/SlaHaB/s1Al87zHUsOogn94F823lsRmJSpCH6
	39OsyDu7aqCOOg1zG9Yw1f5iy5/ENc0zFF9V8ZgwvtgxMg+BiguzhKCzoBrImuXwc0FYFqv8pBcfi
	biYD5TLxYcAsvE6Rc9zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcKh-00000001jG4-3XOj;
	Fri, 04 Dec 2026 23:04:51 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcKe-00000001jFc-0mjL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 23:04:50 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso16531405e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 15:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425485; x=1797030285; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=;
        b=Q8iyq/AxP+UozYrm9w4fgDVp4+M/l8erFbUJJK471jVkv3y1KghqsS+f6HwXpsxsBV
         hSMbqvHRGS1YJ7fh0D/8hroO1YbADuyZ//Jn9SOIT3rLerAoGXW2f0+IM5S8HW7DnaGh
         dL+90B9+dSTuR2GxxRkQWVgwaaYntsqPzXxw9C4paG52W02o6iJPjqdKFFaRRW1RHmc/
         sVpXF07LcpXVX3WWB/JXSkPpGk20s2P20hQ5k/skNe//4JoRv6tH+1NV4HKLXP6R+ttM
         LNQRvz7MHqTxe/5DjJNsO9gcHqExqUpNd8ZEdSFEohVw88CNaw/D2B5endSOKS3zsLI4
         KUTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425485; x=1797030285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=;
        b=g6spe0nRYtCCDF6OLMK5hIdzbLFrnE5Hi8m1wIiQwitz+KwBq9ZLAS7gMwNMt3JHrt
         1nmJ+qvJ6lK9dFlrwlRaJS7D5VPNZv60nPPYIaSR8BmagPJ5vG0rtBxLUzlhAAcfCJcN
         PHRHaJtX1fM8Zwt6YB9KTHM2MUMaoHWTG9vD7GB6lmfPYnNgainektaVazVkTUItGg+V
         YK5wftpJKOCZIAn3u4wzYGXR9l/d8ywDpWJoMsffch6T6Tinqzb7DR8GifdazBdcBjNq
         PZy3+Z2EbjzljhwsBvK61R4mhRHE+nExwMkNHhyutwT7QO0lHyanSL1x5Bl4NqPKDtH3
         9Ksg==
X-Forwarded-Encrypted: i=1; AL+hErG/blZe750Ax+QZGl8M50shoTVstlIFEfMwI7k1myjPIPpLUmrKrKqSkFODwiQg0EFMk0VMvVL3bv4A7ZhV7DBh@lists.infradead.org
X-Gm-Message-State: APuU4Z95Zc6XGJIg3VPl/dvjlAmalfXVDw9ePgO/6+NoWYRtRQbtHfmN
	vhOzjxbEFX6Z4jMvhFxdOhaAVsP7+cLDN9ZsiJyN5tmZZtkoal0bvjpR
X-Gm-Gg: AZFdTZfuOCYocYcEByaxqAYycIn2uWutqzFVYLmbBehtN3xv7InpChNT1Br7NJNARgJ
	mE/Hqxis/9D0Pypeh/cGtzp2dlzLlyGb1orME/rhfyNmSnw+m8k2MkkGC4OUvs0Rzc9+5uFzZCn
	pyGf3VFaLb4A4jZZhhRhkPR+SHbPz0dWDBI0rnO/HLFJFPM7B0/AOi+PzM7ZMyxP7qKlCp2CFxB
	A5w7vUYrZwQ54HlTrrBLtphxAr8B+Vw6spAQbUkRM/dFmN/YDaY1ASXa3vApP+cq69VkcAgAc2H
	hzp/10QwS5uMml/r6sAWoYANnnXdH8jZYM5cb/lWCyyIhXXJsfirsnNO0RcyMU1Q6toF+lzGFjq
	GYLxWG64YbQa9yu/NjvkCut6aet9W1TuwzI0fKNIc1znxf8FNrQpZmzHunSjBu3yzxMnMlDCbLT
	S7jskMJbXZ58BKP+iIi+d27vSlyvJRVyX9O8hBsZdeXlghj8sJxb4asPdMpCumc55XzHKwGg2Jt
	1vlZi7irQVTcOhSwTCLrVMzGBSea8+ZrkthWO8WO1RndxLcQfa41h8EEeWsIsHR7pnNrCul6JzV
	KgalFkRTHGHVagIvBfWA00r4AHrKjFOHYhY=
X-Received: by 2002:a05:600c:354f:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bbeb8d0d7fmr63828695e9.34.1796425485014;
        Fri, 04 Dec 2026 15:04:45 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm85355575e9.5.2026.12.04.15.04.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:04:44 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v2 0/3] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sat,  5 Dec 2026 00:04:38 +0100
Message-ID: <20261204230439.3287121-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261119134225.265242-1-mehmet.fide@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_150448_252182_0110A208 
X-CRM114-Status: UNSURE (   6.92  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andi, Oleksij,

Gentle ping on this series. It still applies to current mainline and
i2c/i2c-next.

Frank, would you have time to review it?

Thanks,
Mehmet

